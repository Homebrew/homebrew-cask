cask "kubetail-app" do
  version "0.1.1"
  sha256 "d3b7bd6491029b9fb8cff6afc74aa4358ec72fce8763e1e87f7a5e04d8e487d1"

  url "https://github.com/kubetail-org/kubetail/releases/download/desktop%2Fv#{version}/kubetail-desktop-#{version}-darwin-universal.dmg"
  name "Kubetail"
  desc "AI-first monitoring and troubleshooting app for Kubernetes"
  homepage "https://www.kubetail.com/"

  livecheck do
    url :url
    regex(%r{^desktop/v?(\d+(?:\.\d+)+)$}i)
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Kubetail.app"

  zap trash: [
    "~/Library/Application Support/Kubetail",
    "~/Library/Caches/com.kubetail.desktop",
    "~/Library/Caches/Kubetail",
    "~/Library/Logs/Kubetail",
    "~/Library/WebKit/com.kubetail.desktop",
  ]
end
