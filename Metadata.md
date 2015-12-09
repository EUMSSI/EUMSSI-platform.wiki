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
|  | text_nerl.dbpedia.City | 
|  | text_nerl.dbpedia.Country | 
|  | text_nerl.dbpedia.LOCATION | 
|  | text_nerl.dbpedia.ORGANIZATION | 
|  | text_nerl.dbpedia.PERSON | 
|  | text_nerl.dbpedia.all | 
|  | text_nerl.dbpedia.other | 
|  | text_nerl.ner.LOCATION | 
|  | text_nerl.ner.MISC | 
|  | text_nerl.ner.ORGANIZATION | 
|  | text_nerl.ner.PERSON | 
|  | text_nerl.ner.all | 
|  | text_polarity.discrete | 
|  | text_polarity.numeric | 
|  | video_ocr.best | 
|  | video_persons.amalia | 
| **meta.source** | author | 
|  | category | **???**
|  | contentLocation.0 | 
|  | contentLocation.1 | 
|  | datePublished | 
|  | description | 
|  | description_html | 
|  | duration | 
|  | hashtags | 
|  | headline | 
|  | headline_html | 
|  | httpMedium | 
|  | inLanguage | 
|  | keywords | 
|  | mediaurl | 
|  | numberOfComments | 
|  | numberOfFavorites | 
|  | numberOfLikes | 
|  | numberOfRating | 
|  | numberOfViews | 
|  | page | 
|  | publisher | 
|  | rating | 
|  | rtspHigh | **not used**
|  | rtspLow | **not used**
|  | text | 
|  | text_html | 
|  | tweetId | 
|  | type | **not used?**
|  | url | **???**
|  | urlMentions | 
|  | userMentions | 
|  | websiteUrl | 
|  | websiteurl | **should be websiteUrl**
|  | youtubeVideoID | 