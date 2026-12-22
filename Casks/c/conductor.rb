cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.107.2,01MAF3N7RJFHPJJR4CJBE5DDZA"
    sha256 "75d24f55689331e2e755eaa0cb8151424fbd9c810c53706fdf1907fcf763c2c4"
  end
  on_intel do
    version "0.107.2,01MAF3NNTVE6W0CMWRZRDB7X7Q"
    sha256 "47d2f0b7c580011844b7f0660467e9b89bf0d28690eca2af92ce1b0b377d4d4e"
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
        "~/Library/Application Support/com.conductor.app*",
        "~/Library/Caches/com.conductor.app",
        "~/Library/Logs/com.conductor.app",
        "~/Library/Preferences/com.conductor.app.plist",
        "~/Library/WebKit/com.conductor.app",
      ],
      rmdir: "~/.conductor"
end
