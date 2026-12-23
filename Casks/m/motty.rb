cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm:   "5428ce91e0e06377cf6050fca3b164c25efb37153210fe661f8d4547babfc6fc",
         intel: "4f7f0a0e3b1cf3ea14d79576f7068f1923d1cab400d1ff4fdb7b4ce4e052f995"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
