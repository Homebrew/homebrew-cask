cask "font-mulish" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mulish"
  name "Mulish"
  desc "Geometric sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Mulish"

  font "Mulish-Italic[wght].ttf"
  font "Mulish[wght].ttf"

  zap :not_required
end
