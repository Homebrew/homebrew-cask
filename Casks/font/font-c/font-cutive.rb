cask "font-cutive" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cutive/Cutive-Regular.ttf"
  name "Cutive"
  desc "Clarendon-style slab serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Cutive"

  font "Cutive-Regular.ttf"

  zap :not_required
end
