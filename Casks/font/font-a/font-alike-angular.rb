cask "font-alike-angular" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alikeangular/AlikeAngular-Regular.ttf"
  name "Alike Angular"
  desc "Old-style serif typeface by Sveta Sebyakina and Cyreal"
  homepage "https://fonts.google.com/specimen/Alike+Angular"

  font "AlikeAngular-Regular.ttf"

  zap :not_required
end
