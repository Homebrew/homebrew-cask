cask "font-bukyvede-italic" do
  version :latest
  sha256 :no_check

  url "https://kodeks.de/Downloads/BukyVede-Italic.ttf"
  name "BukyVede Italic"
  desc "Typeface for historical Cyrillic and Glagolitic in italic"
  homepage "https://kodeks.de/AKSL/Schrift/BukyVede.htm"

  font "BukyVede-Italic.ttf"

  zap :not_required
end
