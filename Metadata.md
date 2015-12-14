# Metadata mappings

This section documents the mappings of metadata onto the unified EUMSSI metadata schema (based on [schema.org](http://schema.org)). The exact mappings for source metadata can be found in the corresponding [preprocessing scripts](https://github.com/EUMSSI/EUMSSI-platform/tree/master/preprocess) following the naming convention `<data_format>2eumssi.py`, whereas the mapping of automatic analysis outputs is performed by scripts following the convention `<queue_name>2extracted.py`.

Additionally, the analysis outputs are converted to the UIMA CAS format for further processing using the corresponding [CollectionReaders](https://github.com/EUMSSI/EUMSSI-UIMA-IO/tree/master/src/main/java/eu/eumssi/uima/reader).

The resulting fields (which are available to applications through Solr) are the following:

## General fields:

| Field | Comment / Format |
| ----- | ---------------- |
| _id | internal EUMSSI id (UUID)
| contentSearch | main search field (text + ASR + OCR + ...)
| source | source name (e.g. "DW video", "Twitter", ...)

## Segment fields:

| Field | Comment / Format |
| ----- | ---------------- |
| parent_id | ID of the full document the segment belongs to
| beginOffset | begin offset of segment relative to full document (in ms)
| endOffset | end offset of segment relative to full document (in ms)
| segmentType | type of segmentation used

## Metadata fields:

| Section | Field | Comment / Format |
| ------- | ----- | ---------------- |
| **meta.extracted** | audio_transcript | full audio transcript (best hypothesis)
|  | text_nerl.dbpedia.City | link to dbpedia (only cities)
|  | text_nerl.dbpedia.Country | link to dbpedia (only countries)
|  | text_nerl.dbpedia.LOCATION | link to dbpedia (location)
|  | text_nerl.dbpedia.ORGANIZATION | link to dbpedia (organization)
|  | text_nerl.dbpedia.PERSON | link to dbpedia (person)
|  | text_nerl.dbpedia.all | link to dbpedia (all types)
|  | text_nerl.dbpedia.other | link to dbpedia (doesn't match specific type category)
|  | text_nerl.ner.LOCATION | Named Entity (location)
|  | text_nerl.ner.MISC | Named Entity (miscellaneous)
|  | text_nerl.ner.ORGANIZATION | Named Entity (organization)
|  | text_nerl.ner.PERSON | Named Entity (person)
|  | text_nerl.ner.all | Named Entity (all types)
|  | text_polarity.discrete | opinion polarity (POSITIVE, NEGATIVE, NEUTRAL)
|  | text_polarity.numeric | opinion polarity ( &lt;0 negative, 0 neutral, &gt;0 positive)
|  | video_ocr.best | OCR transcript (best hypothesis)
|  | video_persons.amalia | person recognition in Amalia.js format
| **meta.source** | author | article/tweet author
|  | contentLocation.0 | source location (e.g. or tweets), latitude
|  | contentLocation.1 | source location (e.g. or tweets), longitude
|  | datePublished | publication date
|  | description | article/video description (text)
|  | description_html | article/video description (original markup)
|  | duration | content duration in milliseconds
|  | hashtags | Twitter hashtags
|  | headline | headline/title
|  | headline_html | headline/title (original markup)
|  | inLanguage | document language (ISO 3166-2, lowercase)
|  | keywords | keywords / tags (provided by source)
|  | mediaurl | video / audio file link (or Youtube embedded player link)
|  | numberOfComments | number of comments (e.g. Youtube)
|  | numberOfFavorites | number of favorites (e.g. Youtube)
|  | numberOfLikes | number of likes (e.g. Youtube)
|  | numberOfRating | number of ratings (e.g. Youtube)
|  | numberOfViews | number of views (e.g. Youtube)
|  | page | full raw webpage
|  | publisher | news publisher (e.g. Zeit, Guardian, ...)
|  | rating | rating (e.g. Youtube)
|  | text | article text
|  | text_html | article text (original markup)
|  | tweetId | Tweet ID
|  | urlMentions | URLs mentioned (e.g. Twitter)
|  | userMentions | users mentioned (e.g. Twitter)
|  | websiteUrl | link to original document web site
|  | youtubeVideoID | Youtube ID