class Harness < Formula
  desc "Tool-using LLM harness CLI"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.70.tar.gz"
  sha256 "902960b6d55ff24bd5fb1b11640fe76d126be5229fe60a2b0609bff1c16dbd0b"
  version "0.5.70"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.70"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "230bec7aac3e599e2ca76e65561772474e371677223c049156454eb3b90050fe"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "6ccbbce73c754b65b3ed82af6732e14646163147b7b96e96022a74a9032e798b"
    sha256 cellar: :any,                 x86_64_linux: "c20fde0e3d9ccd656d4159b92a2dec7e418c310f5c95aa7cd07c8c82fce371e5"
  end

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = %W[
      -s -w
      -X harness/internal/buildinfo.Version=v#{version}
    ]
    system "go", "build", "-trimpath", "-ldflags", ldflags.join(" "), "-o", bin/"harness", "./cmd/harness"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "harness v#{version}", shell_output("#{bin}/harness --version")
  end
end
