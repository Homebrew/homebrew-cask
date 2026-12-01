cask "smartsynchronize" do
  arch arm: "arm64", intel: "x86_64"

  version "4.7.0"
  sha256 arm:   "f4cd6204f72c81ca1803392a98e9adbb75d9fcf0bb3b2dba582ffd62371446f5",
         intel: "906006633cf951ffdb1a9dfe52ba8169a9a6a6383f88ea76c369b0a0d087865f"

  url "https://download.syntevo.com/smartsynchronize/smartsynchronize-#{version.dots_to_underscores}-macos-#{arch}.dmg"
  name "SmartSynchronize"
  desc "File and directory compare tool"
  homepage "https://www.syntevo.com/smartsynchronize/"

  livecheck do
    url "https://www.syntevo.com/smartsynchronize/download/"
    regex(%r{href=.*?/smartsynchronize[._-]v?(\d+(?:[._]\d+)+)[._-]macos[._-]#{arch}\.dmg}i)
    strategy :page_match do |page, regex|
      match = page.match(regex)
      next if match.blank?

      match[1].tr("_", ".")
    end
  end

  depends_on :macos

  app "SmartSynchronize.app"
  binary "#{appdir}/SmartSynchronize.app/Contents/MacOS/SmartSynchronize"

  zap trash: [
    "~/Library/Preferences/com.syntevo.smartsynchronize.plist",
    "~/Library/Preferences/SmartSynchronize",
    "~/Library/Saved Application State/com.syntevo.smartsynchronize.savedState",
  ]
end
