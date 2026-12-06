cask "font-libre-bodoni" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/librebodoni"
  name "Libre Bodoni"
  desc "Didone serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Libre+Bodoni"

  font "LibreBodoni-Italic[wght].ttf"
  font "LibreBodoni[wght].ttf"

  zap :not_required
end
