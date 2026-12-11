<a name="overview"> </a>

## XX.4 Shared Managament of Radiation Treatments Overview

The Shared Managament of Radiation Treatments (SMRT) Profile [pronounced 'smart'] defines the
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
yet agreed.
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
  outages.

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
moving treatment to another treatment device or TMS, is welcome.
</div>

#### XX.4.1.3 Messaging Framework

##### Introduction

This guide follows a simplified [FHIR messaging paradigm] for notifications employing both the FHIR Messaging Bundle and RESTful interaction using the [`$process-message`] operation for exchanging data.  Note that SMRT allows implementers to use only these FHIR messaging components in the same manner as a [FHIR RESTful operation] without having to fully implement the FHIR messaging framework.

The following framework documents how to use [FHIR messaging] to define the contents of the notification and how to "push" these unrequested notification messages using the `$process-message` operation directly to Receivers.  The transactions in Volume 2 show how to implement the notification scenarios using the framework.

This project recognizes the existing FHIR (R2-R4) subscriptions framework as well as  revisions to the *Subscription* resource for FHIR R5 for event based subscriptions using *SubscriptionTopic* and *SubscriptionStatus* and *Bundles* of type `subscription-notification`.  It is anticipated that an equivalent subscription based notification paradigm can be implemented as an alternate to the messaging based approach documented here.  After FHIR R5 subscription resources are finalized and an implementation guide to enable the implementation of R5-style subscription in FHIR F4 is completed, a future version of this guide will add subscriptions as an alternative workflow.
{:.stu-note}

##### Preconditions and Assumptions

<div class="row">
<div class="col-sm-6" markdown="1" style="background-color: Lightcyan;">
**Preconditions**

- There is an event or request that drives the generation of the Notification.
- A Notification will be generated for each patient separately.
  - The event can be for one or more patients.
- The Sender has access to the Receiver FHIR endpoints.
  - Typically the discovery and management of this is an 'out-of-band' process
- System level trust exists between the actors (refer to the [Privacy, Safety, and Security] Page for additional guidance).
  - Clients have been authorized by the servers.
- A secure information transport mechanism exists between the actors (refer to the [Privacy, Safety, and Security] Page for additional guidance).

----

</div>
<div class="col-sm-6" markdown = "1" style="background-color: WhiteSmoke;">
**Assumptions**

---

- Based on FHIR R4 and US Core R4 profiles where applicable.
- The Sender shall provide structured data whenever possible.
- Notifications are transacted to the `$process-message` operation endpoint.
- The SMRT Notification Message Bundle Profile is the FHIR object that is exchanged for all notification transactions.

---

</div>

</div>
<br/>

##### The SMRT Notification Message Bundle

For every notification, the object that is exchanged is a [FHIR message Bundle]. It consists of a Bundle identified by the type "message", with the first resource in the bundle being a [MessageHeader] resource. The MessageHeader resource has a code - the message event - that identifies the reason for the notification. The Receiver may use this event code to determine how to process the Notification.  The MessageHeader also carries additional notification metadata. The other resources in the bundle depend on the notification scenario and form a network through their relationships with each other - either through a direct reference to another resource or through a chain of intermediate references.

###### The SMRT Notification Message Event Code

The message event codes identify the purpose for the notification.  For this framework a set of concepts describing the purpose of the SMRT notification has been created.

<!-- {% include list-simple-codesystems.xhtml %} -->

###### What is in the Message Bundle

The message bundle **SHALL** include the MessageHeader resource and the resources referenced by `MessageHeader.focus` element. It **SHOULD** include all resources needed for the Receiver to be able to process the message as expected by the the message event *provided that all included resources have a traversal path following Reference or canonical links either to or from the MessageHeader*.
<!--See the [Admit/Discharge/Transfer Use Case] for an example of the required resources for a particular scenario.-->

**Each Bundle must have:**

1. *MessageHeader*
1. The root resource referenced by `MessageHeader.focus`
  - For example, the *Provenance* for an approval notification

**Each Bundle must support:**

1. *Organization* referenced by `MessageHeader.sender`
1. US Core *Organization*, *Practitioner*, or *PractionerRole* referenced by `MessageHeader.responsible`
1. US Core *Practitioner*, or *PractionerRole* referenced by `MessageHeader.author`
    - This is the individual who authorized the event (e.g., the clinician who authorized the admit/discharge)
1. *All* resources directly referenced by the `MessageHeader.focus` resource. The focal resource is use case dependent.  For example in an approval use case focal resource is the Provenance resource.

   Implementers that use FHIR as their persistence layer may need to modify those resources before assembling the message bundle to avoid sending sensitive or unnecessary data.
   {:.highlight-note}

1.  *All* resources needed for the Receiver to be able to interpret the notification and process the message *provided* that the resources have a traversal path to or from `MessageHeader.focus` resource.  These requirements are use case specific.

###### How to define the Message Bundle

The set of resources within the message and their relationship to each other can be represented as an interconnected graph of resources as Figure 1 below illustrates (Note that this is a simplified and incomplete representation of the possible resources in notification message bundle; see [Report Planning Artifacts Ready](RO-SMRT-02.html) for a concrete example sceanrio):  

