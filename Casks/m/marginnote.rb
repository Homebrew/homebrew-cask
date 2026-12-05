cask "marginnote" do
  version "5.0.4"
  sha256 "582ce0ca83d46e9ba814cd0548052ccc0e75110b45fea4a64f196cc425c35222"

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
