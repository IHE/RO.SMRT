Profile: CTImagingStudy
Parent: SMRTImagingStudy
Id: ct-imaging-study
Title: "SMRT CT ImagingStudy Profile"
Description: "The SMRT CT ImagingStudy Profile defines expectations for the FHIR ImagingStudy resource to represent a DICOM CT image series exchanged within SMRT workflows, such as the planning CT image series referenced by an RT Structure Set or a cone-beam CT (CBCT) image series acquired for patient positioning during a treatment session. The series is identified by its Series Instance UID; listing its SOP Instances is optional."
* ^status = #active
* series 1..1 MS
  * modality = $DCM#CT
  * instance 0..* MS
    * sopClass from CTImageSOPClassVS (required)
