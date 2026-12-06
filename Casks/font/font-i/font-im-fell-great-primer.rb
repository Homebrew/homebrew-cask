cask "font-im-fell-great-primer" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/imfellgreatprimer"
  name "IM Fell Great Primer"
  desc "Serif text face based on the Great Primer size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+Great+Primer"

  font "IMFeGPit28P.ttf"
  font "IMFeGPrm28P.ttf"

  zap :not_required
end
