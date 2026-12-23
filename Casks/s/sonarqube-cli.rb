cask "sonarqube-cli" do
  arch arm: "arm64", intel: "x86-64"
  os macos: "macos", linux: "linux"

  version "1.15.0.19232"
  sha256 arm:          "3cf43359725533fa4691f3af853db96206348253b1db488f03bdc2e7a7da4fa2",
         arm64_linux:  "ab7c58f4a089d3b3e5ac1ee830dcb173598aa7a92f0f30407088a99b4a7389ff",
         x86_64_linux: "7cebae73d428e0cb6d6370e49d6cfb3be4a38c41fb8d1c5ddb3da1ccf3b3c08a"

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
