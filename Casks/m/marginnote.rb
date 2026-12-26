cask "marginnote" do
  version "5.0.5"
  sha256 "d78a8dce788dbb3421cebd43e26e9b280b14aafe20779cdf054667b3de99f5e5"

  url "https://dist.marginnote.cn/MarginNote#{version}.dmg"
  name "MarginNote"
  desc "E-reader"
  homepage "https://www.marginnote.com/"

  livecheck do
    url "https://dist.marginnote.cn/marginnote4.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MarginNote #{version.major}.app"

  zap trash: [
    "~/Library/Application Scripts/QReader.MarginStudy.easy",
    "~/Library/Application Support/QReader.MarginStudyMac",
    "~/Library/Containers/QReader.MarginStudy.easy",
    "~/Library/Containers/QReader.MarginStudyMac",
  ]
end
