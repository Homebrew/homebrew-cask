cask "font-vidaloka" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vidaloka/Vidaloka-Regular.ttf"
  name "Vidaloka"
  desc "Didone serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Vidaloka"

  font "Vidaloka-Regular.ttf"

  zap :not_required
end
