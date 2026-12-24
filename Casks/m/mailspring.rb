cask "mailspring" do
  arch arm: "-AppleSilicon"

  version "2.0.3"
  sha256 arm:   "faf15dbab115a46316cb989c40fc6812dfda5718db2518b8513bda043ebead22",
         intel: "34de0b7ee28753bbe247f42dd5b85d9c2af1653a28f5f2a6b0f4eda7aa652f6e"

  url "https://github.com/Foundry376/Mailspring/releases/download/#{version}/Mailspring#{arch}.zip"
  name "Mailspring"
  desc "Fork of Nylas Mail"
  homepage "https://getmailspring.com/"

  auto_updates true
  depends_on macos: :ventura

  app "Mailspring.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.mailspring.mailspring.sfl*",
    "~/Library/Application Support/Mailspring",
    "~/Library/Caches/com.mailspring.*",
    "~/Library/HTTPStorages/com.mailspring.mailspring",
    "~/Library/Logs/Mailspring",
    "~/Library/Preferences/com.mailspring.*",
    "~/Library/Saved Application State/com.mailspring.*",
  ]
end
