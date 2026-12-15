class HarnessMcpProxy < Formula
  desc "MCP proxy daemon and debug client for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.72.tar.gz"
  sha256 "b80bbeb1bdce8cbeddcc906d97254401543207ac768dc857ae27b9646b62c6d6"
  version "0.5.72"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.72"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "cadb809f11d2ba51f0d9c166e1e4d0c677fbeac02ef6cd7d7721ad1c903e6071"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "9e08f6430c85622207a41bf32bd5017e87e58b7a6f48183cae22534fc05d5c5f"
    sha256 cellar: :any,                 x86_64_linux: "87e3b87781638d89c485d76d2add0e1ec9e3efe502bfd601026e0aae756b10a1"
  end

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = %W[
      -s -w
      -X harness/internal/buildinfo.Version=v#{version}
    ]
    system "go", "build", "-trimpath", "-ldflags", ldflags.join(" "), "-o", bin/"harness-mcp-proxy", "./cmd/harness-mcp-proxy"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "harness-mcp-proxy v#{version}", shell_output("#{bin}/harness-mcp-proxy --version")
  end
end
