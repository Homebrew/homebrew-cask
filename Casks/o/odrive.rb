cask "odrive" do
  version "8042.1"
  sha256 "b30d849841e1d7f90ec8f2fff51d7153479293945b43b58a2cd94d0d333f5eb2"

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
