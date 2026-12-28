cask "tally-arbiter" do
  arch arm: "arm64", intel: "x64"

  version "3.6.0"
  sha256 arm:   "bc4f001c98a7bff0543cea4338a9d488a1360af1210a187642f6bb6d728a14de",
         intel: "f94432a58c79bd9205d782c465ca922233ba9e17437d0adc0eb272033fdfa3be"

  url "https://github.com/josephdadams/TallyArbiter/releases/download/v#{version}/tallyarbiter-v#{version}-mac-#{arch}.dmg"
  name "TallyArbiter"
  desc "Camera tally light system"
  homepage "https://www.tallyarbiter.com/"

  depends_on macos: :monterey

  app "Tally Arbiter.app"

  # The app cancels any quit request that doesn't come from its tray menu
  uninstall signal: [
    ["TERM", "dev.josephadams.tallyarbiter"],
    ["KILL", "dev.josephadams.tallyarbiter"],
  ]

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.josephadams.tallyarbiter.sfl*",
    "~/Library/Application Support/tallyarbiter",
    "~/Library/Preferences/com.electron.tallyarbiter.plist",
    "~/Library/Preferences/dev.josephadams.tallyarbiter.plist",
    "~/Library/Preferences/TallyArbiter",
  ]
end
