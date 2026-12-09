cask "texshop" do
  version "6.00"
  sha256 "896a5b80b7a409151d498bd343266992e5fc31f3f2f8e97707d6bbbd8a9162e5"

  url "https://github.com/TeXShopProject/TeXShop/releases/download/v.#{version}/TeXShop-#{version}.zip",
      verified: "github.com/TeXShopProject/TeXShop/"
  name "TeXShop"
  desc "LaTeX and TeX editor and previewer"
  homepage "https://texshop.app/"

  livecheck do
    url "https://texshop.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "TeXShop.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/texshop.sfl*",
    "~/Library/Application Support/TeXShop",
    "~/Library/Caches/com.apple.helpd/Generated/TeXShop Help*",
    "~/Library/Caches/com.apple.helpd/SDMHelpData/Other/English/HelpSDMIndexFile/TeXShop Help*",
    "~/Library/Caches/TeXShop",
    "~/Library/HTTPStorages/TeXShop",
    "~/Library/Preferences/TeXShop.plist",
    "~/Library/TeXShop",
    "~/Library/WebKit/TeXShop",
  ]
end
