class IncidentflowCli < Formula
  desc "Install and manage the IncidentFlow Kubernetes Agent"
  homepage "https://docs.incidentflow.io/docs/cli"
  url "https://github.com/IncidentFlow-io/incidentflow-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "13d3462e402cd2986cced1170887bf5fcfa93146aabad05a8bcbaf58e14125bb"

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = "-s -w -X github.com/incidentflow/incidentflow-cli/internal/cli.Version=v#{version}"
    system "go", "build", "-trimpath", "-ldflags", ldflags,
           "-o", bin/"incidentflow", "./cmd/incidentflow"
    generate_completions_from_executable(bin/"incidentflow", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/incidentflow --version")
    assert_match "Manage Kubernetes clusters",
                 shell_output("#{bin}/incidentflow cluster --help")
  end
end
