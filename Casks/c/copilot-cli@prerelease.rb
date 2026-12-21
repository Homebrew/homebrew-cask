cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-1"
  sha256 arm:          "17a5d7f932ad4c628fb4a09e67bd874a432282bc13f2164f6929433d486f62d1",
         intel:        "8fdbf49651eff12ffe2a5c96beb9f44a1fb713fce9eae109ffbc758235ca4616",
         arm64_linux:  "d4ad43318b13cdd4f4b5388ddb8ccc8b0b149a4a8c3d28ea6c468415257d4bdd",
         x86_64_linux: "5483aa09653f9a664627204c0a7d19a6935c53a54c1db9306dcca8137e1e959a"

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
