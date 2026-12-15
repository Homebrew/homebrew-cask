cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.34.0"
  sha256 arm:          "b94c9c88a41d0a31f0bb4a1425aa939b4f7cc19cb0a56f64461506a592d80596",
         intel:        "3797bdec1ed7366b1f703c42c1c3e3dbe0f0823201f69d60853f6ad41764e85c",
         arm64_linux:  "586115bf012461c3d2f1dd0c20e6458e15a16af90484d4f27dc80d0adef33f5a",
         x86_64_linux: "12c7cd88bd0852f99b7dcb8eb413073146b53eb896c7ad1c01c61c6d7d38cae0"

  on_macos do
    zap trash: "~/Library/Application Support/CrashReporter/tangleguard*"
  end
  on_linux do
    zap :not_required
  end

  url "https://tangleguard-cli-builds.s3.eu-central-1.amazonaws.com/v#{version}/tangleguard-cli_#{version}_#{arch}-#{os}.tar.gz"
  name "Tangleguard CLI"
  desc "Code architecture context for LLMs and humans"
  homepage "https://tangleguard.com/"

  livecheck do
    url "https://tangleguard-cli-builds.s3.eu-central-1.amazonaws.com/latest/VERSION"
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  binary "tangleguard"
end
