cask "trezor-suite" do
  arch arm: "arm64", intel: "x64"

  version "26.12.1"
  sha256 arm:   "0f357ea15c119f5ac2c92e3ad8e0dbfa1530dc93c5fd26406b8d2d3fde3f02c3",
         intel: "0d3aab99ea213367090316170ab27902093a359c6f53b213416902ee84f5415c"

  url "https://data.trezor.io/suite/releases/desktop/latest/Trezor-Suite-#{version}-mac-#{arch}.dmg"
  name "TREZOR Suite"
  desc "Companion app for the Trezor hardware wallet"
  homepage "https://suite.trezor.io/"

  livecheck do
    url "https://data.trezor.io/suite/releases/desktop/latest/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Trezor Suite.app"

  zap trash: [
    "~/Library/Application Support/@trezor/suite-desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.trezor.trezorsuite.sfl*",
    "~/Library/Preferences/io.trezor.TrezorSuite.plist",
  ]
end
