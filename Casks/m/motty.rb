cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.8"
  sha256 arm:   "4fe71f15d20207ec534d3402e00b0c7592e4a12be61a0692300e1e3cab9541fe",
         intel: "918bc7f2acf7f8edc261edc639b8ec90db94531af183e4ac5c00a0b22d186269"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
