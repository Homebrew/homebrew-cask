cask "font-varela" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/varela/Varela-Regular.ttf"
  name "Varela"
  desc "Humanist sans serif typeface by Joe Prince"
  homepage "https://fonts.google.com/specimen/Varela"

  font "Varela-Regular.ttf"

  zap :not_required
end
