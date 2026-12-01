cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.96.0"
  sha256 arm:   "c113e279e6b3c646f754bd3870c053d927c776a8f9e0646539e6ad2d429cb99c",
         intel: "968b59d4138de29c75d60fc0126b195be99d40cb95189a9b17ef45609a3f1cf9"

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
