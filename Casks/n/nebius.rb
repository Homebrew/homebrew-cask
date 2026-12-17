cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.321"
  sha256 arm:   "f533635562328f80af3269e19953b0df52aa4d2135b1111f62427f6bd227a259",
         intel: "a5b97dd538a2c134693bc4d34f0bd0c367b1d862492e86bc27753396ef9faa4c"

  url "https://artifacts.nebius.cloud/cli/release/#{version}/darwin/#{arch}/nebius.zip"
  name "Nebius CLI"
  desc "Command-line interface for Nebius"
  homepage "https://docs.nebius.com/cli"

  livecheck do
    url "https://artifacts.nebius.cloud/cli/release/homebrew/stable"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :monterey

  binary "nebius"

  zap trash: "~/.nebius/.last_check_update.yaml"
end
