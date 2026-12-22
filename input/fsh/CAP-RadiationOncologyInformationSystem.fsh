Instance: IHE.SMRT.RadiationOncologyInformationSystem
InstanceOf: CapabilityStatement
Title: "SMRT Radiation Oncology Information System (ROIS)"
Usage: #definition
* description = """
Requirements CapabilityStatement for the Radiation Oncology Information System (ROIS) actor of the Shared Management of Radiation Treatments (SMRT) Profile.

The ROIS acts as the Receiver of the SMRT notifications it receives from the TMS, for which it provides an HTTP endpoint for the FHIR `$process-message` operation, and as the Sender of the SMRT notifications it sends to the configured `$process-message` endpoint of the TMS. It does not need to support RESTful interactions on resources, such as `read`, `search`, `create`, or `update`.

This version covers Send Patient Face Photo [RO-SMRT-01], Report Planning Artifacts Ready [RO-SMRT-02], and Report Delivery Artifacts Ready [RO-SMRT-06]. The DICOM transaction Retrieve DICOM Artifacts [RO-SMRT-03] is not described by this CapabilityStatement.
"""
* url = "https://profiles.ihe.net/RO/SMRT/CapabilityStatement/IHE.SMRT.RadiationOncologyInformationSystem"
* name = "IHE_SMRT_RadiationOncologyInformationSystem"
* title = "SMRT Radiation Oncology Information System (ROIS)"
* status = #active
* experimental = false
* date = "2026-12-22"
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #application/fhir+json
* format[=].extension[+].url = $expectation
* format[=].extension[=].valueCode = #SHALL
* format[+] = #application/fhir+xml
* format[=].extension[+].url = $expectation
* format[=].extension[=].valueCode = #MAY
* rest[+]
  * mode = #server
  * documentation = """
The ROIS, as the Receiver of SMRT notifications:

1. **SHALL** support the `$process-message` operation for the notifications of [RO-SMRT-02](RO-SMRT-02.html) and [RO-SMRT-06](RO-SMRT-06.html), as described in the [messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3).
1. **SHALL** support the JSON format.
1. **SHOULD** publish a CapabilityStatement at `GET [base]/metadata`, which can be a static document.
1. Does not need to support RESTful interactions on the resources contained in the notifications, or to store these resources.
"""
  * security
    * description = "See the [SMRT Security Considerations](volume-1.html#security-considerations). Recommend [ATNA](https://profiles.ihe.net/ITI/TF/Volume1/ch-9.html); encouraged [IHE IUA](https://profiles.ihe.net/ITI/IUA/index.html)."
  * resource[+]
    * type = #Bundle
    * supportedProfile[+] = Canonical(NotificationsBundle)
    * documentation = "Message Bundles received with the `$process-message` operation."
  * resource[+]
    * type = #MessageHeader
    * supportedProfile[+] = Canonical(PlanningArtifactsNotificationMessageHeader)
    * supportedProfile[+] = Canonical(DeliveryArtifactsNotificationMessageHeader)
    * documentation = "MessageHeader of the received notifications. The event code determines how the notification is processed."
  * resource[+]
    * type = #Patient
    * supportedProfile[+] = Canonical(SMRTPatient)
    * documentation = "Patient that a received notification concerns."
  * resource[+]
    * type = #ImagingStudy
    * supportedProfile[+] = Canonical(PlanImagingStudy)
    * supportedProfile[+] = Canonical(StructImagingStudy)
    * supportedProfile[+] = Canonical(DoseImagingStudy)
    * supportedProfile[+] = Canonical(CTImagingStudy)
    * supportedProfile[+] = Canonical(RTImageImagingStudy)
    * supportedProfile[+] = Canonical(MRImagingStudy)
    * supportedProfile[+] = Canonical(PETImagingStudy)
    * supportedProfile[+] = Canonical(RegistrationImagingStudy)
    * supportedProfile[+] = Canonical(TreatmentRecordImagingStudy)
    * documentation = "References to the DICOM artifacts of a received notification, which the ROIS can retrieve using [Retrieve DICOM Artifacts \\[RO-SMRT-03\\]](RO-SMRT-03.html)."
  * resource[+]
    * type = #DocumentReference
    * supportedProfile[+] = Canonical(SMRTReportDocumentReference)
    * documentation = "PDF reports embedded in a received notification."
  * resource[+]
    * type = #Endpoint
    * supportedProfile[+] = Canonical(SMRTEndpoint)
    * documentation = "Endpoints from which the referenced DICOM artifacts can be retrieved."
  * operation[+]
    * extension[+].url = $expectation
    * extension[=].valueCode = #SHALL
    * name = "process-message"
    * definition = "http://hl7.org/fhir/OperationDefinition/MessageHeader-process-message"
    * documentation = """
The ROIS **SHALL** accept SMRT notifications with the `$process-message` operation and respond as described in the [messaging framework](volume-1.html#messaging-framework). Supported notification events:

- `notification-planning-artifacts-ready`: [Report Planning Artifacts Ready \\[RO-SMRT-02\\]](RO-SMRT-02.html)
- `notification-delivery-artifacts-ready`: [Report Delivery Artifacts Ready \\[RO-SMRT-06\\]](RO-SMRT-06.html)
"""
* rest[+]
  * mode = #client
  * documentation = """
The ROIS, as the Sender of SMRT notifications:

1. **SHALL** send the notifications of [RO-SMRT-01](RO-SMRT-01.html) with the `$process-message` operation to the configured endpoint of the TMS, as described in the [messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3).
1. **SHALL** support the JSON format.
1. **SHOULD** retain undelivered notifications and resend them as described in Delivery and Error Handling of the messaging framework.
"""
  * security
    * description = "See the [SMRT Security Considerations](volume-1.html#security-considerations). Recommend [ATNA](https://profiles.ihe.net/ITI/TF/Volume1/ch-9.html); encouraged [IHE IUA](https://profiles.ihe.net/ITI/IUA/index.html)."
  * resource[+]
    * type = #Bundle
    * supportedProfile[+] = Canonical(NotificationsBundle)
    * documentation = "Message Bundles sent with the `$process-message` operation."
  * resource[+]
    * type = #MessageHeader
    * supportedProfile[+] = Canonical(PatientFacePhotoNotificationMessageHeader)
    * documentation = "MessageHeader of the sent notifications, identifying the notification event."
  * resource[+]
    * type = #Patient
    * supportedProfile[+] = Canonical(SMRTPatientFacePhoto)
    * documentation = "Patient that a sent notification concerns, with the current face photo of the patient, if any."
  * operation[+]
    * extension[+].url = $expectation
    * extension[=].valueCode = #SHALL
    * name = "process-message"
    * definition = "http://hl7.org/fhir/OperationDefinition/MessageHeader-process-message"
    * documentation = """
The ROIS **SHALL** send SMRT notifications with the `$process-message` operation. Notification events:

- `notification-patient-face-photo`: [Send Patient Face Photo \\[RO-SMRT-01\\]](RO-SMRT-01.html)
"""
* messaging
  * documentation = """
The ROIS **SHOULD** recognize resent notifications by their `MessageHeader.id`, and **SHOULD** declare the period during which it keeps received `MessageHeader.id` values in `messaging.reliableCache` of the CapabilityStatement that it publishes. See Message Identity and Duplicates in the [messaging framework](volume-1.html#messaging-framework).
"""
