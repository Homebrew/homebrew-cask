cask "font-teachers" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/teachers"
  name "Teachers"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Teachers"

  font "Teachers-Italic[wght].ttf"
  font "Teachers[wght].ttf"

  zap :not_required
end
