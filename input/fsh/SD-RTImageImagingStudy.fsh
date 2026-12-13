Profile: RTImageImagingStudy
Parent: SMRTImagingStudy
Id: rt-image-imaging-study
Title: "SMRT RT Image ImagingStudy Profile"
Description: "The SMRT RT Image ImagingStudy Profile defines expectations for the FHIR ImagingStudy resource to represent a DICOM series of RT Image SOP Instances exchanged within SMRT workflows, such as digitally reconstructed radiographs (DRRs) that serve as reference images for patient positioning, or portal and setup images acquired during a treatment session."
* ^status = #active
* series 1..1 MS
  * modality = $DCM#RTIMAGE
  * instance 0..* MS
    * sopClass from RTImageSOPClassVS (required)
