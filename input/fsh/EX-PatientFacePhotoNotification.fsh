Instance: PatientFacePhotoMessageHeader1
InstanceOf: PatientFacePhotoNotificationMessageHeader
Usage: #inline
* id = "3d8f6b2e-9a41-4c7d-b5e0-6f1a2c9d8e47"
* eventCoding = NotificationEventCodeSystem#notification-patient-face-photo "Patient Face Photo Notification"
* source.name = "Example ROIS"
* source.endpoint = "https://rois.example.org/fhir"
* destination.name = "Example TMS"
* destination.endpoint = "https://tms.example.org/fhir"
* focus = Reference(PatientWithFacePhoto1)

Instance: PatientFacePhotoNotification1
InstanceOf: NotificationsBundle
Usage: #example
Title: "Example Patient Face Photo Notification"
Description: "Example SMRT notification message in which the ROIS sends the current face photo of the patient to the TMS, as used by Send Patient Face Photo [RO-SMRT-01]. The photo, a synthetic placeholder silhouette, was taken at the CT simulation and is embedded in the Patient resource."
* timestamp = "2026-09-02T08:40:00+01:00"
* entry[+].fullUrl = "https://rois.example.org/fhir/MessageHeader/3d8f6b2e-9a41-4c7d-b5e0-6f1a2c9d8e47"
* entry[=].resource = PatientFacePhotoMessageHeader1
* entry[+].fullUrl = "https://rois.example.org/fhir/Patient/PatientWithFacePhoto1"
* entry[=].resource = PatientWithFacePhoto1
