cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.314"
  sha256 arm:   "0e2a4bb2e6479862ef5a8f2cb3373779cf50f510e2f3538cdd557e0cbaae1849",
         intel: "7b66de849ab31af053547fe064aa1add83bf4c4eaeed63f10580d1481bc6ebde"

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
