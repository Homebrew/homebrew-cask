cask "shadowsocksx-ng" do
  version "2.0.0-rc.1,4"
  sha256 "af44a1e51c47974bc93171385e64bb73d607f7bf3e4925fa36d60a584d1134d5"

  url "https://github.com/shadowsocks/ShadowsocksX-NG/releases/download/v#{version.csv.first}/ShadowsocksX-NG#{version.major}-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "ShadowsocksX-NG#{version.major}"
  desc "Tunneling proxy"
  homepage "https://github.com/shadowsocks/ShadowsocksX-NG/"

  livecheck do
    url :url
    regex(/^ShadowsocksX-NG\d+[._-]v?(\d+(?:\.\d+)+(?:[._-](?:alpha|beta|rc)[._-]?\d+)?)[._-](\d+)[._-]arm64\.dmg$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.filter_map do |asset|
        match = asset["name"]&.match(regex)
        match&.captures&.join(",")
      end
    end
  end

  conflicts_with cask: "shadowsocksx"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ShadowsocksX-NG#{version.major}.app"

  uninstall launchctl: [
              "com.qiuyuzhou.ShadowsocksX-NG#{version.major}.agent",
              "com.qiuyuzhou.ShadowsocksX-NG#{version.major}.systemproxy",
            ],
            quit:      "com.qiuyuzhou.ShadowsocksX-NG#{version.major}"

  zap trash: [
    "~/Library/Application Support/ShadowsocksX-NG*",
    "~/Library/Preferences/com.qiuyuzhou.ShadowsocksX-NG*.plist",
  ]
end
