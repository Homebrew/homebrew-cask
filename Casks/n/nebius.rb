cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.319"
  sha256 arm:   "aeb80f61c17af4139154fc41da93634c8d6ca892fe8dc21829ca3f55202f6dfa",
         intel: "b4195d618e481552c2120d76a5f7fcb0ac99cac5d11138cfb0561974ead8e580"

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
