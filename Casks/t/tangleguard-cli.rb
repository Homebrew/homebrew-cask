cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.35.0"
  sha256 arm:          "95ea54a2eb8e6b6137f04051735a944b3cda51c23b8dbc96a6a75fdab39eb184",
         intel:        "76d13002e31f6c8af28d989b265903f36c70a6d8be1fe49eb54ef4860300b71b",
         arm64_linux:  "3b1b220821a33ef5e3b14bd94f3c97ec350eeebc10e3095593acf1ab59ccbc4f",
         x86_64_linux: "e521b330ae9eb6630ff0a61edf86ca6cd5ff72f7af44dd4bf492af1db7e27ec1"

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
