cask "font-google-sans-gurage" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/googlesansgurage"
  name "Google Sans Gurage"
  desc "Sans serif typeface for Ethiopic and Latin"
  homepage "https://github.com/google/fonts/tree/main/ofl/googlesansgurage"

  font "GoogleSansGurage-Italic[opsz,wght].ttf"
  font "GoogleSansGurage[opsz,wght].ttf"

  zap :not_required
end
