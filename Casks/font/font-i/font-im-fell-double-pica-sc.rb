cask "font-im-fell-double-pica-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imfelldoublepicasc/IMFeDPsc28P.ttf"
  name "IM Fell Double Pica SC"
  desc "Small capitals based on the Double Pica size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+Double+Pica+SC"

  font "IMFeDPsc28P.ttf"

  zap :not_required
end
