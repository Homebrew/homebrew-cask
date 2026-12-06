cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.31.0"
  sha256 arm:          "21a95d4791ddd9afac2a143a0627a4030919f5f883b597493d2485c6917df9a1",
         intel:        "26ee336e8e3772677caf1cbe0f882967d839d4bded74bcd52bfa633de7fc4873",
         arm64_linux:  "631f7bd7c0615bdd2b559bb83f62a8da2d5be91318692dc0a77609878612b4c4",
         x86_64_linux: "c59c7569026a3c57cd3d8917d9d9809fa0e22dbc5ec474c6b6efb9260fe32524"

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
