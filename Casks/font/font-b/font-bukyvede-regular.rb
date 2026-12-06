cask "font-bukyvede-regular" do
  version :latest
  sha256 :no_check

  url "https://kodeks.de/AKSL/media/BukyVede-Regular.ttf"
  name "BukyVede Regular"
  desc "Typeface for historical Cyrillic and Glagolitic in regular"
  homepage "https://kodeks.de/AKSL/Schrift/BukyVede.htm"

  font "BukyVede-Regular.ttf"

  zap :not_required
end
