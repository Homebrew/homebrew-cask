cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.104.1,01M91W1P11C3BZT7GD156JSWHG"
    sha256 "9e90cb217136bfec07c92ab60218be98e1bee055956b605d00ca79c348195c94"
  end
  on_intel do
    version "0.104.1,01M91W25WKNSTXSFG0HCY65Q4E"
    sha256 "4090a6e04a0e319bb3f0a3e45cb5fd48c957237ac9258d42fa05dc01c7bd6eb9"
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
