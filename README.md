# Apache / NextJS Learning Project

Basic project for experimenting with server administration with Apache and NextJS.

## Local NextJS Setup

Use the preferred version of NodeJS. Assuming you are using [Node Version Manager](https://github.com/nvm-sh/nvm):

```bash
nvm use
```

Install dependencies.

```bash
npm install
```

Start the NextJS application localy.

```bash
npm run dev
```

## Local Dev Environment

A local dev environment (managed via [Docker](https://www.docker.com/) containers) provides a local instance of Ubuntu with Apache installed. This guide will assume you are using [Docker Desktop](https://www.docker.com/products/docker-desktop).

The local dev environment is defined via a [Docker Compose](https://docs.docker.com/compose/compose-file/) file, and shorthand commands are available to interact with the Docker containers.

To see available commands:

```bash
npm run dev-env help
```

Copy the `.env.example` file in the `./local-dev` folder as `.env` and change any desired values.

Start the container.

```bash
npm run dev-env start
```

