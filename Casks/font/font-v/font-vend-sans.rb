cask "font-vend-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/vendsans"
  name "Vend Sans"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Vend+Sans"

  font "VendSans-Italic[wght].ttf"
  font "VendSans[wght].ttf"

  zap :not_required
end
