cask "gama-jdk" do
  arch arm: "Silicon", intel: "Intel"

  version "2026.12.1"
  sha256 arm:   "e40ffab9aebebadb12aacc494e3c2a5de32bf11e857bb4b1aa39126e494e9dc1",
         intel: "2aebe700c27694a25e0fcf23a0d19e604f4f82aaca2de546e2afeaa0014b9ba5"

  url "https://github.com/gama-platform/gama/releases/download/#{version}/GAMA_#{version}_MacOS_#{arch}_with_JDK.dmg"
  name "GAMA Platform with embedded JDK"
  desc "IDE for building spatially explicit agent-based simulations"
  homepage "https://gama-platform.org/"

  # Using :github_latest as repo contains pre-release tags
  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "gama-platform"
  depends_on :macos

  app "Gama.app"

  zap trash: "~/Library/Preferences/Gama.plist",
      rmdir: "~/Gama_Workspace"
end
