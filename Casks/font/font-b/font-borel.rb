cask "font-borel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/borel/Borel-Regular.ttf"
  name "Borel"
  desc "Upright script typeface by Rosalie Wagner"
  homepage "https://fonts.google.com/specimen/Borel"

  font "Borel-Regular.ttf"

  zap :not_required
end
