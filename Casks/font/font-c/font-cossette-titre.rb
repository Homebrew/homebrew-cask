cask "font-cossette-titre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cossettetitre"
  name "Cossette Titre"
  desc "Grotesque sans serif typeface by Cossette"
  homepage "https://fonts.google.com/specimen/Cossette+Titre"

  font "CossetteTitre-Bold.ttf"
  font "CossetteTitre-Regular.ttf"

  zap :not_required
end
