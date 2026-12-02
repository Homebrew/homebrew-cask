cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.97.0"
  sha256 arm:   "28f84ef8f1c7130f94cc7e1e80993ac582a3fb1b39ec5572d97a079375096e54",
         intel: "94ea8e8e68c308890216264de9cb042974eba4cb443100d5b652daa8d223006a"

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
