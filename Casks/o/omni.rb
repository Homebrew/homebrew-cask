cask "omni" do
  version "0.25.0"
  sha256 "b446255c431847c87a02149a00afc64cd95b1bfe09a4595c39f8810df4dd3fab"

  url "https://github.com/hanxiao/omni-macos/releases/download/v#{version}/Omni-#{version}.dmg"
  name "Omni"
  desc "Semantic file search"
  homepage "https://hanxiao.io/omni/"

  livecheck do
    url "https://hanxiao.io/omni/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Omni.app"
  binary "#{appdir}/Omni.app/Contents/Helpers/omni"

  uninstall quit: "io.hanxiao.omni"

  zap trash: [
    "~/Library/Application Support/Omni",
    "~/Library/Caches/io.hanxiao.omni",
    "~/Library/HTTPStorages/io.hanxiao.omni",
    "~/Library/Logs/Omni",
    "~/Library/Preferences/io.hanxiao.omni.plist",
  ]
end
