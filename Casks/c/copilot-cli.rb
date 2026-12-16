cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.128"
  sha256 arm:          "0f3b25a8bb122d748a3ed09338be6aac849530ab58484966e80c72e33c7504e6",
         intel:        "c22316ec422fb52788f48f85816225f265cde20cc89d8f6101cdc6855591d466",
         arm64_linux:  "0577f2192cd971085c6dbedd503c8b31430168c939baaf55437489dcf3680789",
         x86_64_linux: "9447e637f62009e9147de6708f147a90104d61bbc1fc8a1ace9de5bea32922db"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  conflicts_with cask: "copilot-cli@prerelease"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
