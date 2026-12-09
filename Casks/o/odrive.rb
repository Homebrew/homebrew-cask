cask "odrive" do
  version "8042"
  sha256 "9fcf305ecc256c5c0d90116c6c9ad463d8147ca4148aa4198575030bc5218a72"

  url "https://d3huse1s6vwzq6.cloudfront.net/odrivesync.#{version}.pkg"
  name "odrive"
  desc "Tool to make any cloud storage unified, synchronised, shareable, and encrypted"
  homepage "https://www.odrive.com/"

  livecheck do
    url "https://www.odrive.com/downloaddesktop?platform=mac"
    strategy :header_match
  end

  depends_on :macos

  pkg "odrivesync.#{version}.pkg"

  # Should also remove ~/.odrive/bin/ on uninstall, but causes
  # faulty reinstall unless ~/.odrive is removed entirely.
  uninstall quit:    [
              "com.oxygen.odriveapp",
              "com.oxygencloud.odrive",
            ],
            pkgutil: "com.oxygen.odrive.*"

  zap delete: [
        "/Library/Logs/odrive-install.log",
        "/Library/Logs/odrive-preinstall.log",
      ],
      trash:  [
        "~/.odrive",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.oxygen.odriveapp.sfl*",
      ]
end
