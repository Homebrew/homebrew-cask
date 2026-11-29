cask "font-newsreader" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/newsreader"
  name "Newsreader"
  desc "Transitional serif typeface with variable weight and optical size"
  homepage "https://fonts.google.com/specimen/Newsreader"

  font "Newsreader-Italic[opsz,wght].ttf"
  font "Newsreader[opsz,wght].ttf"

  zap :not_required
end
