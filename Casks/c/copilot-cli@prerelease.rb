cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.130-16"
  sha256 arm:          "5e618cc139d18addc4ec13962417495aa3b41512e52eb26c44338943007d098d",
         intel:        "6c0ce281203ff7110c947f018042e81fe5f5f4a64cde60eb1a33f44aa4f9c603",
         arm64_linux:  "2f53e60669b0cd42677ccbd174273f374ece1e3d5b8997fe6574e1d77ac106e6",
         x86_64_linux: "0d4b20c9ee15210d66cc4524c1479d6a7e6dc9fb7e3a8dd10fab2bba5521c1e1"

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
