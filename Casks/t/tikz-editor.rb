cask "tikz-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.1"
  sha256 arm:   "a1c244a78d30cf21a8bf3ad63a2f0eb6064b587f3e83d244f7006e7b87cdaaee",
         intel: "effd0929b86ac22ebf09615eba353dd3773dfb88da581a00232a2aa988c93a93"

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
