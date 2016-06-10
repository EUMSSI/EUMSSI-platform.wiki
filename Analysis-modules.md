# Analysis modules and result formats

In addition to the [[Metadata]] formats exposed to the demonstrators and end user applications, the system internally stores analysis results in (sometimes more complete) "native" formats for each analysis type. These results can be found in MongoDB under `processing.results.<queue_name>` and are used internally for further processing and to generate the final output in `meta.extracted.*`.

Additionally, results are stored in UIMA CAS format in the `meta.cas.*` section of the database. Analysis components that work natively in UIMA (such as the text analysis engines) do not use `processing.results.*`, but work directly with the information in `meta.cas.*`.

## External analysis components

Below are the different analysis components that make use of the EUMSSI API to upload their results. The name and dependencies correspond to the definitions in [queues.properties](https://github.com/EUMSSI/EUMSSI-platform/blob/master/EumssiApi/src/main/resources/eu/eumssi/properties/queues.properties).

### OCR

- Name: `video_ocr`
- Dependencies (`processing.available_data`): `metadata`, `video`
- Inputs: `meta.source.mediaurl`
- Output format:


### Person identification

- Name: `video_persons`
- Dependencies (`processing.available_data`): `metadata`, `video`, `video_ocr`, `text_ocr-nerl`?
- Inputs: `meta.source.mediaurl`, _some OCR and entity linking output (e.g.`processing.results.text_ocr-nerl`_, _entities from metadata (?)_
- Output format:


### Shot detection

- Name: `video_shots`
- Dependencies (`processing.available_data`): `metadata`, `video`
- Inputs: `meta.source.mediaurl`
- Output format:


### ASR

- Name: `audio_transcript`
- Dependencies (`processing.available_data`): `metadata`, `video` or `audio`, ...?
- Inputs: `meta.source.mediaurl`, _entities from metadata (?)_
- Output format:


### Speaker recognition

- Name: `audio_speaker`
- Dependencies (`processing.available_data`): `metadata`, `video` or `audio`, ...?
- Inputs: `meta.source.mediaurl`, _entities from metadata (?)_
- Output format:


## UIMA pipelines