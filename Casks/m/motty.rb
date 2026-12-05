cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.64"
  sha256 arm:   "df9aea42c0d7e298e3b3a38307740c58ae0b301ab91be0bd5803e5efbbb2aec7",
         intel: "341f00a3614483bce0b31ab7e6b5cc6eb1c90dc7f3b27d7f47e4bd9dde509d50"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
