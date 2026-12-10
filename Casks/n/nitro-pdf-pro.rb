cask "nitro-pdf-pro" do
  version "26.5"
  sha256 "30163c747a5ae1305f3df2bb8ade1750bc19ff5ef6d67d4115ef9b84a059d2fb"

  url "https://downloads.gonitro.com/macos/Nitro%20PDF%20Pro_#{version}.dmg"
  name "Nitro PDF Pro"
  desc "PDF editing software"
  homepage "https://www.gonitro.com/pdf"

  livecheck do
    url "https://downloads.gonitro.com/macos/pro.rss"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :tahoe

  app "Nitro PDF Pro.app"

  uninstall quit: "com.gonitro.NitroPDFPro"

  zap trash: [
    "~/Library/Application Scripts/com.gonitro.NitroPDFPro",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.gonitro.nitropdfpro.sfl*",
    "~/Library/Containers/com.gonitro.NitroPDFPro",
  ]
end
