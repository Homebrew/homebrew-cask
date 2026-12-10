cask "nebius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.318"
  sha256 arm:   "170ee6bc7157fa8d6fc41e8ddc60c301c48f2ffa0513bd060e1db3f966376bc8",
         intel: "03e45cef7354d1d9ba23e5dfca86d57568a10f167379845caae9ce53486c88f3"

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
