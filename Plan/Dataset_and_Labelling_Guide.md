# Dataset and Labelling Guide

## 1. Detector ontology
Eight classes: `car`, `two_wheeler`, `auto_rickshaw`, `bus`, `truck`, `bicycle`, `person`, `animal`.
- A motorcycle/scooter with rider is one `two_wheeler` box; do not separately label rider as `person`.
- Label visible object extent consistently; truncated/occluded instances follow one documented visibility policy.
- Do not infer hidden object class from context. Mark ambiguous/ignore regions according to the chosen annotation export policy.
- Keep class IDs fixed in a versioned mapping; never silently reorder IDs between datasets.

## 2. Dataset roles
- COCO: pretrained initialization/general visual prior; not Indian road domain validation.
- IDD / IDD-Detection: Indian road domain adaptation; verify exact release, counts, labels and licence against official distribution before use.
- UA-DETRAC: elevated-view vehicle detection/tracking adaptation; sample frames rather than treating adjacent frames as independent images.
- TU-DAT: trajectory/incident context; not assumed to be a drop-in detector dataset.
- UW-Bench: waterlogging segmentation stretch only; confirm access and licence before inclusion.
- DriveIndia: candidate source only until official provenance/access/licence is verified.
- Own approved site footage is essential for camera-specific validation; collection pending until permissions and footage are confirmed.
- BDD100K or other licensed generic datasets are contingency domain data, not equivalent to Indian-specific validation.

## 3. Annotation workflow
Use CVAT or Label Studio with project ontology locked. Create written instructions and positive/negative examples before bulk labelling. Annotators work independently on overlapping QA subset. Adjudicate disagreements; record annotator, reviewer, date and label revision. Export original annotations and normalized training format; retain mapping and checksums.

## 4. Sampling and leakage prevention
Sample across site, camera, time-of-day, weather, traffic density and event type. Avoid near-duplicate adjacent frames. Split by capture session/site/time, never random frame-level split when frames share a video. Keep test set sealed until final evaluation. Ensure night/rain subsets are reported separately where available.

## 5. QA
Track per-class instance counts, empty-image rate, invalid boxes, boxes outside frame, duplicate boxes, class confusion, tiny-object policy, occlusion/truncation distribution and annotator disagreement. Review class balance and image provenance. Keep a correction log.

## 6. Project quantities and limitations
Master/v2 working targets include 2,000–3,000 own frames, with desired night/rain coverage where available; these are targets, not collected data. Dataset quantities quoted in prior drafts must be rechecked against official releases and not copied as guaranteed availability. Licences and access status are unresolved until verified.
