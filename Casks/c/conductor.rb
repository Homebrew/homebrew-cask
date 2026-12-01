cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.101.3,01M8QBMZ17GAZDDVDVQT14166E"
    sha256 "1835de877bb30850e50c5f931a41cc75f4341bddba132a4cd6e43dac84e620fc"
  end
  on_intel do
    version "0.101.3,01M8QBMRQ51EDZDF6Z2GTYMJMH"
    sha256 "84a28f5d590ebee71dd5c6adb8fe65cbcd3f01c10bbbfee7643db5fda48793c0"
  end

  url "https://cdn.crabnebula.app/asset/#{version.csv.second}"
  name "Conductor"
  desc "Claude code parallelisation"
  homepage "https://conductor.build/"

  livecheck do
    url "https://cdn.crabnebula.app/update/melty/conductor/darwin-#{arch}/latest"
    regex(%r{/asset/([^?/]+)}i)
    strategy :json do |json, regex|
      asset_id = json["url"]&.[](regex, 1)
      version = json["version"]
      next if asset_id.blank? || version.blank?

      "#{version},#{asset_id}"
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Conductor.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.conductor.app.sfl*",
        "~/Library/Application Support/com.conductor.app",
        "~/Library/Caches/com.conductor.app",
        "~/Library/Logs/com.conductor.app",
        "~/Library/Preferences/com.conductor.app.plist",
        "~/Library/WebKit/com.conductor.app",
      ],
      rmdir: "~/.conductor"
end
