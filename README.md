<p align="center"><img src="assets/snake-nexus.png" alt="Snake Nexus Security" width="680"></p>

# Snake Nexus Security OS

**Arch Linux-based operating system research project by Snake Nexus Security (Pty) Ltd.**

Development snapshot | v2.2.4 work in progress | x86_64 | Source preview

Snake Nexus Security OS explores Linux distribution engineering, live-media builds, graphical boot branding, desktop integration and system configuration. This repository contains the reviewed presentation-layer source and supporting project documentation from the December 2026 development series.

> **Development preview:** This is not a complete distribution, downloadable ISO or production-ready release. Full build automation and generated profiles are intentionally outside this preview pending review. The v2.2.4 development build has not been successfully released.

## Project scope

- Archiso-based live-media development
- BIOS and UEFI boot design
- Custom GRUB theme and wallpapers
- XFCE desktop initialization
- NetworkManager and DNS configuration for staged filesystem images
- Independent SNDE desktop shell research
- Lucy AI integration research (separate project)

## Repository contents

| Path | Contents |
| --- | --- |
| `assets/` | Original visual assets and three integration helpers |
| `docs/ARCHITECTURE.md` | Project structure and boundaries |
| `docs/RELEASE-REVIEW.md` | Review findings and limitations |
| `CHANGELOG.md` | Development version history |
| `scripts/check_preview.py` | Non-executing file integrity validator |
| `SHA256SUMS` | Checksums for preserved assets |

## Preview

![Nexus wallpaper](assets/wallpapers/nexus-01.png)

![Nexus boot theme artwork](assets/grub-theme/background.png)

## Validation

From the repository root, run the read-only integrity check:

```bash
python3 scripts/check_preview.py
```

The check verifies the supplied asset hashes and does not execute build scripts or change system configuration. The three original integration helpers work on desktop settings or staging directories and are not an installation procedure. Do not run them on a production system or point them at your host root.

## Development status

The supplied v2.2.0–v2.2.4 build scripts passed shell syntax parsing during source review. Syntax validation does not establish successful builds, secure defaults, boot compatibility or installation readiness. See the [release review](docs/RELEASE-REVIEW.md) for blockers.

## Ownership and contact

Snake Nexus Security (Pty) Ltd — South Africa

- Website: https://snakenexussecurity.netlify.app/
- Company contact: snakenexusdev@gmail.com
- GitHub: https://github.com/Snake-Nexus-Security

Distribution and licensing terms are pending owner confirmation. Third-party components and artwork must be checked for redistribution rights before public publication. No open-source license is asserted by this preview.
