cask "menuwhere" do
  version "2.3.1"
  sha256 "12614dbd46dd2f085b60550a338a9039eb5f12f7a7804adb72de770d8fde5dcb"

  url "https://manytricks.com/download/_do_not_hotlink_/menuwhere#{version.no_dots}.dmg"
  name "Menuwhere"
  desc "Access the menu from anywhere"
  homepage "https://manytricks.com/menuwhere/"

  # The dotless version in the file name uses major/minor/patch but the appcast
  # `shortVersionString` may omit patch for new major/minor versions (e.g.
  # 230 and 2.3 respectively). This adds `.0` to versions without a patch to
  # avoid this mismatch.
  livecheck do
    url "https://manytricks.com/menuwhere/appcast/"
    regex(/^v?(\d+\.\d+)(\.\d+)*$/i)
    strategy :sparkle do |item, regex|
      match = item.short_version&.match(regex)
      next unless match

      version_suffix = match[2].presence || ".0"
      "#{match[1]}#{version_suffix}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Menuwhere.app"

  uninstall quit: "com.manytricks.Menuwhere"

  zap trash: [
    "~/Library/Caches/com.manytricks.Menuwhere",
    "~/Library/HTTPStorages/com.manytricks.Menuwhere",
    "~/Library/Preferences/com.manytricks.Menuwhere.plist",
  ]
end
