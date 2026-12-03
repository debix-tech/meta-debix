DESCRIPTION = "polyhex debix update files"
SECTION = "bin"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
        file://rootfs \
	"

#RDEPENDS_${PN} += "bash"
RDEPENDS:${PN} += " bash python3-core "
#EXTRA_OEMAKE += "SBINDIR=${sbindir}"
EXTRA_OEMAKE = " SBINDIR='${sbindir}' "
INSANE_SKIP:${PN} += "file-rdeps"
INSANE_SKIP:${PN} += "arch"
INSANE_SKIP:${PN} += "already-stripped"

S = "${WORKDIR}/git"

do_install() {
        install -d ${D}/etc
        install -d ${D}/usr
}

do_install:append:imx8mp-debix-model-a() {
	bbnote "Entering do_install:append for imx8mp-debix-model-a"
	cp -r -f ${S}/../sources-unpack/rootfs/imx8mp-debix-model-a/* ${D}/.
}
do_install:append:imx95-debix-emb-01() {
	bbnote "Entering do_install:append for imx95-debix-emb-01"
	cp -r -f ${S}/../sources-unpack/rootfs/imx95-debix-emb-01/* ${D}/.
}
do_install:append:imx93-debix-bmb-13-a1() {
	bbnote "Entering do_install:append for imx93-debix-bmb-13-a1"
	cp -r -f ${S}/../sources-unpack/rootfs/imx9x-debix-bmb-13-a1/* ${D}/.
}
do_install:append:imx91-debix-bmb-13-a1() {
	bbnote "Entering do_install:append for imx91-debix-bmb-13-a1"
	cp -r -f ${S}/../sources-unpack/rootfs/imx9x-debix-bmb-13-a1/* ${D}/.
}
do_install:append:imx93-debix-bmb-13-a2() {
	bbnote "Entering do_install:append for imx93-debix-bmb-13-a2"
	cp -r -f ${S}/../sources-unpack/rootfs/imx9x-debix-bmb-13-a1/* ${D}/.
}
do_install:append:imx91-debix-bmb-13-a2() {
	bbnote "Entering do_install:append for imx91-debix-bmb-13-a2"
	cp -r -f ${S}/../sources-unpack/rootfs/imx9x-debix-bmb-13-a1/* ${D}/.
}
INSANE_SKIP:${PN} += " ldflags"
INHIBIT_PACKAGE_STRIP = "1"
INHIBIT_SYSROOT_STRIP = "1"
SOLIBS = ".so"
FILES_SOLIBSDEV = ""


FILES:${PN} += "\
        /* \
        /etc/* \
        /usr/* \
"

