cask "font-museomoderno" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/museomoderno"
  name "MuseoModerno"
  desc "Geometric sans serif display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/MuseoModerno"

  font "MuseoModerno-Italic[wght].ttf"
  font "MuseoModerno[wght].ttf"

  zap :not_required
end
