cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.104.2,01M99ZAMF0FXEGHD430V3N6054"
    sha256 "91907adaf62c96e640ec30d0e75a422dec52bad2350f38e53407797a0b81deb6"
  end
  on_intel do
    version "0.104.2,01M99ZACRP56NM2MAKKJHK348T"
    sha256 "466ecfbc7c2bd17280c93fcf6ebfbf6023ae2064104ff3e13cafff73192bb2ce"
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
