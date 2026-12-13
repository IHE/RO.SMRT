Instance: MRImagingStudy1
InstanceOf: MRImagingStudy
Usage: #example
Title: "Example MR Imaging Study"
Description: "Example of an Imaging Study for a supporting MR image series used during treatment planning."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.51734.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#MR
* series[0].uid = "2.16.124.113543.6003.2588828330.51734.1.1"
* series[0].modality = $DCM#MR
* series[0].description = "Supporting MR"
* series[0].numberOfInstances = 176
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-08-27T14:10:00+01:00"
