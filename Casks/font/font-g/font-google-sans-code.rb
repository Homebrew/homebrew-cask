cask "font-google-sans-code" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/googlesanscode"
  name "Google Sans Code"
  desc "Monospaced typeface designed for writing and reading code"
  homepage "https://fonts.google.com/specimen/Google+Sans+Code"

  font "GoogleSansCode-Italic[wght].ttf"
  font "GoogleSansCode[wght].ttf"

  zap :not_required
end
