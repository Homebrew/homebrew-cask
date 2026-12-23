cask "ricochet-refresh" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.0.48"
  sha256 arm:   "ae6bec83a3d9fbaaa75fd991534a80bf742d41d93ad4917302d92543fad1fd40",
         intel: "f76dbbcad62e9a065ca85ef32939414901bbfd71e2b2964e3772f13835a83146"

  url "https://github.com/blueprint-freespeech/ricochet-refresh/releases/download/v#{version}-release/ricochet-refresh-#{version}-macos-#{arch}.dmg"
  name "Ricochet Refresh"
  desc "Private and anonymous instant messaging over tor"
  homepage "https://www.ricochetrefresh.net/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+[a-z]?)(?:[._-]release)?$/i)
    strategy :github_latest
  end

  # The container is incorrectly detected as a generic archive
  depends_on :macos
  container type: :dmg

  app "Ricochet Refresh.app"

  zap trash: "~/Library/Application Support/Ricochet-Refresh"
end
