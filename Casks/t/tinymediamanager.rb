cask "tinymediamanager" do
  arch arm: "aarch64", intel: "x86_64"

  version "5.3.6"
  sha256 arm:   "e90372d44733a4291baea2fe3f53be1da61a5bcdff5cf4798d01b793949488a4",
         intel: "d009dd72f6cd0baced0ec4afcc858e2798e2d22b6c922a2963111ea1f202e840"

  url "https://release.tinymediamanager.org/v#{version.major}/dist/tinyMediaManager-#{version}-macos-#{arch}.dmg"
  name "tinyMediaManager"
  desc "Media management tool"
  homepage "https://www.tinymediamanager.org/"

  livecheck do
    url "https://release.tinymediamanager.org/"
    regex(/href=.*?v?(\d+(?:\.\d+)+)[._-]macos[._-]#{arch}\.dmg/i)
  end

  auto_updates true
  depends_on :macos

  app "tinyMediaManager.app"

  uninstall quit: "org.tinyMediaManager.tinymediamanager"

  zap trash: [
    "~/Library/Application Support/tinyMediaManager",
    "~/Library/Preferences/org.tinyMediaManager.tinymediamanager.plist",
  ]
end
