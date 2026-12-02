cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.119-1"
  sha256 arm:          "05caac7c00d39675917e14c55b159f58d8aecac792cd45d31d19f4c1d27777eb",
         intel:        "64b433efe94579e01c5649b255dff6e3bba0fe0f5017f72adb5d872b3a45b8f4",
         arm64_linux:  "2c0f9746be2fdb1f78ffde55c0e55aa9abb646322965b3ddcc20297c6f8c5697",
         x86_64_linux: "0ec1582eebc47a2ef5b50d47b35f0d6d8ed913c512063f44296cc7125f3d6f6a"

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
