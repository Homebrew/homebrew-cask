cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.74"
  sha256 arm:   "4b0d0d68bc2204f41bfa9d18e73bee9c6b627a8905f23756495500219ac432ca",
         intel: "d6a7337c5b08518a5fc9e2492e94a37e4c6790884dd1b54c6b267f093be0c4ad"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
