cask "astro-editor" do
  os macos: "universal", linux: "amd64"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.2.3"
  sha256 arm:          "955ff7bbab2987c9a98d700826ce1c790fdd008fdc6a77222a124e1d51dd7eff",
         intel:        "955ff7bbab2987c9a98d700826ce1c790fdd008fdc6a77222a124e1d51dd7eff",
         x86_64_linux: "4b9eb7d2b469a1a053f18dd41d7724f0c1479ca061860a8aa6cb0d9c857ad73d"

  on_macos do
    depends_on macos: :monterey

    app "Astro Editor.app"

    zap trash: [
      "~/Library/Application Support/is.danny.astroeditor",
      "~/Library/Caches/is.danny.astroeditor",
      "~/Library/Logs/is.danny.astroeditor",
      "~/Library/WebKit/is.danny.astroeditor",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Astro.Editor_#{version}_amd64.AppImage", target: "AstroEditor.AppImage"

    zap trash: "~/.local/share/is.danny.astroeditor"
  end

  url "https://github.com/dannysmith/astro-editor/releases/download/v#{version}/Astro.Editor_#{version}_#{os}.#{url_end}"
  name "Astro Editor"
  desc "Markdown editor for Astro content collections"
  homepage "https://astroeditor.danny.is/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
