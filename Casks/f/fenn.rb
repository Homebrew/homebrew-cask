cask "fenn" do
  version "1.3.9"
  sha256 "8e4dc724c377675bf4baf13cd317b5073f641c125e810a9aefd8282413fe493c"

  url "https://releases.usefenn.com/Fenn-#{version}-arm64.dmg"
  name "Fenn"
  desc "File manager with on-device AI search and organisation"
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
