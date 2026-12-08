cask "sonarqube-cli" do
  arch arm: "arm64", intel: "x86-64"
  os macos: "macos", linux: "linux"

  version "1.14.0.18819"
  sha256 arm:          "f00425124606f6b4e8244d536e070f0bbcec1ec34c4c8660c7d29d1f3c2e627b",
         arm64_linux:  "391b534b78fd935b793079adef874ce430b44cf7f9474eadc70c967196331ad0",
         x86_64_linux: "c53b6db72af2386554a670f4f6dcf84b44a7e797c16bad1684bf25445e6458cd"

  on_macos do
    depends_on arch: :arm64
  end

  artifact = "sonarqube-cli-#{version}-#{os}-#{arch}.bin"

  url "https://binaries.sonarsource.com/Distribution/sonarqube-cli/#{version}/#{os}/#{artifact}"
  name "SonarQube CLI"
  desc "Code quality and security for terminal workflows, scripts, and AI agents"
  homepage "https://www.sonarsource.com/sonarqube/cli/"

  livecheck do
    url "https://binaries.sonarsource.com/Distribution/sonarqube-cli/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary artifact, target: "sonar"

  zap script: {
    executable:   artifact,
    args:         ["system", "reset", "--force"],
    must_succeed: false,
  }
end
