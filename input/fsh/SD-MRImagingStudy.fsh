Profile: MRImagingStudy
Parent: SMRTImagingStudy
Id: mr-imaging-study
Title: "SMRT MR ImagingStudy Profile"
Description: "The SMRT MR ImagingStudy Profile defines expectations for the FHIR ImagingStudy resource to represent a DICOM MR image series exchanged within SMRT workflows, such as a supporting image series used for target and organ-at-risk delineation or an image series acquired during a treatment session on an MR-guided treatment device. The series is identified by its Series Instance UID; listing its SOP Instances is optional."
* ^status = #active
* series 1..1 MS
  * modality = $DCM#MR
  * instance 0..* MS
    * sopClass from MRImageSOPClassVS (required)
