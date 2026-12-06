cask "font-im-fell-dw-pica" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/imfelldwpica"
  name "IM Fell DW Pica"
  desc "Serif text face based on the De Walpergen Pica size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+DW+Pica"

  font "IMFePIit28P.ttf"
  font "IMFePIrm28P.ttf"

  zap :not_required
end
