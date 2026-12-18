<a name="overview"> </a>

## XX.4 Shared Management of Radiation Treatments Overview

The Shared Management of Radiation Treatments (SMRT) Profile [pronounced 'smart'] defines the
transactions and content specifications necessary to connect any device-specific Treatment
Management System (TMS) with a single departmental Radiation Oncology Information System (ROIS).

### XX.4.1 Concepts

The SMRT profile operates within the broader context of a radiation oncology treatment center.
It is expected that the Radiation Oncology Information System (ROIS) functions as the central
management platform for oncology workflows, but it may rely on other systems such as a Hospital 
Information System (HIS) or a Radiology Information System (RIS) when the department is integrated
within a hospital.

- **Patient Registration**: It is assumed that the ROIS actor has previously registered the patient
and created the clinical encounter (utilizing the registration pathways described in Section XX.1.1.1)
prior to initiating any SMRT transactions. SMRT transactions then synchronize this pre-existing
demographic and encounter baseline down to the specialized TMS actor.

<a name="hybrid-approach"> </a>

**Use of HL7 V2, DICOM, and FHIR**: So that SMRT can be implemented in existing products within a
reasonable time frame, SMRT reuses the interfaces that these products already support and adds a
lightweight use of FHIR messaging only where no suitable interface exists:

- **HL7 V2** carries patient demographics, encounters, and treatment appointments, using the ADT and
  SIU messages of the IHE transactions Patient Identity Management [ITI-30], Patient Encounter
  Management [ITI-31], and Appointment Notification [RAD-48]. Products in radiation oncology
  departments commonly support these interfaces, for example to receive patient information from a
  Hospital Information System (HIS).
- **DICOM** carries the treatment data, such as treatment plans and treatment records, which existing
  products already store and process. The ROIS retrieves these DICOM artifacts from the OST using
  [Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html).
