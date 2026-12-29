NEAT 0.6.2 FOR STIGA - TEST BUILD FOR THE SIMA STIGA TEAM, NOT THE OFFICIAL RELEASE
Made on 28 December 2026.
Additions to the public NEAT 0.6.2:
  1. EV74 firmware with the stereo depth step (kernels 0730ced78 of release-0.6, the published packages)
  2. BoxDecode reads models with masks of other sizes, e.g. 192x144 (Kernels PR 235, Runner PR 99, Core PR 2044)
How to recognise it: dpkg-query -W sima-neat simaai-kernels-firmware
  this set:  0.6.2+local06.a5baca762c7c   0.6.2+local.3c6d259eaf3a
  public:    0.6.2                        0.6.2
All packages belong together. Never install some of them only. How to install: README.md beside this folder.
