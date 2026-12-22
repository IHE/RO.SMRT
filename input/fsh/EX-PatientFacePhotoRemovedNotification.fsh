Instance: PatientFacePhotoRemovedMessageHeader1
InstanceOf: PatientFacePhotoNotificationMessageHeader
Usage: #inline
* id = "a6c41e93-2f7b-4d58-8e1a-0b9d3c7f5e26"
* eventCoding = NotificationEventCodeSystem#notification-patient-face-photo "Patient Face Photo Notification"
* source.name = "Example ROIS"
* source.endpoint = "https://rois.example.org/fhir"
* destination.name = "Example TMS"
* destination.endpoint = "https://tms.example.org/fhir"
* focus = Reference(Patient1)

Instance: PatientFacePhotoRemovedNotification1
InstanceOf: NotificationsBundle
Usage: #example
Title: "Example Patient Face Photo Removed Notification"
Description: "Example SMRT notification message in which the ROIS informs the TMS that the patient has no current face photo, as used by Send Patient Face Photo [RO-SMRT-01], for example after a photo recorded for the wrong patient has been removed in the ROIS. The Patient resource contains no photo."
* timestamp = "2026-09-02T08:32:00+01:00"
* entry[+].fullUrl = "https://rois.example.org/fhir/MessageHeader/a6c41e93-2f7b-4d58-8e1a-0b9d3c7f5e26"
* entry[=].resource = PatientFacePhotoRemovedMessageHeader1
* entry[+].fullUrl = "https://rois.example.org/fhir/Patient/Patient1"
* entry[=].resource = Patient1
