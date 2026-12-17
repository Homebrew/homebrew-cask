cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.89"
  sha256 arm:   "08fe968bd8e97607b88ce9d047fd9ab42b8c0c1c00c9a797207f91deb37b1c60",
         intel: "b7cd59260b8ed18cb1ffee1170265932b0d8c68ee29ba4de7edf2d6bf15e14e5"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
