cask "font-saira" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/saira"
  name "Saira"
  desc "Squarish sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Saira"

  font "Saira-Italic[wdth,wght].ttf"
  font "Saira[wdth,wght].ttf"

  zap :not_required
end
