class Aerless < Formula
  desc "Aerless, picture tool and coding assistant for the terminal"
  homepage "https://aerless.ai"
  version "0.2.13"

  on_macos do
    on_arm do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-darwin-arm64"
      sha256 "44497c5d883847be039597b9318e38f6a406c8b895749506c9b26104ece6775f"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-code-darwin-arm64"
        sha256 "1311ef6ca54f3df43b9518e21da04a7596deb359cc93494d9ff36033d0cf0907"
      end
    end
    on_intel do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-darwin-x64"
      sha256 "d7b3cb0b13f19e53c7cb74103dc0fe28c0ad539ae2e07392a299a3d43d8c5cf8"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-code-darwin-x64"
        sha256 "8ebd0187b7cccd971d363f343b11a3bdb9a430bb9b08d882de096ec3233831f1"
      end
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-linux-arm64"
      sha256 "02135b8e5742a79b43f995489957b020cc05b2c501ddd3ab6aca817713c25986"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-code-linux-arm64"
        sha256 "89d7b07076bffc18bd79a64044b81fecc5d438e8b2fc7f201a64424ec92651bb"
      end
    end
    on_intel do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-linux-x64"
      sha256 "562a1664e6b1090c054a119799d0c7b4fec86a9e05c60c122b4f6dc276baf27b"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.13/aerless-code-linux-x64"
        sha256 "d7485e04cfff00c116c8b1f813fce677855b80de6341eb2bbb55d411281ec264"
      end
    end
  end

  def install
    bin.install Dir["aerless-*"].first => "aerless"
    resource("aerless-code").stage { bin.install Dir["aerless-code-*"].first => "aerless-code" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aerless --version")
  end
end
