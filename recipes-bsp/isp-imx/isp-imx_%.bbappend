FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

FILES_SOLIBS_VERSIONED:append = " ${libdir}/libar1335.so"
FILES_SOLIBS_VERSIONED:append = " ${libdir}/libimx219.so"

SRC_URI:append:imx8mp-debix-model-a = " file://0001-add-ar1335-imx219.patch"

