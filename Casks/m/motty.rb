cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.93"
  sha256 arm:   "c9f78653da04bd9907dfeac4d6c53c5d48c9f3e29e1e6a1c04763118dfb01231",
         intel: "4004b20c42cb917da5ea86a13acfb7d5fa447cc75ac5bf5ae0c1a94017cda2d3"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
