cask "font-sue-ellen-francisco" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sueellenfrancisco/SueEllenFrancisco-Regular.ttf"
  name "Sue Ellen Francisco"
  desc "Handwritten typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Sue+Ellen+Francisco"

  font "SueEllenFrancisco-Regular.ttf"

  zap :not_required
end
