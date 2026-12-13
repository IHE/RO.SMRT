Instance: CBCTImagingStudy1
InstanceOf: CTImagingStudy
Usage: #example
Title: "Example Cone-Beam CT Imaging Study"
Description: "Example of an Imaging Study for a cone-beam CT (CBCT) image series acquired for patient positioning during a treatment session."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.73905.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#CT
* series[0].uid = "2.16.124.113543.6003.2588828330.73905.1.1"
* series[0].modality = $DCM#CT
* series[0].description = "CBCT"
* series[0].numberOfInstances = 88
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-09-14T08:16:00+01:00"
