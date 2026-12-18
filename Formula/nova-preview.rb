class NovaPreview < Formula
  desc "Apple Silicon preview of the self-hosted Nova compiler"
  homepage "https://github.com/jd4rider/nova"
  url "https://github.com/jd4rider/nova/releases/download/v0.3.0-preview.1/nova-0.3.0-preview.1-aarch64-apple-darwin.tar.gz"
  sha256 "274700a9a15c2537b344d3c6ed8e3397a869f8911dd28f62312f56bd099f363a"
  version "0.3.0-preview.1"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install "nova", "runtime"
    (bin/"nova-preview").write <<~SH
      #!/bin/sh
      exec "#{libexec}/nova" "$@"
    SH
    chmod 0755, bin/"nova-preview"
  end

  def caveats
    <<~EOS
      The preview command is nova-preview. The stable nova command is unchanged.
      Apple Clang from the Xcode Command Line Tools is required for native builds.
    EOS
  end

  test do
    assert_equal "nova 0.3.0-preview.1", shell_output("#{bin}/nova-preview --version").strip
    (testpath/"hello.nova").write <<~NOVA
      import std.io { println }
      fn main() {
          println("Hello from Nova")
      }
    NOVA
    system bin/"nova-preview", "build", "hello.nova", "hello"
    assert_equal "Hello from Nova", shell_output("./hello").strip
  end
end
