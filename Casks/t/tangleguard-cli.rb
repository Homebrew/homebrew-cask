cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.36.0"
  sha256 arm:          "f09457037eceb76f58ad4eecc588565210031c00a531e7cede10a86ba067ce70",
         intel:        "c966470414a32cf604fcc9c00ccf01dc9270905928208c5a1b97be3f166197d0",
         arm64_linux:  "fc057433f8f07a874806ec86fb0e7f1b10147cd3550654241db703b3e2c53dc2",
         x86_64_linux: "70fb6f9a11261035950430676d975be8ab060e481952c30d7981532873bc8b96"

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
