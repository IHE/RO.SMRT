Instance: RegistrationImagingStudy1
InstanceOf: RegistrationImagingStudy
Usage: #example
Title: "Example Rigid Registration Imaging Study"
Description: "Example of an Imaging Study for a rigid spatial registration between the planning CT and a supporting PET image series."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.45298.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#REG
* series[0].uid = "2.16.124.113543.6003.2588828330.45298.1.6"
* series[0].modality = $DCM#REG
* series[0].description = "Rigid registration CT to PET"
* series[0].instance[0].uid = "2.16.124.113543.6003.2588828330.45298.1.6.1"
* series[0].instance[0].sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.66.1 "Spatial Registration Storage"
* endpoint = Reference(DICOMEndpoint1)

Instance: RegistrationImagingStudy2
InstanceOf: RegistrationImagingStudy
Usage: #example
Title: "Example Deformable Registration Imaging Study"
Description: "Example of an Imaging Study for a deformable spatial registration between the planning CT and a supporting MR image series."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.45298.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#REG
* series[0].uid = "2.16.124.113543.6003.2588828330.45298.1.7"
* series[0].modality = $DCM#REG
* series[0].description = "Deformable registration CT to MR"
* series[0].instance[0].uid = "2.16.124.113543.6003.2588828330.45298.1.7.1"
* series[0].instance[0].sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.66.3 "Deformable Spatial Registration Storage"
* endpoint = Reference(DICOMEndpoint1)
