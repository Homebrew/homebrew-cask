cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.99.0"
  sha256 arm:   "18d245772a05eab0b3d43044497f2765b12b2286341fe57bab4831ed6ca8004d",
         intel: "2acb731dc4151630d0787d4d406cfae32954ccdb9c48d05fe08e598f0afcc411"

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
