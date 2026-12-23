cask "foobar2000" do
  # NOTE: "2000" is not a version number, but an intrinsic part of the product name
  version "2.26.5"
  sha256 "852042527aadc4d8481a896c5c60a05f113f5628122e5baecdc1285e8261ed99"

  url "https://www.foobar2000.org/files/foobar2000-v#{version}.dmg"
  name "foobar2000"
  desc "Audio player"
  homepage "https://www.foobar2000.org/mac"

  livecheck do
    url :homepage
    regex(%r{href=.*?/foobar2000[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on :macos

  app "foobar2000.app"

  zap trash: [
    "~/Library/foobar2000",
    "~/Library/foobar2000-v2",
    "~/Library/Preferences/com.foobar2000.mac.plist",
  ]
end
