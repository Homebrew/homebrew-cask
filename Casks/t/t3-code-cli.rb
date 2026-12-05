cask "t3-code-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.1.14"
  sha256 arm:          "3c81a83ff430ab595097d573b78adeb4b2106b981bba0ea1f8d138af7c7260ab",
         arm64_linux:  "33044030a98677fd09fc47eb2ad01eea166c53416be25fe46269c97fe27c82af",
         x86_64_linux: "fa7dac81fc43fe23a0fca9aff1dfbbd3aee1c34de8081a5c3055246153ced0d2"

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
