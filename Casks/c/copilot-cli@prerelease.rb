cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.126-4"
  sha256 arm:          "c7dfc737075ee10b0187fa46ab1761c2523e95277ee6f9d85dfd20093f4a0384",
         intel:        "9c895a301448e92d2b598563e0fe44e9bcabbf18e42d2c863627cdbac20acc0b",
         arm64_linux:  "23e6f92a38decbc26d99cdedb00b15ad1e80f80073354a6bbf8e9ebd10f1e6ab",
         x86_64_linux: "0ee76b97d91dea71e41c653afd082db228b723e506daeba08331f1c547a1e568"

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
