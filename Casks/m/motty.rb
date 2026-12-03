cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.55"
  sha256 arm:   "4db67b3ded0622dcc387fb9f4f08879da05d0916b77509ef068205e99b9ed974",
         intel: "6b05d4d467aee850676f002ba82388553eb7290918d7ed986bd3a3d1f99de8bd"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
