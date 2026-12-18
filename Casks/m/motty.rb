cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.91"
  sha256 arm:   "d3d4efc86802a66ebd5a6154cfc90bf1853c307b0f4c7e3a09f5154cd1f12ffc",
         intel: "d0fd4d38ba13433cb9a84e902f21eb99477360bb895b1c46998c5204c764e921"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
