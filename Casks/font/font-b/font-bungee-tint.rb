cask "font-bungee-tint" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bungeetint/BungeeTint-Regular.ttf"
  name "Bungee Tint"
  desc "Colour display typeface with tinted highlights on block letters"
  homepage "https://fonts.google.com/specimen/Bungee+Tint"

  font "BungeeTint-Regular.ttf"

  zap :not_required
end
