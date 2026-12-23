cask "shell360" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.10"
  sha256 arm:   "48ad5318d39de523c8b6f7478031572e996a5bd6472d665e971376aeda3318aa",
         intel: "1aeba0be33fea8e3b5142a7a85c8f776a3efc84e3a7c98c94c28f07eee678e00"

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
