# The application interface

Applications such as the demonstrators interact with the platform by querying the Solr indexes ([AJAX-Solr](https://github.com/evolvingweb/ajax-solr) is recommended). This is a purely read-only access to the data in the platform. Whereas the MongoDB backend database used for processing and storing the data is internal and access to it is protected, the Solr indexes of the EUMSSI project are open for read access (but could be protected for commercial uses of the platform).

At this point applications access the data by issuing queries directly to Solr, using the standard [Solr API](http://lucene.apache.org/solr/resources.html). An additional API layer may be added in the future if there is a need for applications that is not covered by issuing direct queries to Solr. Such a layer could in particular be necessary in settings that require more fine-grained access control.

The fields available in Solr directly reflect the fields as found in MongoDB, restricted to a subset of the available information (exluding e.g. fields needed to control processing, etc.). Compared to MongoDB's internal representation, documents get "flattened" as follows:

          {"a": 2,
           "b": {
             "c": {
               "d": 5
             }
           },
           "e": [6, 7, 8]
          }

becomes:

          {"a": 2, "b.c.d": 5, "e": [6, 7, 8]}

The fields that are available follow the EUMSSI metadata vocabulary, with a prefix depending on provenance (prefixes and some field names may still change):
* `meta.source.*`: metadata provided by the original content source, e.g.
 * meta.source.author
 * meta.source.datePublished
 * meta.source.headline
 * meta.source.httpHigh
 * meta.source.keywords
 * ...
* `meta.extracted.*`: metadata that was automatically extracted from the content through analysis processes

Additionally the `_id` field is available, as well as the `source`.

The available fields are documented in the [[Metadata mapping section|Metadata]].

## Examples

Here you find a small selection of queries that can be performed by client apps using the EUMSSI Solr server:

