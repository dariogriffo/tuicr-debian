FROM debian:trixie

ARG tuicr_VERSION
ARG BUILD_VERSION
ARG FULL_VERSION
ARG ARCH
ARG TUICR_RELEASE

RUN mkdir -p /output/usr/bin
RUN mkdir -p /output/usr/share/doc/tuicr
RUN mkdir -p /output/DEBIAN

COPY ${TUICR_RELEASE}/tuicr /output/usr/bin/
COPY output/DEBIAN/control /output/DEBIAN/
COPY output/DEBIAN/postinst /output/DEBIAN/postinst
COPY output/copyright /output/usr/share/doc/tuicr/
COPY output/changelog.Debian /output/usr/share/doc/tuicr/
COPY output/README.md /output/usr/share/doc/tuicr/

RUN sed -i "s/FULL_VERSION/$FULL_VERSION/" /output/usr/share/doc/tuicr/changelog.Debian
RUN sed -i "s/tuicr_VERSION/$tuicr_VERSION/" /output/DEBIAN/control
RUN sed -i "s/BUILD_VERSION/$BUILD_VERSION/" /output/DEBIAN/control
RUN sed -i "s/SUPPORTED_ARCHITECTURES/$ARCH/" /output/DEBIAN/control

# COPY keeps the host's file modes; normalise them (a 002 umask would leak
# group-write into the package), then restore the executables.
RUN chmod -R u=rwX,go=rX /output && chmod 755 /output/usr/bin/tuicr /output/DEBIAN/postinst

RUN dpkg-deb -Zxz --build /output /tuicr_${FULL_VERSION}.deb
