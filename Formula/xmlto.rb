class Xmlto < Formula
  desc "Convert XML to another format (based on XSL or other tools)"
  homepage "https://codeberg.org/xmlto/xmlto"
  url "https://codeberg.org/xmlto/xmlto/archive/0.0.29.tar.gz"
  sha256 "ccf0657f71f874d01a28729e7c08ea468ae705e087a4e12d1dcacb6b54a5d25d"
  license "GPL-2.0-or-later"
  compatibility_version 1

  livecheck do
    url "https://codeberg.org/xmlto/xmlto.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "autoconf" => :build
  depends_on "automake" => :build

  depends_on "docbook"
  depends_on "docbook-xsl"

  uses_from_macos "libxslt"

  on_macos do
    # Doesn't strictly depend on GNU getopt, but macOS system getopt(1)
    # does not support longopts in the optstring, so use GNU getopt.
    depends_on "gnu-getopt"
  end

  deny_network_access!

  def install
    # GNU getopt is keg-only, so point configure to it
    ENV["GETOPT"] = formula_opt_bin("gnu-getopt")/"getopt" if OS.mac?
    # Find our docbook catalog
    ENV["XML_CATALOG_FILES"] = "#{etc}/xml/catalog"

    ENV.deparallelize
    system "autoreconf", "--force", "--install", "--verbose"
    system "./configure", "--disable-silent-rules", *std_configure_args
    system "make", "install"
  end

  test do
    (testpath/"test").write <<~EOS
      <?xmlif if foo='bar'?>
      Passing test.
      <?xmlif fi?>
    EOS
    assert_equal "Passing test.", pipe_output("#{bin}/xmlif foo=bar", (testpath/"test").read).strip
  end
end
