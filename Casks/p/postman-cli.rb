cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.104.0"
  sha256 arm:   "e581ecec21d1aadd3dd3eb28482bc2a968a4f5365ef067962227402987d41beb",
         intel: "d469b60bb59c829dee4e35e46c90b57c91b55369b31499ccf3b615dffc78a26b"

  url "https://dl-cli.pstmn.io/download/version/#{version}/#{arch}"
  name "Postman CLI"
  desc "CLI for command-line API management on Postman"
  homepage "https://www.postman.com/downloads/"

  livecheck do
    url "https://dl-cli.pstmn.io/api/version/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  binary "postman-cli", target: "postman"

  zap trash: "~/.postman"
end
