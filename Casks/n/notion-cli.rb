cask "notion-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.23.38"
  sha256 arm:          "bb5f2898a25c6b89073c0e2408a60cd236026f150f15d64f4a229f51edf35f52",
         intel:        "2692422854def1ae91a9c3274a8d1682a84884e56d591fff4e1625958f901687",
         arm64_linux:  "04831ec267c1113a8653ee2e265d63b6d31ae660b670d7d2d3efadfd74a58a02",
         x86_64_linux: "71e82f9aa21a477ac9b9f1a8b45f6a13ad82ae7cd87b9b55cc3f0955c4477c4a"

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
