cask "font-im-fell-dw-pica-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imfelldwpicasc/IMFePIsc28P.ttf"
  name "IM Fell DW Pica SC"
  desc "Small capitals based on the De Walpergen Pica size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+DW+Pica+SC"

  font "IMFePIsc28P.ttf"

  zap :not_required
end
