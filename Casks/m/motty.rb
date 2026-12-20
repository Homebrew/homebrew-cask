cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.95"
  sha256 arm:   "e78e164350a51b8d646b3708c11d505127bc4e06724824c0cd971930fb762a83",
         intel: "3c48f9fd998d6b5808d303e96971a1c51a532a5495a1080e69065b6b2ac5e5a9"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
