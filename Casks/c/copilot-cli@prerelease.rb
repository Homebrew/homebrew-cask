cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.122-0"
  sha256 arm:          "655d9c3a3569601f785c43bf0af16869ba76b2b5c36a7041c3ac8c927d41d25c",
         intel:        "9546a2819d0840c8e14d1b08c9ce92df84e5a92892fb80b8471b015936d420a9",
         arm64_linux:  "0bf660a814deb2570e8cfe19e30a5e23d028d1c5457413afd2f2d4a8d1f70e5a",
         x86_64_linux: "189bbb9cf0076a467d98283ff4a99a3741004ee753cde96b2037ff1014c48de2"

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
