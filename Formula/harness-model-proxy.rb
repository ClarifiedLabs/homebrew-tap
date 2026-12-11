class HarnessModelProxy < Formula
  desc "Provider and model proxy for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.70.tar.gz"
  sha256 "902960b6d55ff24bd5fb1b11640fe76d126be5229fe60a2b0609bff1c16dbd0b"
  version "0.5.70"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.70"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "815036277db7ab3691b4c39a6e8cf0b76028a9a3e1843cc920d62ddc0eac151d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "5fdeaafb69c017a244b8b4979465969afeec506d617da1e3b3eac6915af12e90"
    sha256 cellar: :any,                 x86_64_linux: "0797209b525e4cfee80585c9d0b9b08da7d0193305cffbd35e418ee6c2d5496a"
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
