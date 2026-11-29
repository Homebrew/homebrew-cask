cask "font-dynalight" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dynalight/Dynalight-Regular.ttf"
  name "Dynalight"
  desc "Formal script display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Dynalight"

  font "Dynalight-Regular.ttf"

  zap :not_required
end
