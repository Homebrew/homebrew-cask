cask "font-im-fell-french-canon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/imfellfrenchcanon"
  name "IM Fell French Canon"
  desc "Serif text face based on the French Canon size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+French+Canon"

  font "IMFeFCit28P.ttf"
  font "IMFeFCrm28P.ttf"

  zap :not_required
end
