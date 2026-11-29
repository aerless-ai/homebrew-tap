class Aerless < Formula
  desc "Aerless, picture tool and coding assistant for the terminal"
  homepage "https://aerless.ai"
  version "0.2.9"

  on_macos do
    on_arm do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-darwin-arm64"
      sha256 "023088e51f16d239a5491a118673c97f1fc79318c15596d29cecaeef0317b197"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-code-darwin-arm64"
        sha256 "99838199060c330202a49609ce315299cd930169ba63a3c4ef2ab72ea2221709"
      end
    end
    on_intel do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-darwin-x64"
      sha256 "b1c0c03c121e7524022a433525db6bfb5e1c5046d92890070a729ec7e81223f7"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-code-darwin-x64"
        sha256 "ecd077f7b05254dbb3585f50702925255f96b4ec7911da34eb0ed012a0911665"
      end
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-linux-arm64"
      sha256 "15a332eab058c211d1da1322ebe1610d3c20593bfec42d79cf1e603c08a16b91"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-code-linux-arm64"
        sha256 "36da24f7ded31f624ccfab16dfaf3e073324318a1158f43e550cf76dd69b0501"
      end
    end
    on_intel do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-linux-x64"
      sha256 "cf24d5973cde14d88a9cf1c0bb8899171a750f4850b4b0f398955ec2adb6f9d7"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.9/aerless-code-linux-x64"
        sha256 "67691a633d95ac4024bd53c8e05a2ee63a5a5f1bb1a92c89f510249870aac3ca"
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
