cask "font-cabin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cabin"
  name "Cabin"
  desc "Humanist sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Cabin"

  font "Cabin-Italic[wdth,wght].ttf"
  font "Cabin[wdth,wght].ttf"

  zap :not_required
end
