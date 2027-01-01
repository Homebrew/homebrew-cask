cask "valkey-admin" do
  arch arm: "-arm64"

  version "1.5.1"
  sha256 arm:   "69bda9aa16623a029f4f9d04775082e1a402299caab0fc08cf464a1ee8acfc63",
         intel: "bbe3fbe95186505e5cb59f5ae7af9d82cd26c1ec7475d783969fe86d91d98e3e"

  url "https://github.com/valkey-io/valkey-admin/releases/download/v#{version}/Valkey.Admin-#{version}#{arch}.dmg"
  name "Valkey Admin"
  desc "Administration tool for Valkey clusters and standalone instances"
  homepage "https://valkey-admin.valkey.io/"

  auto_updates true
  depends_on macos: :monterey

  app "Valkey Admin.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.valkey.admin.sfl*",
    "~/Library/Application Support/Valkey Admin",
    "~/Library/Preferences/com.valkey.admin.plist",
  ]
end
