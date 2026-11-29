cask "font-bonheur-royale" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bonheurroyale/BonheurRoyale-Regular.ttf"
  name "Bonheur Royale"
  desc "Calligraphic brush script with contrasting stroke weights"
  homepage "https://fonts.google.com/specimen/Bonheur+Royale"

  font "BonheurRoyale-Regular.ttf"

  zap :not_required
end
