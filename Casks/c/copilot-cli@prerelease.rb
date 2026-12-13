cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.126-3"
  sha256 arm:          "b945e812a808c46cb78016c85946b286f27f4659360f99df5df8516d2319aca6",
         intel:        "1ee6627e8fccdc550cd4d4cbe7354a2661fc1a6a2eea58d98c5f872299d8a227",
         arm64_linux:  "5fb7f4129ffa817f52dfd917c1eebbf707574af408acecd36870c07abb858080",
         x86_64_linux: "3ec00e504bea6b7edd99efab7972c5e2617c3e627a6181c1383b40fa66bfbe8c"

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
