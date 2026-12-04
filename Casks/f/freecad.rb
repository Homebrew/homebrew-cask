cask "freecad" do
  platform = nil

  version "26.3"

  on_macos do
    on_arm do
      on_sonoma :or_older do
        platform = "macOS11-arm64"

        sha256 "3b296b443528135074378be6fea5ed7c69d507e9bb6f3605eeeae6163b550ce8"
      end
      on_sequoia :or_newer do
        platform = "macOS15-arm64"

        sha256 "ae6e50eac61e826b7beb48502f612f7ab7b28c0306a79f4e6c9625f047dfbb42"
      end
    end
    on_intel do
      platform = "macOS10-x86_64"

      sha256 "77a6b4b424a71227ed71fc09c05acb9f7becdd08df55fee8d2792cadb667d00b"
    end

    url "https://github.com/FreeCAD/FreeCAD/releases/download/#{version}/FreeCAD_#{version}-#{platform}.dmg"

    app "FreeCAD.app"

    zap trash: [
      "~/Library/Application Support/FreeCAD",
      "~/Library/Caches/FreeCAD",
      "~/Library/Preferences/com.freecad.FreeCAD.plist",
      "~/Library/Preferences/FreeCAD",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    sha256 arm64_linux:  "6615a77b55c613bb5b9faeff87c37ef74cd6c67458b3c2af619fa1ebdfe8c181",
           x86_64_linux: "e2028091b1e4168ce75f62f49e9a6694932f7865911a712efed1368ee96c39b2"

    url "https://github.com/FreeCAD/FreeCAD/releases/download/#{version}/FreeCAD_#{version}-Linux-#{arch}.AppImage"

    app_image "FreeCAD_#{version}-Linux-#{arch}.AppImage", target: "FreeCAD.AppImage"

    zap trash: [
      "~/.cache/FreeCAD",
      "~/.config/FreeCAD",
      "~/.local/share/FreeCAD",
    ]
  end

  name "FreeCAD"
  desc "3D parametric modeller"
  homepage "https://www.freecad.org/"

  # Upstream uses GitHub releases to indicate that a version is released
  # (there's also sometimes a notable gap between when the release is created
  # and the homepage is updated), so the `GithubLatest` strategy is necessary.
  livecheck do
    url :url
    strategy :github_latest
  end
end
