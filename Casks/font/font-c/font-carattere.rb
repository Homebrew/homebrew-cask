cask "font-carattere" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/carattere/Carattere-Regular.ttf"
  name "Carattere"
  desc "Italic calligraphic typeface for invitations and formal lettering"
  homepage "https://fonts.google.com/specimen/Carattere"

  font "Carattere-Regular.ttf"

  zap :not_required
end
