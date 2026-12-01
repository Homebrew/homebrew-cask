cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.51"
  sha256 arm:   "915bd6bb983e1f303c719ae2ba6199659224ea84806c97f972a11d7501380eaa",
         intel: "fa03d2503d243912891bc2fa6abecec03ebeda2ce57b453bcb8269c5e7b2378d"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
