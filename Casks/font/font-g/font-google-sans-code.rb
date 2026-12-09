cask "font-google-sans-code" do
  version "7.001"
  sha256 "eebba2a438882396e8530cad6d6cb80182b0afb6e9e0ad07b7340359a53ba2e9"

  url "https://github.com/googlefonts/googlesans-code/releases/download/v#{version}/GoogleSansCode-v#{version}.zip",
      verified: "github.com/googlefonts/googlesans-code/"
  name "Google Sans Code"
  desc "Monospaced typeface designed for writing and reading code"
  homepage "https://fonts.google.com/specimen/Google+Sans+Code"

  font "GoogleSansCode-Italic[MONO,wght].ttf"
  font "GoogleSansCode[MONO,wght].ttf"

  zap :not_required
end
