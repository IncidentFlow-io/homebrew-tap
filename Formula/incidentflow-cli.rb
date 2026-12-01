class IncidentflowCli < Formula
  desc "Install and manage the IncidentFlow Kubernetes Agent"
  homepage "https://docs.incidentflow.io/docs/cli"

  # Prebuilt binaries from the GitHub Release (built and attested by
  # incidentflow-cli/.github/workflows/release.yml), so installing needs no Go
  # toolchain and no compile step. The release workflow rewrites this block.
  on_macos do
    on_arm do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.2/incidentflow_0.1.2_darwin_arm64.tar.gz"
      sha256 "6261b3111d40d62809959f75bc3dbb2209c7ae636609b50f4db09876d7550dfc"
    end
    on_intel do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.2/incidentflow_0.1.2_darwin_amd64.tar.gz"
      sha256 "e55c6da505d3db4ff296b02ba434a8e88f6c0d6830dcb9b4aa536f003a364357"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.2/incidentflow_0.1.2_linux_arm64.tar.gz"
      sha256 "0b98e19551db94e5340229802e292b74ceaa15194a4a7549335cc8b5eb6abe91"
    end
    on_intel do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.2/incidentflow_0.1.2_linux_amd64.tar.gz"
      sha256 "6a5332f8a2e7aea824787bdd7c568513a9a36b19ef38668ad89720914fa8d946"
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
