cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.30.0"
  sha256 arm:          "4ce7a485f6b2d46eae8eeb7c9abd7adaf51ab39df4d35d4495cb885c03d13ac9",
         intel:        "277c870dd398ade7da627528d588b6905780f94bec111e66c6e39acef5474d17",
         arm64_linux:  "66ea863fddeb02434026f233d9d362a0d91ebf22aa507b64af8fca559f71215e",
         x86_64_linux: "241c1562d2dd9d6ab52fb7beb6c6769b299863b2abd004802a458507be8a7bbc"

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
