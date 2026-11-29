cask "font-bpmf-iansui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bpmfiansui/BpmfIansui-Regular.ttf"
  name "Bpmf Iansui"
  desc "Traditional Chinese handwriting typeface annotated with Bopomofo pronunciations"
  homepage "https://fonts.google.com/specimen/Bpmf+Iansui"

  font "BpmfIansui-Regular.ttf"

  zap :not_required
end
