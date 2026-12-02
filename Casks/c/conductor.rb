cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.102.2,01M8T41N91GYGF94MT8WFHTYCE"
    sha256 "ca02f292026c0dd910f4c5982fcebba5ab544ea69127f2436e3b75251e89f1cd"
  end
  on_intel do
    version "0.102.2,01M8T41WPPKSPZ8K8J0N5G36KT"
    sha256 "8ce3f30f7cd8394932c91d67326071f8fd716db6ab90e246b35b40d6b702776f"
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
