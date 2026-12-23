cask "valkey-admin" do
  arch arm: "-arm64"

  version "1.5.0"
  sha256 arm:   "3c0838c767c472b88808c2d77aa965d8e80e3cd168ac73d082dc11578959ec3c",
         intel: "a7524742b3aea6bcfc6d586a8d84dacb8350b0fbf730108a9b1af5f4121fbeef"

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
