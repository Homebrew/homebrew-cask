cask "t3-code-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.1.17"
  sha256 arm:          "602fd5e77515e30f04c9f1b08b7e2ea6f4a1cd8a32b4f375d0d669dd030f8cec",
         arm64_linux:  "16e3f22dcad0a3263d8c8908961ab085a7ccdfcbc69abd9400f262a7def0f931",
         x86_64_linux: "bf4f5fb427ccc44d980f67884252febc8f34f5902ac07734c1cac2b2b33f332e"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/pingdotgg/t3code/releases/download/v#{version}/t3-#{version}-#{os}-#{arch}.tar.gz"
  name "T3 Code CLI"
  desc "Server and command-line interface for T3 Code"
  homepage "https://t3.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "t3-#{version}-#{os}-#{arch}/t3"
  generate_completions_from_executable "t3-#{version}-#{os}-#{arch}/t3", "--completions"

  zap rmdir: "~/.t3"
end
