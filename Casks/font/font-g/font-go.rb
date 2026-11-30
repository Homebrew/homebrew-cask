cask "font-go" do
  version "0.48.0"
  sha256 "23d30f8c929ad063d897273b4094418a3d6a059f15192ea06ccd8b860b01dedc"

  url "https://github.com/golang/image/archive/refs/tags/v#{version}.tar.gz"
  name "Go"
  desc "Type family designed by Bigelow and Holmes for the Go project"
  homepage "https://go.dev/blog/go-fonts"

  font "image-#{version}/font/gofont/ttfs/Go-Bold-Italic.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Bold.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Italic.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Medium-Italic.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Medium.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Mono-Bold-Italic.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Mono-Bold.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Mono-Italic.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Mono.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Regular.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Smallcaps-Italic.ttf"
  font "image-#{version}/font/gofont/ttfs/Go-Smallcaps.ttf"

  zap :not_required
end
