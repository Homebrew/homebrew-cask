cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.25"
  sha256 arm:   "e4a29dd05175f33a0c0a73e1833e1cb0436cca66eeb02b27d16c99b097472271",
         intel: "25bb2ef13453f727257114e4cf978e672ab4e93ecf023336f16668dcb86f1613"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
