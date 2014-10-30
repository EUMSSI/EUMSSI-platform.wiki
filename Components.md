# Component overview

The EUMSSI platform consists of several independent components that can be organized into the following categories:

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

## Pipelines

*still missing*