cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.107.1,01MAD69XV4ZGVFNRETD4JCBGN0"
    sha256 "a866f8bad739e5dea5ab301cc861ed4e34b2865d9c9ee15587b26823f6221997"
  end
  on_intel do
    version "0.107.1,01MAD69CZEE8VEDASMNEMZY5NQ"
    sha256 "5f677c328d9c6e84fd0ef5373fc504dab56a3d0422b4cd1bf3af2bc1ae9844d3"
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
