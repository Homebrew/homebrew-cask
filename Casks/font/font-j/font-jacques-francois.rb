cask "font-jacques-francois" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquesfrancois/JacquesFrancois-Regular.ttf"
  name "Jacques Francois"
  desc "Transitional serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Jacques+Francois"

  font "JacquesFrancois-Regular.ttf"

  zap :not_required
end
