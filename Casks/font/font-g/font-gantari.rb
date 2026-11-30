cask "font-gantari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gantari"
  name "Gantari"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Gantari"

  font "Gantari-Italic[wght].ttf"
  font "Gantari[wght].ttf"

  zap :not_required
end
