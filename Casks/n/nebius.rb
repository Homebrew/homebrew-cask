cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.322"
  sha256 arm:   "5e47d205b4708251b420e91d03a5f5fbb0515111fd5272f3fe2eef741a55742e",
         intel: "0d1eacafe1271796b7cb8ec58137ae3b7aae1b52dd0611dc7ffff555e13bbf83"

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
