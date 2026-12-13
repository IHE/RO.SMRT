Profile: DeliveryArtifactsNotificationMessageHeader
Parent: NotificationsMessageHeader
Id: delivery-artifacts-notification-messageheader
Title: "Delivery Artifacts Notification MessageHeader Profile"
Description: "The Delivery Artifacts Notification MessageHeader Profile builds on the [Notifications MessageHeader Profile](StructureDefinition-notifications-messageheader.html) and sets minimum expectations for the FHIR [MessageHeader](http://hl7.org/fhir/R4/messageheader.html) resource used by Report Delivery Artifacts Ready [RO-SMRT-06]. The event code is \"notification-delivery-artifacts-ready\", and the focus of the event are the delivery artifacts of a treatment session: the required RT Beams Treatment Records or RT Ion Beams Treatment Records, and optional CT, RT Image, and MR treatment images, spatial registrations, and PDF reports."
* ^experimental = false
* . ^mustSupport = false
* obeys smrt-delivery-record-type
* eventCoding = NotificationEventCodeSystem#notification-delivery-artifacts-ready
* focus 1..* MS
* focus only Reference(SMRTImagingStudy or SMRTReportDocumentReference)
* focus ^slicing.discriminator.type = #profile
* focus ^slicing.discriminator.path = "$this.resolve()"
* focus ^slicing.rules = #open
* focus contains
    treatmentRecord 1..* MS and
    ct 0..* MS and
    rtImage 0..* MS and
    mr 0..* MS and
    registration 0..* MS and
    report 0..* MS
* focus[treatmentRecord] only Reference(TreatmentRecordImagingStudy)
* focus[treatmentRecord] ^short = "RT Beams Treatment Records or RT Ion Beams Treatment Records"
* focus[treatmentRecord] ^type.aggregation = #bundled
* focus[ct] only Reference(CTImagingStudy)
* focus[ct] ^short = "CT image series acquired during the treatment session, such as cone-beam CT"
* focus[ct] ^type.aggregation = #bundled
* focus[rtImage] only Reference(RTImageImagingStudy)
* focus[rtImage] ^short = "RT Images acquired during the treatment session, such as portal or setup images"
* focus[rtImage] ^type.aggregation = #bundled
* focus[mr] only Reference(MRImagingStudy)
* focus[mr] ^short = "MR image series acquired during the treatment session"
* focus[mr] ^type.aggregation = #bundled
* focus[registration] only Reference(RegistrationImagingStudy)
* focus[registration] ^short = "Rigid or deformable spatial registration"
* focus[registration] ^type.aggregation = #bundled
* focus[report] only Reference(SMRTReportDocumentReference)
* focus[report] ^short = "PDF report embedded in a DocumentReference"
* focus[report] ^type.aggregation = #bundled

Invariant: smrt-delivery-record-type
Description: "The treatment records referenced by the message are either all RT Beams Treatment Records or all RT Ion Beams Treatment Records."
Expression: "focus.resolve().ofType(ImagingStudy).series.where(modality.code = 'RTRECORD').instance.sopClass.code.distinct().count() <= 1"
Severity: #error
