cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.324"
  sha256 arm:   "dff87f1e2b55fcd318ee38ffe2a7194ad152df9203cbdc7a627e3653772253d6",
         intel: "12e13a0149a23b4f55d1444e4eb2cfa48a10d5585262e69a53326ac5877583db"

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
