cask "font-meie-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/meiescript/MeieScript-Regular.ttf"
  name "Meie Script"
  desc "Formal script typeface by Johan Kallas and Mihkel Virkus"
  homepage "https://fonts.google.com/specimen/Meie+Script"

  font "MeieScript-Regular.ttf"

  zap :not_required
end
