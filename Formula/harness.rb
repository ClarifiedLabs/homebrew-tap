class Harness < Formula
  desc "Tool-using LLM harness CLI"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.72.tar.gz"
  sha256 "b80bbeb1bdce8cbeddcc906d97254401543207ac768dc857ae27b9646b62c6d6"
  version "0.5.72"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.72"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "919e7075ae7df0a1df3a992a4dcb77ba3cc8191531f923a3195e5428ca22322e"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8c3d443c3a03ee410f8f176750d9a3c6d06d1160e3b349c72ae910d5c4cfe4ff"
    sha256 cellar: :any,                 x86_64_linux: "201584ed5a71b3efd6de17eefe28d3a094828a6fe72d3658411a38a47db6ce9b"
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
