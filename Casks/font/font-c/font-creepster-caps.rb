cask "font-creepster-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/creepstercaps/CreepsterCaps-Regular.ttf"
  name "Creepster Caps"
  desc "Horror display typeface with uppercase lettering"
  homepage "https://fonts.google.com/specimen/Creepster+Caps"

  font "CreepsterCaps-Regular.ttf"

  zap :not_required
end
