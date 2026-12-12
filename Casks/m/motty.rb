cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.76"
  sha256 arm:   "30f515b6a2af9cd8cc71437a38a3e3d6b920fa63400873a7df2e6e41724c2478",
         intel: "9100a7e03a488cace54f909498066e67ce281b1796f5fa544c2780fbb739e15b"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
