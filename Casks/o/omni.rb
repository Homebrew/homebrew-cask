cask "omni" do
  version "0.25.4"
  sha256 "2a961ce3094ad9fbfaef8f36ee01f9ceb537b6e85b6288e38b4fdcbd4a417099"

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
