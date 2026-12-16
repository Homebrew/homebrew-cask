cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.102.0"
  sha256 arm:   "bbac083755963f873f79b1296e00b48d02c26b55e782b9cd6b23805e865439f8",
         intel: "e92fe59293270c2e1c3e523bbb2c77b53266e591a781cd11b89bf672235126bf"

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
