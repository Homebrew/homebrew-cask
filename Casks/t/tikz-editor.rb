cask "tikz-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "24d0d4fadde4fc53699fd0d583a22cc57647267e39242c9b42f234ffe8a84c2c",
         intel: "f868c7de8829bc584762e0b94b0f4093f1304e797aed19e3cc6873f98af25136"

  url "https://github.com/DominikPeters/tikz-editor/releases/download/app-v#{version}/TikZ.Editor_#{version}_#{arch}.dmg"
  name "TikZ Editor"
  desc "WYSIWYG editor for TikZ diagrams in LaTeX"
  homepage "https://tikz.dev/editor/"

  auto_updates true
  depends_on :macos

  app "TikZ Editor.app"

  zap trash: [
    "~/Library/Application Support/com.tikz.editor",
    "~/Library/Caches/com.tikz.editor",
    "~/Library/Preferences/com.tikz.editor.plist",
    "~/Library/WebKit/com.tikz.editor",
  ]
end
