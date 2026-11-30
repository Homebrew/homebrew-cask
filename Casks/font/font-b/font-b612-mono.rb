cask "font-b612-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/b612mono"
  name "B612 Mono"
  desc "Monospaced typeface designed for aircraft cockpit displays"
  homepage "https://fonts.google.com/specimen/B612+Mono"

  font "B612Mono-Bold.ttf"
  font "B612Mono-BoldItalic.ttf"
  font "B612Mono-Italic.ttf"
  font "B612Mono-Regular.ttf"

  zap :not_required
end
