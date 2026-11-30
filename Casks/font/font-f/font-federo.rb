cask "font-federo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/federo/Federo-Regular.ttf"
  name "Federo"
  desc "Sans serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Federo"

  font "Federo-Regular.ttf"

  zap :not_required
end
