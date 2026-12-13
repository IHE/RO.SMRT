Profile: PETImagingStudy
Parent: SMRTImagingStudy
Id: pet-imaging-study
Title: "SMRT PET ImagingStudy Profile"
Description: "The SMRT PET ImagingStudy Profile defines expectations for the FHIR ImagingStudy resource to represent a DICOM Positron Emission Tomography (PET) image series exchanged within SMRT workflows, such as a supporting image series used for target delineation. The series is identified by its Series Instance UID; listing its SOP Instances is optional."
* ^status = #active
* series 1..1 MS
  * modality = $DCM#PT
  * instance 0..* MS
    * sopClass from PETImageSOPClassVS (required)
