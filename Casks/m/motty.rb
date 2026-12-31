cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.22"
  sha256 arm:   "112741c5bbf279f30a7e19bf9e7fb1d72389a497a5a79fe6350d79d3db6d0129",
         intel: "d2d911d79bcd3c2c13d38f2b4395322c38e871528d4f24924291a7bc9d836695"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
