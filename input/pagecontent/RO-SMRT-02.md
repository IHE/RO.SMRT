This section corresponds to transaction [RO-SMRT-02] of the IHE-RO Technical Framework.
Transaction [RO-SMRT-02] is used by the Treatment Management System (TMS) and the Radiation
Oncology Information System (ROIS) actors.

### Scope

The Report Planning Artifacts Ready [RO-SMRT-02] transaction is used by the TMS to notify the
ROIS that the planning artifacts of a treatment plan are available. The ROIS retrieves the DICOM
planning artifacts it needs from the Object Storage (OST) using
[Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html). PDF reports are embedded in the
notification.

The transaction uses the SMRT [messaging framework](volume-1.html#messaging-framework) described in
Volume 1 Section XX.4.1.3. This section defines only the requirements that are specific to this
transaction.

### Actor Roles

The roles in this transaction are defined in the following table and may be played by the actors
shown here:

<p id="t2.3.02.2-1" class="tableTitle"><strong>Table 2:3.02.2-1: Actor Roles</strong></p>

| Role     | Description                                                                              | Actor(s) |
|----------|------------------------------------------------------------------------------------------|----------|
| Sender   | Notifies the Receiver that the planning artifacts of a treatment plan are available      | [TMS](volume-1.html#treatment-management-system) |
| Receiver | Receives and processes the notification and retrieves the planning artifacts it needs    | [ROIS](volume-1.html#radiation-oncology-information-system) |
{: .grid}

### Referenced Standards

- **FHIR-R4**: [HL7 FHIR Release 4.0]({{site.data.fhir.path}}), in particular [FHIR messaging], the
  [`$process-message`] operation, and the [MessageHeader], [ImagingStudy], and [DocumentReference]
  resources.
- **DICOM PS3.3**: [Information Object Definitions](https://dicom.nema.org/medical/dicom/current/output/html/part03.html),
  for the RT Plan, RT Ion Plan, RT Structure Set, RT Dose, CT Image, MR Image, PET Image, RT Image,
  Spatial Registration, and Deformable Spatial Registration objects.
- **DICOM PS3.4**: [Service Class Specifications](https://dicom.nema.org/medical/dicom/current/output/html/part04.html),
  for the Storage SOP Classes of these objects.

### Interactions

<figure id="figure-ro-smrt-02-interactions">
{% include RO-SMRT-02-seq.svg %}
<figcaption><strong>Figure 2:3.02.4-1: Report Planning Artifacts Ready Interaction Diagram</strong></figcaption>
</figure>
<br clear="all"/>

#### Report Planning Artifacts Ready Message

The Sender sends the Report Planning Artifacts Ready message to the Receiver using the
[`$process-message`] operation.

##### Trigger Events

The Sender sends this message when a treatment plan has been imported and approved in the TMS and
its planning artifacts are available, as shown in the Treatment Planning steps of
[Use Case \#1](volume-1.html#figure-usecase1-processflow).

The Sender **SHALL NOT** send the message before the DICOM planning artifacts referenced in the
message are available for retrieval from the OST.

<div markdown="1" class="stu-note">
Whether and how the Sender reports changes to the planning artifacts of a treatment plan, for
example after replanning or after the approval of the plan has been withdrawn, is not yet defined.
See open issue [SMRT_005](issues.html#SMRT_005).
</div>

##### Message Semantics

The message is an SMRT notification message as defined in Volume 1 Section XX.4.1.3:

- The message **SHALL** be a FHIR message Bundle that conforms to the [Notifications Bundle Profile].
- The MessageHeader **SHALL** conform to the [Report Planning Artifacts Ready MessageHeader Profile].
  Its `eventCoding` is `notification-planning-artifacts-ready` from the
  [SMRT notification event codes](CodeSystem-notification-event-codesystem.html).
- `MessageHeader.focus` **SHALL** reference the planning artifacts of a single treatment plan as
  listed in Table 2:3.02.4.1.2-1.
- The Bundle **SHALL** contain the Patient, the resources referenced by `MessageHeader.focus`, and
  the Endpoint resources referenced by the ImagingStudy resources.

<p id="t2.3.02.4.1.2-1" class="tableTitle"><strong>Table 2:3.02.4.1.2-1: Planning Artifacts</strong></p>

| Planning artifact | Optionality | Profile | Conveyed as |
|-------------------|-------------|---------|-------------|
| RT Plan or RT Ion Plan | R [1..1] | [SMRT Plan ImagingStudy Profile](StructureDefinition-plan-imaging-study.html) | Reference to a DICOM object in the OST |
| RT Structure Set | R [1..1] | [SMRT Struct ImagingStudy Profile](StructureDefinition-struct-imaging-study.html) | Reference to a DICOM object in the OST |
| RT Dose | R [1..1] | [SMRT Dose ImagingStudy Profile](StructureDefinition-dose-imaging-study.html) | Reference to a DICOM object in the OST |
| CT image series referenced by the RT Structure Set | R [1..1] | [SMRT CT ImagingStudy Profile](StructureDefinition-ct-imaging-study.html) | Reference to a DICOM series in the OST |
| RT Image, such as digitally reconstructed radiographs (DRRs) | R2 [0..\*] | [SMRT RT Image ImagingStudy Profile](StructureDefinition-rt-image-imaging-study.html) | Reference to a DICOM series in the OST |
| Supporting MR image series | R2 [0..\*] | [SMRT MR ImagingStudy Profile](StructureDefinition-mr-imaging-study.html) | Reference to a DICOM series in the OST |
| Supporting PET image series | R2 [0..\*] | [SMRT PET ImagingStudy Profile](StructureDefinition-pet-imaging-study.html) | Reference to a DICOM series in the OST |
| Spatial registration, rigid or deformable | R2 [0..\*] | [SMRT Registration ImagingStudy Profile](StructureDefinition-registration-imaging-study.html) | Reference to a DICOM object in the OST |
| PDF report, such as a treatment plan report | R2 [0..\*] | [SMRT Report DocumentReference Profile](StructureDefinition-smrt-report-documentreference.html) | PDF document embedded in the message |
{: .grid}

R: The Sender **SHALL** reference the planning artifact. R2: The Sender **SHALL** reference the
planning artifact if it supports the artifact and the artifact exists for the treatment plan, as
defined for Must Support in this guide.

Figure 2:3.02.4.1.2-1 shows the structure of the message.

<figure id="figure-ro-smrt-02-message">
{% include RO-SMRT-02-message.svg %}
<figcaption><strong>Figure 2:3.02.4.1.2-1: Report Planning Artifacts Ready Message Structure</strong></figcaption>
</figure>
<br clear="all"/>

- **DICOM planning artifacts**: Each DICOM planning artifact is represented by an ImagingStudy
  resource that identifies the DICOM study by its Study Instance UID and contains a single series of
  the modality of the artifact. The ImagingStudy references the Patient in `subject` and the DICOM
  Endpoint from which the artifact can be retrieved in `endpoint`. Several ImagingStudy resources can
  share the same Study Instance UID.
  - For the RT Plan or RT Ion Plan, the RT Structure Set, and the RT Dose, the series contains
    exactly one SOP Instance, which is the artifact.
  - For a spatial registration, the series lists at least one SOP Instance, whose SOP Class
    distinguishes rigid from deformable registration.
  - For the CT, MR, PET, and RT Image series, listing the SOP Instances is optional, because the
    Receiver can retrieve the complete series.
- **CT image series**: The CT image series **SHALL** be the image series referenced by the RT
  Structure Set.
- **PDF reports**: Each PDF report is represented by a DocumentReference resource that references the
  Patient in `subject` and contains the PDF document in `content.attachment.data`, with
  `content.attachment.contentType` set to `application/pdf`.

See the [Example Planning Artifacts Ready Notification](Bundle-PlanningArtifactsReadyNotification1.html)
for a complete message.

##### Expected Actions

Upon receipt of the message, the Receiver:

- **SHALL** respond to the `$process-message` request as defined in the
  [messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3);
- **SHALL** identify the patient using the identifiers in the Patient resource, which are
  synchronized through Patient Identity Management [ITI-30];
- **MAY** retrieve the DICOM planning artifacts it needs, for example the RT Plan for treatment
  progress tracking, from the OST using [Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html),
  based on the UIDs and the Endpoint in the ImagingStudy resources;
- **MAY** store the embedded PDF reports and make them available to users; and
- **MAY** update its workflow state, such as the planning status of the treatment course, according
  to local policy.

<div markdown="1" class="stu-note">
The handling of a message for a patient that the Receiver cannot identify is not yet defined. See
open issue [SMRT_006](issues.html#SMRT_006).
</div>

### Protocol Requirements

The Sender **SHALL** send the message using the FHIR [`$process-message`] operation on the
configured endpoint of the Receiver:

`POST [base]/$process-message`

The body of the request is the message Bundle. See the
[messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3) for endpoint
configuration, message identity, and error handling.

### CapabilityStatement Resource

The Sender and the Receiver of this transaction are described in the requirements
CapabilityStatements for the [TMS](CapabilityStatement-IHE.SMRT.TreatmentManagementSystem.html) and the
[ROIS](CapabilityStatement-IHE.SMRT.RadiationOncologyInformationSystem.html). The Receiver **SHOULD** publish a CapabilityStatement
at `GET [base]/metadata`, as described in
[CapabilityStatements](volume-1.html#capability-statements) (Volume 1 Section XX.4.1.3).

### Security Considerations

See [SMRT Security Considerations](volume-1.html#security-considerations)

#### Security Audit Considerations

''TODO: The security audit criteria ''

##### Client Audit

When grouped with ATNA Secure Application or Secure Node the Actor shall be able to record... 

''TODO: the specifics, leveraging BALP''

##### Server Audit

When grouped with ATNA Secure Application or Secure Node the Actor shall be able to record... 

''TODO: the specifics, leveraging BALP''

{% include link-list.md %}
