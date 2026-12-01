# wings3d SlackBuild

SlackBuild for [Wings 3D](https://www.wings3d.com/) 2.4.1, an advanced
subdivision modeler.

Built and tested on Slackware -current. It follows SlackBuilds.org
conventions so it can be submitted to SBo once 16.0 is released.

## Requirements

From SlackBuilds.org:

- wxWidgets
- erlang-otp

Build and install them in that order. erlang-otp only builds its wx
support if wxWidgets is already installed, and it skips it silently
otherwise. Without wx support, Wings fails at launch with a
`load_driver` error. If you built erlang-otp first, rebuild it after
installing wxWidgets and reinstall it with `upgradepkg --reinstall`.

Check it with:

    erl -noshell -eval 'wx:new(), halt().'

It should exit silently. The SlackBuild runs the same check and stops
with instructions if the wx driver is missing.

From Slackware itself (no action needed): eigen, opencl-headers,
ocl-icd.

## Building

Download the sources listed in `wings3d.info` into this directory:

- wings-2.4.1.tar.bz2
- cl-1.2.4.tar.gz
- libigl-0f8b991a46a1c97da305e7db4f311fa51e0c36ca.tar.gz

Then, as root:

    ./wings3d.SlackBuild
    installpkg /tmp/wings3d-2.4.1-*_SBo.tgz

Nothing is downloaded during the build.

## Bundled and patched components

Wings' Makefile normally git-clones its build dependencies. The
SlackBuild provides them up front instead:

- **cl** (OpenCL binding for Erlang) is built in and installed beside
  Wings.
- **libigl** (header-only) is used at build time for UV unwrapping.
- **eigen** comes from Slackware, not the 3.3.7 copy upstream fetches.
  `wings3d-eigen5.patch` and `libigl-eigen5.patch` replace APIs that
  were removed in Eigen 5. Both patches still build against Eigen 3.4,
  which is what Slackware 15.0 ships.

## Running

Launch with `wings3d`, or from the Graphics menu.

The launcher sets `GDK_BACKEND=x11`, so on a Wayland session Wings runs
through XWayland. Wings moves the pointer back to the center of the
window during camera and tool drags, and native Wayland doesn't allow
that, so camera rotation and drags run away in one direction. Under an
X11 session the setting has no effect.

OpenCL is optional. On Intel graphics with Mesa's Rusticl, enable it
with:

    export RUSTICL_ENABLE=iris

If OpenCL failed on an earlier launch, Wings won't try it again until
you delete `~/.cache/Wings3D/opencl_tmp.txt`.

Rendering uses external renderers. The Render menu stays empty until
one is installed, for example POV-Ray (`povray` must be on PATH).

## License

The SlackBuild and its support files are released under the
SlackBuilds.org template license. See `LICENSE`.

The package installs the license files for Wings 3D
(`license.terms`), cl (`COPYRIGHT.cl`) and libigl
(`LICENSE.MPL2.libigl`) to `/usr/doc/wings3d-2.4.1/`.
