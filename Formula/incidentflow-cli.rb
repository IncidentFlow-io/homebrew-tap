class IncidentflowCli < Formula
  desc "Install and manage the IncidentFlow Kubernetes Agent"
  homepage "https://docs.incidentflow.io/docs/cli"

  # Prebuilt binaries from the GitHub Release (built and attested by
  # incidentflow-cli/.github/workflows/release.yml), so installing needs no Go
  # toolchain and no compile step. The release workflow rewrites this block.
  on_macos do
    on_arm do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.3/incidentflow_0.1.3_darwin_arm64.tar.gz"
      sha256 "8602e6acb9fbece7bd2bde70578e7a8b1c2afe41ef74eeaaa58d79bf29cf1b62"
    end
    on_intel do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.3/incidentflow_0.1.3_darwin_amd64.tar.gz"
      sha256 "b5f2db86aea0161df6ebf060c303331cc620e9b559b8ed27de371ef090ffd3e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.3/incidentflow_0.1.3_linux_arm64.tar.gz"
      sha256 "331b0170bc00c173ae302a4bf6be457bef32cc3f2a6d1cd40e65fd47cf2e3875"
    end
    on_intel do
      url "https://github.com/IncidentFlow-io/incidentflow-cli/releases/download/v0.1.3/incidentflow_0.1.3_linux_amd64.tar.gz"
      sha256 "19889c99e46cf3b1f70639fe36c12cca8a6f313774ffc5ccbf1977ccff84a9d2"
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
