cask "protopie" do
  version "10.7.0"
  sha256 "2ec743a2d0c6cdc5f3e58b0ee696b56be74408ad205c4aa031c16876adf43853"

  url "https://release.protopie.io/ProtoPie-#{version}-universal.dmg"
  name "ProtoPie"
  desc "Create interactive prototypes"
  homepage "https://www.protopie.io/"

  livecheck do
    url "https://download.protopie.io/universal/latest"
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :ventura

  app "ProtoPie.app"

  zap trash: [
    "~/Library/Application Support/ProtoPie",
    "~/Library/Preferences/io.protopie.plist",
    "~/Library/Saved Application State/io.protopie.savedState",
  ]
end
