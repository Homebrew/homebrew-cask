cask "lap" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.2"
  sha256 arm:   "3f79c25a6f3d747014af0ed18b38235eec7408ad9fe6900d87bfdeeecbabeeaf",
         intel: "27818ced1488c44a570567d99282a9721c6a0494d9d65785a7d94575084218d5"

  url "https://github.com/julyx10/lap/releases/download/v#{version}/Lap_#{version}_#{arch}.dmg"
  name "Lap"
  desc "Local-first photo manager"
  homepage "https://julyx10.github.io/lap/"

  auto_updates true
  depends_on macos: :ventura

  app "Lap.app"

  zap trash: [
    "~/Library/Application Support/com.julyx10.lap",
    "~/Library/Caches/com.julyx10.lap",
    "~/Library/Preferences/com.julyx10.lap.plist",
    "~/Library/WebKit/com.julyx10.lap",
  ]
end
