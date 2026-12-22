This section corresponds to transaction [RO-SMRT-01] of the IHE-RO Technical Framework.
Transaction [RO-SMRT-01] is used by the Radiation Oncology Information System (ROIS) and the
Treatment Management System (TMS) actors.

### Scope

The Send Patient Face Photo [RO-SMRT-01] transaction is used by the ROIS to send the current face
photo of a patient to the TMS, or to inform the TMS that the face photo has been removed. The TMS
uses the face photo to support the identification and verification of the patient before treatment
delivery.

How the face photo is captured and recorded in the ROIS, for example at the CT simulation or when
the patient is registered in the hospital or in the radiation oncology department, is outside the
scope of this transaction.

The transaction uses the SMRT [messaging framework](volume-1.html#messaging-framework) described in
Volume 1 Section XX.4.1.3, with the ROIS as the Sender and the TMS as the Receiver. Unlike the
notifications that reference DICOM artifacts for retrieval, the message contains the face photo
itself. This section defines only the requirements that are specific to this transaction.

<div markdown="1" class="stu-note">
Some TMS products already provide a RESTful FHIR API that supports updating the Patient resource,
including `Patient.photo`. Whether SMRT defines an option in which the ROIS conveys the face photo by
updating the Patient resource on the TMS is under review. See open issue
[SMRT_016](issues.html#SMRT_016).
</div>

### Actor Roles

The roles in this transaction are defined in the following table and may be played by the actors
shown here:

<p id="t2.3.01.2-1" class="tableTitle"><strong>Table 2:3.01.2-1: Actor Roles</strong></p>

| Role     | Description                                                                                       | Actor(s) |
|----------|---------------------------------------------------------------------------------------------------|----------|
| Sender   | Sends the current face photo of a patient, or informs the Receiver that the face photo has been removed | [ROIS](volume-1.html#radiation-oncology-information-system) |
| Receiver | Receives the face photo and makes it available for the identification of the patient              | [TMS](volume-1.html#treatment-management-system) |
{: .grid}

### Referenced Standards

- **FHIR-R4**: [HL7 FHIR Release 4.0]({{site.data.fhir.path}}), in particular [FHIR messaging], the
  [`$process-message`] operation, and the [MessageHeader] and [Patient] resources.
- **IETF BCP 13**: [Media Types](https://www.rfc-editor.org/info/bcp13), for the media types
  `image/jpeg` and `image/png` of the face photo.

### Interactions

<figure id="figure-ro-smrt-01-interactions">
{% include RO-SMRT-01-seq.svg %}
<figcaption><strong>Figure 2:3.01.4-1: Send Patient Face Photo Interaction Diagram</strong></figcaption>
</figure>
<br clear="all"/>

#### Send Patient Face Photo Message

The Sender sends the Send Patient Face Photo message to the Receiver using the
[`$process-message`] operation.

##### Trigger Events

The Sender **SHALL** send the message for a patient that it has provided to the Receiver through
Patient Identity Management [ITI-30] when:

- a face photo of the patient is recorded in the Sender;
- the face photo of the patient is replaced in the Sender, for example by a more recent photo; or
- the face photo of the patient is removed in the Sender, for example because it was recorded for
  the wrong patient.

If a face photo of the patient already exists when the Sender provides the patient to the Receiver
through [ITI-30] for the first time, the Sender **SHALL** send the message after it has sent the
[ITI-30] message.

##### Message Semantics

The message is an SMRT notification message as defined in Volume 1 Section XX.4.1.3:

- The message **SHALL** be a FHIR message Bundle that conforms to the [Notifications Bundle Profile].
- The MessageHeader **SHALL** conform to the [Patient Face Photo Notification MessageHeader Profile].
  Its `eventCoding` is `notification-patient-face-photo` from the
  [SMRT notification event codes](CodeSystem-notification-event-codesystem.html).
- `MessageHeader.focus` **SHALL** reference the Patient, which **SHALL** conform to the
  [SMRT Patient Face Photo Profile].

Figure 2:3.01.4.1.2-1 shows the structure of the message.

<figure id="figure-ro-smrt-01-message">
{% include RO-SMRT-01-message.svg %}
<figcaption><strong>Figure 2:3.01.4.1.2-1: Send Patient Face Photo Message Structure</strong></figcaption>
</figure>
<br clear="all"/>

The message conveys the face photo of the patient as recorded in the Sender when the message is
created:

- **Current face photo**: If the patient has a current face photo, `Patient.photo` **SHALL** contain
  it as base64-encoded data in `photo.data`. `photo.url` **SHALL NOT** be present, so the Receiver
  does not need to retrieve the photo from another location.
- **Removed face photo**: If the patient has no current face photo, `Patient.photo` **SHALL** be
  absent.
- **Media type**: `photo.contentType` **SHALL** be `image/jpeg` or `image/png`. The Sender **SHALL**
  use `image/jpeg`, unless it is configured to send `image/png` to a Receiver that supports it.
- **Date of the photo**: The Sender **SHALL** populate `photo.creation` with the date and time the
  photo was taken, if it is known. The date helps users to judge whether the photo still reflects the
  appearance of the patient, which can change during a treatment course.

A face photo of a few hundred pixels in each dimension is usually sufficient for the identification
of the patient on screen. The FHIR specification recommends limiting `Patient.photo` to thumbnail
dimensions and a low byte count. Base64 encoding increases the size of the photo in the message by
about one third.

See the [Example Patient Face Photo Notification](Bundle-PatientFacePhotoNotification1.html) and the
[Example Patient Face Photo Removed Notification](Bundle-PatientFacePhotoRemovedNotification1.html)
for complete messages.

##### Expected Actions

Upon receipt of the message, the Receiver:

- **SHALL** respond to the `$process-message` request as defined in the
  [messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3);
- **SHALL** identify the patient using the identifiers in the Patient resource, which are
  synchronized through Patient Identity Management [ITI-30];
- **SHALL** replace the face photo it previously received from the Sender for the patient, if the
  message contains a face photo;
- **SHALL** stop presenting the face photo it previously received from the Sender for the patient, if
  the message contains no face photo;
- **SHALL** make the current face photo available to the users who identify the patient before
  treatment delivery; and
- **SHALL NOT** update other patient data, such as the name or the date of birth of the patient, from
  the message, because these data are synchronized through [ITI-30].

Messages for the same patient can arrive in a different order than they were created, for example
when a message is resent (see Message Identity and Duplicates in the
[messaging framework](volume-1.html#messaging-framework)). The Receiver **SHALL NOT** apply a message
whose `Bundle.timestamp` is earlier than that of the last message it applied for the same patient, so
that an outdated or removed face photo does not replace the current one.

The face photo supports, but does not replace, the identification of the patient using at least two
patient identifiers, such as the name and the date of birth. How the Receiver handles face photos from
other sources, for example photos captured at the treatment device, is outside the scope of this
transaction.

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
configuration, message identity, and error handling. With this transaction, the TMS also provides a
`$process-message` endpoint, in addition to sending the notifications of
[Report Planning Artifacts Ready \[RO-SMRT-02\]](RO-SMRT-02.html) and
[Report Delivery Artifacts Ready \[RO-SMRT-06\]](RO-SMRT-06.html) to the ROIS.

### CapabilityStatement Resource

The Sender and the Receiver of this transaction are described in the requirements
CapabilityStatements for the [ROIS](CapabilityStatement-IHE.SMRT.RadiationOncologyInformationSystem.html) and the
[TMS](CapabilityStatement-IHE.SMRT.TreatmentManagementSystem.html). The Receiver **SHOULD** publish a CapabilityStatement
at `GET [base]/metadata`, as described in
[CapabilityStatements](volume-1.html#capability-statements) (Volume 1 Section XX.4.1.3).

### Security Considerations

See [SMRT Security Considerations](volume-1.html#security-considerations)

The face photo is personal data that directly identifies the patient. Only this transaction conveys
it; the [messaging framework](volume-1.html#messaging-framework) excludes `Patient.photo` from the
messages of other SMRT transactions.

#### Security Audit Considerations

''TODO: The security audit criteria ''

##### Client Audit

When grouped with ATNA Secure Application or Secure Node the Actor shall be able to record... 

''TODO: the specifics, leveraging BALP''

##### Server Audit

When grouped with ATNA Secure Application or Secure Node the Actor shall be able to record... 

''TODO: the specifics, leveraging BALP''

{% include link-list.md %}
