cask "font-ysabeau-office" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ysabeauoffice"
  name "Ysabeau Office"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ysabeau+Office"

  font "YsabeauOffice-Italic[wght].ttf"
  font "YsabeauOffice[wght].ttf"

  zap :not_required
end
