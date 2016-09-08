# Installation and setup

## Setup

### Prerequisites

The platform and its components need a Linux system (tested on Ubuntu >=13.10) with the following preinstalled software:

* Python >= 2.6 with virtualenv
* MongoDb (>= 3.0)
* Tomcat (tested on Tomcat 7 and 8)
* Apache httpd as proxy to Tomcat webapps (for access control and URL rewriting)
* Java >= 1.7 (>= 1.8 for some UIMA pipelines)

It is assumed that the server has a full checkout (clone) of the EUMSSI-platform repository.

### Configuration

* MongoDB: local access, may be password protected (only tested without passwords)
* Tomcat: no special configuration
* Apache: configure proxying for EumssiAPI webapp and possible Solr queries for demonstrators
* components: see README.md for each component

## Deployment

At this point, components need to be started individually (and manually). MongoDB, Tomcat, etc. are assumed to be running. MongoDB databases are created on the fly by the components with no previous configuration unless a specific access control configuration is desired.

The following sections correspond to the folders in the EUMSSI-platform repository:

### Crawlers

This section includes components to import data from different sources into the platform.

The existing crawlers are written in Python and prepared to run in separate `virtualenv` environments. All dependencies are specified in the `requirements.txt` file and can be installed using the `pip install -r requirements.txt` command (see individual components' `README.md` for more detailed instructions).

Crawlers can either run continuously or be run manually for one-time imports of data dumps. Periodic data retrieval could be handled through `cron` jobs or similar, but at this point the preferred option is for the crawler itself to handle scheduling (e.g. by sleeping for appropriate delays when no more data is available).

Continuous crawlers
* `twitter`: Twitter streaming client

Periodic crawlers
* `Youtube-Video`: get videos matching a list of keywords to follow.
* `News-import`: get videos from various newspapers (needs separate MySQL database)
* `DW-api-video-crawler`: get videos from Deutsche Welle archives (using API access)

One-time crawlers
* `twitter-import`: import of Twitter data from JSON dump
* `DW-import/news-fracking-import.py`: import of small DW "fracking" selection

deprecated:
* `DW-Solr-import`: import dump of DW data from Solr server on local host (needs to be setup and running first)
* `DW-import/video-import`: import older DW data
* `DW-import/news-import.py`: import May 2015 DW dump


### Preprocess

Preprocessing components are in charge of converting the source metadata from different sources to the unified EUMSSI metadata format (see [[Metadata]]). These components, usually written in Python, query the DB for new content given a specific source format (e.g. `twitter-api-v1.1`) and create a `meta.source` field with the converted metadata. Additionally they can set appropriate flags in the `processing.available_data` section of the document.

All preprocessing components run continuously, sleeping for some time when no more documents are available for conversion to avoid overloading the DB with queries. Deployment is similar to the continuously running crawlers, and detailed instructions can be found in each component's `README.md`.

### EumssiAPI

The EUMSSI API layer is a Java webapp intended to be run inside a Java Servlet container such as [Tomcat](http://tomcat.apache.org/).

1. Follow configuration instructions in `README.txt` (adjusting files in `EumssiApi/src/main/resources/eu/eumssi/properties/`)
2. Generate `.war` file using `mvn clean package`
3. Deploy webapp (the `.war` is found in the `target/` directory)

### Audio/Video components

These components are external to the platform and need to be set up separately.

### UIMA based pipelines (uima-pipelines)

Text processing and cross-layer integration are implemented as UIMA components. Currently, deployment is done separately for each pipeline by locally running each pipeline's `.jar`. The pipelines communicate with the platform through a custom CollectionReader component that retrieves documents that are available for processing.

1. generate `.jar` for all components by running `mvn clean package` from the `uima-pipelines` root directory.
2. launch each pipeline by running `java -jar <pipeline_name>/target/<pipeline_name>-with-dependencies.jar`

Pipelines that work on Twitter data (which feeds into the system continuously) are currently run as cron jobs. Other pipelines need to be run on demand when new data becomes available.

### Indexing

#### Preparation
1. enable replication on MongoDB if necessary
 1. add `replSet=rsEumssi` to `/etc/mongod.conf`, restart mongod service
 2. from the mongo shell execute `rs.initiate()`
 3. in case of problems run rs.initiate with an explicit host definition, e.g. `rs.initiate({"_id":"rsEumssi","members":[{"_id":1,"host":"localhost:27017"}]})` (see [stackoverflow](http://stackoverflow.com/questions/19368875/getting-the-following-error-13279cant-find-self-in-the-replset-config-when-co))
2. launch solr server with the configuration found in `indexing/solr` (and ensure that it always runs)
3. `virtualenv; . bin/activate; pip -r requirements.txt`

#### Running
1. execute `sync_all` (or `./sync_content_items`, `./sync_tweets` and `./sync_segments`) to start `mongo-connector` with appropriate arguments, and keep it running continuously
2. in case of problems, perform a full resync
 1. run `syncbg_all` to index to a new collection
 2. stop `sync_all` if running
 3. swap cores in Solr admin
 4. move `all.timestamp.XXX` to `all_timestamp`
 5. run `sync_all` to keep syncing to the newly swapped in core

## Future work

The EUMSSI platform does not yet have a unified way to deploy, monitor and restart components (either for initial deployment or in case of failures).

We are currently investigating possible approaches, in particular using `systemd` to register components as services that get started and monitored automatically. Use of [Docker](https://www.docker.com/) to package components with their dependencies is also being considered.