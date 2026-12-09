cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.70"
  sha256 arm:   "0d4b5edfd961e5367e92d431c90204129497f9919c2a96660e21e74b0757039f",
         intel: "2344d3cf279d5f9b48f7f7090fc10c09001a70be824211058fc910b5f819a629"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
