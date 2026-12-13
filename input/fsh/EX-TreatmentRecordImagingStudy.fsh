Instance: TreatmentRecordImagingStudy1
InstanceOf: TreatmentRecordImagingStudy
Usage: #example
Title: "Example Treatment Record Imaging Study"
Description: "Example of an Imaging Study for an RT Beams Treatment Record created during a treatment session in which the example treatment plan was delivered."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.45298.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#RTRECORD
* series[0].uid = "2.16.124.113543.6003.2588828330.45298.1.8"
* series[0].modality = $DCM#RTRECORD
* series[0].description = "Treatment records"
* series[0].instance[0].uid = "2.16.124.113543.6003.2588828330.45298.1.8.1"
* series[0].instance[0].sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.481.4 "RT Beams Treatment Record Storage"
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-09-14T08:24:00+01:00"
