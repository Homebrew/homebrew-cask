cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.107.0,01MA5HZPTFDZ9T29C0XPG5PCZT"
    sha256 "fd9db9da6cf45eca3a4bf17d4e2ebd99a326025e59b7193dfd97ae6749b2cca0"
  end
  on_intel do
    version "0.107.0,01MA5J09WA3EWBMSEDRTJCCMZB"
    sha256 "4eda7cdcc23276f7c103ca141d394a09c4f66a457465325d145d158076152251"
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
