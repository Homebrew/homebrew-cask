cask "font-tauri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tauri/Tauri-Regular.ttf"
  name "Tauri"
  desc "Humanist sans serif typeface by Yvonne Schüttler"
  homepage "https://fonts.google.com/specimen/Tauri"

  font "Tauri-Regular.ttf"

  zap :not_required
end
