class HarnessMcpProxy < Formula
  desc "MCP proxy daemon and debug client for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.73.tar.gz"
  sha256 "7f60f8e008b79df571269388dd93ba16c9d348775461296f4658ec25e34712ff"
  version "0.5.73"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.73"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f292d625c98c68d8028d657c0d2b95c75cb332cbeae7bb92525a9d81cd409834"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a3be1d3143f7ba87680d2e48c3f26fe40a88e22069454f9ecb5704346af61961"
    sha256 cellar: :any,                 x86_64_linux: "15c56c9391b9d3c7207b07ff20c70f837b481a42a46575429d53ba1ba0613634"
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
