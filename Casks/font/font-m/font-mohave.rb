cask "font-mohave" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mohave"
  name "Mohave"
  desc "Squarish sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Mohave"

  font "Mohave-Italic[wght].ttf"
  font "Mohave[wght].ttf"

  zap :not_required
end
