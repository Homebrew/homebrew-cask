cask "proton-drive" do
  version "3.2.0"
  sha256 "aa8b13c9b4085e90106017b55dd0195073961fc01b2ffe58b308820327a9818c"

  url "https://proton.me/download/drive/macos/#{version}/ProtonDrive-#{version}.dmg"
  name "Proton Drive"
  desc "Client for Proton Drive"
  homepage "https://proton.me/drive"

  # The appcast publishes versions in `gradual-rollout` and `stable` channals.
  # The upstream download page serves the `stable` version, so we track the
  # `stable` channel.
  livecheck do
    url "https://proton.me/download/drive/macos/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel == "stable" }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Proton Drive.app"

  uninstall launchctl: "ch.protonmail.drive.agent"

  zap trash: [
    "~/Library/Application Scripts/ch.protonmail.drive*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ch.protonmail.drive.sfl*",
    "~/Library/Application Support/FileProvider/ch.protonmail.drive.fileprovider",
    "~/Library/Containers/ch.protonmail.drive*",
    "~/Library/Group Containers/*ch.protonmail.protondrive",
    "~/Library/Preferences/ch.protonmail.drive*",
  ]
end
