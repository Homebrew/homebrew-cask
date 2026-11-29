cask "font-keania-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/keaniaone/KeaniaOne-Regular.ttf"
  name "Keania One"
  desc "Stencil typeface by Julia Petretta"
  homepage "https://fonts.google.com/specimen/Keania+One"

  font "KeaniaOne-Regular.ttf"

  zap :not_required
end
