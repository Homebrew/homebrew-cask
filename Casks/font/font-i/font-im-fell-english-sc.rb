cask "font-im-fell-english-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imfellenglishsc/IMFeENsc28P.ttf"
  name "IM Fell English SC"
  desc "Small capitals based on the English size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+English+SC"

  font "IMFeENsc28P.ttf"

  zap :not_required
end
