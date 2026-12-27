class MaskPipe < Formula
  desc "Redact secrets from terminal output"
  homepage "https://github.com/c12o-dev/mask-pipe"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.0/mask-pipe_darwin_amd64.tar.gz"
      sha256 "50dd42cb07bfb1e21c64b94c2b21bf47260ba81d479bab3a3124de73080dea42"
    end
    on_arm do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.0/mask-pipe_darwin_arm64.tar.gz"
      sha256 "cc35785bcd8949a6cce3c00d77d389084da661378097141b6939759733a7be14"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.0/mask-pipe_linux_amd64.tar.gz"
      sha256 "6b2d9d41aff999f027acdbaeb86c43e2706052bb5e85ce201301bf366f5ed5e9"
    end
    on_arm do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.0/mask-pipe_linux_arm64.tar.gz"
      sha256 "007ff44db0dc048051fddb61e7c90a95818ae8e95b258dd8d21fe8e57c75a306"
    end
  end

  def install
    bin.install "mask-pipe"
  end

  test do
    output = pipe_output(bin/"mask-pipe", "id AKIAIOSFODNN7EXAMPLE")
    assert_equal "id [REDACTED:aws_access_key]", output
  end
end
