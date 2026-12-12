class HarnessModelProxy < Formula
  desc "Provider and model proxy for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.71.tar.gz"
  sha256 "dcda2a1cfae142f103452eea90d5e201cd7e91c2c62eafa8944d6a90792ee026"
  version "0.5.71"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.71"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5f28afdec2df612da132b60955fccc7223c48193429d4a8ed76935c499952c9e"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "82db62182149401a93e2dd2584e7499dd943f041c477e563bb649eeb0ffa7f40"
    sha256 cellar: :any,                 x86_64_linux: "2b8edc4580740ca536f1e7715c8c91610127a8fb2b83c81bd0ea0e4596e04551"
  end

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = %W[
      -s -w
      -X harness/internal/buildinfo.Version=v#{version}
    ]
    system "go", "build", "-trimpath", "-ldflags", ldflags.join(" "), "-o", bin/"harness-model-proxy", "./cmd/harness-model-proxy"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "harness-model-proxy v#{version}", shell_output("#{bin}/harness-model-proxy --version")
  end
end
