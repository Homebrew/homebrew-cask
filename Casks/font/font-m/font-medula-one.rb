cask "font-medula-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/medulaone/MedulaOne-Regular.ttf"
  name "Medula One"
  desc "Blackletter typeface by LatinoType"
  homepage "https://fonts.google.com/specimen/Medula+One"

  font "MedulaOne-Regular.ttf"

  zap :not_required
end
