cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.121-2"
  sha256 arm:          "b2e2d668e37c8406d186102074fde4fe1a464b023b9e67d17c3196ac547bd8b2",
         intel:        "5391b366c2eb0d43e911748a35273f90ea603efc4076bb2a376dc42cee066ea9",
         arm64_linux:  "03c220b6c9f74c6308481c22697b8e07b1103005edfd075e28c3b32b9691e1fb",
         x86_64_linux: "8a38b8b39fc87a4b1ececd3a1e91303968846369b3c1c9cf3a84ae6883d347b1"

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
