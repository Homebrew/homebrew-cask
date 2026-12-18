cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.106.0,01MA3566WVYZRV6KV9PDB3B9C0"
    sha256 "7b8a4c90689cef9baf1c93e67859ad24c10ab9dd076fdc5ae1a12f8fe8a511a3"
  end
  on_intel do
    version "0.106.0,01MA35608CM5WJ4ZJ6GNWFE1J7"
    sha256 "5fac9873469d68ea58cf31a59ab78413d8063114e648e74fc4fd4fee135d6f11"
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
