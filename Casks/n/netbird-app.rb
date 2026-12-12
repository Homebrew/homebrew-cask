cask "netbird-app" do
  version "0.85.1"
  sha256 "b592c907eb0407afeba9378c84304d1b3e23668819a820af56d12142e3f9e7b2"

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
