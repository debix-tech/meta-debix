# Yocto Project BSP for Debix Linux

The repository https://github.com/debix-tech/meta-debix contains multiple Yocto Project layers supporting
Linux development for the NXP i.MX Series 8 through 9.
 
The following development boards were tested in this release.

| Product/Family  | Board        | Machine Configuration Files      |
|-----------------|--------------|----------------------------------|
| i.MX 8M Plus    | Model A&B&Infinity    | imx8mp-debix-model-a    |
| i.MX 8ULP       | Under Construction    | Under Construction      |
| i.MX 91         | BMB 13 A1             | imx91-debix-bmb-13-a1   |
|                 | BMB 13 A2             | imx91-debix-bmb-13-a2   |
| i.MX 93         | BMB 13 A1             | imx93-debix-bmb-13-a1   |
|                 | BMB 13 A2             | imx93-debix-bmb-13-a2   |
| i.MX 95         | Under Construction    | Under Construction      |
|                 | Under Construction    | Under Construction      |
|                 | Under Construction    | Under Construction      |

## Quick Start Guide

The following instructions show how to download and build the current release.

### Install the repo utility

Follow the instructions here: https://gerrit.googlesource.com/git-repo/+/HEAD/README.md

### Install essential host packages

Follow the instructions here: https://docs.yoctoproject.org/5.2.2/singleindex.html#build-host-packages

### Download the Yocto Project layers

Use the i.MX Linux BSP manifest repository to create the Yocto Project layers.
```
$: repo init -u https://github.com/debix-tech/imx-manifest.git -b imx-linux-walnascar -m imx-6.12.49-2.2.0_debix.xml
$: repo sync
```

### Setup a Yocto Project build folder

To setup a new build folder called `build`, run i.MX Linux Yocto Project Setup:
```
$: [MACHINE=<machine>] [DISTRO=<distro>] source ./imx-setup-release.sh -b build-debix
where
    <distro>  defaults to debix-xwayland
    <machine> defaults to imx8mp-debix-model-a
```
eg. setup imx8mp-debix-model-a
```
EULA=1 DISTRO=debix-xwayland MACHINE=imx8mp-debix-model-a source imx-setup-release.sh -b build-debix
```
eg. setup imx93-debix-bmb-13-a2
```
EULA=1 DISTRO=debix-xwayland MACHINE=imx93-debix-bmb-13-a2 source imx-setup-release.sh -b build-debix
```
#### End User License Agreement

The NXP i.MX End User License Agreement (EULA) is displayed during the setup process.
Please read it carefully. The license must be accepted to allow access to the NXP
EULA-licensed recipes.

#### Distro Configuration

Depending on the i.MX Series, the BSP supports different graphics backends and different
distros to highlight those.

| Series           | Distro Name      | Description                                                                  |
|------------------|------------------|------------------------------------------------------------------------------|  
| 8-9              | debix-xwayland   | Weston desktop on Wayland backend, includes framebuffer and XWayland support |

#### Setup for an existing build folder

In order to configure a Linux shell for building in an existing build folder:
```
$: cd <build folder>/..
$: source ./setup-environment <build folder>
```

### Build an image

Three different images are provided in the distribution layer.

| Image Name           | Description                                       |
|----------------------|---------------------------------------------------|
| imx-image-core       | base image with Weston desktop                    |
| imx-image-multimedia | imx-image-core plus multimedia                    |
| imx-image-full       | imx-image-multimedia plus Qt and machine learning |

Here's an example:
```
$: bitbake imx-image-full
```
