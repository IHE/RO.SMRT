Instance: DeliveryArtifactsReadyMessageHeader1
InstanceOf: DeliveryArtifactsNotificationMessageHeader
Usage: #inline
* id = "7c2e9a41-5b3d-4f8e-a1c6-3d9b8e0f2a57"
* eventCoding = NotificationEventCodeSystem#notification-delivery-artifacts-ready "Delivery Artifacts Ready Notification"
* source.name = "Example TMS"
* source.endpoint = "https://tms.example.org/fhir"
* destination.name = "Example ROIS"
* destination.endpoint = "https://rois.example.org/fhir"
* focus[treatmentRecord][+] = Reference(TreatmentRecordImagingStudy1)
* focus[ct][+] = Reference(CBCTImagingStudy1)
* focus[rtImage][+] = Reference(SetupRTImageImagingStudy1)
* focus[registration][+] = Reference(SetupRegistrationImagingStudy1)
* focus[report][+] = Reference(TreatmentSessionReport1)

Instance: DeliveryArtifactsReadyNotification1
InstanceOf: NotificationsBundle
Usage: #example
Title: "Example Delivery Artifacts Ready Notification"
Description: "Example SMRT notification message in which the TMS reports to the ROIS that the delivery artifacts of a treatment session are available, as used by Report Delivery Artifacts Ready [RO-SMRT-06]. The message references the RT Beams Treatment Record, the cone-beam CT and kV setup images acquired for patient positioning, and the registration of the cone-beam CT to the planning CT, all retrievable from the OST, and it contains an embedded PDF treatment session report."
* timestamp = "2026-09-14T08:30:00+01:00"
* entry[+].fullUrl = "https://tms.example.org/fhir/MessageHeader/7c2e9a41-5b3d-4f8e-a1c6-3d9b8e0f2a57"
* entry[=].resource = DeliveryArtifactsReadyMessageHeader1
* entry[+].fullUrl = "https://tms.example.org/fhir/Patient/Patient1"
* entry[=].resource = Patient1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/TreatmentRecordImagingStudy1"
* entry[=].resource = TreatmentRecordImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/CBCTImagingStudy1"
* entry[=].resource = CBCTImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/SetupRTImageImagingStudy1"
* entry[=].resource = SetupRTImageImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/SetupRegistrationImagingStudy1"
* entry[=].resource = SetupRegistrationImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/DocumentReference/TreatmentSessionReport1"
* entry[=].resource = TreatmentSessionReport1
* entry[+].fullUrl = "https://tms.example.org/fhir/Endpoint/DICOMEndpoint1"
* entry[=].resource = DICOMEndpoint1
