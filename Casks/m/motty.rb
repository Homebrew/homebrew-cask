cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.81"
  sha256 arm:   "77f6293284364997d0087f6ea55b0d0ea204dbfb38dbedff8f63f58bcfaa92b6",
         intel: "9f1c29b0a21744f50f37e1ef8309b3a8933a2109234e11b7ecf088036a02ae2f"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
