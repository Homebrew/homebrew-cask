cask "buildin" do
  arch arm: "-arm64"

  version "2.1.5"
  sha256 arm:   "8fc2f331d2c87c05609474d7ae47f6a70e48bede24be36ee4663286a9057c64b",
         intel: "2cae41c9997df99832c7f25161828add3549cb6d9afdb63c00dcb21f9af517d8"

  url "https://cdn2.buildin.ai/website-oversea/download/Buildin-#{version}#{arch}.dmg"
  name "Buildin"
  desc "Collaborative workspace for notes, documents and wikis"
  homepage "https://buildin.ai/"

  livecheck do
    url "https://buildin.ai/download"
    regex(/Buildin[._-]v?(\d+(?:\.\d+)+)#{arch}\.dmg/i)
  end

  depends_on :macos

  app "Buildin.app"

  zap trash: [
    "~/Library/Application Support/Buildin",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.coasis.buildin.ai.sfl*",
    "~/Library/Preferences/com.coasis.buildin.ai.plist",
  ]
end
