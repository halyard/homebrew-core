class Libyubikey < Formula
  desc "C library for manipulating Yubico one-time passwords"
  homepage "https://yubico.github.io/yubico-c/"
  url "https://developers.yubico.com/yubico-c/Releases/libyubikey-1.13.tar.gz"
  sha256 "04edd0eb09cb665a05d808c58e1985f25bb7c5254d2849f36a0658ffc51c3401"
  license "BSD-2-Clause"
  compatibility_version 1

  livecheck do
    url "https://developers.yubico.com/yubico-c/Releases/"
    regex(/href=.*?libyubikey[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end

  deny_network_access!

  def install
    system "./configure", *std_configure_args
    system "make", "install"
  end

  test do
    aeskey = "ecde18dbe76fbd0c33330f1c354871db"
    token = "dcflcindvdbrblehecuitvjkjevvehjd"

    (testpath/"test.c").write <<~C
      #include <stdio.h>
      #include <yubikey.h>

      int main(void) {
        char encoded[9];
        yubikey_modhex_encode(encoded, "test", 4);
        printf("%s\\n", encoded);
        return 0;
      }
    C
    system ENV.cc, "test.c", "-I#{include}", "-L#{lib}", "-lyubikey", "-o", "test"
    assert_equal "ifhgieif", shell_output("./test").strip

    assert_equal "test", shell_output("#{bin}/modhex -d ifhgieif").strip
    assert_equal "b565716f", shell_output("#{bin}/modhex -d -h nghgibhv").strip
    output = shell_output("#{bin}/ykparse #{aeskey} #{token}")
    assert_match "modhex uid: jikdunvudhrr", output
    assert_match "crc check: ok", output
  end
end
