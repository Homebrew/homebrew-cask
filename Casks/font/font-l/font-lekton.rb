cask "font-lekton" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lekton"
  name "Lekton"
  desc "Monospaced typeface by ISIA Urbino"
  homepage "https://fonts.google.com/specimen/Lekton"

  font "Lekton-Bold.ttf"
  font "Lekton-Italic.ttf"
  font "Lekton-Regular.ttf"

  zap :not_required
end
