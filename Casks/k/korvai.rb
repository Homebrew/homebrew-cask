cask "korvai" do
  version "0.4.1"
  sha256 "69d1664b00000ec0435525f8105cfcdac99968101aaca9d44b964a9ea9a9d2f7"

  url "https://trykorvai.com/app/Korvai-#{version}.dmg"
  name "Korvai"
  desc "AI video editor driven by chatting with a coding agent"
  homepage "https://trykorvai.com/"

  livecheck do
    url "https://trykorvai.com/app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Korvai.app"

  zap trash: [
    "~/Library/Application Support/Korvai",
    "~/Library/Caches/app.korvai.Korvai",
    "~/Library/Caches/Korvai",
    "~/Library/Preferences/app.korvai.Korvai.plist",
    "~/Library/Saved Application State/app.korvai.Korvai.savedState",
  ]
end
