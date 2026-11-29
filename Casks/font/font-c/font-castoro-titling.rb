cask "font-castoro-titling" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/castorotitling/CastoroTitling-Regular.ttf"
  name "Castoro Titling"
  desc "Transitional serif display typeface by Tiro Typeworks and John Hudson"
  homepage "https://fonts.google.com/specimen/Castoro+Titling"

  font "CastoroTitling-Regular.ttf"

  zap :not_required
end
