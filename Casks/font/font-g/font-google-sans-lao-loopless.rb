cask "font-google-sans-lao-loopless" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/googlesanslaoloopless"
  name "Google Sans Lao Loopless"
  desc "Sans serif typeface for Lao and Latin"
  homepage "https://github.com/google/fonts/tree/main/ofl/googlesanslaoloopless"

  font "GoogleSansLaoLoopless-Italic[opsz,wght].ttf"
  font "GoogleSansLaoLoopless[opsz,wght].ttf"

  zap :not_required
end
