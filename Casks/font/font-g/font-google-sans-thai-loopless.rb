cask "font-google-sans-thai-loopless" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/googlesansthailoopless"
  name "Google Sans Thai Loopless"
  desc "Sans serif typeface for Thai and Latin"
  homepage "https://github.com/google/fonts/tree/main/ofl/googlesansthailoopless"

  font "GoogleSansThaiLoopless-Italic[opsz,wght].ttf"
  font "GoogleSansThaiLoopless[opsz,wght].ttf"

  zap :not_required
end
