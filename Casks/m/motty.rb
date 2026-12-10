cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.72"
  sha256 arm:   "878539bfb9a0e5b0aca7a8f144b9edb868ea7a19870541422f69a3614f10db29",
         intel: "7af5f12d4df363972b5c06f4c5a4396486f0bbcc2c5672ee4d01f6c49d9e6dd6"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
