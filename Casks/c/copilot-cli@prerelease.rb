cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-0"
  sha256 arm:          "55af8011c6c7f38e112f9f3e60dde098ba7dfa81d1b1faa2bf2f9c46ddbdc280",
         intel:        "a2b8e52751b6763742252e2d34eb88949af94ec58ce4eec84a72b4388d7d0c5d",
         arm64_linux:  "0bb0ccf2d91f103d6a42e2319fe5bbe3023f800c44fa92d63a0401e1c36e2efa",
         x86_64_linux: "9d72c73666637f5c619c136e3811ac3f0068df3ea5270f6e48aab466d0b80453"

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
