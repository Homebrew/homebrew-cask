cask "devin-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux"

  version "3000.18.13"
  sha256 arm:          "c917e3f7e070fa4166ef56caef1797e8298e40003c747079a639c97dbb26440a",
         intel:        "3641e2a8815b182fecbfb0ad172456d35bcaf33e87122e754c7aef116d32d30b",
         x86_64_linux: "1edcb419fd3b1327624c2458d7d08db653a7619a6b57831076a7fe6c89f3589d"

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
