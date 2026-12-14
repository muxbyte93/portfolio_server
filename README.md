# Portfolio — server

[![Portfolio CI](https://github.com/muxbyte93/portfolio_server/actions/workflows/portfolio-ci.yml/badge.svg?branch=main)](https://github.com/muxbyte93/portfolio_server/actions/workflows/portfolio-ci.yml)

Go backend for an earlier portfolio, with MongoDB and reverse-proxy/container configuration.

**Stack:** Go · MongoDB · Docker · Nginx

[Portfolio](https://github.com/muxbyte93/muxbyte93) · [CI checks](https://github.com/muxbyte93/portfolio_server/actions/workflows/portfolio-ci.yml)

## Architecture

~~~mermaid
flowchart LR
    Browser --> Nginx --> Go[Go server] --> DB[(MongoDB)]
~~~

## Build and verification

The separate Portfolio CI workflow uses GitHub-hosted runners, read-only repository permissions and no deployment credentials.

~~~sh
go build ./...
~~~

## Scope and known limitations

Compile check only; no unit-test files. Live MongoDB, container deployment and older Pages settings are not changed. [Client](https://github.com/muxbyte93/portfolio_client).

## Original project notes

<details>
<summary>Detailed reference documentation (preserved)</summary>


# Portfolio Server

This repository contains the server-side code for the "Portfolio" project, a personal portfolio website. The backend is built using Golang, providing robust performance and scalability. The project is designed to work seamlessly with the client-side React application and utilizes MongoDB for data storage.

## Features

- **High Performance**: Built with Golang, ensuring fast and efficient processing.
- **Containerization**: Uses Docker for consistent and reproducible deployments.
- **Configuration Management**: Easily configurable settings via environment variables and configuration files.
- **Static File Serving**: Serves static files such as images and JavaScript bundles.
- **Nginx Integration**: Utilizes Nginx for reverse proxy and load balancing.

## Project Structure

```plaintext
portfolio_server-main/
├── cmd/portfolio/         # Main application directory
│   ├── Dockerfile         # Dockerfile for the Golang application
│   └── main.go            # Entry point of the Golang application
├── static/                # Directory for static files
│   ├── dist/              # Compiled static assets
│   └── icons/             # Icons and images used in the application
├── .gitignore             # Git ignore file
├── Dockerfile             # Dockerfile for the overall server setup
├── LICENSE                # License file
├── README.md              # Project README file
├── cleanup_and_rebuild.sh # Script for cleaning up and rebuilding Docker containers
├── default.conf           # Default Nginx configuration
├── docker-compose.yml     # Docker Compose file for multi-container setup
├── go.mod                 # Golang module file
├── go.sum                 # Golang dependencies file
├── nginx.conf             # Nginx configuration file
└── sectionsData.json      # JSON file containing data for the sections of the portfolio
```

## Getting Started

### Prerequisites

- Golang
- Docker
- Docker Compose

### Installation

1. Clone the repository:
    ```bash
    git clone https://github.com/yourusername/portfolio_server.git
    cd portfolio_server
    ```

2. Build the Golang application:
    ```bash
    cd cmd/portfolio
    go build -o portfolio main.go
    ```

### Running the Application

To start the server locally, run:
```bash
./portfolio
```
The application will be available at `http://localhost:8080`.

### Docker Deployment

The server application is designed to be containerized using Docker. To build and run the Docker containers, use the following commands:

1. Build and start the Docker containers:
    ```bash
    docker-compose up --build
    ```

2. The server will be accessible at `http://localhost`.

### Configuration

The server can be configured via environment variables or by modifying the `default.conf` and `nginx.conf` files for Nginx settings. Make sure to update the `sectionsData.json` file to reflect the content of your portfolio.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for any changes.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgements

This project uses the following tools and libraries:

- [Golang](https://golang.org/)
- [Docker](https://www.docker.com/)
- [Nginx](https://www.nginx.com/)

</details>
