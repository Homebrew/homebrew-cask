cask "font-alike" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alike/Alike-Regular.ttf"
  name "Alike"
  desc "Old-style serif typeface by Sveta Sebyakina and Cyreal"
  homepage "https://fonts.google.com/specimen/Alike"

  font "Alike-Regular.ttf"

  zap :not_required
end
