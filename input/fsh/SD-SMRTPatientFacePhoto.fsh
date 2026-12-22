Profile: SMRTPatientFacePhoto
Parent: SMRTPatient
Id: smrt-patient-face-photo
Title: "SMRT Patient Face Photo Profile"
Description: "The SMRT Patient Face Photo Profile builds on the [SMRT Patient Profile](StructureDefinition-smrt-patient.html) and represents the patient and the patient's current face photo in Send Patient Face Photo [RO-SMRT-01]. The face photo supports the identification of the patient before treatment delivery. It is embedded in `Patient.photo` as a JPEG or PNG image. If the patient has no current face photo, for example because it has been removed in the ROIS, `Patient.photo` is absent."
* ^status = #active
* ^experimental = false
* photo 0..1 MS
* photo ^short = "Current face photo of the patient"
* photo ^comment = "Absent if the patient has no current face photo, for example because it has been removed in the ROIS. The photo is embedded in the message; a reference to an external location is not allowed."
* photo.contentType 1..1 MS
* photo.contentType from FacePhotoContentTypeValueSet (required)
* photo.data 1..1 MS
* photo.url 0..0
* photo.creation MS
* photo.creation ^short = "Date and time the photo was taken"
