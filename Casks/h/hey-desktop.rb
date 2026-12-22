cask "hey-desktop" do
  arch arm: "-arm64"

  version "1.3.11"
  sha256 arm:   "1d9e557fcc38d24ce1b8d161ae188e8dc963098437f719f7e7f146ebd433d721",
         intel: "e595410578873324e664640b4932b9baa1bf25ffc11f18418703e7ebc4657f3d"

  url "https://hey.com/desktop/HEY-#{version}#{arch}-mac.zip"
  name "HEY"
  desc "Access the HEY email service"
  homepage "https://hey.com/"

  # This file is served with a `Content-Encoding: aws-chunked` header when
  # compression is requested but that causes curl to error because it doesn't
  # understand what decompression to apply.
  livecheck do
    url "https://hey.com/desktop/latest-mac.yml",
        compressed: false
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "HEY.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hey.app.desktop.sfl*",
    "~/Library/Application Support/HEY",
    "~/Library/Logs/HEY",
    "~/Library/Preferences/com.hey.app.desktop.plist",
  ]
end
