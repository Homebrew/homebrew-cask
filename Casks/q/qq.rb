cask "qq" do
  # `version` is `QQ_<version>.dmg`, the CDN channel and the release build from
  # `macOS.downloadUrl` in
  # https://im.qq.com/proxy/domain/cdn-go.cn/qq-web/im.qq.com_new/latest/rainbow/pcConfig.json,
  # which `livecheck` below reads as well.
  version "7.0.5_261202_01,9.9.38,618e80d9"
  sha256 "d2ed08f2488d3f0c8841b71a0fb07a8e9e2de5d5644e94c9b880916c18e36b65"

  # The download page (`assets/index.js` on `qq-web.cdn-go.cn/im.qq.com`) POSTs
  # `{"url": "<this url>"}` to the tRPC signing endpoint with an `x-oidb` header
  # naming command `0x9b8e`, and gets back
  # `{"retcode":0,"data":{"url":"<signed url>"}}`. `sign` is computed server-side
  # and `t` expires ten minutes later, so the `url` stays unsigned and the
  # strategy asks for a signature right before downloading. Verified with
  # `brew fetch --cask qq` (sha256 matches) and `brew livecheck --cask qq`.
  url "https://qqdl.gtimg.cn/qqfile/QQNTV2/#{version.csv.second}/release/#{version.csv.third}/QQ_#{version.csv.first}.dmg",
      using:     :url_sign,
      sign_url:  "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign",
      json:      { url: "{{url}}" },
      header:    'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}',
      sign_path: "data.url"
  name "QQ"
  desc "Instant messaging tool"
  homepage "https://im.qq.com/index/#/macos"

  livecheck do
    url "https://im.qq.com/proxy/domain/cdn-go.cn/qq-web/im.qq.com_new/latest/rainbow/pcConfig.json"
    regex(%r{QQNTV2/(\d+(?:\.\d+)+)/release/(\h+)/QQ[._-]v?(\d+(?:[._]\d+)+)\.dmg}i)
    strategy :json do |json, regex|
      match = json.dig("macOS", "downloadUrl")&.match(regex)
      next if match.blank?

      "#{match[3]},#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on :macos

  app "QQ.app"

  uninstall quit: "com.tencent.qq"

  zap trash: [
    "~/Library/Application Scripts/com.tencent.qq",
    "~/Library/Application Scripts/FN2V63AD2J.com.tencent.localserver2",
    "~/Library/Application Scripts/FN2V63AD2J.com.tencent.ScreenCapture2",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.tencent.qq.sfl*",
    "~/Library/Caches/com.tencent.qq",
    "~/Library/Containers/com.tencent.qq",
    "~/Library/Containers/com.tencent.qq.share",
    "~/Library/Containers/FN2V63AD2J.com.tencent.localserver2",
    "~/Library/Containers/FN2V63AD2J.com.tencent.ScreenCapture2",
    "~/Library/Group Containers/FN2V63AD2J.com.tencent",
    "~/Library/Preferences/com.tencent.qq.plist",
    "~/Library/Saved Application State/com.tencent.qq.savedState",
    "~/Library/WebKit/com.tencent.qq",
  ]
end
