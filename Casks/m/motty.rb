cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.2"
  sha256 arm:   "c0a81ccb4669a2406476f06784d3e0ae97f8c8309a08b6d9ee09912c82c5cf6d",
         intel: "85b54aaef33f4dbd3378778b97940e49755261f66f12eebcec80f29669f8e732"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
