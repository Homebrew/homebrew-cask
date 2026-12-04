cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.62"
  sha256 arm:   "dab62fab4874f8f1c4be24bb087d6d680c13adb16dacc85019d3542a022eb310",
         intel: "63b2029448e2d90bc4e65fd70967a129c2d5ecfe699b686b506fe37451b24a21"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