<figure>
{%include generic-message-graph.svg%}
<figcaption><strong>Figure XX.XX.XX.XX-XX: Generic Message Graph</strong></figcaption>
</figure>
<br clear="all"/>

###### Formally Defining the SMRT Notification Message

The SMRT Notification Message can be formally defined in FHIR using a set of FHIR Profiles that constrain links to the message Bundle. The base [SMRT Notifications MessageHeader Profile] and [SMRT Notifications Bundle Profile] are used to define the base constraints for all notification scenarios.

All the profiles that populate the Bundle get enforced by their references and the [aggregation] element which is constrained to 'bundled'.  This means these references can only point to resources within the same bundle.  Therefore, starting with the MessageHeader profile, the profiled resources within the bundle form a chain of links that define the bundle.

A use case specific Notification Bundle is defined by starting with base constraints in the [SMRT Notifications MessageHeader Profile] and [SMRT Notifications Bundle Profile] and creating a more tightly constrained MessageHeader Profile. Resources that are referenced within the Bundle are profiled to complete the Bundle definition.  Depending on the use case, existing profiles may be used or new profiles defined.

See the Approval use case for an example of using FHIR Profiles to define the Bundle.

[MessageDefinition] and [GraphDefinition] resources are an alternative to profiling the message bundle's contents. However, at the time of this publication, the implementation community, reference implementations, and validation tooling does not fully support them. FHIR profiling is the more mature mechanism broadly supported by the implementation community, reference implementations, and validation tooling. However, there is no mechanism to enforce profiles in a message on a reverse link because "reverse links" cannot be traversed forward from the MessageHeader. It may also require more artifacts than using MessageDefinition/GraphDefinition.
{:.stu-note}

##### Sending Notifications

As shown in Figure 4, when an event or request triggers a notification, the Sender creates a Da Vinci Notification Message Bundle and notifies the Receiver or Intermediary using the `$process-message` operation.

<figure>
{%include process_message_wf.svg%}
<figcaption><strong>Figure XX.XX.XX.XX-XX: Sending SMRT Notification</strong></figcaption>
</figure>
<br clear="all"/>

- For this guide there is no expectation for a notification response message to be returned from the Receiver to the Sender. Therefore, the $process-message input parameters "async" and "response-url" are not used and the body of this operation is the message bundle itself.
- In the context of the `$process-message` operation, the Receiver is treated as a ["black box"] and simply accepts and processes the submitted data and there are no further expectations beyond the http level response as defined in the FHIR specification.
  - The Receiver may sort and filter notifications based on the `MessageHeader.event` codes. For example, `notification-admit` can be used to filter for TODO notifications.
- There is no expectation that the data submitted represents all the data required by the Notification Receiver, only that the data is known to be relevant to the triggering event.

###### `$process-message` Operation

The `$process-message` operation is invoked by the Sender using the `POST` syntax:

`POST [base]/$process-message`

The body of the operation is the SMRT Notification Message Bundle containing:

  1. The MessageHeader which is the first resource in the bundle and contains the the message event code - that identifies the nature of the notification.
  1. The other resources in the bundle depend on the notification use case and are defined by either the MessageDefinition and GraphDefinition or FHIR Profiles as described above.

An HTTP Status success code is returned on successful submission.


See the Approval scenario [Example Transactions] for an example of using the `$process-message` operation to send a SMRT Notification Message Bundle.

###### Reliable Delivery

Upon receiving a message, the Receiver may return one of several status codes which is documented in [`$process-message`] definition.  For successful transactions  `200`, `202`, or `204` **SHALL** be used. Using a `200` or `204` response to indicate the message is received and processable is preferred over `202` indicating the message is simply received.  If an error occurs, an [OperationOutcome] **SHOULD** be returned with details documenting the error. Parties should consider impact of failure to send and decide what additional steps to undertake. The following table defines the Sender behavior in response to the following error codes:

|Error Code|Sender Behavior|
|---|---|
|`401`,`404` +/- OperationOutcome| do not attempt to resend the message without addressing the error|
|`429` +/- OperationOutcome  |resend message but slow down traffic|
|`500+` +/- OperationOutcome |may retry resending the message one or more times|
{:.grid}

Note that any mechanism of communicating an error *after* the Receiver has already responded to the Sender will be "out of band".  IF the message cannot be processed and thus the sender address cannot be obtained from the MessageHeader, the sender address could be discovered by inspection of other layers of transport such as is described by the [FHIR at Scale Taskforce (FAST)] authentication piece for server authorization.  See the messaging documentation in FHIR Specification for additional guidance on [reliable delivery].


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

<figure>
{% include usecase1-processflow.svg %}
<figcaption><strong>XX.4.2.2-1: Basic Process Flow in SMRT Profile</strong></figcaption>
</figure>
<br clear="all"/>

The process flow for this use case is initiated by the departmental ROIS, which is the central
point of management for the patient's entire treatment journey.
Patient Registration:
- When a patient is registered in the ROIS, the ROIS sends the patient demographics to the TMS.
- The ROIS sends the patient encounter information to the TMS.
- The ROIS sends the patient photo to the TMS either by value in a FHIR message, or by reference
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
