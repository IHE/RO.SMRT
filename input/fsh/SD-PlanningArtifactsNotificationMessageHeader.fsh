Profile: PlanningArtifactsNotificationMessageHeader
Parent: NotificationsMessageHeader
Id: planning-artifacts-notification-messageheader
Title: "Planning Artifacts Notification MessageHeader Profile"
Description: "The Planning Artifacts Notification MessageHeader Profile builds on the [Notifications MessageHeader Profile](StructureDefinition-notifications-messageheader.html) and sets minimum expectations for the FHIR [MessageHeader](http://hl7.org/fhir/R4/messageheader.html) resource used by Report Planning Artifacts Ready [RO-SMRT-02]. The event code is \"notification-planning-artifacts-ready\", and the focus of the event are the planning artifacts of a treatment plan: the required RT (Ion) Plan, RT Structure Set, RT Dose, and CT image series referenced by the RT Structure Set, and optional RT Images, supporting MR and PET image series, spatial registrations, and PDF reports."
* ^experimental = false
* . ^mustSupport = false
* eventCoding = NotificationEventCodeSystem#notification-planning-artifacts-ready
* focus 4..* MS
* focus only Reference(SMRTImagingStudy or SMRTReportDocumentReference)
* focus ^slicing.discriminator.type = #profile
* focus ^slicing.discriminator.path = "$this.resolve()"
* focus ^slicing.rules = #open
* focus contains
    plan 1..1 MS and
    struct 1..1 MS and
    dose 1..1 MS and
    ct 1..1 MS and
    rtImage 0..* MS and
    mr 0..* MS and
    pet 0..* MS and
    registration 0..* MS and
    report 0..* MS
* focus[plan] only Reference(PlanImagingStudy)
* focus[plan] ^short = "RT Plan or RT Ion Plan"
* focus[plan] ^type.aggregation = #bundled
* focus[struct] only Reference(StructImagingStudy)
* focus[struct] ^short = "RT Structure Set"
* focus[struct] ^type.aggregation = #bundled
* focus[dose] only Reference(DoseImagingStudy)
* focus[dose] ^short = "RT Dose"
* focus[dose] ^type.aggregation = #bundled
* focus[ct] only Reference(CTImagingStudy)
* focus[ct] ^short = "CT image series referenced by the RT Structure Set"
* focus[ct] ^type.aggregation = #bundled
* focus[rtImage] only Reference(RTImageImagingStudy)
* focus[rtImage] ^short = "RT Images, such as digitally reconstructed radiographs (DRRs)"
* focus[rtImage] ^type.aggregation = #bundled
* focus[mr] only Reference(MRImagingStudy)
* focus[mr] ^short = "Supporting MR image series"
* focus[mr] ^type.aggregation = #bundled
* focus[pet] only Reference(PETImagingStudy)
* focus[pet] ^short = "Supporting PET image series"
* focus[pet] ^type.aggregation = #bundled
* focus[registration] only Reference(RegistrationImagingStudy)
* focus[registration] ^short = "Rigid or deformable spatial registration"
* focus[registration] ^type.aggregation = #bundled
* focus[report] only Reference(SMRTReportDocumentReference)
* focus[report] ^short = "PDF report embedded in a DocumentReference"
* focus[report] ^type.aggregation = #bundled
