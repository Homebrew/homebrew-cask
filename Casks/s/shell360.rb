cask "shell360" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "53cfa534b3d25683e0afd5453f46c37affd68671b409d639143dce3ec99be8c5",
         intel: "c5cf087d7ae57252d1b6f32fc0652dc1778ff94d07f9ad6d6cea1b66628033f7"

  url "https://github.com/nashaofu/shell360/releases/download/v#{version}/Shell360_#{version}_#{arch}.dmg"
  name "Shell360"
  desc "Cross-platform SSH & SFTP client"
  homepage "https://github.com/nashaofu/shell360"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Shell360.app"

  zap trash: [
    "~/Library/Application Support/com.nashaofu.shell360",
    "~/Library/Caches/com.nashaofu.shell360",
    "~/Library/Logs/com.nashaofu.shell360",
    "~/Library/Webkit/com.nashaofu.shell360",
  ]
end
