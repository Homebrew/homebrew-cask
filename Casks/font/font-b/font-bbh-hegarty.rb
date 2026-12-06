cask "font-bbh-hegarty" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bbhhegarty/BBHHegarty-Regular.ttf"
  name "BBH Hegarty"
  desc "Grotesque sans serif typeface by Studio DRAMA"
  homepage "https://fonts.google.com/specimen/BBH+Hegarty"

  font "BBHHegarty-Regular.ttf"

  zap :not_required
end
