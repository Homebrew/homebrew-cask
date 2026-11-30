cask "font-noto-sans-psalter-pahlavi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanspsalterpahlavi/NotoSansPsalterPahlavi-Regular.ttf"
  name "Noto Sans Psalter Pahlavi"
  desc "Sans serif typeface for Psalter Pahlavi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Psalter+Pahlavi"

  font "NotoSansPsalterPahlavi-Regular.ttf"

  zap :not_required
end
