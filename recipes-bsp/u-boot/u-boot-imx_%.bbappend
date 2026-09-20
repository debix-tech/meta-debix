#FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

#SRC_URI += "file://0001-add-debix-u-boot-support.patch"

#UBOOT_SRC = "git://git@192.168.10.218/nxp-uboot/uboot-imx-vx.x.git;protocol=ssh"
UBOOT_SRC = "git://github.com/debix-tech/uboot-nxp-debix.git;protocol=https"
SRCBRANCH = "lf_v2025.04-yocto-6.12.49-2.2.0"
LOCALVERSION = "-${SRCBRANCH}"
SRCREV = "7f153439ef1203ac78ec863397b59c72f76cf78e"

#UBOOT_MACHINE:append = " imx8mp_debix_model_a_defconfig"
