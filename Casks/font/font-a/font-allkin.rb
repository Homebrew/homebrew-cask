cask "font-allkin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/allkin/Allkin-Regular.ttf"
  name "Allkin"
  desc "Display typeface by Monotype"
  homepage "https://fonts.google.com/specimen/Allkin"

  font "Allkin-Regular.ttf"

  zap :not_required
end
