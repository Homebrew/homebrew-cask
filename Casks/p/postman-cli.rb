cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.98.0"
  sha256 arm:   "c17b91504890e604760ea92263cc9ca6106d3581c08b74f4615205d2b09b80f8",
         intel: "fb9bbc694e9ef72ab17edf1d965d58d06e0e6b48d359ad59f5151f50c5c14e4d"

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
