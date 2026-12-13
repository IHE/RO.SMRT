<a name="actors-and-transactions"> </a>

## 1:XX.1 SMRT Actors, Transactions, and Content Modules

This section defines the actors, transactions, and/or content modules in this profile. General
definitions of actors are given in the Technical Frameworks General Introduction [Appendix A](https://profiles.ihe.net/GeneralIntro/ch-A.html).
IHE Transactions can be found in the Technical Frameworks General Introduction [Appendix B](https://profiles.ihe.net/GeneralIntro/ch-B.html).
Both appendices are located at <https://profiles.ihe.net/GeneralIntro/>.

Figure below shows the actors directly involved in the SMRT Profile and the relevant transactions between them. If needed for context, other actors that may be indirectly involved due to their participation
in other related profiles are shown in dotted lines.

<figure>
{% include ActorsAndTransactions.svg max-width="200px" %}
<figcaption><strong>Figure XX.1-2: SMRT Actor Diagram</strong></figcaption>
</figure>
<br clear="all"/>

<p id ="tXX.1-1" class="tableTitle"><strong>Table XX.1-1: SMRT Profile - Actors and Transactions</strong></p>

| Actors  | Transactions                                        | Initiator or Responder | Optionality | Reference                                                             |
|---------|-----------------------------------------------------|------------------------|-------------|-----------------------------------------------------------------------|
| ROIS    | Patient Identity Management [ITI-30]                | Initiator              | R           | [ITI TF-2: 3.30](https://profiles.ihe.net/ITI/TF/Volume2/ITI-30.html) |
|         | Patient Encounter Management [ITI-31]               | Initiator              | R           | [ITI TF-2: 3.31](https://profiles.ihe.net/ITI/TF/Volume2/ITI-31.html) |
|         | Send Patient Face Photo [RO-SMRT-01]                | Initiator              | R           | [RO TF-2: 3.SMRT-01](./RO-SMRT-01.html)                               |
|         | Appointment Notification [RAD-48]                   | Initiator              | R           | RAD TF-2: 4.48                                                        |
|         | Report Planning Artifacts Ready [RO-SMRT-02]        | Responder              | R           | [RO TF-2: 3.SMRT-02](./RO-SMRT-02.html)                               |
|         | Retrieve Planning Artifacts [RO-SMRT-03]            | Initiator              | R           | [RO TF-2: 3.SMRT-03](./RO-SMRT-03.html)                               |
|         | Report Deliverable Plan Artifact Ready [RO-SMRT-04] | Responder              | R           | [RO TF-2: 3.SMRT-04](./RO-SMRT-04.html)                               |
|         | Retrieve Deliverable Plan Artifact [RO-SMRT-05]     | Initiator              | R           | [RO TF-2: 3.SMRT-05](./RO-SMRT-05.html)                               |
|         | Report Delivery Artifacts Ready [RO-SMRT-06]        | Responder              | R           | [RO TF-2: 3.SMRT-06](./RO-SMRT-06.html)                               |
|         | Retrieve Delivery Artifacts [RO-SMRT-07]            | Initiator              | R           | [RO TF-2: 3.SMRT-07](./RO-SMRT-07.html)                               |
| TMS     | Patient Identity Management [ITI-30]                | Responder              | R           | [ITI TF-2: 3.30](https://profiles.ihe.net/ITI/TF/Volume2/ITI-30.html) |
|         | Patient Encounter Management [ITI-31]               | Responder              | R           | [ITI TF-2: 3.31](https://profiles.ihe.net/ITI/TF/Volume2/ITI-31.html) |
|         | Send Patient Face Photo [RO-SMRT-01]                | Responder              | R           | [RO TF-2: 3.SMRT-01](./RO-SMRT-01.html)                               |
|         | Appointment Notification [RAD-48]                   | Responder              | R           | RAD TF-2: 4.48                                                        |
|         | Report Planning Artifacts Ready [RO-SMRT-02]        | Initiator              | R           | [RO TF-2: 3.SMRT-02](./RO-SMRT-02.html)                               |
|         | Report Deliverable Plan Artifact Ready [RO-SMRT-04] | Initiator              | R           | [RO TF-2: 3.SMRT-04](./RO-SMRT-04.html)                               |
|         | Report Delivery Artifacts Ready [RO-SMRT-06]        | Initiator              | R           | [RO TF-2: 3.SMRT-06](./RO-SMRT-06.html)                               |
| OST     | Retrieve Planning Artifacts [RO-SMRT-03]            | Responder              | R           | [RO TF-2: 3.SMRT-03](./RO-SMRT-03.html)                               |
|         | Retrieve Deliverable Plan Artifact [RO-SMRT-05]     | Responder              | R           | [RO TF-2: 3.SMRT-05](./RO-SMRT-05.html)                               |
|         | Retrieve Delivery Artifacts [RO-SMRT-07]            | Responder              | R           | [RO TF-2: 3.SMRT-07](./RO-SMRT-07.html)                               |
{: .grid}

<div markdown="1" class="stu-note">
- Whether Patient Identity Management [ITI-30] and Patient Encounter Management [ITI-31] remain SMRT
  transactions or are replaced by required actor groupings with the ITI Patient Administration
  Management (PAM) Profile is under review. See open issue [SMRT_003](issues.html#SMRT_003).
- Whether the TMS also initiates Appointment Notification [RAD-48], as shown for patient check-in in
  Use Case \#1, is under review. See open issue [SMRT_004](issues.html#SMRT_004).
</div>

### XX.1.1 Actors
The actors in this profile are described in more detail in the sections below.

<a name="radiation-oncology-information-system"> </a>

#### XX.1.1.1 Radiation Oncology Information System (ROIS)

Within the context of the SMRT profile, the ROIS serves as the system of record for the radiation
therapy treatment workflow. It provides the clinical, scheduling, and administrative information
required to coordinate planning and treatment delivery activities, regardless of whether portions
of that information originate within the ROIS itself or are received from external systems.
Its core responsibilities in this profile include:

* **Patient Registration Management**: The ROIS maintains the patient demographic information and
identifiers used throughout the treatment course. In particular, the ROIS shall maintain a primary
patient ID that serves as the reference identifier for the treatment course. This demographic and
patient identifier information can be compiled via multiple pathways:
  - Direct integration with a Hospital Information System (HIS) (typically via HL7 ADT or IHE PAM
  interfaces).
  - In imaging-driven workflows, by importing a planning CT or other imaging datasets that rely on
  patient registration in a Radiology Information System (RIS).
  - Through manual registration of the patient directly on the CT console, with the resulting image
  dataset importing the demographics.
  - Direct manual registration and entry of the patient within the ROIS itself.

* **Encounter Management**: The ROIS maintains clinical and administrative encounter information.
An encounter provides the administrative context within a patient's treatment course. It represents
an episode of care under which radiation therapy activities are grouped. Within this profile, the
encounter conveys key information such as whether the patient is an inpatient or outpatient, the 
attending physician, and the relevant procedure code. This ensures treatments are properly
associated with the correct episode of care for departmental tracking and billing.
Encounter information may be created within the ROIS or received from the Hospital Information
System (HIS).

* **Appointment Scheduling**: The ROIS creates and manages the appointment schedule for planned
treatment fractions.

* **Clinical Approvals**: The ROIS records clinical authorizations to proceed with treatment
delivery.

* **Centralized Progress Tracking**: The ROIS provides clinical users with a department-level view
of scheduling, planning and delivery progress, and treatment history.

FHIR Capability Statement for [ROIS](CapabilityStatement-IHE.SMRT.rois.html)

<a name="treatment-management-system"> </a>

#### XX.1.1.2 Treatment Management System (TMS)

Within the context of the SMRT profile, the TMS coordinates treatment delivery execution and
maintains the information required to prepare, manage, and document the delivery of treatment
fractions. Its core responsibilities in this profile include:

* **Treatment Fraction Management**: The TMS maintains the treatment fractions and prepares
the corresponding treatment sessions for delivery, including management of interrupted,
canceled, and partially delivered fractions.

* **Treatment Plan Management**: The TMS imports, enriches, and maintains the treatment plans
required for treatment delivery.

* **Treatment Delivery Management**: The TMS coordinates and monitors treatment delivery
activities associated with treatment sessions.

* **Treatment Delivery Documentation**: The TMS maintains treatment delivery records and other
treatment delivery artifacts.

FHIR Capability Statement for [TMS](CapabilityStatement-IHE.SMRT.tms.html)

<a name="object-storage"> </a>

#### XX.1.1.3 Object Storage (OST)

No specific descriptions or requirements.

### XX.1.2 Transaction Descriptions

The transactions in this profile are summarized in the sections below.

This profile leverages existing IHE transactions based on HL7 V2 and defines additional
transactions using HL7 V2, HL7 FHIR, and DICOM standards.

<a name="iti-30"> </a>

#### XX.1.2.1 Patient Identity Management [ITI-30]

Standard: HL7 V2

This profile reuses the Patient Identity Management [ITI-30] transaction defined in the
Patient Administration Management (PAM) Profile.

For more details see [ITI-30](https://profiles.ihe.net/ITI/TF/Volume2/ITI-30.html)

<a name="iti-31"> </a>

#### XX.1.2.2 Patient Encounter Management [ITI-31]

Standard: HL7 V2

This profile reuses the Patient Encounter Management [ITI-31] transaction defined in the
Patient Administration Management (PAM) Profile.

For more details see [ITI-31](https://profiles.ihe.net/ITI/TF/Volume2/ITI-31.html)

<a name="rad-48"> </a>

#### XX.1.2.3 Appointment Notification [RAD-48]

Standard: HL7 V2

This profile reuses the Appointment Notification [RAD-48] transaction defined in the
Radiology Scheduled Workflow (SWF) Profile.

For more details see [RAD TF-2](https://www.ihe.net/uploadedFiles/Documents/Radiology/IHE_RAD_TF_Vol2.pdf): 4.48.

<a name="ro-smrt-01"> </a>

#### XX.1.2.4 Send Patient Face Photo [RO-SMRT-01]

Standard: FHIR

This transaction is used by the ROIS to provide the patient's face photo to the TMS. The photo
supports patient identification and verification activities during treatment delivery. The
photo may be conveyed directly within the transaction or by reference for subsequent
retrieval.

For more details see the detailed [transaction description](RO-SMRT-01.html).

<a name="ro-smrt-02"> </a>

#### XX.1.2.5 Report Planning Artifacts Ready [RO-SMRT-02]

Standard: FHIR

This transaction is used by the TMS to notify the ROIS that the planning artifacts of a treatment
plan are available. The planning artifacts include the RT Plan or RT Ion Plan, the RT Structure
Set, the RT Dose, and the CT image series referenced by the RT Structure Set, and may include RT
Images such as digitally reconstructed radiographs (DRRs), supporting MR and PET image series,
rigid and deformable spatial registrations, and PDF reports. The DICOM planning artifacts are
retrieved from the OST, while PDF reports are embedded in the notification. The notification
enables the ROIS to retrieve the artifacts required to maintain the treatment workflow record and
support treatment progress tracking.

For more details see the detailed [transaction description](RO-SMRT-02.html).

<a name="ro-smrt-03"> </a>

#### XX.1.2.6 Retrieve Planning Artifacts [RO-SMRT-03]

Standard: DICOM

This transaction is used by the ROIS to retrieve treatment planning artifacts from the OST.

For more details see the detailed [transaction description](RO-SMRT-03.html).

<a name="ro-smrt-04"> </a>

#### XX.1.2.7 Report Deliverable Plan Artifact Ready [RO-SMRT-04]

Standard: FHIR

This transaction is used by the TMS to notify the ROIS that the deliverable plan artifact is
available for retrieval from the OST. The deliverable plan artifact is the treatment plan
enriched with treatment delivery parameters, such as patient setup information and
tolerance tables. The notification enables the ROIS to retrieve the artifact required to 
maintain the treatment workflow record and support treatment progress tracking.

For more details see the detailed [transaction description](RO-SMRT-04.html).

<a name="ro-smrt-05"> </a>

#### XX.1.2.8 Retrieve Deliverable Plan Artifact [RO-SMRT-05]

Standard: DICOM

This transaction is used by the ROIS to retrieve the deliverable plan artifact from the OST.

For more details see the detailed [transaction description](RO-SMRT-05.html).

<a name="ro-smrt-06"> </a>

#### XX.1.2.9 Report Delivery Artifacts Ready [RO-SMRT-06]

Standard: FHIR

This transaction is used by the TMS to notify the ROIS that the delivery artifacts of a treatment
session are available. The delivery artifacts include the RT Beams Treatment Records or RT Ion
Beams Treatment Records of the treatment session, and may include treatment images such as CT, RT
Image, and MR images, rigid and deformable spatial registrations, and PDF reports. The DICOM
delivery artifacts are retrieved from the OST, while PDF reports are embedded in the notification.
The notification enables the ROIS to retrieve the artifacts required to maintain the treatment
workflow record and support treatment progress tracking.

For more details see the detailed [transaction description](RO-SMRT-06.html).

<a name="ro-smrt-07"> </a>

#### XX.1.2.10 Retrieve Delivery Artifacts [RO-SMRT-07]

Standard: DICOM

This transaction is used by the ROIS to retrieve treatment delivery artifacts from the OST.

For more details see the detailed RO-SMRT-07.html.
