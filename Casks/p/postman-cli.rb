cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.97.2"
  sha256 arm:   "4cac5ec43c0693683ee73fe23e507d589cb0ff41636a87192315f32802c25d47",
         intel: "c05bca857c7fdf9e82227673082dfe8099c7d1b390f1b8ac8503663f8ee8c677"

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
