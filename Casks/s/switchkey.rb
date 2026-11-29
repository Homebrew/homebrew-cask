cask "switchkey" do
  version "1.1.3"
  sha256 "a8a62231adddffc954a894b7fd00051d903de31a0e37d68787425bdc287399c8"

  url "https://github.com/itsuhane/SwitchKey/releases/download/v#{version}/SwitchKey.zip"
  name "SwitchKey"
  desc "Utility that automatically selects the keyboard input source for each app"
  homepage "https://github.com/itsuhane/SwitchKey"

  disable! date: "2026-09-01", because: :fails_gatekeeper_check

  depends_on :macos

  app "SwitchKey.app"

  zap trash: "~/Library/Preferences/itsuhane.tools.SwitchKey.plist"
end
