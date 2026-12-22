<a name="significant-changes"> </a>

### Significant Changes

This is the first version of the SMRT Profile. There are no significant changes from a previous
revision.

<a name="issues"> </a>

### Issues

<a name="submit-an-issue"> </a>

#### Submit an Issue

IHE welcomes [new issues](https://github.com/IHE/RO.SMRT/issues/new) from the GitHub community. For
those without GitHub access, issues can be submitted using the
[Radiation Oncology Public Comment form](https://www.ihe.net/Radiation_Oncology_Public_Comments/).

As issues are submitted, they are managed as [SMRT GitHub issues](https://github.com/IHE/RO.SMRT/issues),
where discussions and workarounds can be found. After the profile is published, critical issues are
processed using the [IHE Change Proposal](https://wiki.ihe.net/index.php/Category:CPs) process.

<a name="open-issues"> </a>

#### Open Issues

IHE-RO invites comments on the following issues. Each open issue is tracked as a GitHub issue with the
label [`open-issue`](https://github.com/IHE/RO.SMRT/issues?q=label%3Aopen-issue).

<a name="SMRT_001"> </a>

##### SMRT_001: Representation and Exchange of Approvals

[GitHub issue \#26](https://github.com/IHE/RO.SMRT/issues/26). Affects:
[Approvals](volume-1.html#radiotherapy-treatment-concepts) in Volume 1 Section XX.4.1.1,
[Table XX.1-1](volume-1.html#actors-and-transactions), and the Treatment Approval steps of
[Use Case \#1](volume-1.html#figure-usecase1-processflow).

**Question:** Which actor records the physician intent approval, the plan approval, and the treatment
approval, and how are approvals communicated between the ROIS and the TMS?

**Current position:** The definitions of the three approvals are draft. Use Case \#1 describes the ROIS
sending the treatment approval to the TMS, but no transaction in Table XX.1-1 conveys approvals. The
guide defines the [Approval Notification MessageHeader Profile](StructureDefinition-approval-notification-messageheader.html),
the [Plan Approval Provenance Profile](StructureDefinition-plan-approval-provenance.html), and the
`notification-plan-approval` event code, which are not yet used by a transaction.

<a name="SMRT_002"> </a>

##### SMRT_002: Granularity of Prospective Treatment Assignments Under Option 2A

[GitHub issue \#27](https://github.com/IHE/RO.SMRT/issues/27). Affects:
[Treatment State Management and Authority](volume-1.html#treatment-state-management) in Volume 1
Section XX.4.1.2.

**Question:** If Option 2A is introduced, at which level are treatment appointments associated with
prospective treatment information: treatment course, treatment plan, treatment fraction, or treatment
session? How is divergence handled, such as partial or missed treatment, plan changes, and moving
treatment to another treatment device or TMS?

**Current position:** This version of SMRT follows Option 1. Option 2A is under consideration and could
be introduced as the profile is developed further.

<a name="SMRT_003"> </a>

##### SMRT_003: Patient Identity and Encounter Management as Required Actor Groupings

[GitHub issue \#4](https://github.com/IHE/RO.SMRT/issues/4). Affects:
[Table XX.1-1](volume-1.html#actors-and-transactions),
[Required Actor Groupings](volume-1.html#required-groupings), and
[Cross-Profile Considerations](volume-1.html#other-grouping).

**Question:** Should Patient Identity Management [ITI-30] and Patient Encounter Management [ITI-31] be
replaced by required actor groupings with the actors of the ITI Patient Administration Management
(PAM) Profile, instead of being listed as SMRT transactions?

**Current position:** Both transactions are listed as SMRT transactions in Table XX.1-1. A grouping is
only possible if SMRT does not relax any PAM requirements. How patient information flowing from the
TMS to the ROIS is handled also needs to be documented.

<a name="SMRT_004"> </a>

##### SMRT_004: Direction of Appointment Notification [RAD-48]

[GitHub issue \#28](https://github.com/IHE/RO.SMRT/issues/28). Affects:
[Table XX.1-1](volume-1.html#actors-and-transactions), Figure XX.1-2, and the Treatment Delivery
steps of [Use Case \#1](volume-1.html#figure-usecase1-processflow).

**Question:** Does the TMS also initiate Appointment Notification [RAD-48], for example when the patient
checks in for a treatment appointment at the TMS? If so, which SIU trigger event represents the patient
check-in?

**Current position:** Table XX.1-1 and Figure XX.1-2 list the TMS only as the responder of [RAD-48].
The Use Case \#1 process flow shows either the ROIS or the TMS sending an SIU^S13 message at patient
check-in.

<a name="SMRT_005"> </a>

##### SMRT_005: Reporting Changes to Planning Artifacts

[GitHub issue \#29](https://github.com/IHE/RO.SMRT/issues/29). Affects: the Trigger
Events of [Report Planning Artifacts Ready \[RO-SMRT-02\]](RO-SMRT-02.html).

**Question:** Whether and how does the TMS report changes to the planning artifacts of a treatment
plan, for example after replanning or after the approval of the plan has been withdrawn?

**Current position:** The TMS reports the planning artifacts after a treatment plan has been imported
and approved. Changes to reported planning artifacts are not addressed.

<a name="SMRT_006"> </a>

##### SMRT_006: Notifications for Patients the Receiver Cannot Identify

[GitHub issue \#30](https://github.com/IHE/RO.SMRT/issues/30). Affects: the Expected
Actions of [RO-SMRT-01](RO-SMRT-01.html), [RO-SMRT-02](RO-SMRT-02.html), and
[RO-SMRT-06](RO-SMRT-06.html), and the
[messaging framework](volume-1.html#messaging-framework) in Volume 1 Section XX.4.1.3.

**Question:** How does the Receiver of a notification respond and proceed when it cannot identify the
patient, for example which HTTP status and OperationOutcome it returns, and whether it accepts the
notification for later reconciliation?

**Current position:** The Receiver identifies the patient using the identifiers synchronized through
Patient Identity Management [ITI-30]. The behavior when the patient cannot be identified is not
defined.

<a name="SMRT_007"> </a>

##### SMRT_007: Treatment Sessions Without Delivered Radiation

[GitHub issue \#31](https://github.com/IHE/RO.SMRT/issues/31). Affects: the Trigger
Events of [Report Delivery Artifacts Ready \[RO-SMRT-06\]](RO-SMRT-06.html) and the Treatment Delivery
steps of [Use Case \#1](volume-1.html#figure-usecase1-processflow).

**Question:** How is a treatment session reported that ends without delivered radiation, for example
when the treatment session is canceled after patient check-in?

**Current position:** [RO-SMRT-06] requires at least one treatment record, so it cannot report a
treatment session without delivered radiation. Use Case \#1 states that the TMS reports when a
treatment session is complete or canceled.

<a name="SMRT_008"> </a>

##### SMRT_008: Identification of the Treatment Appointment in Delivery Notifications

[GitHub issue \#32](https://github.com/IHE/RO.SMRT/issues/32). Affects: the Message
Semantics of [Report Delivery Artifacts Ready \[RO-SMRT-06\]](RO-SMRT-06.html).

**Question:** Does the [RO-SMRT-06] message identify the treatment appointment of the treatment
session, for example to associate the delivery artifacts with an appointment scheduled through
Appointment Notification [RAD-48]? If so, how is the appointment identified?

**Current position:** The message does not identify the treatment appointment. The ROIS tracks
treatment progress based on the treatment records.

<a name="SMRT_012"> </a>

##### SMRT_012: Representation of DIMSE Endpoint Details

[GitHub issue \#34](https://github.com/IHE/RO.SMRT/issues/34). Affects: the
[Retrieval Mechanisms](RO-SMRT-03.html#retrieval-mechanisms) of
[Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html), the
[SMRT Endpoint Profile](StructureDefinition-smrt-endpoint.html), and the
[Example DICOM Endpoint](Endpoint-DICOMEndpoint1.html).

**Question:** How are the network parameters of the DICOM Application Entity of the OST, such as its
AE Title, host name, and port, represented in the Endpoint resource that SMRT notifications reference
for C-MOVE and C-GET?

**Current position:** FHIR and IHE define no convention for DIMSE endpoints. The HL7 endpoint
connection types cover only DICOMweb, so SMRT defines the connection type `dicom-dimse`. [RO-SMRT-03]
states that the network parameters are agreed when the systems are configured. The example DICOM
endpoint carries the AE Title in `Endpoint.name` and the host and port in `Endpoint.address` as
`tcp://host:port`, which is not normative.

<a name="SMRT_013"> </a>

##### SMRT_013: OST Definition and Availability of Artifacts

[GitHub issue \#35](https://github.com/IHE/RO.SMRT/issues/35). Affects:
[Object Storage (OST)](volume-1.html#object-storage) in Volume 1 Section XX.1.1.3 and
[Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html).

**Question:** Should the SMRT OST actor be aligned with the Object Storage actor of the IHE-RO
Treatment Delivery Workflow II (TDW-II) Profile, which provides short-term storage and retrieval of
DICOM RT objects for the duration of a treatment course? How long do the DICOM artifacts referenced
in SMRT notifications remain available for retrieval?

**Current position:** Volume 1 describes the OST only as the actor that stores the DICOM artifacts
that the TMS references in its notifications and provides them to the ROIS using [RO-SMRT-03]. The
period during which the artifacts remain available is not defined.

<a name="SMRT_014"> </a>

##### SMRT_014: Recovery of Missed Notifications

[GitHub issue \#37](https://github.com/IHE/RO.SMRT/issues/37). Affects: the
[messaging framework](volume-1.html#messaging-framework) in Volume 1 Section XX.4.1.3,
[Treatment State Management and Authority](volume-1.html#treatment-state-management) in Volume 1
Section XX.4.1.2, and the notifications of [RO-SMRT-02](RO-SMRT-02.html), [RO-SMRT-04], and
[RO-SMRT-06](RO-SMRT-06.html).

**Question:** How does the Receiver detect and recover notifications that were never delivered, for
example when the Sender fails before it can resend a notification? Under Option 1, the ROIS learns
about delivered treatment only from Report Delivery Artifacts Ready [RO-SMRT-06], so a notification
that is lost for good leaves its view of treatment progress incomplete.

**Current position:** The Sender retains and resends undelivered notifications and makes persistent
delivery failures visible. For the first phase of SMRT, manual reconciliation is proposed: users
compare the treatment progress in the ROIS with the TMS and resolve differences manually. Automated
recovery, for example the ROIS querying the OST for treatment records using C-FIND or QIDO-RS, could
be considered in a later phase.

<a name="SMRT_015"> </a>

##### SMRT_015: Time Synchronization Between the Actors

[GitHub issue \#38](https://github.com/IHE/RO.SMRT/issues/38). Affects:
[Required Actor Groupings](volume-1.html#required-groupings) in Volume 1 Section XX.3, the
[messaging framework](volume-1.html#messaging-framework) in Volume 1 Section XX.4.1.3, and the
[Security Considerations](volume-1.html#security-considerations) in Volume 1 Section XX.5.

**Question:** Should the ROIS, the TMS, and the OST be required to synchronize their system clocks,
for example by grouping with the Time Client of the IHE ITI
[Consistent Time (CT)](https://profiles.ihe.net/ITI/TF/Volume1/ch-7.html) Profile using Maintain
Time [ITI-1]?

**Current position:** SMRT does not require time synchronization. However, SMRT compares times
recorded by different systems, for example the appointment times scheduled by the ROIS through
Appointment Notification [RAD-48] with the dates of the treatment records created during treatment
sessions, and the Receiver of a notification uses the dates in notifications and artifacts to
determine the sequence of events. The CT Profile synchronizes system clocks using NTP with a median
error of less than 1 second, and it is already required for actors grouped with the ATNA Secure Node
or Secure Application.

<a name="SMRT_016"> </a>

##### SMRT_016: Patient Face Photo Through a RESTful Patient Update

[GitHub issue \#46](https://github.com/IHE/RO.SMRT/issues/46). Affects:
[Send Patient Face Photo \[RO-SMRT-01\]](RO-SMRT-01.html),
[Actor Options](volume-1.html#actor-options) in Volume 1 Section XX.2, and the statement that SMRT
does not require a FHIR server in [Use of HL7 V2, DICOM, and FHIR](volume-1.html#hybrid-approach) in
Volume 1 Section XX.4.1.

**Question:** Should SMRT define an option in which the ROIS conveys the patient's face photo by
updating the Patient resource on a TMS that already provides a RESTful FHIR API, instead of or in
addition to the [RO-SMRT-01] message? If so:

- Is the option an alternative to the message or an addition to it? If the ROIS and the TMS could
  each choose one mechanism, a ROIS that supports only the message could not convey the face photo
  to a TMS that supports only the RESTful update.
- Which interaction is used? An `update` of the complete Patient resource would overwrite the patient
  data synchronized through Patient Identity Management [ITI-30], whereas a `patch` can be limited to
  `Patient.photo`. Because the ROIS does not know the logical id of the Patient resource on the TMS,
  a conditional update or patch based on the patient identifier would be needed.
- Which authorization and audit requirements apply when the ROIS writes to the FHIR server of the TMS?

**Current position:** The ROIS sends the face photo embedded in the [RO-SMRT-01] message, which every
TMS supports. A RESTful update would apply only to a TMS that already provides a FHIR server,
consistent with the statement that SMRT does not require one.

<a name="closed-issues"> </a>

#### Closed Issues

These issues have been decided and are documented in this guide.

<a name="SMRT_009"> </a>

##### SMRT_009: Subscription to Notifications at Run Time

Decided before the first publication. Affects: the
[messaging framework](volume-1.html#messaging-framework) in Volume 1 Section XX.4.1.3.

**Question:** Should a Receiver subscribe to notifications at run time, for example using FHIR
subscriptions or the [Subscriptions R5 Backport](http://hl7.org/fhir/uv/subscriptions-backport/)
implementation guide?

**Resolution:** No. Each Sender is configured with the `$process-message` endpoint of each Receiver
and with the notification events it sends to that Receiver, as in Da Vinci Unsolicited Notifications
and HL7 v2 messaging. A future version could add subscriptions as an alternative if dynamic
registration becomes necessary.

<a name="SMRT_010"> </a>

##### SMRT_010: Definition of the Message Content

Decided before the first publication. Affects: the
[messaging framework](volume-1.html#messaging-framework) in Volume 1 Section XX.4.1.3.

**Question:** Should the content of SMRT notification messages be defined using MessageDefinition and
GraphDefinition resources?

**Resolution:** No. The message content is defined by profiles that constrain `MessageHeader.focus` and
the references between the resources of a message to resources in the same Bundle. MessageDefinition
and GraphDefinition resources are not yet fully supported by implementations and validation tools.
Profiles cannot enforce resources that are reached only through reverse links.

<a name="SMRT_011"> </a>

##### SMRT_011: Treatment State Authority in This Version

Decided before the first publication. Affects:
[Treatment State Management and Authority](volume-1.html#treatment-state-management) in Volume 1
Section XX.4.1.2.

**Question:** Which treatment state management model does this version of SMRT follow?

**Resolution:** Option 1. The ROIS is authoritative for treatment appointments, the TMS is
authoritative for the executable session state, and the TMS reports actual treatment outcomes without
waiting for a ROIS response. Option 2A remains under consideration, see
[SMRT_002](#SMRT_002). Options 2B, 2C, and 3 are documented as considered alternatives.

{% include link-list.md %}
