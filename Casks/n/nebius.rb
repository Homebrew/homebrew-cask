cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.325"
  sha256 arm:   "8bec7e643778da1bdf05ec1d7fec69c149d2ebf6db1966fc512a5b66b010b0c7",
         intel: "4f759c9562f0a4e837b9abbc4167e4452d6a66e37b95588815b8a499b49053cb"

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
