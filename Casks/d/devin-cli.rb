cask "devin-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux"

  version "3000.17.20"
  sha256 arm:          "3d3d5e31f123eaa31f856cd4eeefa4ebf924642ccc58ad199ba2dc39d8337bce",
         intel:        "763534d55761bf8b6587f38acb21fca0dcbd4029c950d2af428d7229b05fb811",
         x86_64_linux: "a78743a1469192f4d747a6bda4b20781b86d1c7820a4f85012eccb0e11edec18"

  on_linux do
    depends_on arch: :x86_64
  end

  url "https://static.devin.ai/cli/#{version}/devin-#{version}-#{arch}-#{os}.tar.gz"
  name "Devin CLI"
  desc "Coding agent with Devin Cloud integration"
  homepage "https://cli.devin.ai/docs"

  livecheck do
    url "https://static.devin.ai/cli/current/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "bin/devin"

  zap trash: "~/.devin"
end
