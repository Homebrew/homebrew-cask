cask "netbird-app" do
  version "0.86.0"
  sha256 "a9efc6b62776f1586945c2f69d2b6731da9db70b675c251c1bc2a3628cd6bab0"

  url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_darwin.pkg"
  name "NetBird"
  desc "Client for WireGuard-based overlay networks"
  homepage "https://netbird.io/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :monterey

  pkg "netbird_#{version}_darwin.pkg"

  uninstall launchctl:  "netbird",
            quit:       "io.netbird.client",
            login_item: "NetBird",
            pkgutil:    "io.netbird.client",
            delete:     "/usr/local/bin/netbird"

  zap delete: [
        "/var/lib/netbird",
        "/var/log/netbird",
        "/var/log/netbird.err.log",
        "/var/log/netbird.out.log",
      ],
      trash:  [
        "~/Library/Application Support/netbird",
        "~/Library/Caches/io.netbird.client",
        "~/Library/WebKit/io.netbird.client",
      ]
end
