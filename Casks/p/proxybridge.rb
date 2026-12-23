cask "proxybridge" do
  version "4.3.0,4.3.0_Macos"
  sha256 "acc5c06c8a06ebe8d7ef99d3472bc0dbc2e15e7651c7a1191de81af668e457d2"

  release_version = version.csv.second || version.csv.first
  url "https://github.com/InterceptSuite/ProxyBridge/releases/download/v#{release_version}/ProxyBridge-v#{version.csv.first}-Universal-Installer.pkg"
  name "ProxyBridge"
  desc "Proxy client with per-application traffic routing rules"
  homepage "https://proxybridge.interceptsuite.com/"

  # Upstream may not provide all OS-specific assets for each release. There can
  # be multiple OS-specific releases for a given version, with a notable amount
  # of time in between. We check the JSON data that the first-party download
  # page uses to render download links client-side, so we don't have to check
  # multiple GitHub releases to identify the latest version for macOS.
  livecheck do
    url "https://download.interceptsuite.com/proxybridge.json"
    regex(%r{/download/v?([^/]+)/}i)
    strategy :json do |json|
      ver = json.dig("macos", "version")
      next unless ver

      tag = json.dig("macos", "download")&.[](regex, 1)
      next unless tag

      [ver, tag].uniq.join(",")
    end
  end

  depends_on macos: :ventura

  pkg "ProxyBridge-v#{version.csv.first}-Universal-Installer.pkg"

  uninstall quit:    "com.interceptsuite.ProxyBridge",
            pkgutil: "com.interceptsuite.ProxyBridge"

  zap trash: [
    "~/Library/Caches/com.interceptsuite.ProxyBridge",
    "~/Library/Containers/com.interceptsuite.ProxyBridge",
    "~/Library/Containers/com.interceptsuite.ProxyBridge.extension",
    "~/Library/Group Containers/group.com.interceptsuite.ProxyBridge",
    "~/Library/Preferences/com.interceptsuite.ProxyBridge.plist",
  ]
end
