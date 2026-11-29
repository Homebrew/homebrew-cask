cask "font-gelasio" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gelasio"
  name "Gelasio"
  desc "Transitional serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Gelasio"

  font "Gelasio-Italic[wght].ttf"
  font "Gelasio[wght].ttf"

  zap :not_required
end