- **FHIR messaging** provides the notification channel for events that have no suitable HL7 V2 or
  DICOM equivalent, such as the completion of a treatment session. A notification contains
  references to the DICOM artifacts together with the context needed to process them, such as the
  patient. See the [messaging framework](#messaging-framework) in Section XX.4.1.3.

Ideally, the TMS would report treatment progress to the ROIS as FHIR resources, such as the
radiotherapy treatment summaries of the IHE-RO
[Exchange of Radiotherapy Summaries (XRTS)](https://www.ihe.net/uploadedFiles/Documents/Radiation_Oncology/IHE_RO_Suppl_XRTS.pdf)
Profile. This would require the ROIS to accept and store these FHIR resources. The data models of
existing products that play the role of the ROIS, however, have grown around DICOM RT objects, and
these products do not provide such an inbound FHIR interface. SMRT therefore conveys the treatment
data as DICOM and uses FHIR only to notify the ROIS about it.

**SMRT does not require a FHIR server.** Implementers do not need to implement a general-purpose FHIR
RESTful API that supports interactions such as `read`, `search`, `create`, or `update`. An actor that
receives SMRT notifications only provides an HTTP endpoint for the FHIR [`$process-message`]
operation, and an actor that sends notifications only sends HTTP requests to that endpoint. The
Receiver uses the FHIR resources of a notification only to process it: it does not need to store them
or make them available for later queries.

<a name="radiotherapy-treatment-concepts"> </a>

#### XX.4.1.1 Radiotherapy Treatment Concepts

The ROIS and the TMS exchange information about the same radiotherapy treatment from different
perspectives: the ROIS manages the overall treatment and its schedule, and the TMS manages the
treatment plans and their delivery. SMRT therefore uses a common set of treatment concepts. They are
aligned with the radiotherapy model of DICOM
([DICOM PS3.3 Section 7.14](https://dicom.nema.org/medical/dicom/current/output/chtml/part03/sect_7.14.html))
and with the radiotherapy concepts used by HL7 FHIR oncology implementation guides
([mCODE Radiotherapy Glossary](https://hl7.org/fhir/us/mcode/STU4/glossary.html)).

<div markdown="1" class="stu-note">
The first phase of SMRT does not address all concepts described in this section. Some concepts are
described for completeness, so that SMRT uses a consistent terminology as its scope expands.
</div>

<figure id="figure-smrt-treatment-concepts">
{% include smrt-treatment-concepts.svg %}
<figcaption><strong>Figure XX.4.1.1-1: SMRT Radiotherapy Treatment Concepts</strong></figcaption>
</figure>
<br clear="all"/>

##### Intent and Prescription

The physician intent is the radiation oncologist's high-level description of the treatment. It can
be refined by prescriptions in up to two further levels: a high-level prescription derived from the
physician intent and a detailed prescription that adds information such as clinical goals,
dosimetric objectives and constraints, or motion management. These prescription levels are not
always used; whether and how they are used varies between sites and clinical practices.

The exchange of physician intent and prescriptions is not within the scope of SMRT.

##### Treatment Course Structure

A treatment course covers all radiotherapy for a defined tumor or group of tumors and is divided into
one or more treatment phases. Each treatment phase is implemented by one or more treatment plans, and
each treatment plan is delivered as a series of treatment fractions. Treatment phases allow fractions
and dose to be counted continuously when a treatment plan is revised during a phase.

##### Scheduling and Delivery

A treatment appointment schedules a treatment session. During a treatment session, one or more
treatment fractions, possibly of different treatment plans, are delivered, and the delivery is
documented in a treatment delivery record. The remainder of a partially delivered fraction is usually
delivered in a later treatment session under the same fraction number, so the number of treatment
sessions can exceed the number of fractions. Treatment progress compares the delivered treatment with
the physician intent or prescriptions.

##### Approvals

SMRT distinguishes three approvals: physician intent approval, plan approval, and treatment approval,
which is the clinical authorization to deliver a treatment plan.

<div markdown="1" class="stu-note">
The definitions of physician intent approval, plan approval, and treatment approval are draft. Which
actor records each approval, and how approvals are communicated between the ROIS and the TMS, is not
yet agreed. See open issue [SMRT_001](issues.html#SMRT_001).
</div>

##### Example

The following synthetic example illustrates these concepts:

- The physician intent is curative treatment of the left breast with whole-breast irradiation
  followed by a sequential boost to the tumor bed.
- A high-level prescription specifies 40.05 Gy in 15 fractions of 2.67 Gy to the whole breast, and a
  second specifies 10 Gy in 5 fractions of 2 Gy to the tumor bed. Detailed prescriptions add clinical
  goals for the heart and the left lung and motion management using deep-inspiration breath-hold
  (DIBH).
- The treatment course consists of two treatment phases: phase 1 (whole breast), implemented by
  treatment plan A, and phase 2 (boost), implemented by treatment plan B.
- Twenty treatment appointments are initially scheduled. Fraction 8 of treatment plan A is
  interrupted by a machine fault, and its remainder is delivered in an additional treatment session,
  so the course requires 21 treatment sessions for 20 fractions.
- If treatment plan A were revised after fraction 10, the revised treatment plan would deliver its
  fractions 1 to 5 as fractions 11 to 15 of phase 1.

<a name="smrt-glossary"> </a>

##### Glossary

The following terms are used in this profile. They are also proposed for the IHE Technical
Frameworks General Introduction glossary in [Changes to Other IHE Specifications](other.html).

<p id="tXX.4.1.1-1" class="tableTitle"><strong>Table XX.4.1.1-1: SMRT Glossary</strong></p>

{% include smrt-glossary.md %}

<a name="treatment-state-management"> </a>

#### XX.4.1.2 Treatment State Management and Authority

SMRT supports the shared management of radiation treatments. The ROIS and the TMS each remain
authoritative for the part of the treatment state they manage, and no single actor controls the
complete treatment lifecycle. This section summarizes the options considered for distributing this
authority and the approach taken by this version of the profile.

##### Types of Treatment State

The treatment state shared between the ROIS and the TMS is not a single object. It consists of four
distinct types, each with a different natural owner:

<p id="tXX.4.1.2-1" class="tableTitle"><strong>Table XX.4.1.2-1: Types of Treatment State</strong></p>

| Type | Description | Typical owner |
|------|-------------|---------------|
| Appointment state | Date and time, location, patient, resources, cancellation, and rescheduling of treatment appointments | ROIS |
| Prospective treatment assignment | Intended association of a treatment appointment with a treatment course, plan, fraction, or session | ROIS, or derived by the TMS, depending on the option |
| Executable session state | Locally validated treatment configuration of the next treatment session that the TMS prepares and delivers | TMS |
| Actual course state | Delivered, partial, interrupted, skipped, or completed treatment and its effect on the remaining treatment course | Reconciled between the ROIS and the TMS |
{: .grid}

The options differ mainly in one question: after the TMS reports a treatment outcome, does the ROIS
need to interact with the TMS before the TMS prepares or delivers the next scheduled treatment
session?

##### Options Considered

<p id="tXX.4.1.2-2" class="tableTitle"><strong>Table XX.4.1.2-2: Treatment State Management Options</strong></p>

| Option | ROIS role | TMS role | After a reported outcome |
|--------|-----------|----------|--------------------------|
| 1: TMS-managed session progression | Provides patient, appointment, and scheduling information | Determines and executes the next treatment session | No ROIS response needed |
| 2: Shared prospective management | Also associates treatment appointments with prospective treatment information | Resolves that information against the actual treatment state and executes the treatment session | 2A: no ROIS response unless appointments or assignments change<br/>2B: the ROIS re-aligns the remaining assignments when treatment diverges<br/>2C: the ROIS confirms each next treatment session |
| 3: ROIS-controlled session sequence | Defines the authoritative sequence of treatment sessions | Validates and executes the assigned treatment sessions | ROIS reconciliation, possibly with authorization, before the next treatment session |
{: .grid}

Stronger ROIS control improves consistency across the department's treatment devices but increases
the coupling between the actors and the dependence on ROIS availability. With Options 2C and 3, every
treatment session depends on a ROIS interaction, and the actors also have to handle retries,
duplicate or lost messages, outdated state, and recovery after communication loss.

##### Approach in This Version

This version of SMRT follows Option 1:

- The ROIS is authoritative for treatment appointments and maintains the department-wide view of
  treatment progress based on the treatment outcomes reported by the TMS.
- The TMS is authoritative for the executable session state, including the determination of the
  next treatment fraction and the handling of partial, interrupted, and in-progress treatment.
- The TMS reports actual treatment outcomes to the ROIS. The TMS does not wait for a ROIS response
  before preparing the next treatment session, so treatment can continue during ROIS or network
  outages. Notifications that cannot be delivered during an outage are resent afterwards, as
  described in [Section XX.4.1.3](#messaging-framework).

Option 2A is under consideration and could be introduced as the profile is developed further and
discussed in the SMRT committee. With Option 2A, the ROIS would also associate treatment
appointments with prospective treatment information, which the TMS checks against the treatment
actually delivered. When treatment diverges, previously sent assignments can become outdated, and
the TMS follows the actual treatment state.

This approach keeps the actors loosely coupled and the profile implementable in existing products,
while leaving room for stronger synchronization, such as Option 2B, in later versions.

<div markdown="1" class="stu-note">
The level at which treatment appointments would be associated with prospective treatment information
under Option 2A (treatment course, plan, fraction, or session) is not yet decided. Feedback on the
options and on the handling of divergence, such as partial or missed treatment, plan changes, and
moving treatment to another treatment device or TMS, is welcome. See open issue
[SMRT_002](issues.html#SMRT_002).
</div>

<a name="messaging-framework"> </a>

#### XX.4.1.3 Messaging Framework

SMRT uses a lightweight FHIR messaging framework for notifications that have no suitable HL7 v2 or
DICOM equivalent, such as reporting that planning or delivery artifacts are ready. The framework is
adapted from the HL7 [Da Vinci Unsolicited Notifications](https://hl7.org/fhir/us/davinci-alerts/)
implementation guide and follows a notify-pull pattern:

1. An event in the Sender, such as the completion of treatment planning, triggers a notification.
2. The Sender pushes a FHIR message Bundle describing the event to the Receiver using the
   [`$process-message`] operation.
3. The Receiver processes the notification according to its event code and, where needed,
   retrieves the referenced artifacts, such as DICOM objects, using
   [Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html).

SMRT uses the FHIR message Bundle and the `$process-message` operation like any other FHIR RESTful
operation, without implementing the complete [FHIR messaging] framework. A Receiver does not need to
provide a FHIR server or to store the resources contained in a message.

This section describes the structure that all SMRT notification messages share. Each SMRT transaction
that uses this framework defines its specific message, including its event code and focus resources,
by further constraining the base SMRT message profiles.

##### Relationship to Da Vinci Unsolicited Notifications

Da Vinci Unsolicited Notifications addresses notifications between organizations, such as hospitals,
health plans, and intermediaries, that know little about each other. Its messages therefore carry
extensive context, such as the responsible and authoring practitioners and organizations, and they
can be forwarded through intermediaries. SMRT addresses system-to-system communication within a
radiation oncology department, which leads to the following differences:

- The ROIS and the TMS are configured to communicate with each other, and patient identity and
  encounter information are already synchronized through Patient Identity Management [ITI-30] and
  Patient Encounter Management [ITI-31]. Messages therefore carry only the context needed to identify
  the patient and the event and to retrieve the referenced artifacts.
- Notifications are sent directly from the Sender to the Receiver; intermediaries and message
  forwarding are not used.
- Human participants, such as the person who approved a treatment plan, are recorded in the focus
  resources, for example in `Provenance.agent`, rather than in `MessageHeader.author` or
  `MessageHeader.responsible`.
- Additional data, such as the referenced DICOM artifacts, are retrieved through Retrieve DICOM
  Artifacts [RO-SMRT-03] rather than through FHIR RESTful searches.
- SMRT is an international profile and does not depend on US Core or other realm-specific profiles.

##### Preconditions and Assumptions

- An event in the Sender triggers the notification.
- Each notification concerns a single patient.
- The patient is known to both the Sender and the Receiver through Patient Identity Management
  [ITI-30].
- The Sender knows the Receiver's `$process-message` endpoint by configuration, as described below.
- System-level trust and secure transport are established between the actors (see Section XX.5).

##### Endpoint Configuration

SMRT notifications are unsolicited: the Receiver does not subscribe to notifications at run time.
Instead, each Sender is configured with the `$process-message` endpoint of each Receiver and with the
notification events it sends to that Receiver. This corresponds to:

- Da Vinci Unsolicited Notifications, which assumes that the Sender has access to the Receiver's
  endpoint and that endpoint discovery and management are an out-of-band process;
- FHIR messaging, which considers the mapping of logical source and destination applications to
  network addresses to be outside its scope; and
- the HL7 v2 messaging used by [ITI-30], [ITI-31], and [RAD-48], where the initiating application
  opens a connection to a receiving application whose network address is configured, and the sending
  and receiving applications are identified in MSH-3 to MSH-6.

In each message, `MessageHeader.source.endpoint` identifies the Sender and
`MessageHeader.destination.endpoint` identifies the Receiver.

FHIR subscriptions, including the topic-based subscriptions available for FHIR R4 through the
[Subscriptions R5 Backport](http://hl7.org/fhir/uv/subscriptions-backport/) implementation guide, are
not used. They let a Receiver register for notifications at run time, which is not needed when the
communicating systems are known by configuration. A future version could add subscriptions as an
alternative if dynamic registration becomes necessary.

##### SMRT Notification Message

Every SMRT notification is a [FHIR message Bundle] (`Bundle.type` = `message`) whose first entry is a
[MessageHeader]. Figure XX.4.1.3-1 shows the general structure.

<figure id="figure-smrt-notification-message">
{% include smrt-notification-message.svg %}
<figcaption><strong>Figure XX.4.1.3-1: SMRT Notification Message Structure</strong></figcaption>
</figure>
<br clear="all"/>

- **MessageHeader**: `eventCoding` identifies the notification event using the
  [SMRT notification event codes](CodeSystem-notification-event-codesystem.html), and the Receiver
  uses it to determine how to process the message. `source` and `destination` identify the Sender and
  the Receiver, and `focus` references the resources the event is about.
- **Focus resources**: The event-specific resources referenced by `MessageHeader.focus`, for example
  `ImagingStudy` resources that point to DICOM objects, or a `Provenance` resource that records an
  approval.
- **Patient**: The patient the notification concerns, identified by the identifiers synchronized
  through Patient Identity Management [ITI-30] and referenced by the focus resources.
- **Supporting resources**: Other resources referenced by the focus resources that the Receiver needs
  to interpret the notification, for example the `Endpoint` resources from which DICOM objects can be
  retrieved.

The message Bundle **SHALL** contain the MessageHeader, the resources referenced by
`MessageHeader.focus`, and the Patient. It **SHOULD** contain the supporting resources the Receiver
needs to process the message, provided that each included resource can be reached by following
references to or from the MessageHeader. Senders include only data that is relevant to the
triggering event. See the [Example Planning Artifacts Ready Notification](Bundle-PlanningArtifactsReadyNotification1.html)
for a complete message.

##### Defining Transaction-Specific Messages

The base [SMRT Notifications Bundle Profile](StructureDefinition-notifications-bundle.html) and
[SMRT Notifications MessageHeader Profile](StructureDefinition-notifications-messageheader.html)
define the constraints common to all SMRT notifications. Each transaction derives a MessageHeader
profile that fixes the event code and constrains `MessageHeader.focus` to its focus resource profiles,
for example the [Report Planning Artifacts Ready MessageHeader Profile] used by
[RO-SMRT-02](RO-SMRT-02.html).

References between the resources of a message are constrained to resources in the same Bundle, using
the [aggregation] mode `bundled`. Starting from the MessageHeader, the profiles therefore form a chain
of links that defines the content of the message.

[MessageDefinition] and [GraphDefinition] resources are an alternative to profiling the message
content, but they are not yet fully supported by implementations and validation tools. Profiles
cannot enforce resources that are reached only through reverse links, such as a resource that
references a focus resource.

##### Sending Notifications

As shown in Figure XX.4.1.3-2, the Sender creates the SMRT notification message when the triggering
event occurs and sends it to the Receiver using the `$process-message` operation:

`POST [base]/$process-message`

<figure id="figure-sending-smrt-notification">
{% include process_message_wf.svg %}
<figcaption><strong>Figure XX.4.1.3-2: Sending an SMRT Notification</strong></figcaption>
</figure>
<br clear="all"/>

- The body of the request is the message Bundle itself. No response message is returned, so the
  `async` and `response-url` parameters of `$process-message` are not used.
- The Receiver accepts the message and processes it according to its event code and internal business
  rules. The framework sets no expectations beyond the HTTP response.
- The message contains the data relevant to the triggering event, not necessarily all the data the
  Receiver needs. The Receiver retrieves additional artifacts, such as the referenced DICOM objects,
  using Retrieve DICOM Artifacts [RO-SMRT-03].

##### Message Identity and Duplicates

Following [FHIR messaging], each message has a unique `MessageHeader.id`, preferably a UUID, and
`Bundle.timestamp` records when the message was sent. SMRT notifications belong to the FHIR message
category *Notification*: a Sender that resends a notification reuses its `MessageHeader.id` with a
new `Bundle.id` (see [reliable delivery]).

The Receiver **SHOULD** recognize a resent notification by its `MessageHeader.id` and process each
notification only once. It **SHOULD** keep the `MessageHeader.id` values of received notifications
at least for the period during which the Sender resends undelivered notifications, as agreed when
the systems are configured, and **SHOULD** declare this period in
[`CapabilityStatement.messaging.reliableCache`]({{site.data.fhir.path}}capabilitystatement-definitions.html#CapabilityStatement.messaging.reliableCache).
Processing the same DICOM artifacts again, for example when a later notification references a
treatment record that has already been received, **SHOULD NOT** count delivered treatment twice. The
Receiver can recognize DICOM artifacts by their SOP Instance UIDs.

Notifications can arrive in a different order than they were created, for example when a
notification is resent. The Receiver **SHOULD NOT** rely on the order of arrival, and **SHOULD** use
the content of the notifications and of the referenced artifacts, such as the dates of treatment
records, to determine the sequence of events.

<div markdown="1" class="stu-note">
Comparing dates recorded by different systems assumes that their clocks are synchronized. Whether
SMRT requires time synchronization, for example using the IHE ITI Consistent Time Profile, is under
review. See open issue [SMRT_015](issues.html#SMRT_015).
</div>

##### Delivery and Error Handling

The Receiver responds to `$process-message` with an HTTP status code as defined for the
[`$process-message`] operation. For successful transactions, `200`, `202`, or `204` **SHALL** be used.
A `200` or `204` response, indicating that the message was received and is processable, is preferred
over `202`, which indicates only that the message was received. If an error occurs, an
[OperationOutcome] **SHOULD** be returned with details of the error. The Sender **SHOULD** behave as
described in Table XX.4.1.3-1.

<p id="tXX.4.1.3-1" class="tableTitle"><strong>Table XX.4.1.3-1: Sender Behavior for Error Responses</strong></p>

| HTTP status | Sender behavior |
|-------------|-----------------|
| No response, for example after a timeout or a connection failure | Resends the message |
| `401` or `404`, with or without OperationOutcome | Does not resend the message until the error has been resolved |
| `429`, with or without OperationOutcome | Resends the message at a reduced rate |
| Other `4xx` codes, such as `400` or `422`, with or without OperationOutcome | Does not resend the unchanged message, and makes the failure visible to users or system administrators |
| `500` or higher, with or without OperationOutcome | Can resend the message one or more times |
{: .grid}

The Sender **SHOULD** retain each notification until the Receiver has accepted it with a success
status, and **SHOULD** resend undelivered notifications in the order in which they were created,
including after an outage of the Receiver or of the network. Resent notifications keep their
`MessageHeader.id`. The timeout, the retry intervals, and the period during which notifications are
resent are set when the systems are configured. The Sender **SHOULD** make notifications that cannot
be delivered within this period visible to users or system administrators, because an undelivered
notification leaves the Receiver's view of the treatment incomplete.

Errors that occur after the Receiver has responded are handled outside this framework. See also the
FHIR messaging guidance on [reliable delivery].

<div markdown="1" class="stu-note">
How a Receiver detects and recovers notifications that were never delivered, for example when the
Sender fails before it can resend them, is not yet defined. For the first phase of SMRT, manual
reconciliation between the ROIS and the TMS is proposed. See open issue
[SMRT_014](issues.html#SMRT_014).
</div>

### XX.4.2 Use Cases

#### XX.4.2.1 Use Case \#1: Shared Management of Treatment

This use case describes how clinical staff can use a single departmental Radiation Oncology
Information System (ROIS) to schedule, review, and track the treatment progress of a therapy
session conducted on a standalone treatment device.

##### XX.4.2.1.1 Shared Management of Treatment Use Case Description

to establish a clinically acceptable integration workflow between a standalone treatment device
and a departmental ROIS. This baseline workflow focuses on the exchange of patient demographics,
scheduling, and treatment-related artifacts. The exchange of physician intent and prescription
information is not within the scope of SMRT.

The formal behavioral requirements and core responsibilities for the ROIS and TMS actors are detailed in Section XX.1.1.1 and Section XX.1.1.2 respectively. In this use case, the departmental ROIS manages the overall patient clinical journey, while the specialized TMS manages treatment planning and delivery, feeding status updates and treatment-related artifacts back to the ROIS to maintain a centralized patient record.

##### XX.4.2.1.2 Shared Management of Treatment Process Flow

<figure id="figure-usecase1-processflow">
{% include usecase1-processflow.svg %}
<figcaption><strong>Figure XX.4.2.1.2-1: Basic Process Flow in SMRT Profile</strong></figcaption>
</figure>
<br clear="all"/>

The process flow for this use case is initiated by the departmental ROIS, which is the central
point of management for the patient's entire treatment journey.
Patient Registration:
- When a patient is registered in the ROIS, the ROIS sends the patient demographics to the TMS.
- The ROIS sends the patient encounter information to the TMS.
- The ROIS sends the patient face photo to the TMS either by value in a FHIR message, or by reference
in a FHIR message for subsequent retrieval from the ROIS.
- When a series of apppointments are scheduled for the treatment fractions in the ROIS, the ROIS
sends all scheduled appointments to the TMS.
- At any point during the workflow,
    - if the patient demographics or appointments are modified, the ROIS updates the demographics
    or appointments in the TMS.
    - if the patient identitifier is changed, the ROIS notifies the TMS of the change. 
    
Treatment Planning:
- When a plan is imported and approved in the TMS, the plan is enriched in the TMS.
- The TMS sends, to the ROIS, information about all treatment planning artifacts which are ready
for retrieval. 
- The ROIS retrieves, from the OST, the artifacts (e.g., RT Plan) which are required for treatment
progress tracking.

Treatment Approval:
- When the plan is approved for delivery in the ROIS, the ROIS sends the approval to the TMS.
- The TMS adds the approval to the plan.
- The TMS then sends, to the ROIS, information about the deliverable plan artifact which is
ready for retrieval.
- The ROIS retrieves, from the OST, the artifact (e.g., RT Plan) which is required for treatment
progress tracking.

Treatment Delivery:
- When a patient is checked-in for a scheduled appointment, either at the ROIS or at the TMS,
the ROIS or the TMS notifies the TMS or the ROIS that treatment session delivery is ready to be
managed by the TMS.
- When the treatment session is complete or canceled, the TMS sends, to the ROIS, information
about all treatment artifacts which are ready for retrieval. 
- The ROIS retrieves, from the OST, the artifacts (e.g., RT Record) which are required for
treatment progress tracking.


<a name="security-considerations"> </a>

#### XX.4.2.2 Use Case \#2: Regular Treatment

One or two sentence simple description of this particular use
case.

Note that Section XX.4.2.1 repeats in its entirety for additional use
cases (replicate as Section XX.4.2.2, XX.4.2.3, etc.).

##### XX.4.2.2.1 simple name Use Case Description

Describe the key use cases addressed by the profile. Limit to a
maximum of one page of text or consider an appendix.

##### XX.4.2.2.2 simple name Process Flow

Diagram and describe the process flow(s) covered by this profile in
order to satisfy the use cases. Demonstrate how the profile transactions
are combined/sequenced. To provide context and demonstrate how the
profile interacts with other profiles, feel free to include transactions
and events that are "external" to this profile (using appropriate
notation.)

The set of process flows will typically be exemplary, not exhaustive
(i.e., it will address all the use cases, but will not show all possible
combinations of actors, or all possible sequencing of transactions).

If there are detailed behavioral rules that apply to a specific process
flow or multiple process flows, an appendix may be added as needed.

The roles at the top of the swimlane diagram should correspond to
actor names, include the profile acronym:actor name if referencing an
actor from a different profile.

Modify the following "Swimlane Diagram". You can use plantuml or mermaid. see details on [using mermaid in the IG publisher](https://build.fhir.org/ig/FHIR/ig-guidance/diagrams-mermaid.html). Mermaid [user guide online](https://mermaid.js.org/intro/getting-started.html).  Plantuml seems more stable, and does support clickable links on artifacts. Goto [plantuml.com](http://plantuml.com) for an online tool to draft plantuml files.

<figure>
{% include usecase2-processflow.svg %}
<figcaption><strong>XX.4.2.2-1: Basic Process Flow in SMRT Profile</strong></figcaption>
</figure>
<br clear="all"/>

If process flow "swimlane" diagrams require additional explanation
to clarify conditional flows, or flow variations need to be described
where alternate systems may be playing different actor roles, document
those conditional flows here.

Delete the material below if this is a workflow or transport
profile. Delete the material above if this profile is a content module
only profile.

**Pre-conditions**:

Very briefly (typically one sentence) describe the conditions or
timing when this content module would be used.

**Main Flow**:

Typically in an enumerated list, describe the clinical workflow
when, where, and how this content module would be used.

**Post-conditions:**

Very briefly (typically one sentence) describe the state of the
clinical scenario after this content module has been created including
examples of potential next steps.
