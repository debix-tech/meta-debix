FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
# ${PN} = fsl
#FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

#SRC_URI += "file://0001-add-debix-dts-support.patch \
#            file://defconfig"

#LINUX_IMX_SRC = "git://git@192.168.10.218/nxp-kernel/linux-imx-x.x.x.git;protocol=ssh;branch=${SRCBRANCH}"
LINUX_IMX_SRC = "git://github.com/debix-tech/linux-nxp-debix.git;protocol=https;branch=${SRCBRANCH}"
SRCBRANCH = "lf-6.12.49-2.2.0"
KBRANCH = "${SRCBRANCH}"
LOCALVERSION = ""
SRCREV = "f22f627741a07e0638fcc3a4503b99783b648ca5"

PACKAGE_ARCH = "${MACHINE_ARCH}"

#### add to imx8mp-debix-model-a machine
SRC_URI:append:imx8mp-debix-model-a = " file://debix_config.json"
SRC_URI:append:imx8mp-debix-model-a = " file://boot.scr"
SRC_URI:append:imx8mp-debix-model-a = " file://debix.cfg"

do_deploy:append:imx8mp-debix-model-a() {
    echo "==== Deploying additional configuration files ====="
    install -m 0644 ${WORKDIR}/sources-unpack/debix_config.json ${DEPLOYDIR}/
    install -m 0644 ${WORKDIR}/sources-unpack/boot.scr ${DEPLOYDIR}/
    install -m 0644 ${WORKDIR}/sources-unpack/debix.cfg ${DEPLOYDIR}/
}
#### end add to imx8mp-debix-model-a machine

