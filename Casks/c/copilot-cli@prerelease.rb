cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-8"
  sha256 arm:          "99db9532bac7d0e74ec98509e82155aad952cdb3709e7bfc53fcd3a71984df20",
         intel:        "72f6369b9945432c0530b38262860f8f88dd5637b6ecbcb475e1c3e35e8ab970",
         arm64_linux:  "f7a46387336783a6a1a6d9a6a1206294a3ac079848780212320f60e0efd41798",
         x86_64_linux: "d49d0945d8ac4da1749985565838cfee962a6864e93db64b53ed1a7a0e75d556"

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
