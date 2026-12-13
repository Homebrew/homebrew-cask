cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.77"
  sha256 arm:   "2165335f38e41250672670711eb730ae02943f7cf122f760efea29d2afd024db",
         intel: "38ec6bb507b032aab0b8a89b961fd783073ee456458417ac08a9e18b827e475f"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
