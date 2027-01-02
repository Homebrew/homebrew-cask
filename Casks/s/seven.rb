cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.26.0"
  sha256 arm:   "a8b9a317d0c1584755824b73a4d50aa6318851c06ccba56f68d528fc5ac09f0f",
         intel: "c0118b9b453f0d256bc1fd70d65030d84a1b42891df0974941105055cfda0361"

  url "https://github.com/crismakes/Seven/releases/download/v#{version}/Seven-#{version}-#{arch}.dmg"
  name "Seven"
  desc "Menu bar utility for AI translation, screenshots, recording, and OCR"
  homepage "https://appseven.top/"

  livecheck do
    url "https://raw.githubusercontent.com/crismakes/Seven/main/appcast-#{arch}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Seven.app"

  zap trash: [
    "~/Library/Application Support/Seven",
    "~/Library/Caches/com.crissun.seven",
    "~/Library/HTTPStorages/com.crissun.seven",
    "~/Library/Preferences/com.crissun.seven.plist",
  ]
end
