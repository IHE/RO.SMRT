Instance: SetupRTImageImagingStudy1
InstanceOf: RTImageImagingStudy
Usage: #example
Title: "Example Setup RT Image Imaging Study"
Description: "Example of an Imaging Study for a series of kV setup images acquired for patient positioning during a treatment session."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.73905.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#RTIMAGE
* series[0].uid = "2.16.124.113543.6003.2588828330.73905.1.2"
* series[0].modality = $DCM#RTIMAGE
* series[0].description = "kV setup images"
* series[0].numberOfInstances = 2
* series[0].instance[0].uid = "2.16.124.113543.6003.2588828330.73905.1.2.1"
* series[0].instance[0].sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.481.1 "RT Image Storage"
* series[0].instance[1].uid = "2.16.124.113543.6003.2588828330.73905.1.2.2"
* series[0].instance[1].sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.481.1 "RT Image Storage"
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-09-14T08:14:00+01:00"
