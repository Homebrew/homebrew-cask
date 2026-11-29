cask "font-asimovian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/asimovian/Asimovian-Regular.ttf"
  name "Asimovian"
  desc "Squarish sans serif typeface by Carolina Short"
  homepage "https://fonts.google.com/specimen/Asimovian"

  font "Asimovian-Regular.ttf"

  zap :not_required
end
