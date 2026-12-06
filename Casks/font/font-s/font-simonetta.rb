cask "font-simonetta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/simonetta"
  name "Simonetta"
  desc "Venetian serif display typeface by Brownfox"
  homepage "https://fonts.google.com/specimen/Simonetta"

  font "Simonetta-Black.ttf"
  font "Simonetta-BlackItalic.ttf"
  font "Simonetta-Italic.ttf"
  font "Simonetta-Regular.ttf"

  zap :not_required
end
