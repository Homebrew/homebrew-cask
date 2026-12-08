cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.104.3,01M9BF4E7RKSMZEXBDWRKEX3Q0"
    sha256 "ed85a60b038cebb7da40e3318b023935fa2a86eba1e4e21c49ef4f4aeda5de8e"
  end
  on_intel do
    version "0.104.3,01M9BF3QR3BVJC6N7GWPFHCZSY"
    sha256 "e8c7d8c48039a1291da68dfcc9a9a3f5d7dce70f798f54c789a653100edb61fa"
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
