cask "font-ranga" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ranga"
  name "Ranga"
  desc "Brush script display typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Ranga"

  font "Ranga-Bold.ttf"
  font "Ranga-Regular.ttf"

  zap :not_required
end
