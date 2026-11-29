class Aerless < Formula
  desc "Aerless, picture tool and coding assistant for the terminal"
  homepage "https://aerless.ai"
  version "0.2.8"

  on_macos do
    on_arm do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-darwin-arm64"
      sha256 "023088e51f16d239a5491a118673c97f1fc79318c15596d29cecaeef0317b197"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-code-darwin-arm64"
        sha256 "784b46f197f7ad1035fa4da7175a4f4b4a5505896751a9cf6b3f2a4d79684a32"
      end
    end
    on_intel do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-darwin-x64"
      sha256 "b1c0c03c121e7524022a433525db6bfb5e1c5046d92890070a729ec7e81223f7"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-code-darwin-x64"
        sha256 "f7802629753bbc84c05e4ef884beeda33fdc2aba39ff07028fb50eb9bd3171e1"
      end
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-linux-arm64"
      sha256 "15a332eab058c211d1da1322ebe1610d3c20593bfec42d79cf1e603c08a16b91"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-code-linux-arm64"
        sha256 "0057877fdd0ba146df79afff8fd3c3722395200175eaa71a69ee1e933db2abf3"
      end
    end
    on_intel do
      url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-linux-x64"
      sha256 "cf24d5973cde14d88a9cf1c0bb8899171a750f4850b4b0f398955ec2adb6f9d7"
      resource "aerless-code" do
        url "https://github.com/aerless-ai/aerless-code/releases/download/v0.2.8/aerless-code-linux-x64"
        sha256 "da1587edeef0740890805474cb6566fb7bcb87dfd5270448c4e02e92d888297a"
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
