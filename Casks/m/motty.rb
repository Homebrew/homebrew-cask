cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.97"
  sha256 arm:   "caa1dd12777abdd4f4c995fe5deb060bdc983b472b180e80269dfa373758ab59",
         intel: "b77a7c83327594084ef3e160cc1d759ac2b7e08b1feec2d37f20d79e4bcfa623"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
