cask "cloud189" do
  version "1.1.0"
  sha256 :no_check

  url "https://download.cloud.189.cn/file/downloadFile.action?dlt=4&dt=1&expired=1924767326361&sk=297953828&ufi=61304212366059386&zyc=60&token=cloud4&sig=n05kxir%2FQ58S5zNOZ%2FFYJr4mtNY%3D"
  name "Cloud189"
  name "天翼云盘"
  desc "Public cloud storage service"
  homepage "https://cloud.189.cn/web/static/download-client/index.html"

  livecheck do
    url "https://cloud.189.cn/api/portal/listClients.action"
    strategy :json do |json|
      json["clientList"]&.map do |item|
        next if item["clientType"] != "TELEMAC"

        item["clientVersion"]
      end
    end
  end

  depends_on :macos

  app "天翼云盘.app"

  uninstall quit: "21cn.cloud.dist"

  zap trash: [
    "~/Library/Application Support/com.21cn.cloud-dist",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/21cn.cloud.dist.sfl*",
    "~/Library/Logs/天翼云盘",
    "~/Library/Preferences/21cn.cloud.dist.plist",
  ]

  caveats do
    requires_rosetta
  end
end
