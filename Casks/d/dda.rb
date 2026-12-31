cask "dda" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.42.0"
  sha256 arm:          "d085c83cc1d60a5b434f21b5f392ee5ad0d181c4e0f60bdea9ac796e554bf190",
         intel:        "2ec08f553a41073f28571b0f30ec12153ddea01a0606f5e19f1e2c6e8c19b950",
         arm64_linux:  "9d7fdb9b1090ecf9f290629e46a9698f4d9706f708d1d7330ca7a24c0708ffef",
         x86_64_linux: "214c6b144e50c23fac1945cc8a62d96c3c8c0d573ffd3e5b8821b4795476eca0"

  url "https://github.com/DataDog/datadog-agent-dev/releases/download/v#{version}/dda-#{arch}-#{os}.tar.gz"
  name "dda"
  desc "Tool for developing on the Datadog Agent platform"
  homepage "https://github.com/DataDog/datadog-agent"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  binary "dda"

  uninstall script: {
    executable: "dda",
    args:       ["self", "remove"],
  }

  zap :not_required
end
