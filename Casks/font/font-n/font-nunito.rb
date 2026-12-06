cask "font-nunito" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/nunito"
  name "Nunito"
  desc "Rounded sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Nunito"

  font "Nunito-Italic[wght].ttf"
  font "Nunito[wght].ttf"

  zap :not_required
end
