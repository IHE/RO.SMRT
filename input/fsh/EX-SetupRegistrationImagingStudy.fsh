Instance: SetupRegistrationImagingStudy1
InstanceOf: RegistrationImagingStudy
Usage: #example
Title: "Example Setup Registration Imaging Study"
Description: "Example of an Imaging Study for a rigid spatial registration between the cone-beam CT acquired during a treatment session and the planning CT, used for patient positioning."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.73905.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#REG
* series[0].uid = "2.16.124.113543.6003.2588828330.73905.1.3"
* series[0].modality = $DCM#REG
* series[0].description = "Rigid registration CBCT to planning CT"
* series[0].instance[0].uid = "2.16.124.113543.6003.2588828330.73905.1.3.1"
* series[0].instance[0].sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.66.1 "Spatial Registration Storage"
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-09-14T08:18:00+01:00"
