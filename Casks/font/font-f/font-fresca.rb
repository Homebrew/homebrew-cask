cask "font-fresca" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fresca/Fresca-Regular.ttf"
  name "Fresca"
  desc "Humanist sans serif typeface by Fontstage"
  homepage "https://fonts.google.com/specimen/Fresca"

  font "Fresca-Regular.ttf"

  zap :not_required
end
