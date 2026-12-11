cask "notion-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.23.37"
  sha256 arm:          "d0d703f35afe56c7149f8b22951c2d8cbf7877cc98df03d8eeb51dfef78e1ff7",
         intel:        "998cbd70f58ed050ca551cafe6c81e143329236a2c2d9a82ce70b0a61ac6d93d",
         arm64_linux:  "3c2f96d349e0a35dcbb667dbe00b662b271170f2c9c4218a4ab24f358899ad5c",
         x86_64_linux: "79859cb2a20294e1de51b12b9d42811d188fc52d2b7bfb4d93726f0c4cd543d6"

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
