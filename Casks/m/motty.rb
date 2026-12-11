cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.73"
  sha256 arm:   "ef88d6ab02637c66992a78f9cf78d5da2f04f04b1c8941d7b8c4e84d7be5e217",
         intel: "aefcd03d72fb50c31e084ca98dc0461746f72502942d57a365a4ee1c36a86500"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
