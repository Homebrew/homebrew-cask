cask "omni" do
  version "0.25.3"
  sha256 "cef183cdb3880b641db9cecb2ee61c629d2559c56cf658c590396bedbcf34005"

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
