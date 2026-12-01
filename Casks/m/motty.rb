cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.47"
  sha256 arm:   "9a78ee9d8dcf3187ede7251821dc7fd402ddd0c20718d060cd9975620e68ddcb",
         intel: "5a75e43191747319652bf89e9bae77c45420a823d0206db5fad28e11242b195e"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
