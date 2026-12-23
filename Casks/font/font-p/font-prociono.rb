cask "font-prociono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/prociono/Prociono-Regular.ttf"
  name "Prociono"
  desc "Serif typeface by Barry Schwartz"
  homepage "https://fonts.google.com/specimen/Prociono"

  font "Prociono-Regular.ttf"

  zap :not_required
end
