cask "conductor" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "0.105.0,01M9KKZX1QRNYXVWGDVBNA42EK"
    sha256 "84d33fa05c12a8cc12863eab7df6361b8b8b5ee1be89ccad53dfc77fdc2b9cca"
  end
  on_intel do
    version "0.105.0,01M9KKZP5QG9221FP1SQ8X3RT1"
    sha256 "78aa22109bfda61620af8168044dac1c1b9ef36f8becdc5a5af560c599c67804"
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
