cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261221223120-8d5f362479bc"
  sha256 arm:          "e8ede271c00610f7c063007f4cd4c2846c95f63e97212dc29f939c96335fac2c",
         intel:        "445087c6b4b3c14bd420c4605096f081b29127613dcf3243bc6964f8aad6c2b7",
         arm64_linux:  "1f1f41c6b6a97e424f9411361464a9178815efa7ce9cb754b4f1e4fa4ac0c9cb",
         x86_64_linux: "46ff5b5f839d6ee6385cee0fc807ff5ccbc8f9f1daea153ccc67fe8460619dd3"

  url "https://dl.akuity.io/akuity-cli/v#{version}/#{os}/#{arch}/akuity"
  name "Akuity"
  desc "Management tool for the Akuity Platform"
  homepage "https://akuity.io/"

  livecheck do
    url "https://dl.akuity.io/akuity-cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
  end

  binary "akuity"

  zap trash: "~/.config/akuity"
end
