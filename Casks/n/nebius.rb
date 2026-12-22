cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.323"
  sha256 arm:   "904dfdf7e26c623bac4e785a62dc99c8b1db5fb8dc5a7ea7d151968a54e68046",
         intel: "8ac813fddf8e8944b81d036db061772efa53fae92a82aafc35b0989df8614478"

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
