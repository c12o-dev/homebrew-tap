class MaskPipe < Formula
  desc "Redact secrets from terminal output"
  homepage "https://github.com/c12o-dev/mask-pipe"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.1/mask-pipe_darwin_amd64.tar.gz"
      sha256 "c5f4a9247552f48684e50201a18a2b97fb776adaa00de18e41d94db9a6e3ffc2"
    end
    on_arm do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.1/mask-pipe_darwin_arm64.tar.gz"
      sha256 "3655dd736c892c2b2928baf0aba37331b4743b547b16b52718ac3cb357287f4a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.1/mask-pipe_linux_amd64.tar.gz"
      sha256 "c4aa8e6dddc7997c8293b6d33ad1d44fa93f1a6e5fd0bb66fede84d6f2393986"
    end
    on_arm do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.2.1/mask-pipe_linux_arm64.tar.gz"
      sha256 "fa37fe6e64330eef6fd9cc29cbc6e135b5227e7c3b320769c6a118ee69fc747d"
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
