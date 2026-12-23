cask "font-noto-sans-avestan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansavestan/NotoSansAvestan-Regular.ttf"
  name "Noto Sans Avestan"
  desc "Sans serif typeface for Avestan"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Avestan"

  font "NotoSansAvestan-Regular.ttf"

  zap :not_required
end
