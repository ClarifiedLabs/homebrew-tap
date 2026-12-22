class HarnessModelProxy < Formula
  desc "Provider and model proxy for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.73.tar.gz"
  sha256 "7f60f8e008b79df571269388dd93ba16c9d348775461296f4658ec25e34712ff"
  version "0.5.73"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.73"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "a855305eb970d757d2f4f360b97966e2e33d6572699014b0d18a368f79a965df"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "674516b3c19ae1c518889253513bdb95bfa89cd58c166520ab718eeb3ecca73f"
    sha256 cellar: :any,                 x86_64_linux: "85c47a4cf561a65a73c9d1ec51e9e4baf917fe0583ea0384e6de5816ba36637b"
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
