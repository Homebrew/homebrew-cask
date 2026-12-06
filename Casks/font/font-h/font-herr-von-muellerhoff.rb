cask "font-herr-von-muellerhoff" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/herrvonmuellerhoff/HerrVonMuellerhoff-Regular.ttf"
  name "Herr Von Muellerhoff"
  desc "Formal script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Herr+Von+Muellerhoff"

  font "HerrVonMuellerhoff-Regular.ttf"

  zap :not_required
end
