cask "omni" do
  version "0.24.1"
  sha256 "fda6af43b283ec3d9a50bfeab382bbc4877539ed322363e7e72f62f323c3669f"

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
