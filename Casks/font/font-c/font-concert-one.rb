cask "font-concert-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/concertone/ConcertOne-Regular.ttf"
  name "Concert One"
  desc "Grotesque sans serif display typeface by Johan Kallas and Mihkel Virkus"
  homepage "https://fonts.google.com/specimen/Concert+One"

  font "ConcertOne-Regular.ttf"

  zap :not_required
end
