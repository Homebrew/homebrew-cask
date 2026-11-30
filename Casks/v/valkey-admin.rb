cask "valkey-admin" do
  arch arm: "-arm64"

  version "1.4.0"
  sha256 arm:   "ab3cd6cf5857fd141b223666c3417b5d4d493b716b472e2987324b2ddad2775d",
         intel: "b22670ca6430097453d674f2ce68154a641a23ef64e907b0196e6db7e6a4fe76"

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
