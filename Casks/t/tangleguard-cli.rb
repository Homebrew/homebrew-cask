cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.34.1"
  sha256 arm:          "7612c98e24ea4cacf0d5b66f242b1608fbcac44bcefdbd38ef7e02ea2602f572",
         intel:        "bb77b93873a4eb0f10814fb1b20ab71c0ff2fe816657bc348c7aec09aeb1bd74",
         arm64_linux:  "41fcf63d395b6018cf00065868fbb5b81d75b78a05d5670bcebb59b9d4db9e8a",
         x86_64_linux: "020b11ebacf20df44ea6fabb42a3fef338fb4f1d87330ee570c4d3ed9144345b"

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
