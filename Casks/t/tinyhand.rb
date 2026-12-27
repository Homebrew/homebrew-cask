cask "tinyhand" do
  version "1.2.0"
  sha256 "f13f72cc5906b5acb61568c4d680fffd639a9c09897c9faa76bdcabe967a8434"

  url "https://github.com/nilbuild/tinyhand/releases/download/v#{version}/TinyHand-#{version}.dmg"
  name "TinyHand"
  desc "Hand on a stick for pointing at things on the screen"
  homepage "https://tinyhand.app/"

  auto_updates true
  depends_on macos: :ventura

  app "TinyHand.app"

  uninstall quit: "com.kamranahmed.tinyhand"

  zap trash: [
    "~/Library/Application Support/TinyHand",
    "~/Library/Caches/com.kamranahmed.tinyhand",
    "~/Library/HTTPStorages/com.kamranahmed.tinyhand",
    "~/Library/Logs/TinyHand.log",
    "~/Library/Preferences/com.kamranahmed.tinyhand.plist",
  ]
end
