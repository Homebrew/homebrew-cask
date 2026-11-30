cask "font-protest-guerrilla" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/protestguerrilla/ProtestGuerrilla-Regular.ttf"
  name "Protest Guerrilla"
  desc "Stencil typeface by Octavio Pardo"
  homepage "https://fonts.google.com/specimen/Protest+Guerrilla"

  font "ProtestGuerrilla-Regular.ttf"

  zap :not_required
end
