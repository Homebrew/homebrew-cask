cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.100"
  sha256 arm:   "21bfbcb9e978c52fb03b4f001a3753b86abbc4d42aa81f1c100f7856611cb4e8",
         intel: "00df4ad1bef3ab770d015a6d365d8aced83865be3755cff86a1932a3d00c9c49"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
