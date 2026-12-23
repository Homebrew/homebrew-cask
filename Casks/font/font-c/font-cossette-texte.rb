cask "font-cossette-texte" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cossettetexte"
  name "Cossette Texte"
  desc "Grotesque sans serif typeface by Cossette"
  homepage "https://fonts.google.com/specimen/Cossette+Texte"

  font "CossetteTexte-Bold.ttf"
  font "CossetteTexte-Regular.ttf"

  zap :not_required
end
