cask "font-ropa-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ropasans"
  name "Ropa Sans"
  desc "Humanist sans serif typeface by Botjo Nikoltchev"
  homepage "https://fonts.google.com/specimen/Ropa+Sans"

  font "RopaSans-Italic.ttf"
  font "RopaSans-Regular.ttf"

  zap :not_required
end
