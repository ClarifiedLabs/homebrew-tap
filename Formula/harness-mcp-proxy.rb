class HarnessMcpProxy < Formula
  desc "MCP proxy daemon and debug client for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.70.tar.gz"
  sha256 "902960b6d55ff24bd5fb1b11640fe76d126be5229fe60a2b0609bff1c16dbd0b"
  version "0.5.70"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.70"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "591db3b8ebf631516da629f22bf6e7d9ecc159b41b6f488778a1c4dfd9cc103b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b28c360445f30f23720c31f0f1a02402ad9003bccfb460b164ccdcd0650fab0c"
    sha256 cellar: :any,                 x86_64_linux: "e8dcdd70a62e92eb498cb98b56078cc7f203a347ac69d2a2ed91bd1515f9cbde"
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
