cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.9"
  sha256 arm:   "24d3fa19197b4c40524cca157376cf48c30e79276926c198b8cbf6665e56f598",
         intel: "61bbc64391a10decb6b69495d3be4fa6de7e89ba0fddb20fea4b09bace7d21d4"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
