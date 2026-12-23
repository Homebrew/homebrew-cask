cask "font-google-sans-khmer-loopless" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/googlesanskhmerloopless"
  name "Google Sans Khmer Loopless"
  desc "Sans serif typeface for Khmer and Latin"
  homepage "https://github.com/google/fonts/tree/main/ofl/googlesanskhmerloopless"

  font "GoogleSansKhmerLoopless-Italic[opsz,wght].ttf"
  font "GoogleSansKhmerLoopless[opsz,wght].ttf"

  zap :not_required
end
