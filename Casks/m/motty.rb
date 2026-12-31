cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.21"
  sha256 arm:   "9217ad285d1a8be7bf13f40ca0d38aeb51b212812cf940265e7c7d076b67fcee",
         intel: "deae74785fc10660dda7a9a723187688cd31cf27e902cfc01c4a07b0a45dfaa9"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
