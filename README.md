# SvR 2008 — macOS Apple Silicon

Play WWE SmackDown vs. Raw 2008 natively on Apple Silicon Macs at 60fps
(bring your own Xbox 360 ISO).

macOS port of nefariousjosiah's WWE-SVR2008-RECOMP, following the same
playbook as the SvR 2009 macOS port. Native renderer via Vulkan → MoltenVK
→ Metal, borderless fullscreen, macOS Game Mode.

## Requirements
- Apple Silicon Mac, macOS 13.3+
- Xcode Command Line Tools, Homebrew
- Your own USA/Europe Xbox 360 disc image (~7.8GB)
  - Title ID: `5451080B`
  - Media ID: `5E35F037`
- ~25-35GB free during setup

## Install
```bash
./install.sh /path/to/your-svr2008.iso
```
One folder: `~/Games/WWE-SVR2008-RECOMP` holds game files, saves and build.
App packaged to `~/Applications/SvR 2008.app`.
Shader collection is one-time: play menus + a match in slow dump mode
(full dump 449 shaders), then the installer builds the native version.

No game files included. Supply your own legally dumped ISO.

## Credits
- nefariousjosiah — SvR 2008 recompilation and native renderer
- macOS support prepared by Muse (Meta AI), tested by prb7m on M1 MacBook Air
