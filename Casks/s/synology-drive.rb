cask "synology-drive" do
  version "4.0.4,17894"
  sha256 "f8e960f7ba3d5922e0807fe3696ef2dbcc38bb7f47bb99df98738a3270d48040"

  url "https://global.download.synology.com/download/Utility/SynologyDriveClient/#{version.tr(",", "-")}/Mac/Installer/synology-drive-client-#{version.csv.second}.dmg"
  name "Synology Drive"
  desc "Sync and backup service to Synology NAS drives"
  homepage "https://www.synology.com/"

  # The release notes also list builds for DSM Enterprise, which are not
  # compatible with regular DSM, so check the downloads for a regular DSM model
  # and only match clients that are compatible with its Synology Drive Server
  livecheck do
    url "https://www.synology.com/api/support/findDownloadInfo?lang=en-us&product=DS923%2B"
    strategy :json do |json|
      server = json.dig("info", "packages", "detail")
                   &.flat_map { |group| group["items"].to_a }
                   &.find { |item| item["package"] == "SynologyDrive" }
      next if server.blank?

      server_version = Version.new(server["version"]).major_minor

      json.dig("info", "utilities", "detail")&.map do |group|
        group["items"]&.map do |item|
          next if item["identify"] != "SynologyDriveClient"
          next if item.dig("files", "Mac").blank?
          next if Version.new(item["version"]).major_minor != server_version

          item["version"]&.tr("-", ",")
        end
      end&.flatten
    end
  end

  auto_updates true
  depends_on :macos

  pkg "Install Synology Drive Client.pkg"

  uninstall launchctl: [
              "application.com.synology.CloudStationUI*",
              "com.synology.Synology Cloud Station",
            ],
            quit:      [
              "com.synology.CloudStation",
              "com.synology.SynologyDrive.FinderHelper",
              "io.com.synology.CloudStationUI",
            ],
            signal:    [
              ["TERM", "com.synology.SynologyDrive.CloudStationUI"],
              ["TERM", "com.synology.SynologyDrive.FinderHelper.FinderSync"],
            ],
            pkgutil:   "com.synology.CloudStation",
            delete:    "/Applications/Synology Drive Client.app"

  zap trash: [
    "~/Library/Application Scripts/com.synology.CloudStationUI.FileProvider",
    "~/Library/Application Scripts/com.synology.SynologyDrive.FinderHelper*",
    "~/Library/Application Scripts/group.com.synology.CloudStationUI",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.synology.synologydrive.finderhelper.sfl*",
    "~/Library/Application Support/FileProvider/com.synology.CloudStationUI.FileProvider",
    "~/Library/Application Support/SynologyDrive",
    "~/Library/Containers/com.synology.CloudStationUI.FileProvider",
    "~/Library/Containers/com.synology.SynologyDrive*",
    "~/Library/Group Containers/group.com.synology.CloudStationUI",
    "~/Library/Preferences/com.synology.CloudStationUI.plist",
  ]
end
