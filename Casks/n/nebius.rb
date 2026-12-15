cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.320"
  sha256 arm:   "81b088691b6340a386880e3db23e4cce6b526a274b0b448a662769671f3b55fa",
         intel: "5b48371e79d88865de74407718dc9bf49825ba14072ad15e5d10f11622137f9e"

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
