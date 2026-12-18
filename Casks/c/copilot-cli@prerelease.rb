cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.129-5"
  sha256 arm:          "3f3be0608f8893660141f5e6cea48987f07736220099ac2d6021e16ec147a7cb",
         intel:        "615f1ffc0e7e63eaebdf3f31823742b33014746182e2ffcf10a015fc86696e2b",
         arm64_linux:  "00b4889d5919b6df445eddbff537197e6be98daa6c8a6d32aa8f28b967d86d41",
         x86_64_linux: "b070a8ee5d45fd915f0fd304900a98ddc44a2055b0b216910fbe8786508de0f7"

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
