cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.33.0"
  sha256 arm:          "9553f697221cfbd74d25d8cec36455829ed9b142d8c74b04e2a30f9d88e50960",
         intel:        "4cc7af38321e71426bba1b82f737f387837b16e2db504d09513da47796477d28",
         arm64_linux:  "d9c1ebd1c13638dec88b7f364dfe83e92a98bcf1974340e04855adfa59088ae5",
         x86_64_linux: "3875827d55b0963b64befe5d7b8ce8a6cc507a2c2f2e5a09f1673036d6f42b69"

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
