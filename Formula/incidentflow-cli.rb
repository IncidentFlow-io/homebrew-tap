class IncidentflowCli < Formula
  desc "Install and manage the IncidentFlow Kubernetes Agent"
  homepage "https://docs.incidentflow.io/docs/cli"

  # Prebuilt binaries from the GitHub Release (built and attested by
  # incidentflow-cli/.github/workflows/release.yml), so installing needs no Go
  # toolchain and no compile step. The release workflow rewrites this block.
  on_macos do
    on_arm do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.1/incidentflow_0.1.1_darwin_arm64.tar.gz"
      sha256 "3d0b51a2bfff4bcb9f27389643415c0f24360611d89789e8953e410a0cce843d"
    end
    on_intel do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.1/incidentflow_0.1.1_darwin_amd64.tar.gz"
      sha256 "19dd76468c07bfe7522ed721ad5d46093aaf1034db270807a56c3a314bcb1a0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.1/incidentflow_0.1.1_linux_arm64.tar.gz"
      sha256 "acdc397297f0ae44cce93b36db30e14d68d46543c614fde983773b1d284f4c9d"
    end
    on_intel do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.1/incidentflow_0.1.1_linux_amd64.tar.gz"
      sha256 "2ab220fac92486f3280442f1c050f02159f8a4a27a97db30e1ae0fef4ad70bcb"
    end
  end

  def install
    bin.install "incidentflow"
    generate_completions_from_executable(bin/"incidentflow", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/incidentflow --version")
    assert_match "Manage Kubernetes clusters",
                 shell_output("#{bin}/incidentflow cluster --help")
  end
end
