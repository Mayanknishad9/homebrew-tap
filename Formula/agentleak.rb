class Agentleak < Formula
  desc "Find the API keys and passwords AI coding agents saved in their session logs, and redact them"
  homepage "https://github.com/Mayanknishad9/agentleak"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.6.0/agentleak_darwin_arm64"
      sha256 "a38d2b2cc50451d48bc3ba9bae2b462eae904b14491dc89b7d0af058b2566f37"

      def install
        bin.install "agentleak_darwin_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.6.0/agentleak_darwin_amd64"
      sha256 "21d308ba179e84d475a72577283257ab0889e4568a8e1604941171f9838fdc47"

      def install
        bin.install "agentleak_darwin_amd64" => "agentleak"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.6.0/agentleak_linux_arm64"
      sha256 "796cfac25db0614cdae764282abc721f4db676f0153f19c1a8b254058c16a554"

      def install
        bin.install "agentleak_linux_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.6.0/agentleak_linux_amd64"
      sha256 "6c217a73535d08f07cbddd2f8cd56b3a80d863895dbbc8dfdf467edbf4d20e33"

      def install
        bin.install "agentleak_linux_amd64" => "agentleak"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentleak version")
  end
end
