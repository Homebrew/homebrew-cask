cask "amie" do
  arch arm: "-arm64"

  version "261214.0.0"
  sha256 arm:   "449aa8abea5294e7b631226e1ce5f8d26e5cad76a914ba521fea264cb50e1a17",
         intel: "d5162ff62dfb7b7395c8054045cb64aada81392962688feeabe5b4c0dd5a285b"

  url "https://github.com/amieso/electron-releases/releases/download/v#{version}/Amie-#{version}#{arch}-mac.zip"
  name "Amie"
  desc "Calendar and task manager"
  homepage "https://amie.so/"

  auto_updates true
  depends_on macos: :monterey

  app "Amie.app"

  zap trash: [
    "~/Library/Application Support/amie-desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/so.amie.electron-app.sfl*",
    "~/Library/Caches/amie-desktop",
    "~/Library/Logs/amie-desktop",
    "~/Library/Preferences/so.amie.electron-app.plist",
    "~/Library/Saved Application State/so.amie.electron-app.savedState",
  ]
end
