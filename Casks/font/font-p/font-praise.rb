cask "font-praise" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/praise/Praise-Regular.ttf"
  name "Praise"
  desc "Script typeface with alternate forms for joined and unjoined lettering"
  homepage "https://fonts.google.com/specimen/Praise"

  font "Praise-Regular.ttf"

  zap :not_required
end
