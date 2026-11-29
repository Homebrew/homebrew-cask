cask "font-holtwood-one-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/holtwoodonesc/HoltwoodOneSC-Regular.ttf"
  name "Holtwood One SC"
  desc "Transitional serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Holtwood+One+SC"

  font "HoltwoodOneSC-Regular.ttf"

  zap :not_required
end
