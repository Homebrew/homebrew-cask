cask "font-ibarra-real-nova" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ibarrarealnova"
  name "Ibarra Real Nova"
  desc "Transitional serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Ibarra+Real+Nova"

  font "IbarraRealNova-Italic[wght].ttf"
  font "IbarraRealNova[wght].ttf"

  zap :not_required
end
