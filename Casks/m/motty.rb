cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.60"
  sha256 arm:   "9abcc9c181dc9ae47f3e69273a4bcffb6de94624da853a6357348b6efe9295f7",
         intel: "5f2019fa1a997418e793362653b06b0a839681c51e57649ba0878177cb5fcfe8"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
