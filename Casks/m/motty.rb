cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.66"
  sha256 arm:   "7cfc8ae95f224ce610f95c6bee4d49eccd3056e1fb7d0a9be4dba06acc8b8a45",
         intel: "afdf39a165937cd8c1fdea94992d0e9913c1d0edc731dd1320f330a92228aed4"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
