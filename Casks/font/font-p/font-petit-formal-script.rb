cask "font-petit-formal-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/petitformalscript/PetitFormalScript-Regular.ttf"
  name "Petit Formal Script"
  desc "Formal script typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Petit+Formal+Script"

  font "PetitFormalScript-Regular.ttf"

  zap :not_required
end
