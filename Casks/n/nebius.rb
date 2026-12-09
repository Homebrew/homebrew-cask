cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.317"
  sha256 arm:   "42403c5ee72e201410ffdd1b8b937929962ab3e73a25bb96b744f4af29766309",
         intel: "d979810c19bba6ef9c75fb2e267f99a7f7f3c9e55aa7767d88c3586b5b0d8dc2"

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
