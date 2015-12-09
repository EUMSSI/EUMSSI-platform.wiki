# Metadata mappings

This section documents the mappings of metadata onto the unified EUMSSI metadata schema (based on [schema.org](http://schema.org)). The exact mappings for source metadata can be found in the corresponding [preprocessing scripts](https://github.com/EUMSSI/EUMSSI-platform/tree/master/preprocess) following the naming convention `<data_forma>2eumssi.py`, whereas the mapping of automatic analysis outputs is performed by scripts following the convention `<queue_name>2extracted.py`. Additionally, the analysis outputs are converted to the UIMA CAS format for further processing using the corresponding [CollectionReaders](https://github.com/EUMSSI/EUMSSI-UIMA-IO/tree/master/src/main/java/eu/eumssi/uima/reader).

The resulting fields (which are available to applications through Solr) are the following:



