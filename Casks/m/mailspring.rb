cask "mailspring" do
  arch arm: "-AppleSilicon"

  version "2.0.2"
  sha256 arm:   "a3be125e6ee16fc11d2d6438ee5c8a5f05e1f214d6782a5b9db908a56258aa02",
         intel: "99a0e87193e8b078bdc5104b2f2a2612eff191510967e64a34218f9578373fa3"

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
