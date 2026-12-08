cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.316"
  sha256 arm:   "13b3c68bc236290df236eb2d99559b3ef827f223dd47fedc64cc625c92ebd42f",
         intel: "357ed988bd16653c1e4870f68ffc9fc9dcbbc8ae270415019b28cadbc107022f"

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
