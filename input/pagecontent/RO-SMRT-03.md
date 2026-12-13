This section corresponds to transaction [RO-SMRT-03] of the IHE-RO Technical Framework.
Transaction [RO-SMRT-03] is used by the Radiation Oncology Information System (ROIS) and the Object
Storage (OST) actors.

### Scope

The Retrieve DICOM Artifacts [RO-SMRT-03] transaction is used by the ROIS to retrieve DICOM
artifacts from the OST. The DICOM artifacts are referenced by the ImagingStudy resources of the
following SMRT notifications:

- the planning artifacts reported by [Report Planning Artifacts Ready \[RO-SMRT-02\]](RO-SMRT-02.html);
- the deliverable plan artifact reported by
  [Report Deliverable Plan Artifact Ready \[RO-SMRT-04\]](volume-1.html#ro-smrt-04);
- the delivery artifacts reported by [Report Delivery Artifacts Ready \[RO-SMRT-06\]](RO-SMRT-06.html).

The transaction supports three retrieval mechanisms: DICOM C-MOVE, DICOM C-GET, and DICOMweb
WADO-RS.

### Actor Roles

The roles in this transaction are defined in the following table and may be played by the actors
shown here:

<p id="t2.3.03.2-1" class="tableTitle"><strong>Table 2:3.03.2-1: Actor Roles</strong></p>

| Role      | Description                                              | Actor(s) |
|-----------|----------------------------------------------------------|----------|
| Requester | Requests DICOM artifacts and receives them               | [ROIS](volume-1.html#radiation-oncology-information-system) |
| Responder | Returns the requested DICOM artifacts                    | [OST](volume-1.html#object-storage) |
{: .grid}

### Referenced Standards

- **DICOM PS3.4**: [Service Class Specifications](https://dicom.nema.org/medical/dicom/current/output/html/part04.html),
  in particular the Storage Service Class and the Query/Retrieve Service Class with the
  [Study Root SOP Class Group](https://dicom.nema.org/medical/dicom/current/output/chtml/part04/sect_C.6.2.html).
- **DICOM PS3.7**: [Message Exchange](https://dicom.nema.org/medical/dicom/current/output/html/part07.html),
  in particular the C-MOVE, C-GET, and C-STORE services and the
  [SCP/SCU Role Selection Negotiation](https://dicom.nema.org/medical/dicom/current/output/chtml/part07/sect_D.3.3.4.html).
- **DICOM PS3.18**: [Web Services](https://dicom.nema.org/medical/dicom/current/output/html/part18.html),
  in particular the [Retrieve transaction](https://dicom.nema.org/medical/dicom/current/output/chtml/part18/sect_10.4.html)
  of the Studies Service (WADO-RS).
- **FHIR-R4**: [HL7 FHIR Release 4.0]({{site.data.fhir.path}}), in particular the [ImagingStudy] and
  [Endpoint] resources, which identify the DICOM artifacts and the Responder.

Note: This transaction uses WADO-RS Retrieve [RAD-107] (RAD TF-2: 4.107) as a template for its
structure and its WADO-RS messages. A later version of SMRT could use [RAD-107] for the WADO-RS
mechanism instead, if IHE Radiology adds the ROIS and the OST to the actor roles of [RAD-107].

### Interactions

<figure id="figure-ro-smrt-03-interactions">
{% include RO-SMRT-03-seq.svg %}
<figcaption><strong>Figure 2:3.03.4-1: Retrieve DICOM Artifacts Interaction Diagram</strong></figcaption>
</figure>
<br clear="all"/>

<a name="retrieval-mechanisms"> </a>

#### Retrieval Mechanisms

Table 2:3.03.4.1-1 lists the retrieval mechanisms of this transaction.

<p id="t2.3.03.4.1-1" class="tableTitle"><strong>Table 2:3.03.4.1-1: Retrieval Mechanisms</strong></p>

| Mechanism | DICOM service | Endpoint connection type | Messages |
|-----------|---------------|--------------------------|----------|
| C-MOVE | Study Root Query/Retrieve Information Model - MOVE SOP Class (1.2.840.10008.5.1.4.1.2.2.2), see DICOM PS3.4 [Section C.4.2](https://dicom.nema.org/medical/dicom/current/output/chtml/part04/sect_C.4.2.html) | `dicom-dimse` | C-MOVE Request and Response Messages |
| C-GET | Study Root Query/Retrieve Information Model - GET SOP Class (1.2.840.10008.5.1.4.1.2.2.3), see DICOM PS3.4 [Section C.4.3](https://dicom.nema.org/medical/dicom/current/output/chtml/part04/sect_C.4.3.html) | `dicom-dimse` | C-GET Request and Response Messages |
| WADO-RS | Retrieve transaction of the Studies Service, see DICOM PS3.18 [Section 10.4](https://dicom.nema.org/medical/dicom/current/output/chtml/part18/sect_10.4.html) | `dicom-wado-rs` | Get Instances Request and Response Messages |
{: .grid}

SMRT does not require a specific retrieval mechanism. The TMS and the ROIS agree on the retrieval
mechanism when the systems are configured, in line with the endpoint configuration described in the
[messaging framework](volume-1.html#messaging-framework) (Volume 1 Section XX.4.1.3). The OST
supports the agreed mechanism, and the TMS references the corresponding Endpoint of the OST in its
notifications. For C-MOVE and C-GET, the network parameters of the DICOM Application Entities, such
as AE Titles, host names, and ports, are also agreed when the systems are configured.

<div markdown="1" class="stu-note">
How the network parameters of the OST are represented in the Endpoint resource for C-MOVE and C-GET
is not yet defined. See open issue [SMRT_012](issues.html#SMRT_012).
</div>

The Requester and the Responder **SHALL** each support at least one of the retrieval mechanisms in
Table 2:3.03.4.1-1, and **SHALL** implement each mechanism they support as specified in this section.
The Responder **SHALL** be able to return the DICOM artifacts of all SOP Classes that the TMS
references in notifications pointing to the Responder.

<a name="artifact-identification"> </a>

#### Identification of the DICOM Artifacts

The Requester identifies the DICOM artifacts to retrieve from the ImagingStudy resources of a
notification, as shown in Table 2:3.03.4.2-1. Each ImagingStudy resource of an SMRT notification
contains a single series.

<p id="t2.3.03.4.2-1" class="tableTitle"><strong>Table 2:3.03.4.2-1: Identification of the DICOM Artifacts</strong></p>

| ImagingStudy element | DICOM attribute or use |
|----------------------|------------------------|
| `identifier` with the system `urn:dicom:uid`, without the `urn:oid:` prefix | Study Instance UID (0020,000D) |
| `series.uid` | Series Instance UID (0020,000E) |
| `series.instance.uid` | SOP Instance UID (0008,0018) |
| `series.instance.sopClass`, without the `urn:oid:` prefix | SOP Class UID (0008,0016) |
| `endpoint` | The [Endpoint](StructureDefinition-smrt-endpoint.html) of the Responder; its connection type identifies the retrieval mechanism, see Table 2:3.03.4.1-1 |
{: .grid}

The Requester retrieves a complete series or individual SOP Instances listed in the ImagingStudy
resource. It can limit the retrieval to the DICOM artifacts it needs, for example the RT Plan of a
notification.

#### C-MOVE Request Message

The Requester requests the DICOM artifacts using C-MOVE.

##### Trigger Events

The Requester wishes to retrieve DICOM artifacts using C-MOVE, for example after it has received a
notification that references them.

##### Message Semantics

The message is a C-MOVE request of the Study Root Query/Retrieve Information Model - MOVE SOP
Class. See DICOM PS3.4 Section C.4.2. The Requester is the SCU, and the Responder is the SCP.

- The Query/Retrieve Level (0008,0052) **SHALL** be `SERIES` or `IMAGE`.
- The Identifier **SHALL** contain the Study Instance UID and the Series Instance UID and, at the
  `IMAGE` level, the SOP Instance UIDs of the requested SOP Instances.
- The Move Destination (0000,0600) **SHALL** be the AE Title of the Storage SCP of the Requester.

##### Expected Actions

The Responder **SHALL** send the requested SOP Instances to the Move Destination using C-STORE
sub-operations of the Storage Service Class, and **SHALL** return C-MOVE responses as described in
the C-MOVE Response Message. The Responder resolves the network address of the Move Destination
from its configuration.

The Requester, acting as the Storage SCP, **SHALL** accept the C-STORE sub-operations for the SOP
Classes of the requested DICOM artifacts.

#### C-MOVE Response Message

The Responder reports the progress and the outcome of the C-MOVE request.

##### Trigger Events

The Responder has started, continued, or completed the C-STORE sub-operations of the C-MOVE request.

##### Message Semantics

The message is a C-MOVE response as specified in DICOM PS3.4 Section C.4.2. Pending responses
report the progress of the C-STORE sub-operations. The final response reports success, warning, or
failure and the numbers of completed, failed, and warning sub-operations.

##### Expected Actions

The Requester **SHALL** process the final response. If not all requested SOP Instances have been
received, the Requester can repeat the request later.

#### C-GET Request Message

The Requester requests the DICOM artifacts using C-GET.

##### Trigger Events

The Requester wishes to retrieve DICOM artifacts using C-GET, for example after it has received a
notification that references them.

##### Message Semantics

The message is a C-GET request of the Study Root Query/Retrieve Information Model - GET SOP Class.
See DICOM PS3.4 Section C.4.3. The Requester is the SCU, and the Responder is the SCP.

- The Query/Retrieve Level (0008,0052) **SHALL** be `SERIES` or `IMAGE`.
- The Identifier **SHALL** contain the Study Instance UID and the Series Instance UID and, at the
  `IMAGE` level, the SOP Instance UIDs of the requested SOP Instances.
- During association negotiation, the Requester **SHALL** propose the Storage SOP Classes of the
  requested DICOM artifacts with the SCP role, using SCP/SCU Role Selection Negotiation. See DICOM
  PS3.7 Section D.3.3.4. The Storage SOP Classes are given by `series.instance.sopClass` where the
  ImagingStudy resource lists the SOP Instances, and otherwise by the SOP Class value set of the
  ImagingStudy profile.

##### Expected Actions

The Responder **SHALL** send the requested SOP Instances to the Requester using C-STORE
sub-operations on the same association, and **SHALL** return C-GET responses as described in the
C-GET Response Message.

The Requester **SHALL** accept the C-STORE sub-operations for the SOP Classes of the requested DICOM
artifacts.

#### C-GET Response Message

The Responder reports the progress and the outcome of the C-GET request.

##### Trigger Events

The Responder has started, continued, or completed the C-STORE sub-operations of the C-GET request.

##### Message Semantics

The message is a C-GET response as specified in DICOM PS3.4 Section C.4.3. Pending responses report
the progress of the C-STORE sub-operations. The final response reports success, warning, or failure
and the numbers of completed, failed, and warning sub-operations.

##### Expected Actions

The Requester **SHALL** process the final response. If not all requested SOP Instances have been
received, the Requester can repeat the request later.

#### Get Instances Request Message

The Requester requests the DICOM artifacts using WADO-RS.

##### Trigger Events

The Requester wishes to retrieve DICOM artifacts using WADO-RS, for example after it has received a
notification that references them.

##### Message Semantics

The message is a Retrieve transaction of the DICOM Studies Service. See DICOM PS3.18 Section 10.4.
The Requester is the User Agent, and the Responder is the Origin Server.

The message **SHALL** correspond to one of the resources in Table 2:3.03.4.7.2-1, where `{base}` is
the `address` of the Endpoint referenced by the ImagingStudy resource, and the UIDs are the UIDs of
Table 2:3.03.4.2-1. The Requester **SHALL** request the media type
`multipart/related; type="application/dicom"`.

<p id="t2.3.03.4.7.2-1" class="tableTitle"><strong>Table 2:3.03.4.7.2-1: Retrieve Transaction Instance Resources</strong></p>

| Resource | Request URI |
|----------|-------------|
| Series Instances | `{base}/studies/{StudyInstanceUID}/series/{SeriesInstanceUID}` |
| Instance | `{base}/studies/{StudyInstanceUID}/series/{SeriesInstanceUID}/instances/{SOPInstanceUID}` |
{: .grid}

The following example retrieves the RT Plan of the
[Example Planning Artifacts Ready Notification](Bundle-PlanningArtifactsReadyNotification1.html)
from an OST whose Endpoint has the address `https://ost.example.org/dicom-web`:

```
GET https://ost.example.org/dicom-web/studies/2.16.124.113543.6003.2588828330.45298.1/series/2.16.124.113543.6003.2588828330.45298.1.1/instances/2.16.124.113543.6003.2588828330.45298.1.1.1 HTTP/1.1
Accept: multipart/related; type="application/dicom"
```

##### Expected Actions

The Responder **SHALL** parse the request and return a response as described in the Get Instances
Response Message.

#### Get Instances Response Message

The Responder reports the outcome of the Get Instances Request Message.

##### Trigger Events

The Responder has completed processing of the Get Instances Request Message.

##### Message Semantics

The message is a response to a Retrieve transaction as specified in DICOM PS3.18
[Section 10.4.3](https://dicom.nema.org/medical/dicom/current/output/chtml/part18/sect_10.4.3.html).
The response contains the requested SOP Instances in the requested media type and a status code
that indicates success, warning, or failure.

##### Expected Actions

The Requester **SHALL** accept the response. The Requester **SHALL** follow redirects (responses with
the status codes 301, 302, 303, or 307) unless a loop or a security policy violation is detected.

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
