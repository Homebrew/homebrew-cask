cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.78"
  sha256 arm:   "b7d49281cb926f906aed4ad7512f6c826f24e755d3255cae08e177eaac06ff35",
         intel: "394598a90c08a17755121a0e715b53c54cacd4fda7204c7cfe3de7b663ea3266"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
