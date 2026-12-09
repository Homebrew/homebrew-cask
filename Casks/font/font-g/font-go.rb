cask "font-go" do
  version "0.49.0"
  sha256 "3ddeae13e806904cab5db3695110a634a2245b7b76c5db862f775a2da9c16d6f"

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
