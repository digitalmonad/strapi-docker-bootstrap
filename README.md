# Strap v5 Node.js Docker Compose Setup

This setup allows you to run a Node.js container with pnpm package manager for various tasks, such as creating a Strapi project.

## Setup

1. (Optional) Edit `.env` to set your project directory name (default: `my-project` if not set). This will be the name of the Strapi project folder.

## Running the Node.js Container

1. Make sure you have Docker and Docker Compose installed.

2. To bootstrap Strapi project (one-time setup):

   ```
   docker-compose run --rm strapi bash
   ```

   ```
   pnpx create-strapi@5 .
   ```

   ```
   ? Please log in or sign up. Skip
   ? Do you want to use the default database (sqlite) ? Yes
   ? Start with an example structure & data? Yes
   ? Start with Typescript? Yes
   ? Install dependencies with pnpm? No
   ? Initialize a git repository? No
   ? Participate in anonymous A/B testing (to improve Strapi)? No
   ```

   ```
   pnpm install
   ```

   ```
   pnpm approve-builds
   ```

   ```
   pnpm run seed:example
   ```

   ```
   exit
   ```

3. To run the Strapi application (after bootstrap):

```

docker-compose up strapi

```

Access at http://localhost:1337

## Notes

- The first run will download the image, which may take some time.
- Uses the latest Node.js on Alpine Linux with pnpm enabled via corepack.
- Volumes are shared, so files remain on the host (including node_modules)
- During setup stdin and tty are enabled for interactive use.
- Port 1337 is mapped for Strapi access.
