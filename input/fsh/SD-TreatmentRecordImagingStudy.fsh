Profile: TreatmentRecordImagingStudy
Parent: SMRTImagingStudy
Id: treatment-record-imaging-study
Title: "SMRT Treatment Record ImagingStudy Profile"
Description: "The SMRT Treatment Record ImagingStudy Profile defines expectations for the FHIR ImagingStudy resource to represent DICOM RT Beams Treatment Record or RT Ion Beams Treatment Record SOP Instances exchanged within SMRT workflows. Each SOP Instance records the radiation delivered during a treatment session, including partially delivered treatment."
* ^status = #active
* series 1..1 MS
  * modality = $DCM#RTRECORD
  * instance 1..* MS
    * sopClass from TreatmentRecordSOPClassVS (required)
