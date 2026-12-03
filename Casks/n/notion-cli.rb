cask "notion-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.23.35"
  sha256 arm:          "83d3e4cb407cf7b0c1917ab69c4cd81bf0874e708fccc6e156f62a91d980e43d",
         intel:        "452f355afac1dac7e30c19d6fdb9a9677c7f85d300e4b18d9017acdd7010fdbc",
         arm64_linux:  "7e0f2e7984c9166b07d15660a3e3f6c66bb9112960de439a423432b43ab9d8ad",
         x86_64_linux: "559569552326723ec0a0c1e25d526582e761612cfc0a456a1880e65bab957e9b"

  url "https://ntn.dev/releases/v#{version}/ntn-#{arch}-#{os}.tar.gz"
  name "Notion CLI"
  desc "Command-line interface for Notion"
  homepage "https://www.notion.com/product/dev"

  livecheck do
    url "https://ntn.dev/latest.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "ntn-#{arch}-#{os}/ntn"

  zap trash: "~/.notion"
end
