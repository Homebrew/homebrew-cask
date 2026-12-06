cask "font-pinyon-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pinyonscript/PinyonScript-Regular.ttf"
  name "Pinyon Script"
  desc "Formal script typeface by Nicole Fally"
  homepage "https://fonts.google.com/specimen/Pinyon+Script"

  font "PinyonScript-Regular.ttf"

  zap :not_required
end
