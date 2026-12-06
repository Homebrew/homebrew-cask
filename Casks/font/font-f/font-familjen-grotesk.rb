cask "font-familjen-grotesk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/familjengrotesk"
  name "Familjen Grotesk"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Familjen+Grotesk"

  font "FamiljenGrotesk-Italic[wght].ttf"
  font "FamiljenGrotesk[wght].ttf"

  zap :not_required
end
