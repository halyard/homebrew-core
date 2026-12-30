cask "chirp" do
  version "20261225"
  sha256 "075230d5bc4f7278db792a09b819dfc9edf6c19cdacff6982fdf32264211a0f1"

  url "https://archive.chirpmyradio.com/chirp_next/next-#{version}/chirp-next-#{version}.app.zip",
      verified: "archive.chirpmyradio.com/",
      referer:  "https://archive.chirpmyradio.com/chirp_next/next-#{version}/"
  name "CHIRP"
  desc "Tool for programming amateur radio"
  homepage "https://chirp.danplanet.com/projects/chirp/wiki/Home"

  depends_on :macos

  app "CHIRP.app"

  zap trash: "~/.chirp"
end
