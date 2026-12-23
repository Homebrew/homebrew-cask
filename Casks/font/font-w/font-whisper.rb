cask "font-whisper" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/whisper/Whisper-Regular.ttf"
  name "Whisper"
  desc "Slanted calligraphic typeface with angular strokes"
  homepage "https://fonts.google.com/specimen/Whisper"

  font "Whisper-Regular.ttf"

  zap :not_required
end
