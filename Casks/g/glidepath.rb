cask "glidepath" do
  version "0.2.0"
  sha256 "1081fb014f452d78bb9127c389e6d8e46be5cc3c2179c57b6d13dfd2a5a04175"

  url "https://github.com/Treamz/glidepath/releases/download/v#{version}/Glidepath-#{version}.zip"
  name "Glidepath"
  desc "Open-source computer-use agent that drives your Mac"
  homepage "https://treamz.me/blog/glidepath-computer-use-agent"

  depends_on macos: ">= :tahoe"

  app "Glidepath.app"

  livecheck do
    url :url
    strategy :github_latest
  end
end
