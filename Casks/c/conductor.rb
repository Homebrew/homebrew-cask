cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.103.0,01M8YYESCTWWKS59C9W324GGH7"
    sha256 "289cfd9e1c06890ff8db5ccc74557ecd0c561e18b11a40a2a6d273aa810afaea"
  end
  on_intel do
    version "0.103.0,01M8YYF9HKW3K6GVEBAA0ZDPRH"
    sha256 "9833852236075133ecc5ec0faecc2dd70311bce353f63bde98f621faa1189844"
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
