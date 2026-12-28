cask "tangleguard-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.38.0"
  sha256 arm:          "ae9389655fda6ce487a4d996cc3dd4926580dda1813eb978a03cb97fffdede4f",
         intel:        "c233f90970e343af2bb06492219a85c704530853ec91c18269c286c0314cb525",
         arm64_linux:  "a6ab4508148d7da1a5576ec982a7b58151989df05779d3e2c57d34ec3a145a55",
         x86_64_linux: "bb6305ddbac269fed7ed3617d144eda955b8756bc9efc0163b05eeab1e38e394"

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
