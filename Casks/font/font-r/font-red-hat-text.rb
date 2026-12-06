cask "font-red-hat-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/redhattext"
  name "Red Hat Text"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Red+Hat+Text"

  font "RedHatText-Italic[wght].ttf"
  font "RedHatText[wght].ttf"

  zap :not_required
end
