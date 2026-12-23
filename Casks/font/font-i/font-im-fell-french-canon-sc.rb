cask "font-im-fell-french-canon-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imfellfrenchcanonsc/IMFeFCsc28P.ttf"
  name "IM Fell French Canon SC"
  desc "Small capitals based on the French Canon size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+French+Canon+SC"

  font "IMFeFCsc28P.ttf"

  zap :not_required
end
