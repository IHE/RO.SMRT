Instance: PlanningArtifactsReadyMessageHeader1
InstanceOf: PlanningArtifactsNotificationMessageHeader
Usage: #inline
* id = "0f5b2c3a-8e4d-4a6f-9b1c-2d3e4f5a6b7c"
* eventCoding = NotificationEventCodeSystem#notification-planning-artifacts-ready "Planning Artifacts Ready Notification"
* source.name = "Example TMS"
* source.endpoint = "https://tms.example.org/fhir"
* destination.name = "Example ROIS"
* destination.endpoint = "https://rois.example.org/fhir"
* focus[plan] = Reference(PlanImagingStudy1)
* focus[struct] = Reference(StructImagingStudy1)
* focus[dose] = Reference(DoseImagingStudy1)

Instance: PlanningArtifactsReadyNotification1
InstanceOf: NotificationsBundle
Usage: #example
Title: "Example Planning Artifacts Ready Notification"
Description: "Example SMRT notification message in which the TMS reports to the ROIS that the RT Plan, RT Structure Set, and RT Dose of a treatment plan are available for retrieval, as used by Report Planning Artifacts Ready [RO-SMRT-02]."
* timestamp = "2026-09-09T10:20:00+01:00"
* entry[+].fullUrl = "https://tms.example.org/fhir/MessageHeader/0f5b2c3a-8e4d-4a6f-9b1c-2d3e4f5a6b7c"
* entry[=].resource = PlanningArtifactsReadyMessageHeader1
* entry[+].fullUrl = "https://tms.example.org/fhir/Patient/Patient1"
* entry[=].resource = Patient1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/PlanImagingStudy1"
* entry[=].resource = PlanImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/StructImagingStudy1"
* entry[=].resource = StructImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/ImagingStudy/DoseImagingStudy1"
* entry[=].resource = DoseImagingStudy1
* entry[+].fullUrl = "https://tms.example.org/fhir/Endpoint/DICOMEndpoint1"
* entry[=].resource = DICOMEndpoint1
