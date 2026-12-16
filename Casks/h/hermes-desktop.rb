cask "hermes-desktop" do
  version "1.0.5,rc.1"
  sha256 "5279b38bcd40848d9d08cbd0c61ec80b6561d9017b72c6c1eaf560d664f84e53"

  url "https://hermes-assets.nousresearch.com/releases/tag/#{version.csv.second}-v#{version.csv.first}/HermesBundled-#{version.csv.first}-mac-arm64.dmg"
  name "Hermes Agent Desktop"
  desc "Open-source desktop AI agent"
  homepage "https://hermesagent.com/desktop"

  livecheck do
    url "https://hermes-assets.nousresearch.com/releases/darwin/stable/stable-mac.yml"
    regex(%r{/([^/]+?)[._-]v?(\d+(?:\.\d+)+)/HermesBundled[._-]v?\d+(?:\.\d+)+[._-]mac[._-]arm64\.dmg}i)
    strategy :electron_builder do |yaml, regex|
      yaml["files"]&.map do |item|
        match = item["url"]&.match(regex)
        next if match.blank?

        "#{match[2]},#{match[1]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hermes Agent.app"

  uninstall launchctl: "ai.hermes.gateway",
            quit:      "com.nousresearch.hermes-bundled"

  zap trash: [
        "~/.cache/hermes-pycache",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.nousresearch.hermes-bundled.sfl*",
        "~/Library/Application Support/Hermes",
        "~/Library/Caches/com.nousresearch.hermes-bundled.ShipIt",
        "~/Library/Caches/com.nousresearch.hermes.setup",
        "~/Library/Caches/hermes-setup",
        "~/Library/Caches/hermesbundled-updater",
        "~/Library/Preferences/com.nousresearch.hermes-bundled.plist",
        "~/Library/Preferences/com.nousresearch.hermes.plist",
        "~/Library/WebKit/com.nousresearch.hermes.setup",
        "~/Library/WebKit/hermes-setup",
      ],
      rmdir: "~/.hermes"
end
