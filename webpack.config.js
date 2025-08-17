const path = require("path");
const HtmlWebpackPlugin = require("html-webpack-plugin");

module.exports = {
  entry: path.resolve(__dirname, "project/web/myproject.js"),
  output: {
    path: path.resolve(__dirname, "project/web/dist"),
    filename: "bundle.js",
    clean: true,
  },
  resolve: {
    alias: {
      "@electron/remote": false,
    },
    fallback: {
      "@electron/remote": false,
    },
  },
  devServer: {
    static: {
      directory: path.join(__dirname, "project/web"),
    },
    watchFiles: [
      "project/web/*.html",
      "project/web/*.js",
      "project/web/assets/**/*",
    ],
    port: 3000,
    open: true,
    hot: true,
    liveReload: true,
    host: "0.0.0.0",
    allowedHosts: "all",
  },
  plugins: [
    new HtmlWebpackPlugin({
      template: path.resolve(__dirname, "project/web/index.html"),
    }),
  ],
  mode: "development",
};
