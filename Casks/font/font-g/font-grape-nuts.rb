cask "font-grape-nuts" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/grapenuts/GrapeNuts-Regular.ttf"
  name "Grape Nuts"
  desc "Casual handwritten typeface for short passages of text"
  homepage "https://fonts.google.com/specimen/Grape+Nuts"

  font "GrapeNuts-Regular.ttf"

  zap :not_required
end
