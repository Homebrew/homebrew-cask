cask "font-patrick-hand-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/patrickhandsc/PatrickHandSC-Regular.ttf"
  name "Patrick Hand SC"
  desc "Upright script typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Patrick+Hand+SC"

  font "PatrickHandSC-Regular.ttf"

  zap :not_required
end
