tuicr_VERSION=$1
BUILD_VERSION=$2
ARCH=${3:-amd64}  # Default to amd64 if no architecture specified

if [ -z "$tuicr_VERSION" ] || [ -z "$BUILD_VERSION" ]; then
    echo "Usage: $0 <tuicr_version> <build_version> [architecture]"
    echo "Example: $0 0.31.0 1 arm64"
    echo "Example: $0 0.31.0 1 all    # Build for all architectures"
    echo "Supported architectures: amd64, arm64, all"
    exit 1
fi

# Function to map Debian architecture to the tuicr release name.
# The musl builds are fully static, so the package has no runtime dependencies
# and goes into every suite (the glibc builds need glibc 2.39).
get_tuicr_release() {
    local arch=$1
    case "$arch" in
        "amd64")
            echo "tuicr-${tuicr_VERSION}-x86_64-unknown-linux-musl"
            ;;
        "arm64")
            echo "tuicr-${tuicr_VERSION}-aarch64-unknown-linux-musl"
            ;;
        *)
            echo ""
            ;;
    esac
}

# Function to build for a specific architecture
build_architecture() {
    local build_arch=$1
    local tuicr_release

    tuicr_release=$(get_tuicr_release "$build_arch")
    if [ -z "$tuicr_release" ]; then
        echo "❌ Unsupported architecture: $build_arch"
        echo "Supported architectures: amd64, arm64"
        return 1
    fi

    echo "Building for architecture: $build_arch using $tuicr_release"

    # Clean up any previous builds for this architecture
    rm -rf "$tuicr_release" || true
    rm -f "${tuicr_release}.tar.gz" || true

    # Download and extract the tuicr binary for this architecture
    if ! wget "https://github.com/agavra/tuicr/releases/download/v${tuicr_VERSION}/${tuicr_release}.tar.gz"; then
        echo "❌ Failed to download tuicr binary for $build_arch"
        return 1
    fi

    # tuicr tarballs are flat (just the tuicr binary),
    # extract into a per-release directory
    mkdir -p "$tuicr_release"
    if ! tar -xf "${tuicr_release}.tar.gz" -C "$tuicr_release"; then
        echo "❌ Failed to extract tuicr binary for $build_arch"
        return 1
    fi

    rm -f "${tuicr_release}.tar.gz"

    if [ ! -f "$tuicr_release/tuicr" ]; then
        echo "❌ Unexpected tarball layout: $tuicr_release/tuicr not found"
        return 1
    fi

    # One package for every suite: upstream ships one binary per architecture.
    # The fixed ~griffo keeps it below a distro's own build of the same version.
    FULL_VERSION="$tuicr_VERSION-${BUILD_VERSION}~griffo_${build_arch}"
    echo "  Building $FULL_VERSION"

    if ! docker build . -t "tuicr-$build_arch" \
        --build-arg tuicr_VERSION="$tuicr_VERSION" \
        --build-arg BUILD_VERSION="$BUILD_VERSION" \
        --build-arg FULL_VERSION="$FULL_VERSION" \
        --build-arg ARCH="$build_arch" \
        --build-arg TUICR_RELEASE="$tuicr_release"; then
        echo "❌ Failed to build Docker image for $build_arch"
        return 1
    fi

    id="$(docker create "tuicr-$build_arch")"
    if ! docker cp "$id:/tuicr_$FULL_VERSION.deb" - > "./tuicr_$FULL_VERSION.deb"; then
        echo "❌ Failed to extract .deb package for $build_arch"
        return 1
    fi

    if ! tar -xf "./tuicr_$FULL_VERSION.deb"; then
        echo "❌ Failed to extract .deb contents for $build_arch"
        return 1
    fi

    # Clean up extracted directory
    rm -rf "$tuicr_release" || true

    echo "✅ Successfully built for $build_arch"
    return 0
}

# Main build logic
if [ "$ARCH" = "all" ]; then
    echo "🚀 Building tuicr $tuicr_VERSION-$BUILD_VERSION for all supported architectures..."
    echo ""

    # All supported architectures (upstream publishes x86_64 and aarch64 only)
    ARCHITECTURES=("amd64" "arm64")

    for build_arch in "${ARCHITECTURES[@]}"; do
        echo "==========================================="
        echo "Building for architecture: $build_arch"
        echo "==========================================="

        if ! build_architecture "$build_arch"; then
            echo "❌ Failed to build for $build_arch"
            exit 1
        fi

        echo ""
    done

    echo "🎉 All architectures built successfully!"
    echo "Generated packages:"
    ls -la tuicr_*.deb
else
    # Build for single architecture
    if ! build_architecture "$ARCH"; then
        exit 1
    fi
fi
