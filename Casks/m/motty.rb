cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.63"
  sha256 arm:   "81b388c09f6908402a99caf9fab78c9a99a9a3b8df0d2940688e5d408bc7443d",
         intel: "e8d4e3289c4e913beecf46f5cffab0f355b9aa279b4d959b6ebf80a7c7a1f6e1"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
