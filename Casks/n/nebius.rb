cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.315"
  sha256 arm:   "0f78d879fa20cea94b183e09d9728709f5b0cd79d29ec05b37c9fac93b58be01",
         intel: "0e63215ab9227180d03b43af5b6f0fc9c4cfd524517b3eda3c88202d017724ed"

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
