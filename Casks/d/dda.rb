cask "dda" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.41.0"
  sha256 arm:          "3f96d17e0a2f7e83d8080799ff778a86820b6b7decf96fdd441c69a6d952cc05",
         intel:        "0babfd9fe1888b924ae97cd804b2dc3620766f9f47ebffe5ee252160f6fad8a3",
         arm64_linux:  "c9ec105181c01ced6b6005f02dfb4478f2968cf4f8a935f971bcb84074836795",
         x86_64_linux: "5b586756b393e0c34f3582efb5a5062fd38b9439a5f781f5a873b247473f047d"

  url "https://github.com/DataDog/datadog-agent-dev/releases/download/v#{version}/dda-#{arch}-#{os}.tar.gz"
  name "dda"
  desc "Tool for developing on the Datadog Agent platform"
  homepage "https://github.com/DataDog/datadog-agent"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  binary "dda"

  uninstall script: {
    executable: "dda",
    args:       ["self", "remove"],
  }

  zap :not_required
end
