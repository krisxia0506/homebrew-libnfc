class Libnfc < Formula
  desc "Low level NFC SDK fork for PN532 readers on CH340"
  homepage "https://github.com/krisxia0506/libnfc"
  url "https://github.com/krisxia0506/libnfc/archive/refs/tags/v1.8.1.tar.gz"
  sha256 "6603beeb2f0abb2fd596af410899eb4b6168f454bd6acc494c1cd0f7f769948f"
  license "LGPL-3.0-or-later"

  livecheck do
    url :stable
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "libtool" => :build
  depends_on "pkgconf" => :build
  depends_on "libusb-compat"

  uses_from_macos "pcsc-lite"

  def install
    system "autoreconf", "--force", "--install", "--verbose"
    system "./configure", "--with-drivers=all", *std_configure_args
    system "make", "install"
    (prefix/"etc/nfc/libnfc.conf").write "allow_intrusive_scan=yes\n"
  end

  def caveats
    <<~EOS
      This formula builds the v1.8.1 fork, not the nfc-tools release.
      Source and changes: https://github.com/krisxia0506/libnfc/releases/tag/v1.8.1

      Install it with the full name so Homebrew does not select homebrew-core:

        brew install krisxia0506/libnfc/libnfc

      If Homebrew's libnfc is already installed, uninstall it first.
      The two formulae install the same library and tool names.
    EOS
  end

  test do
    assert_match "libnfc 1.8.1", shell_output("#{bin}/nfc-list -h")
  end
end
