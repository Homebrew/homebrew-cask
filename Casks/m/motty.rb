cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.20"
  sha256 arm:   "076e734318a5ade406a981b9d8a432e89d73aee0a295a6ad03e5231e6791cba1",
         intel: "93f63b0a93db8a1cb0efe327d73dff0ab8959ec5b2a96398e9d8051511875a36"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
