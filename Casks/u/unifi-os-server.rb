cask "unifi-os-server" do
  arch arm: "arm64", intel: "amd64"

  on_arm do
    version "6.0.24,594c9a80-7822-5d06-b9cb-d1daf3b97721,fdbe"
    sha256 "3b8a5b481acba24be0777dc14a695cbb629c13a5221a9accbde3c67285b33800"
  end
  on_intel do
    version "6.0.24,2d03150a-8079-5745-82b6-379d78c4c677,72d9"
    sha256 "1019a3043a8520362bd0502ceb21f5f6b1949f3baedd45e9b4aeefd971dff3e6"
  end

  url "https://fw-download.ubnt.com/data/unifi-os-server/#{version.csv.third}-macOS-dmg-#{arch}-#{version.csv.first}-#{version.csv.second}.dmg"
  name "UniFi OS Server"
  desc "Self-hosted server for managing UniFi networks and devices"
  homepage "https://ui.com/download/software/unifi-os-server"

  livecheck do
    url "https://fw-update.ubnt.com/api/firmware-latest?filter=eq~~product~~unifi-os-server&filter=eq~~channel~~release&filter=eq~~platform~~macOS-dmg-#{arch}"
    regex(%r{/(\h+)[._-]macOS[._-]dmg[._-]#{arch}[._-](\d+(?:\.\d+)+)[._-](\h{8}(?:-\h{4}){3}-\h{12})\.dmg}i)
    strategy :json do |json, regex|
      json.dig("_embedded", "firmware")&.filter_map do |item|
        match = item.dig("_links", "data", "href")&.match(regex)
        next if match.blank?

        "#{match[2]},#{match[3]},#{match[1]}"
      end
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "UniFi OS Server.app"

  uninstall signal:     ["TERM", "com.ui.unifi-os-server"],
            on_upgrade: :signal,
            script:     {
              executable: "/bin/sh",
              args:       [
                "-c",
                "for _ in $(seq 150); do pgrep -xqU $(id -u) 'UniFi OS Server' || exit 0; sleep 1; done; exit 1",
              ],
            }

  zap trash: [
    "~/Library/Application Support/UniFi OS Server",
    "~/Library/Logs/UniFi OS Server",
    "~/Library/Preferences/com.ui.unifi-os-server.plist",
  ]
end
