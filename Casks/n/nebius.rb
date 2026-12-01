cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.313"
  sha256 arm:   "9d6a974aebd5a49f312d2211d17fb8f4d5a1bbd7d153df0e77dbce8352f5dea1",
         intel: "4316fa3edac0c1902de964fc751dd7cf63a3f89eaea88e231613cb894d3f8581"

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
