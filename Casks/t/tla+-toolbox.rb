cask "tla+-toolbox" do
  version "1.8.0"
  sha256 "9835220d7f07159eacb75488487954454c897d2d47062169c0039ce67ff2114e"

  url "https://github.com/tlaplus/tlaplus/releases/download/v#{version}/TLAToolbox-#{version}-macosx.cocoa.x86_64.zip"
  name "TLA+ Toolbox"
  desc "IDE for TLA+"
  homepage "https://lamport.azurewebsites.net/tla/toolbox.html"

  # Not every GitHub release provides a file for macOS, so we check multiple
  # recent releases instead of only the "latest" release.
  livecheck do
    url :url
    regex(/^TLAToolbox[._-]v?(\d+(?:\.\d+)+)[._-]macosx[._-]cocoa[._-]x86_64\.(?:dmg|pkg|zip)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  depends_on :macos

  app "TLA+ Toolbox.app"

  uninstall quit: "org.lamport.tla.toolbox.product.product"

  zap trash: [
    "~/.tlaplus",
    "~/Library/Preferences/org.lamport.tla.toolbox.product.product.plist",
    "~/Library/Saved Application State/org.lamport.tla.toolbox.product.product.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
