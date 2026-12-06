cask "font-montaga" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/montaga/Montaga-Regular.ttf"
  name "Montaga"
  desc "Venetian serif typeface by Alejandra Rodriguez"
  homepage "https://fonts.google.com/specimen/Montaga"

  font "Montaga-Regular.ttf"

  zap :not_required
end
