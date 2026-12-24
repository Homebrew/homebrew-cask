cask "omni" do
  version "0.24.0"
  sha256 "9b27e3e06571418be9c7e4136f4c1a2e0225e6fe00665fb3e1fff9d0b0e5c207"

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
