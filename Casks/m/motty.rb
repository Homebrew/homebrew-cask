cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.85"
  sha256 arm:   "01f9a153e4af09a2a3dc28ff1ad4770d4a307d3329fbce13f710b2fe99b20283",
         intel: "d9fe0b43b4c769bff4990c7a82383dadda83eb24731486707b67270aa9e706c6"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
