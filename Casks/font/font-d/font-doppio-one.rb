cask "font-doppio-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/doppioone/DoppioOne-Regular.ttf"
  name "Doppio One"
  desc "Humanist sans serif typeface by Szymon Celej"
  homepage "https://fonts.google.com/specimen/Doppio+One"

  font "DoppioOne-Regular.ttf"

  zap :not_required
end
