cask "devin-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux"

  version "3000.18.2"
  sha256 arm:          "3a2952389d27a556a68e197db58ecd4d1c642a660276ee3c32cb7fcdc0961b28",
         intel:        "4a2551003cc6e6ea2f2952ee16629e4016855a684735cc9dfd8bc66c540b7459",
         x86_64_linux: "62ce560074330aee1276a6823c1793660f040e91ecd3b289fbf70f8bcc8fe8a4"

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
