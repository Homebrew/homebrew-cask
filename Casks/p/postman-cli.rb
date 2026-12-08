cask "postman-cli" do
  arch arm: "osx_arm64", intel: "osx64"

  version "1.97.3"
  sha256 arm:   "da11a6f0c4f69e3146dca0d1bd640f352009c2d95505eeae004d35c22a42a358",
         intel: "f7888f7fc3e324c7e7d7f4dbe9d2eea19c1671c3cf0bd4a20426050177d5dcb8"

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
