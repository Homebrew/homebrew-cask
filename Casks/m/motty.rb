cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.65"
  sha256 arm:   "b4c436383e76555f03e507d9befaa9fb044ec52abc3b77988823b135f6fae72c",
         intel: "ff1afd4c69928343e49bd14132945a14109311ab88615b842113429914fb1a66"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
