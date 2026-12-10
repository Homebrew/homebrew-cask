cask "witch" do
  version "4.7.1"
  sha256 "5ff911215aca16d1ec47316cd1c0a3ff1c5c66de9a9c5095ee8421bac9f6d3c5"

  url "https://manytricks.com/download/_do_not_hotlink_/witch#{version.no_dots}.dmg"
  name "Witch"
  desc "Switch apps, windows, or tabs"
  homepage "https://manytricks.com/witch/"

  # The dotless version in the file name uses major/minor/patch but the appcast
  # `shortVersionString` may omit patch for new major/minor versions (e.g.
  # 470 and 4.7 respectively). This adds `.0` to versions without a patch to
  # avoid this mismatch.
  livecheck do
    url "https://manytricks.com/witch/appcast/"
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

  prefpane "Witch.prefPane"

  uninstall quit:       "com.manytricks.witchdaemon",
            login_item: "witchdaemon"

  zap trash: [
    "~/Library/Application Support/Witch",
    "~/Library/Preferences/com.manytricks.Witch.plist",
  ]
end
