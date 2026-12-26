cask "t3-code-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.1.18"
  sha256 arm:          "87f84d2fcce6ddc3bada3373bb32fac216892310a6b7e8891f6f2cbe4090f26d",
         arm64_linux:  "2ca70437fa3e5ab01db0c9f97a8d4a8e9cd5f774815522816536f1ba6ed09bb5",
         x86_64_linux: "f0e117ca1fd9319a6161db432f99db7f51ef26d59e1efdb5dd3001eab97f75b2"

  on_macos do
    depends_on arch: :arm64

    binary "t3-#{version}-#{os}-#{arch}/t3"
    generate_completions_from_executable "t3-#{version}-#{os}-#{arch}/t3", "--completions"
  end
  on_linux do
    binary "t3-#{os}-#{arch}/t3"
    generate_completions_from_executable "t3-#{os}-#{arch}/t3", "--completions"
  end

  url "https://github.com/pingdotgg/t3code/releases/download/v#{version}/t3-#{version}-#{os}-#{arch}.tar.gz"
  name "T3 Code CLI"
  desc "Server and command-line interface for T3 Code"
  homepage "https://t3.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap rmdir: "~/.t3"
end
