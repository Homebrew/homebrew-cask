cask "contour" do
  arch arm: "arm", intel: "x86"

  sha256 arm:   "a55258e19c66551154a0869fdc9779e87b2ca2dd970486bd2b858c8fd616a1b5",
         intel: "fd560a5e58f55ac20cd0d440b136365428126ba6fac8edde69b4d36d98467c7e"

  on_arm do
    version "0.9.0,0.9.0.10351"

    depends_on macos: :ventura
  end
  on_intel do
    version "0.6.1.7494"

    disable! date: "2026-09-01", because: :fails_gatekeeper_check

    depends_on macos: :sonoma
  end

  full_version = version.csv.second || version

  url "https://github.com/contour-terminal/contour/releases/download/v#{version.csv.first}/contour-#{full_version}-macOS-#{arch}.dmg"
  name "Contour"
  desc "Terminal emulator"
  homepage "https://github.com/contour-terminal/contour/"

  # Not every GitHub release provides a file for macOS, so we check multiple
  # recent releases instead of only the "latest" release.
  livecheck do
    url :url
    regex(/^contour[._-]v?(\d+(?:\.\d+)+)[._-]macOS[._-]#{arch}\.(?:dmg|pkg|zip)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        tag = release["tag_name"][/^v?(\d+(?:\.\d+)+)$/i, 1]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          version = match[1]

          if tag == version
            version
          else
            "#{tag},#{version}"
          end
        end
      end.flatten
    end
  end

  app "contour.app"
  binary "#{appdir}/contour.app/Contents/MacOS/contour"
  binary "#{appdir}/contour.app/Contents/Resources/terminfo/63/contour",
         target: "#{ENV.fetch("TERMINFO", "~/.terminfo")}/63/contour"
  bash_completion "#{appdir}/contour.app/Contents/Resources/shell-integration/shell-integration.bash",
                  target: "contour"
  zsh_completion "#{appdir}/contour.app/Contents/Resources/shell-integration/shell-integration.zsh",
                 target: "_contour"
  fish_completion "#{appdir}/contour.app/Contents/Resources/shell-integration/shell-integration.fish",
                  target: "contour.fish"

  zap trash: [
    "~/.config/contour",
    "~/Library/Caches/contour",
  ]
end
