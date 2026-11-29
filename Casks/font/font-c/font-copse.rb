cask "font-copse" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/copse/Copse-Regular.ttf"
  name "Copse"
  desc "Humanist slab serif typeface by Dan Rhatigan"
  homepage "https://fonts.google.com/specimen/Copse"

  font "Copse-Regular.ttf"

  zap :not_required
end
