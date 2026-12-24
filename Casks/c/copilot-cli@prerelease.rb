cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-7"
  sha256 arm:          "6ab3255e66e26b45be27f70213b5817280c022af0ccaabfd311641c1adac14c8",
         intel:        "b46027b3aaf733862de8f1d28bcc0c12d8f6c9ee6ffaeac2536daec768808d1b",
         arm64_linux:  "49bbcbc0cde0f7c29570ad68b4a06da32a8fe758b5d62c7d79f0f8acc2bbbe82",
         x86_64_linux: "50c910de189f38eab06c2185de022ad1cea17e329148c3d8701182ee11b370e9"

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
