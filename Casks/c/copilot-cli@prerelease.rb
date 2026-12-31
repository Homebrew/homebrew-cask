cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-21"
  sha256 arm:          "9c935a097a8dfe73cc13814ca52bd4fcfa906d2cb94262ee156935a59f4eb751",
         intel:        "a00d7fbbf8a5aa664a968c298a67ec4f5e52d7c33ac9e32d9aeb74bfa3370717",
         arm64_linux:  "6b9ea5585107a622659712bd33e1ad34c1e95b99360afd1441e9fbd4ff0fe483",
         x86_64_linux: "9f0691f2bd6ca34c7bfaac44fb0311452f056e8307574ee6fab576452acc4b16"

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
