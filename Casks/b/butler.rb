cask "butler" do
  version "4.4.10"
  sha256 "baeaca4722975395082c81676e7fb8c44bc47e7ca8c4c666a325a390573dd6b5"

  url "https://manytricks.com/download/_do_not_hotlink_/butler#{version.no_dots}.dmg"
  name "Butler"
  desc "Arrange your tasks in a customisable configuration"
  homepage "https://manytricks.com/butler/"

  livecheck do
    url "https://manytricks.com/butler/appcast/"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "Butler.app"

  uninstall quit:   "com.manytricks.Butler",
            signal: ["TERM", "com.manytricks.Butler"]

  zap trash: [
    "~/Library/Application Support/Butler",
    "~/Library/HTTPStorages/com.manytricks.Butler",
    "~/Library/Preferences/com.manytricks.Butler.plist",
  ]
end
