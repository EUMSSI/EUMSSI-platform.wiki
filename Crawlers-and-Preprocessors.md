# Overview
Currently we use the crawlers to crawl data from different sources. 
The crawlers can be found in:
https://github.com/EUMSSI/EUMSSI-platform/tree/master/crawlers/

# Crawlers
## DW Videos: The scripts can be found in DW-import folder. It contains Python scripts that imports items from json (in DW format) to MongoDB according to the EUMSSI platform format.

++ DW-api-video-crawler.py: fetches data which is provided through apis from DW.
++ news-fracking-import.py: import sample news articles which is manually selected by DW journalists in json formated files.
++ news-import.py: imports news DW dump which is provided occasionally.
++ video-import.py: imports video DW dump which is provided occasionally.

## News crawler: The code can be found in News-import/EumssiRSSCollector folder (Java Maven-based Project). The crawler fetches news articles from RSS streams. We also run a cron job that re-fetches the URLs that fail in an offline mode, for everyday at 1:00 am. The script for the cron job is called util-news-content-extr.py.

++ How to run:
+++ run-crawling.sh (to execute crawling process)
+++ run-import.sh (to execute importing to Mongodb process)

## Youtube video crawler: The code can be found in Youtube-Video/ycrawler/src/de/l3s/eumssi/Youtube. It fetches videos and meta data, comments and stores them in Mongodb. It uses Youtube provided API.

++ How to run: execute run.sh script. Currently the python crawler Pycrawler.py is using Youtube key:
apikey="AIzaSyB9w6XgZjwAdkTD3OBlOBUn-2OrStM-WUw"

## Wikipedia Events crawlers:
fetches events from wikiTimes to mongodb, using wikitimes apis https://github.com/EUMSSI/EUMSSI-platform/blob/master/crawlers/wikipedia-event/ wikipedia-event-crawler.py

++ How to run: execute run.sh script.

# Preprocessors
Takes the crawled data in Mongodb and transform it to EUMSSI schema. Since there exists several dumps, we need to preprocess each dumps separately. 

++ DW_converter.py: general class for transformation of DW data 
++ DWarticles2eumssi-2015-dump-release.py converts 2015 dump 
++ DWarticles2eumssi-fracking-manual-collect-data.py converts manually selected fracking data
++ DWarticles2eumssi.py  ̈converts the first dump’s articles
++ DWvideo2eumssi.py converts the first dump’s videos
++ WikipediaEvent2eumssi.py converts Wikipedia events 
++ youtubevideo2eumssi.py converts Youtube videos
++ youtubevideo2eumssi2.py converts Youtube videos with the new more complex data structure (for comments)

Each process takes meta.original fields in Mongodb and converts them to meta.source, using the mapping dictionary provided in the code.

# Data curation
## Duplicate removal: 
++ On all crawlers, the duplicate checks have been applied to check whether the document is already stored in MongoDB. The criteria for duplication checking was based on (1) the web URLs and (2) the publication date.
++ On the existing duplicate documents in MongoDB. we were testing some alternative methods for having a lightweight and fast removing approach since the proportion of duplication in the DB was large. And we have used the aggregation framework to remove the duplications. The duplication checking was again based on (1) the web URLs and (2) the publication date.


