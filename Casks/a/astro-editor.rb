cask "astro-editor" do
  os macos: "universal", linux: "amd64"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.2.2"
  sha256 arm:          "f3d457f103df4e14d2fcff2a6a833898b8c359f4cec5a60db396a3a1b6195881",
         intel:        "f3d457f103df4e14d2fcff2a6a833898b8c359f4cec5a60db396a3a1b6195881",
         x86_64_linux: "165b4cfc90771401fe2fbcfc6ccd494fe95714fe3f7dea5e2e976fdb1cf70d52"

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
