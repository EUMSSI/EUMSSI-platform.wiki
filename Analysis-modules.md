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

Index terms and text to show at 2 levels - the whole document or individual shots:
"text_to_index_shotlevel", "text_to_index_doclevel", "text_to_display_shotlevel", "text_to_display_doclevel"

List of text detection: "VideoTextDetection"

```
"video_ocr": {
    "text_to_index_shotlevel": [
        {
            "text": "Surgeon ngoodshape ngOOdShape ingOOdShape l 1gOOdShape ngoodsnape Suvgcon Fl OOdShape Dr. Bernhard Lukas Bornhard",
            "shot_id": 22
		},
		{
			"text": "Report Julia Richter Report. julia Rvpurt Re port",
			"shot_id": 30
		}
	],
	"text_to_index_doclevel": "Surgeon ngoodshape ngOOdShape ingOOdShape l 1gOOdShape ngoodsnape Suvgcon Fl OOdShape Dr. Bernhard Lukas Bornhard",
	"text_to_display_doclevel": "Surgeon Dr. Bernhard Lukas",
	"text_to_display_shotlevel": [
		{
			"text": "Surgeon Dr. Bernhard Lukas",
			"shot_id": 22
		}
	],
	"VideoTextDetection": [
                {
                  "mediaRelIncrTimePoint_HMSF": "00:01:52F14",
                  "imgname": "frame_0000002814",
                  "mediaIncrDuration_S": 6.72,
                  "mediaRelIncrTimePoint": 2814,
                  "mediaRelIncrTimePoint_S": 112.56,
                  "Hypotheses": [
                    {
                      "count": 30,
                      "text": "Surgeon",
                      "score": 31.5836,
                      "rank": 1
                    },
                    {
                      "count": 24,
                      "text": "ngoodshape Surgeon",
                      "score": 30.8028,
                      "rank": 2
                    },
                    {
                      "count": 7,
                      "text": "ngOOdShape Surgeon",
                      "score": 13.8028,
                      "rank": 3
                    },
                    {
                      "count": 2,
                      "text": "ingOOdShape Surgeon",
                      "score": 10.0715,
                      "rank": 4
                    },
                    {
                      "count": 7,
                      "text": "l 1gOOdShape Surgeon",
                      "score": 9.49399,
                      "rank": 5
                    },
                    {
                      "count": 1,
                      "text": "ngoodsnape Surgeon",
                      "score": 7.7293,
                      "rank": 6
                    },
                    {
                      "count": 1,
                      "text": "ngoodshape Suvgcon",
                      "score": 6.62443,
                      "rank": 7
                    },
                    {
                      "count": 1,
                      "text": "Fl OOdShape Surgeon",
                      "score": 6.56631,
                      "rank": 8
                    }
                  ],
                  "Location": {
                    "column": 79,
                    "width": 484,
                    "line": 577,
                    "height": 48
                  },
                  "mediaIncrDuration": 168,
                  "id": 8
                },
                {
                  "mediaRelIncrTimePoint_HMSF": "00:01:52F14",
                  "imgname": "frame_0000002814",
                  "mediaIncrDuration_S": 6.72,
                  "mediaIncrDuration": 168,
                  "mediaRelIncrTimePoint_S": 112.56,
                  "Hypotheses": [
                    {
                      "count": 88,
                      "text": "Dr. Bernhard Lukas",
                      "score": 95.6609,
                      "rank": 1
                    },
                    {
                      "count": 1,
                      "text": "Dr. Bornhard Lukas",
                      "score": 8.05242,
                      "rank": 2
                    }
                  ],
                  "Location": {
                    "column": 425,
                    "width": 323,
                    "line": 547,
                    "height": 34
                  },
                  "mediaRelIncrTimePoint": 2814,
                  "id": 9
                }
              ]
}
```

### Person identification

