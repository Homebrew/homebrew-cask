cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.54"
  sha256 arm:   "2d89db8103fd04f4f10eca2c4cbd57b7e5fdf23338de47fdba1b7639359252bf",
         intel: "dc9bef9a1110b8b90797ce0bd7a0a62934ea9eee564f140cab477b2cf80181d9"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
