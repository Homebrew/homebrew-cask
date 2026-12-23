cask "font-ruthie" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ruthie/Ruthie-Regular.ttf"
  name "Ruthie"
  desc "Calligraphic script with ornate capital letters"
  homepage "https://fonts.google.com/specimen/Ruthie"

  font "Ruthie-Regular.ttf"

  zap :not_required
end
