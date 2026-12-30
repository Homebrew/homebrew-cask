cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-18"
  sha256 arm:          "6a1ec429894cae14f6f1211dd5f6ea02a260fd93a9239a4601305d3f96282289",
         intel:        "4e148940f617e377b22e1aa4ca32a1868b292216c8dd3e5a2220b7ccd22370b9",
         arm64_linux:  "fb77cd131a20b283828fa2f074e3d7bbd958ead37ffd00a87ee071e3d2384867",
         x86_64_linux: "dcc0d9df34927f681700e7a02c25d50ec8ad554d3eb224779ca99b703dcf0000"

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
