cask "fenn" do
  version "1.3.9"
  sha256 "e8f1d105ec09376f79ae0e7020dc7b3a4278bb8b5389dada30f4e6c13706c2b1"

  url "https://releases.usefenn.com/Fenn-#{version}-arm64.dmg"
  name "Fenn"
  desc "File manager with on-device AI search and organization"
  homepage "https://www.usefenn.com/"

  livecheck do
    url "https://download.usefenn.com"
    regex(/Fenn[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fenn.app"

  zap trash: [
    "~/Library/Application Support/Fenn",
    "~/Library/Preferences/com.fenn.app.plist",
  ]
end
