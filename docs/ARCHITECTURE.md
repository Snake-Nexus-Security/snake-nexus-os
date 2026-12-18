# Architecture and scope

The source archive includes a series of Bash-based Archiso build scripts and a partial profile snapshot for version 2.2.3. The latest development script identifies itself as version 2.2.4 and targets a live x86_64 system. The underlying design uses Arch Linux; this project does not claim authorship of Arch Linux or its upstream components.

| Layer | Development context | Included in preview |
| --- | --- | --- |
| Build orchestration | Archiso releng and staged profiles | No — release review pending |
| Boot branding | Custom GRUB theme and artwork | Yes — theme and integration helper |
| Desktop branding | XFCE wallpaper initialization | Yes — artwork and initialization helper |
| Network configuration | Staged NetworkManager/resolver configuration | Yes — integration helper only |
| SNDE | Separate desktop shell project | No — review separately |
| Lucy AI | Separate local assistant project | No — independent project and private runtime resources excluded |
| Live artifacts | ISO output and temporary build directories | No |

The supplied helper scripts assume particular software and filesystem layouts. They are historical source examples, not a supported installer. The boot and network helpers modify their supplied staging paths, while the desktop helper changes XFCE user settings. No helper has been executed in this review.

The archive does not include a complete matching v2.2.4 Archiso profile, SNDE source, or a complete build environment. Reproducible-build documentation must follow a successful clean build and hardware/VM validation.
