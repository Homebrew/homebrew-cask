cask "font-palanquin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/palanquin"
  name "Palanquin"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Palanquin"

  font "Palanquin-Bold.ttf"
  font "Palanquin-ExtraLight.ttf"
  font "Palanquin-Light.ttf"
  font "Palanquin-Medium.ttf"
  font "Palanquin-Regular.ttf"
  font "Palanquin-SemiBold.ttf"
  font "Palanquin-Thin.ttf"

  zap :not_required
end
