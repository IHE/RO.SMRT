Instance: PETImagingStudy1
InstanceOf: PETImagingStudy
Usage: #example
Title: "Example PET Imaging Study"
Description: "Example of an Imaging Study for a supporting PET image series used during treatment planning."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.60412.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#PT
* series[0].uid = "2.16.124.113543.6003.2588828330.60412.1.1"
* series[0].modality = $DCM#PT
* series[0].description = "Supporting PET"
* series[0].numberOfInstances = 234
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-08-31T09:45:00+01:00"
