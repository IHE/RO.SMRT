Instance: IHE.SMRT.TreatmentManagementSystem
InstanceOf: CapabilityStatement
Title: "SMRT Treatment Management System (TMS)"
Usage: #definition
* description = """
Requirements CapabilityStatement for the Treatment Management System (TMS) actor of the Shared Management of Radiation Treatments (SMRT) Profile.

The TMS acts as the Sender of SMRT notifications. It sends the notifications to the configured `$process-message` endpoint of the ROIS and does not need to support RESTful interactions on resources, such as `read`, `search`, `create`, or `update`.

This version covers Report Planning Artifacts Ready [RO-SMRT-02] and Report Delivery Artifacts Ready [RO-SMRT-06].
"""
* url = "https://profiles.ihe.net/RO/SMRT/CapabilityStatement/IHE.SMRT.TreatmentManagementSystem"
* name = "IHE_SMRT_TreatmentManagementSystem"
* title = "SMRT Treatment Management System (TMS)"
* status = #active
* experimental = false
* date = "2026-12-21"
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #application/fhir+json
* format[=].extension[+].url = $expectation
* format[=].extension[=].valueCode = #SHALL
* format[+] = #application/fhir+xml
* format[=].extension[+].url = $expectation
* format[=].extension[=].valueCode = #MAY
* rest
  * mode = #client
  * documentation = """
The TMS, as the Sender of SMRT notifications:

1. **SHALL** send the notifications of [RO-SMRT-02](RO-SMRT-02.html) and [RO-SMRT-06](RO-SMRT-06.html) with the `$process-message` operation to the configured endpoint of the ROIS, as described in the [messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3).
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
    * supportedProfile[+] = Canonical(PlanningArtifactsNotificationMessageHeader)
    * supportedProfile[+] = Canonical(DeliveryArtifactsNotificationMessageHeader)
    * documentation = "MessageHeader of the sent notifications, identifying the notification event."
  * resource[+]
    * type = #Patient
    * supportedProfile[+] = Canonical(SMRTPatient)
    * documentation = "Patient that a sent notification concerns."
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
    * documentation = "References to the DICOM artifacts of a sent notification, which are available for retrieval from the OST."
  * resource[+]
    * type = #DocumentReference
    * supportedProfile[+] = Canonical(SMRTReportDocumentReference)
    * documentation = "PDF reports embedded in a sent notification."
  * resource[+]
    * type = #Endpoint
    * supportedProfile[+] = Canonical(SMRTEndpoint)
    * documentation = "Endpoints of the OST from which the referenced DICOM artifacts can be retrieved."
  * operation[+]
    * extension[+].url = $expectation
    * extension[=].valueCode = #SHALL
    * name = "process-message"
    * definition = "http://hl7.org/fhir/OperationDefinition/MessageHeader-process-message"
    * documentation = """
The TMS **SHALL** send SMRT notifications with the `$process-message` operation. Notification events:

- `notification-planning-artifacts-ready`: [Report Planning Artifacts Ready \\[RO-SMRT-02\\]](RO-SMRT-02.html)
- `notification-delivery-artifacts-ready`: [Report Delivery Artifacts Ready \\[RO-SMRT-06\\]](RO-SMRT-06.html)
"""
