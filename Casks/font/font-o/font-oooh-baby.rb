cask "font-oooh-baby" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ooohbaby/OoohBaby-Regular.ttf"
  name "Oooh Baby"
  desc "Informal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Oooh+Baby"

  font "OoohBaby-Regular.ttf"

  zap :not_required
end
