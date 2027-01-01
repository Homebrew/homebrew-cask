cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.39.0"
  sha256 arm:          "d1657da6f22057f74fa88c71c4ed910044b4561474f8dba205f33424eae8f142",
         intel:        "3cb6de8ea2dbb6496e505967338169f1fde22c4747f143bc149054d2825b4b42",
         arm64_linux:  "2253fc5198c69ca7f4814e32db5b7697fa1d94c97a1f4dea9db78d7430accc85",
         x86_64_linux: "fa2c3768ccc42c265023c85a6f03d84a8bbfe189b6f7a3a2679a35261abbafb3"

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
