<div align="center">

# tuicr

**A code review TUI with vim keybindings.**

![GitHub Release](https://img.shields.io/github/v/release/agavra/tuicr?display_name=tag&color=%23a6a)
![GitHub License](https://img.shields.io/github/license/agavra/tuicr)

</div>

## About

tuicr reviews any diff like a GitHub pull request, right from the terminal:
your own changes, a teammate's PR, or your coding agent's work. Every changed
file scrolls past in one continuous diff; comment on lines, ranges, files or
the whole review with vim keybindings, suggest code changes and mark files or
hunks as reviewed (the marks persist across sessions).

It works with Git, Jujutsu (jj) and Mercurial repositories: uncommitted
changes, commit ranges, or a forge pull/merge request. When you are done, copy
the review to the clipboard as numbered, agent-ready Markdown, or post it as a
real inline review to GitHub, GitLab, Gitea, Bitbucket, Azure DevOps or
Gerrit.

Run `tuicr` inside a repository to review the working tree, `tuicr -r <range>`
for a commit range, `tuicr pr <url>` for a pull request and `tuicr --help` for
the full command reference. Press `?` in the application for keybinding help.

**Updates come through apt.** Do not run `tuicr update`: it would overwrite
the packaged binary. tuicr checks crates.io for a newer version at startup;
`--no-update-check` or `no_update_check = true` in its config file turns that
off.

**[Read the documentation](https://tuicr.dev/)**
