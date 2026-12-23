cask "icollections" do
  version "10.0.0"
  sha256 :no_check

  url "https://naarakstudio.com/download/iCollections.dmg"
  name "iCollections"
  desc "App to help keep the desktop organised"
  homepage "https://naarakstudio.com/icollections/"

  # The feed only provides the build number (e.g. `100016` for 10.0.0), so we
  # treat the first two digits as the major version.
  livecheck do
    url "https://naarakstudio.com/download/icollections/update.ver"
    regex(/^(\d{2})(\d)(\d)\d+:/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match.join(".") }
    end
  end

  depends_on :macos

  app "iCollections.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.naarak.collections.sfl*",
    "~/Library/Application Support/com.naarak.Collections",
    "~/Library/Preferences/com.naarak.Collections.plist",
  ]
end
