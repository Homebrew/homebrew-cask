cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-13"
  sha256 arm:          "e8f757b670f1f652de0f82cb084a91891c497d3ad2a12837139ae69e64e872b3",
         intel:        "38e13a684bcd53753f8d7fc697dfeb2f27000126d58032a50f4bc866e70ebe24",
         arm64_linux:  "0481fe2c898dccb70e60a87f71c63f893cf4949b80f24d2b69e3076fb2803f3b",
         x86_64_linux: "b400fb0b475a1e9279983e4971bc7acb97e15fa045ea0670acc1630d4cc647c4"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "copilot-cli"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
