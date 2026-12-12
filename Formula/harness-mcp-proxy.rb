class HarnessMcpProxy < Formula
  desc "MCP proxy daemon and debug client for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.71.tar.gz"
  sha256 "dcda2a1cfae142f103452eea90d5e201cd7e91c2c62eafa8944d6a90792ee026"
  version "0.5.71"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.71"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "591592614712ab2d180b1f9686b93978ae9fde6e345cfde65685c7342dd97d50"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8ca8e822e182c9182d96776b5f94bdd6b9c16a57be56899fe6be30d63f823d6b"
    sha256 cellar: :any,                 x86_64_linux: "24054df1487492b2fbf42e566e7146b2cd14e68ba949e339120fff5b73c05bf7"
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