- Name: `video_persons`
- Dependencies (`processing.available_data`): `metadata`, `video`, `video_ocr`, `text_ocr-nerl`?
- Inputs: `meta.source.mediaurl`, _some OCR and entity linking output (e.g.`processing.results.text_ocr-nerl`_, _entities from metadata (?)_
- Output format: 
Person_Identification is list of people identified from either video, audio, or both. 

Each person has an ID and associated attributes.

If the person has name, "has_name" field is 1 and there is also a list of alternative names.

If the person is visible, "appearing" field is 1 and there is a thumbnail + a list of temporal face segments.

If the person speaks, "speaking" field is 1 and there is a list of temporal face segments.

Field "dbpedia_uri" is inherited from text analysis of NEL.

```
{
    "Person_Identification": {
   	 "P_28":
   	 {
   		 "appearing": 1,
   		 "name": "C0013",
   		 "thumbnail_frame_extracted": 2954,
   		 "attribute": {"gender": [], "face_gender": [], "role": [], "speaker_gender": []},
   		 "has_name": 0,
   		 "face_tracks": [{"end_S": 119.04, "start_S": 117.36}],
   		 "dbpedia_uri": [],
   		 "thumbnail_face_image_url": "http://demo.eumssi.eu/images/11413ef2-aaf0-124e-5eec-6714ac20d194/face_thumbnails/C0013.jpg",
   		 "speaking": 0
   	 },
   	 "P_37":
   	 {
   		 "appearing": 0,
   		 "name": "S26",
   		 "thumbnail_frame_extracted": [],
   		 "attribute": {"gender": [], "face_gender": [], "role": [], "speaker_gender": "M"},
   		 "has_name": 0,
   		 "audio_segments": [{"end_S": 253.96, "start_S": 251.82}],
   		 "dbpedia_uri": [], 
                 "thumbnail_face_image_url": [], 
                 "speaking": 1
   	 },
   	 "P_3":
   	 {
   		 "appearing": 1,
   		 "name": "Laura_Birling",
   		 "thumbnail_frame_extracted": [],
   		 "attribute": {"gender": [], "face_gender": [], "role": [], "speaker_gender": "F"},
   		 "has_name": 1, 
                 "name_hypothesis": ["", "_Laura_Burling", "Laura_Bnrling", "Laura_Birting", "Laura_Blrling", "Laura_Birllng"],
   		 "audio_segments": [{"end_S": 179.73, "start_S": 154.33}],
   		 "face_tracks": [{"end_S": 179.44, "start_S": 152.12}],
   		 "dbpedia_uri": [],
   		 "thumbnail_face_image_url": "http://demo.eumssi.eu/images/11413ef2-aaf0-124e-5eec-6714ac20d194/face_thumbnails/Laura_Birling.jpg",
   		 "speaking": 1
   	 }
    ]
}
```

### Shot detection

- Name: `video_shots`
- Dependencies (`processing.available_data`): `metadata`, `video`
- Inputs: `meta.source.mediaurl`
- Output format: json object video_shots contains "ShotDetection", which is a list of all shot detections. Each detection contains shot id, start and end timestamp, start and end frame, and id of the keyframe. Keyframes are uploaded to http://demo.eumssi.eu/images/{item_id}/keyframes/keyframe%08d.jpg % (keyframe_id)
```
{
    "video_shots":
                "ShotDetection": [
                {
                  "end_FN": "73",
                  "end_S": "2.92",
                  "start_FN": "0",
                  "start_S": "0",
                  "keyframe": "37",
                  "id": "1"
                },
                {
                  "end_FN": "116",
                  "end_S": "4.64",
                  "start_FN": "74",
                  "start_S": "2.96",
                  "keyframe": "95",
                  "id": "2"
                }
           ]
}
```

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

UIMA pipelines for a variety of tasks are defined in https://github.com/EUMSSI/EUMSSI-UIMA-pipelines

This includes named entitity recognition and linking, polarity detection, speech recognition correction and cleanup, various segmentation methods, quote extraction and indexing, and many more.

All UIMA pipelines (and their components) use a common type system, defined in https://github.com/EUMSSI/EUMSSI-UIMA-TS, for project specific annotations, while leveraging DKpro's type system (https://dkpro.github.io/dkpro-core/releases/1.7.0/typesystem/), which is gathering strong support in the UIMA community as a common basis for analysis engines from different institutions (and possible future "official" endorsement), for all "standard" NLP task.