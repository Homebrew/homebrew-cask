cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.75"
  sha256 arm:   "29b79b4b091f5926b33134134536ba6a92eee13410246dfb46693cd7919b2d3b",
         intel: "ec07d74b82f7c5f88796a4b2117b53a20a54ddd3d964ade5014836596bb2a53f"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
