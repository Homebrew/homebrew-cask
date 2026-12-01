cask "smartsvn" do
  arch arm: "arm64", intel: "x86_64"

  version "14.6.0"
  sha256 arm:   "66d9cc4f62d4eebf00d1c1162d5e982fe5046f15f6c63f7ee7e3a7ff34a853c8",
         intel: "1acdba42ed4283a6c079d5bd9d6d47d71edae2319a7bc43fef990d1a54fb867d"

  url "https://download.syntevo.com/smartsvn/smartsvn-#{version.dots_to_underscores}-macos-#{arch}.dmg",
      verified: "download.syntevo.com/smartsvn/"
  name "SmartSVN"
  desc "Subversion client"
  homepage "https://www.smartsvn.com/"

  livecheck do
    url "https://www.smartsvn.com/download/"
    regex(/smartsvn[._-]v?(\d+(?:[._]\d+)+)[._-]macos[._-]#{arch}\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match[0].tr("_", ".") }
    end
  end

  depends_on :macos

  app "SmartSVN.app"

  zap trash: [
    "~/Library/Preferences/com.syntevo.smartsvn.plist",
    "~/Library/Preferences/SmartSVN",
    "~/Library/Saved Application State/com.syntevo.smartsvn.savedState",
  ]
end
