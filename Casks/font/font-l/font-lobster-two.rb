cask "font-lobster-two" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lobstertwo"
  name "Lobster Two"
  desc "Display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Lobster+Two"

  font "LobsterTwo-Bold.ttf"
  font "LobsterTwo-BoldItalic.ttf"
  font "LobsterTwo-Italic.ttf"
  font "LobsterTwo-Regular.ttf"

  zap :not_required
end
