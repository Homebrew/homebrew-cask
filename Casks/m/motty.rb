cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.19"
  sha256 arm:   "bb1a968bdbd886ca7eed6a0b73b2998890d9608a763503a7eb8eae51b7941e9e",
         intel: "72212a77b96d13dcefa3a6df909511167cb6e4ee127ff4fe98256165ac997ccd"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
