# Architecture and component overview

## Architecture overview

The EUMSSI platform functions as a set of loosely coupled components that only interact through a common data backend (MongoDB) that ensures that the system state is persisted and can be robustly recovered after failures of individual components or even the whole platform (including hardware failures).

All components run independently and can be seen as basically "stateless" in that they maintain only the information necessary for immediate execution. As such it should be possible to restart components without affecting the system, making it relatively easy to ensure the overall reliability of the platform.

![architecture overview](images/architecture.png)

Seen from the point of view of communications and data flow, this can be represented as follows (with the active components on the left, and the document representation as maintained in MongoDB on the right):

![data flow](images/dataflow.png)

The components that make up the EUMSSI platform can be organized into the following categories:

* the MongoDB backend
* crawlers (data sources)
* preprocessors (metadata converters)
* API layer
* analysis components
* indexing (Solr)
* demonstrators (web apps)

Crawlers, preprocessors and API layer are maintained as part of the core EUMSSI platform. The MongoDB database is installed separately and managed from within the platform components (with little or no specific configuration and setup), and the same goes for some external dependencies such as having a Tomcat server on which to run the API layer and Solr.

Analysis components for video and audio are fully external and independent and communicate with the platform through the API layer. Text analysis and cross-modality components are implemented as UIMA components and run as pipelines integrated into the platform using custom input (CollectionReader) and output (CASConsumer) modules.

Components that are part of the core platform can be found on [GitHub](https://github.com/EUMSSI/EUMSSI-platform/) and are organized into directories corresponding to the type of component. More detailed information about those components may be found in their respective `README.md` files.

## Crawlers

* DW-Solr-import
* twitter-import
* twitter

## Preprocess

* DW-video
* twitter-api-1.1

## EumssiAPI

The EUMSSI API abstracts away from the underlying storage (MongoDB and CAS data representation) to facilitate 

## Pipelines

Text processing as well as cross-layer integration and analysis is performed through UIMA pipelines that read an existing CAS representation of the document from the MongoDB backend, and write back a modified CAS with added annotations (and possibly layers/views) as well as extracted or "flattened" metadata that can be used by other components (e.g. a list of all detected entities in the document).

## Indexing

Indexing takes care of making the metadata (from the original source as well as automatically extracted) available to demonstrators and applications by mirroring the data on a Solr server that is accessible to those applications. It is performed using mongo-connector, leveraging built-in replication features of MongoDB for low-latency real time indexing of new (even partial) content, as well as content updates.

