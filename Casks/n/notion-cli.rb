cask "notion-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.23.36"
  sha256 arm:          "cb7a36a3051e816e9a26b0afe8924407cbcdeccdb59f87d88b3a735b3f7cebfc",
         intel:        "f163c4eeed91cb3eade9eb5ba088b4cee71344c2c8f3e17843aa42351001796e",
         arm64_linux:  "e14ba74fe59a1c14dca8dbeb0f3f08c9c6b713eacc09d78914d4920f9c58f072",
         x86_64_linux: "df330926833105301ccc29e754e2a0dc7986c729e70a962e3db427bd034dc82a"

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
