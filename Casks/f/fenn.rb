cask "fenn" do
  version "1.4.1"
  sha256 "f7061239a3768192af826dac502e517bf8e254d8e3d8c9e1f6708c8ac2d211d3"

  url "https://releases.usefenn.com/Fenn-#{version}-arm64.dmg"
  name "Fenn"
  desc "File manager"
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
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.fenn.app.sfl*",
    "~/Library/Application Support/Fenn",
    "~/Library/Preferences/com.fenn.app.plist",
  ]
end
