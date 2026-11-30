cask "font-average-mono" do
  version :latest
  sha256 :no_check

  url "https://fontlibrary.org/assets/downloads/average-mono/7e3ab639a72edd95bd08537df255440d/average-mono.zip"
  name "Average Mono"
  desc "Monospaced serif typeface"
  homepage "https://fontlibrary.org/en/font/average-mono"

  font "AverageMono/AverageMono.otf"
  font "AverageMono/AverageMonoBold.otf"
  font "AverageMono/AverageMonoBoldItalic.otf"
  font "AverageMono/AverageMonoItalic.otf"

  zap :not_required
end
