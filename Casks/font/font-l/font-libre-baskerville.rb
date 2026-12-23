cask "font-libre-baskerville" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/librebaskerville"
  name "Libre Baskerville"
  desc "Transitional serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Libre+Baskerville"

  font "LibreBaskerville-Italic[wght].ttf"
  font "LibreBaskerville[wght].ttf"

  zap :not_required
end
