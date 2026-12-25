# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_QTHELP="true"
ECM_TEST="forceoptional"
KFMIN=6.30.0
QTMIN=6.11.2
inherit ecm plasma.kde.org toolchain-funcs

DESCRIPTION="Plasma screen management library"

LICENSE="LGPL-2.1+" # verifica SPDX/LICENSES nell'archivio 6.8.4
SLOT="6/8"
KEYWORDS="~amd64 ~arm64 ~ppc64 ~x86"
IUSE="wayland"

# requires running session
RESTRICT="test"

RDEPEND="
	>=dev-qt/qtbase-${QTMIN}:6=[dbus,gui]
	wayland? (
		>=dev-libs/wayland-1.24
		>=dev-qt/qtbase-${QTMIN}:6=[wayland]
	)
	!wayland? (
		>=dev-qt/qtbase-${QTMIN}:6=[X]
	)
	>=kde-frameworks/kconfig-${KFMIN}:6
	x11-libs/libxcb:=
"


DEPEND="${RDEPEND}
	wayland? ( >=dev-libs/plasma-wayland-protocols-1.23.0 )
"
BDEPEND="
	>=dev-qt/qttools-${QTMIN}:6[linguist]
	wayland? (
		>=dev-qt/qtbase-${QTMIN}:6[wayland]
		dev-util/wayland-scanner
	)
"

PATCHES=(
	"${FILESDIR}/libkscreen-wayland-optional.patch"
)

pkg_pretend() {
	[[ ${MERGE_TYPE} != binary ]] && tc-check-min_ver gcc 13.4
}

src_configure() {
	local mycmakeargs=(
		-DWITH_WAYLAND=$(usex wayland)
	)
	ecm_src_configure
}
