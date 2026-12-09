cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.32.0"
  sha256 arm:          "e63d33e5e1cc70fac9d4ad4e2b1b9c22b1dd7c0b23d581f28b50441b47c2e14d",
         intel:        "cbf30b720096e3f3756cdd99a5a3155e8888dc5f420e9565abc1f6010f6eec85",
         arm64_linux:  "f77c278d93e0f117708a4371fe1c4ba3147ea6c633d475d9ecf85a5319cf7175",
         x86_64_linux: "f2a105ea76ba49b0cd19ba4117e5644d22da5a6f97c4f4d0c10b24d3a90da86a"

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
