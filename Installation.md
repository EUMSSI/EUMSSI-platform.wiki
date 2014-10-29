# Installation and setup

## Architecture overview

The EUMSSI platform functions as a set of loosely coupled components that only interact through a common data backend (MongoDB) that ensures that the system state is persisted and can be robustly recovered after failures of individual components or even the whole platform (including hardware failures).

All components run independently and can be seen as basically "stateless" in that they maintain only the information necessary for immediate execution. As such it should be possible to restart components without affecting the system, making it relatively easy to ensure the overall reliability of the platform.

![architecture overview](images/architecture.png)

## Setup

### Prerequisites

The platform and its components need a Linux system (tested on Ubuntu >=13.10) with the following preinstalled software:

* Python >= 2.6 with virtualenv
* MongoDb (>= 2.6 for best performance)
* Tomcat (tested on Tomcat 7)
* Apache httpd as proxy to Tomcat webapps (for access control and URL rewriting)
* Java >= 1.7

### Configuration

* MongoDB: local access, may be password protected (only tested without passwords)
* Tomcat: no special configuration
* Apache: configure proxying for EumssiAPI webapp and possible Solr queries for demonstrators
* components: see README.md for each component

## Deployment

At this point, components need to be started individually (and manually). MongoDB, Tomcat, etc. are assumed to be running. MongoDB databases are created on the fly by the components with no previous configuration unless a specific access control configuration is desired.

The following sections correspond to the folders in the EUMSSI-platform repository:

### Crawlers

The existing crawlers are written in Python and prepared to run in separate `virtualenv` environments. All dependencies are specified in the `requirements.txt` file and can be installed using the `pip install -r requirements.txt` command (see individual components' `README.md` for more detailed instructions).

Crawlers can either run continuously or be run manually for one-time imports of data dumps. Periodic data retrieval could be handled through `cron` jobs or similar, but at this point the preferred option is for the crawler itself to handle scheduling (e.g. by sleeping for appropriate delays when no more data is available).

Continuous crawlers
* twitter: Twitter streaming client

One-time crawlers
* twitter-import: import of Twitter data from JSON dump
* DW-Solr-import: import dump of DW data from Solr server on local host (needs to be setup and running first)

## Future work

The EUMSSI platform does not yet have a unified way to deploy, monitor and restart components (either for initial deployment or in case of failures).

We are currently investigating possible approaches, in particular using `systemd` to register components as services that get started and monitored automatically (or `upstart` if `systemd` does not become easily available on Ubuntu in the near future). Use of [Docker](https://www.docker.com/) to package components with their dependencies is also being considered.