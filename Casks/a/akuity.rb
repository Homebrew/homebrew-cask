cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261222205933-49cb2eaf16d9"
  sha256 arm:          "e2e397790dd0e591074caf6b7be12021d36fa360b42a16df18de0ce0de49d167",
         intel:        "09a6655144ca6f6a1d691bde32a1cae9cf90c235ab294338ecc5d9d11b61487e",
         arm64_linux:  "2bc30999721f86dce38dd5987c51d139e0ff23866fa5b012485a9563cf5bfc58",
         x86_64_linux: "c1973e8110fa54ca81c719291e1a9db66b158c1d85520119fa90a52cb80fba10"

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
