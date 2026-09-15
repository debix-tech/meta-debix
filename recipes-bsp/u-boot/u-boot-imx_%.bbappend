#FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

#SRC_URI += "file://0001-add-debix-u-boot-support.patch"

#UBOOT_SRC = "git://git@192.168.10.218/nxp-uboot/uboot-imx-vx.x.git;protocol=ssh"
UBOOT_SRC = "git://github.com/debix-tech/uboot-nxp-debix.git;protocol=https"
SRCBRANCH = "lf_v2025.04-yocto-6.12.49-2.2.0"
LOCALVERSION = "-${SRCBRANCH}"
SRCREV = "25ee6b1c4cdc9d0176c2214ae5cde41896b80956"

#UBOOT_MACHINE:append = " imx8mp_debix_model_a_defconfig"
