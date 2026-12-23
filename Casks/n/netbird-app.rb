cask "netbird-app" do
  version "0.85.2"
  sha256 "d01b4e592e030262b1be15d032fe460f5168eee9a16df8a1fdb8c30cfc1ae655"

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
