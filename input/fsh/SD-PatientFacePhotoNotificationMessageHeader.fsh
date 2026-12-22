Profile: PatientFacePhotoNotificationMessageHeader
Parent: NotificationsMessageHeader
Id: patient-face-photo-notification-messageheader
Title: "Patient Face Photo Notification MessageHeader Profile"
Description: "The Patient Face Photo Notification MessageHeader Profile builds on the [Notifications MessageHeader Profile](StructureDefinition-notifications-messageheader.html) and sets minimum expectations for the FHIR [MessageHeader](http://hl7.org/fhir/R4/messageheader.html) resource used by Send Patient Face Photo [RO-SMRT-01]. The event code is \"notification-patient-face-photo\", and the focus of the event is the Patient, which contains the patient's current face photo, or no face photo if the face photo has been removed."
* ^experimental = false
* . ^mustSupport = false
* eventCoding = NotificationEventCodeSystem#notification-patient-face-photo
* focus 1..1 MS
* focus only Reference(SMRTPatientFacePhoto)
* focus ^short = "Patient with the current face photo, if any"
