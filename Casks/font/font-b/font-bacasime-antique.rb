cask "font-bacasime-antique" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bacasimeantique/BacasimeAntique-Regular.ttf"
  name "Bacasime Antique"
  desc "Transitional serif typeface"
  homepage "https://fonts.google.com/specimen/Bacasime+Antique"

  font "BacasimeAntique-Regular.ttf"

  zap :not_required
end
