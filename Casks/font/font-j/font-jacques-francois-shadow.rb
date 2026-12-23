cask "font-jacques-francois-shadow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquesfrancoisshadow/JacquesFrancoisShadow-Regular.ttf"
  name "Jacques Francois Shadow"
  desc "Shaded display typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Jacques+Francois+Shadow"

  font "JacquesFrancoisShadow-Regular.ttf"

  zap :not_required
end
