cask "wechat" do
  arch arm: "arm64", intel: "x86_64"

  version on_system_conditional(macos: "4.2.1.98,270690", linux: "4.1.13.29")
  sha256 arm:          "fff298c92a460bb3cdc2a2695f04b1aeab7228167f51f47a3333c226252de92a",
         intel:        "fff298c92a460bb3cdc2a2695f04b1aeab7228167f51f47a3333c226252de92a",
         arm64_linux:  "16606db401cdcd82a1e8d49db45b57f1bc135b80100b8043e5498b9f55070bbd",
         x86_64_linux: "65b152baeb60bad8d4f1b8e5abf800b1efd61e4294521d69405810168b3fc2c3"

  url_linux = "https://dldir1.qq.com/weixin/Universal/Linux/WeChatLinux_#{arch}.AppImage"
  url_macos = "https://dldir1.qq.com/weixin/Universal/Mac/xWeChatMac_universal_#{version.csv.first}_#{version.csv.second}.dmg"

  on_macos do
    depends_on macos: :monterey

    app "WeChat.app"

    uninstall quit: "com.tencent.xinWeChat"

    zap trash: [
      "~/Library/Application Scripts/$(TeamIdentifierPrefix)com.tencent.xinWeChat",
      "~/Library/Application Scripts/$(TeamIdentifierPrefix)com.tencent.xinWeChat.IPCHelper",
      "~/Library/Application Scripts/5A4RE8SF68.com.tencent.xinWeChat",
      "~/Library/Application Scripts/com.tencent.xinWeChat",
      "~/Library/Application Scripts/com.tencent.xinWeChat.MiniProgram",
      "~/Library/Application Scripts/com.tencent.xinWeChat.WeChatMacShare",
      "~/Library/Caches/com.tencent.xinWeChat",
      "~/Library/Containers/$(TeamIdentifierPrefix)com.tencent.xinWeChat.IPCHelper",
      "~/Library/Containers/com.tencent.xinWeChat",
      "~/Library/Containers/com.tencent.xinWeChat.MiniProgram",
      "~/Library/Containers/com.tencent.xinWeChat.WeChatMacShare",
      "~/Library/Cookies/com.tencent.xinWeChat.binarycookies",
      "~/Library/Group Containers/$(TeamIdentifierPrefix)com.tencent.xinWeChat",
      "~/Library/Group Containers/5A4RE8SF68.com.tencent.xinWeChat",
      "~/Library/Preferences/com.tencent.xinWeChat.plist",
      "~/Library/Saved Application State/com.tencent.xinWeChat.savedState",
    ]
  end
  on_linux do
    app_image "WeChatLinux_#{arch}.AppImage", target: "WeChat.AppImage"

    zap trash: [
      "~/.xwechat",
      "~/Documents/xweChat_files",
    ]
  end

  url on_system_conditional(macos: url_macos, linux: url_linux)
  name "WeChat"
  name "微信"
  desc "Free messaging and calling application"
  homepage "https://weixin.qq.com/"

  # Some items in the Sparkle feed may not have a url, so it's necessary to
  # work with all of the items in the feed (not just the newest one).
  livecheck do
    url "https://dldir1.qq.com/weixin/mac/mac-release.xml"
    regex(/xWeChatMac[._-]universal[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg/i)
    strategy :sparkle do |items, regex|
      items.map do |item|
        match = item.url.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end

    # The Linux build has an unversioned download URL and isn't covered by the macOS feed.
    skip "Linux build is not covered by the macOS appcast" if OS.linux?
  end

  auto_updates true
end
