cask "hermes-desktop" do
  version "1.0.7,rc.1"
  sha256 "067cdc3ddafc3f2b7017fa9808f4c8317b999e0a0f1319fe9527920c1ad420aa"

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
