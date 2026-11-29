cask "font-bukyvede-bold" do
  version :latest
  sha256 :no_check

  url "https://kodeks.de/AKSL/media/BukyVede-Bold.ttf"
  name "BukyVede Bold"
  desc "Typeface for historical Cyrillic and Glagolitic in bold"
  homepage "https://kodeks.de/AKSL/Schrift/BukyVede.htm"

  font "BukyVede-Bold.ttf"

  zap :not_required
end
