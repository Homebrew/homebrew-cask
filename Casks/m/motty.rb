cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.52"
  sha256 arm:   "3846473513ab8d0814cedaf23cfceca8df24119cb439a9c341eded92a3b07e05",
         intel: "28e7cea0b6995ebeeb322565a4541af699cd133159262e0333be192cce1ba929"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
