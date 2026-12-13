Profile: RegistrationImagingStudy
Parent: SMRTImagingStudy
Id: registration-imaging-study
Title: "SMRT Registration ImagingStudy Profile"
Description: "The SMRT Registration ImagingStudy Profile defines expectations for the FHIR ImagingStudy resource to represent a DICOM spatial registration exchanged within SMRT workflows, such as a rigid or deformable registration between the planning CT and a supporting image series."
* ^status = #active
* series 1..1 MS
  * modality = $DCM#REG
  * instance 1..* MS
    * sopClass from RegistrationSOPClassVS (required)
