cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.80"
  sha256 arm:   "3fa93cf9a821713419b81e1a087a21e5c1f2bb3a06ec41389320ed86ca04d491",
         intel: "92b449679e907ac568be7b9c483186865705953671fe8e40a61a10ecc7710b52"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
