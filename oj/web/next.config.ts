import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: "standalone", // สำหรับ Docker image ขนาดเล็ก
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
