cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.88"
  sha256 arm:   "0942ae757e49be68abf1aa9cd4b611ec9ccee4054bde396efde06b2745dc563c",
         intel: "415c577531c75559f45cdb864d847b89e5b231ad7cfda4b8262b7a7ef1e78cc1"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
