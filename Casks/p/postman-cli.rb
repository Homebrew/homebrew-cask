cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.97.1"
  sha256 arm:   "47ca5603af998ecda8dac0a00a32c50b98a5b2ecc97d20a6658e98b1cc6f003b",
         intel: "6f6fb88404a83d9e71b012d017991ff439175e76343915209527b64593a3b5dc"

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
