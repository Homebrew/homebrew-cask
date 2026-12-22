cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.0"
  sha256 arm:   "20f6277bd289afff51b13b452d07ba2ff8586867b7a583af61b0496715cfc3f5",
         intel: "bb52b5f08bf16a5584006e4496d32cf15a3d0dc282a33d26aa2d6d180bfe8dc7"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
