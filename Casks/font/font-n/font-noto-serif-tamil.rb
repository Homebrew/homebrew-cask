cask "font-noto-serif-tamil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/notoseriftamil"
  name "Noto Serif Tamil"
  desc "Serif typeface for Tamil"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Tamil"

  font "NotoSerifTamil-Italic[wdth,wght].ttf"
  font "NotoSerifTamil[wdth,wght].ttf"

  zap :not_required
end
