cask "font-lovers-quarrel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/loversquarrel/LoversQuarrel-Regular.ttf"
  name "Lovers Quarrel"
  desc "Formal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Lovers+Quarrel"

  font "LoversQuarrel-Regular.ttf"

  zap :not_required
end
