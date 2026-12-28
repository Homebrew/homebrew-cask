cask "stellarium" do
  on_big_sur :or_older do
    version "26.4"
    sha256 "f6d08ed9bc7c7272f237b78dd91eb299aac4ed9ef9c4b25a5e89f65eef2495e0"

    url "https://github.com/Stellarium/stellarium/releases/download/v#{version.major_minor}/Stellarium-#{version}-qt5-x86_64.zip"

    livecheck do
      url :url
      strategy :github_latest
    end
  end
  on_monterey :or_newer do
    version "26.4"
    sha256 "a4c117f020afc3754bb7ae8383c7c63719d01bca6c21841a8ee971d59c911c27"

    url "https://github.com/Stellarium/stellarium/releases/download/v#{version.major_minor}/Stellarium-#{version}-qt6-macOS.zip"

    livecheck do
      url :url
      strategy :github_latest
    end
  end
  on_macos do
    app "Stellarium.app"

    uninstall quit: "org.stellarium.Stellarium"

    zap trash: [
      "~/Library/Application Support/Stellarium",
      "~/Library/Caches/stellarium",
      "~/Library/Preferences/Stellarium",
    ]
  end
  on_linux do
    version "26.4"
    sha256 "d09846d39e2979e33152a962df5dbc3f61ceb796d25894831da71c8dc5606e1c"

    url "https://github.com/Stellarium/stellarium/releases/download/v#{version.major_minor}/Stellarium-#{version}-qt6-x86_64.AppImage"

    livecheck do
      url :url
      strategy :github_latest
    end

    depends_on arch: :x86_64

    app_image "Stellarium-#{version}-qt6-x86_64.AppImage", target: "Stellarium.AppImage"

    zap trash: "~/.stellarium"
  end

  name "Stellarium"
  desc "Tool to render realistic skies in real time on the screen"
  homepage "https://stellarium.org/"
end
