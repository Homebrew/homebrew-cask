cask "netbird-app" do
  version "0.86.1"
  sha256 "bb92a88f914b82056d786146c0058d1193014bf7445a6ce3597b7eb71e39eb36"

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
