cask "devin-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux"

  version "3000.17.27"
  sha256 arm:          "4ce1d19d770d69f70f07c52a10fabf3c96adbe9c1dafa7f33b5b48ab3610db64",
         intel:        "ef571c667c07a1936c53e7972aa0cf85895e0deb8ba221b3f11dff222335f12e",
         x86_64_linux: "bd0167ec46273de70bd95596b0afaee2b18cb695879529ec3de2702cc0715dc9"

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
