cask "font-chathura" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/chathura"
  name "Chathura"
  desc "Squarish sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Chathura"

  font "Chathura-Bold.ttf"
  font "Chathura-ExtraBold.ttf"
  font "Chathura-Light.ttf"
  font "Chathura-Regular.ttf"
  font "Chathura-Thin.ttf"

  zap :not_required
end
