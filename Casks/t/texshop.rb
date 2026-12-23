cask "texshop" do
  version "6.01"
  sha256 "f5798c5b5e8ccf4eb84bb0f5988da58811e51c8faeaa1e06e8cf5226d23db2bd"

  url "https://github.com/TeXShopProject/TeXShop/releases/download/v.#{version}/TeXShop-#{version}.zip"
  name "TeXShop"
  desc "LaTeX and TeX editor and previewer"
  homepage "https://texshop.app/"

  livecheck do
    url "https://texshop.app/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "TeXShop.app"

  uninstall quit: "TeXShop"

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
