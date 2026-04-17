class MaskPipe < Formula
  desc "Filter secrets from terminal output"
  homepage "https://github.com/c12o-dev/mask-pipe"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.1.1/mask-pipe_darwin_amd64.tar.gz"
      sha256 "9debed8c114b91ebe2a8c38c0833e62010c20f45c8e86a8fa2920080dbcdae80"
    end
    on_arm do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.1.1/mask-pipe_darwin_arm64.tar.gz"
      sha256 "81ef4c87a47130c968ffe045bc2b47c39f87bfb0c18b3f676e09df9fc5b43933"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.1.1/mask-pipe_linux_amd64.tar.gz"
      sha256 "0f215f2b144985e13510aaf434bbce85b29611fe3026de3e9a573281e3667139"
    end
    on_arm do
      url "https://github.com/c12o-dev/mask-pipe/releases/download/v0.1.1/mask-pipe_linux_arm64.tar.gz"
      sha256 "dc1964cfe243722ad7c6a4d16aae48d5feb7a4d02db7a5f9be226e6668befe6e"
    end
  end

  def install
    bin.install "mask-pipe"
  end

  test do
    output = pipe_output("#{bin}/mask-pipe", "AKIAIOSFODNN7EXAMPLE")
    assert_match "AKIA", output
    assert_match "MPLE", output
    refute_match "AKIAIOSFODNN7EXAMPLE", output
  end
end
