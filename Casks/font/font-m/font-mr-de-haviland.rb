cask "font-mr-de-haviland" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mrdehaviland/MrDeHaviland-Regular.ttf"
  name "Mr De Haviland"
  desc "Handwritten typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Mr+De+Haviland"

  font "MrDeHaviland-Regular.ttf"

  zap :not_required
end
