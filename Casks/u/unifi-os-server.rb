cask "unifi-os-server" do
  arch arm: "arm64", intel: "amd64"

  on_arm do
    version "6.0.27,c57bace5-ec27-58f0-8423-6483ccc0f8d7,81f2"
    sha256 "39035d34a3a352c5c5fec55ff856ab1a07190b0294aee78390e1901198de8770"
  end
  on_intel do
    version "6.0.27,bd366c24-b376-5b64-b16f-81117d77dc8d,55c1"
    sha256 "f9f921672be1fd8fde8a3999cb6ba3fadb02b634fa4f44f47fc5d95ce1433277"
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
            on_upgrade: :signal

  zap trash: [
    "~/Library/Application Support/UniFi OS Server",
    "~/Library/Logs/UniFi OS Server",
    "~/Library/Preferences/com.ui.unifi-os-server.plist",
  ]
end
