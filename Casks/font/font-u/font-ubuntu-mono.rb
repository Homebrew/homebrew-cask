cask "font-ubuntu-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ufl/ubuntumono"
  name "Ubuntu Mono"
  desc "Monospaced typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ubuntu+Mono"

  font "UbuntuMono-Bold.ttf"
  font "UbuntuMono-BoldItalic.ttf"
  font "UbuntuMono-Italic.ttf"
  font "UbuntuMono-Regular.ttf"

  zap :not_required
end
