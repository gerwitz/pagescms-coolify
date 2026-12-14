# Pages CMS 3.2.0 on Coolify

This project uses the official Pages CMS 3.2.0 Node starter manifest and configuration, with an npm lockfile. Docker builds the client and the Node server. The container applies SQLite migrations before starting Pages CMS. Compose uses a named volume and a single service so the old container is replaced before the new one runs migrations.

1. Unzip and commit this directory to a repository Coolify can read. Create a Git-backed **Docker Compose** application pointed at `/compose.yaml`.
2. Assign `https://cms.artificial.design` to the `pagescms` service on internal port **3000**. Remove the domain from the old Railpack resource before assigning it here. Leave the host port unpublished.
3. Reuse the production GitHub App settings from Coolify. Set the six `GITHUB_APP_*` values, `CRYPTO_KEY`, `BETTER_AUTH_SECRET`, and `BETTER_AUTH_URL=https://cms.artificial.design` as runtime variables. Set `ADMIN_EMAILS` to your verified GitHub email if you want instance admin access. The App name is its GitHub slug. The PEM can use literal `\n` escapes between lines. If you need a new GitHub App, run `npm ci` and `npm run setup:github-app -- --base-url https://cms.artificial.design` from this project on the machine with your browser. The helper uses Node.js 22.19 or newer.
4. Deploy. Coolify should report a healthy container, and `https://cms.artificial.design/api/health` should return JSON with `status: "ok"`. Then test GitHub sign-in. Ensure your proxy supplies the real client IP as required by the upstream guide.

The included `.github/dependabot.yml` tells GitHub to check npm weekly for Pages CMS updates and open a pull request updating `package.json` and `package-lock.json`. With Coolify auto-deploy enabled, merging the PR triggers a deployment. The container handles ordinary migrations on startup. Review releases with explicit migration ordering or starter changes before merging them. Before a schema-changing upgrade, a SQLite backup gives you a rollback path if needed.

[Upstream Node deployment](https://pagescms.org/docs/self-hosting/node/) · [Upgrade guide](https://pagescms.org/docs/self-hosting/upgrading/)
