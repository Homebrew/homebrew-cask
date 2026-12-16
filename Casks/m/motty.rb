cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.86"
  sha256 arm:   "6fa1228752747b42194d5d8cc27ef295746660727f2caf76ce48b9cce4a133ab",
         intel: "21b1d174f7f794cd855a0650c1205e1a177a0c82429a61c7804178b83aaa1926"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
