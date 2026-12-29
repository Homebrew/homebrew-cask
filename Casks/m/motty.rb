cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.17"
  sha256 arm:   "cc5968c9a79fe25143833fee8c4c0009f0fd56f7b9428ab0e66c09c350a63c43",
         intel: "2c207922fda2a6045a92b6fb2c6966eb3d9ea97a0497152187795f610962848d"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
