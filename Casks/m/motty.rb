cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.84"
  sha256 arm:   "a1e6956d7d841103790d056acbef56689b6cea48aca5b482af23bddf3012230c",
         intel: "0236872fcccfa9b2e62ef114e6c39c14f0e1901bbce4151e1da84c881c8bb967"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
