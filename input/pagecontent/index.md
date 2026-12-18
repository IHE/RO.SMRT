
The Shared Management of Radiation Treatments (SMRT) Profile defines the workflow and content necessary to connect any machine-integrated Treatment Management System (TMS) with a departmental Radiation Oncology Information System (ROIS). The ecosystem of such a treatment machine can also include a fully integrated treatment planning system that is tailored to the capabilities of that machine; SMRT, however, mainly addresses the management of the treatment.

SMRT combines HL7 V2 for patient demographics and appointments, DICOM for the treatment data, and a lightweight use of FHIR messaging for notifications. Implementing SMRT does not require a FHIR server: the actors only send and receive FHIR messages using the `$process-message` operation. See [Use of HL7 V2, DICOM, and FHIR](volume-1.html#hybrid-approach) for the background.

<div markdown="1" class="stu-note">

| [Significant Changes, Open and Closed Issues](issues.html) |
{: .grid}

</div>

### Organization of This Guide

This guide is organized into the following sections:

1. Volume 1:
   1. [Introduction](volume-1.html)
   1. [Actors, Transactions, and Content](volume-1.html#actors-and-transactions)
   1. [Actor Options](volume-1.html#actor-options)
   1. [Actor Required Groupings](volume-1.html#required-groupings)
   1. [Overview](volume-1.html#overview)
   1. [Security Considerations](volume-1.html#security-considerations)
   1. [Cross Profile Considerations](volume-1.html#other-grouping)
   1. **TODO: point to the Volume 1 Appendix if there is one**
2. Volume 2: Transaction Detail
   1. [Send Patient Face Photo \[RO-SMRT-01\]](RO-SMRT-01.html)
   1. [Report Planning Artifacts Ready \[RO-SMRT-02\]](RO-SMRT-02.html)
   1. [Retrieve DICOM Artifacts \[RO-SMRT-03\]](RO-SMRT-03.html)
   1. [Report Delivery Artifacts Ready \[RO-SMRT-06\]](RO-SMRT-06.html)
   1. **TODO: point to the Volume 2 Appendix if there is one**
3. Volume 3: Metadata and Content
   1. [Content One](domain-ZZ.html)
4. Volume 4: National Extensions
   1. **TODO: point at the National Extensions if there are any**
5. Other
   1. [Test Plan](testplan.html)
   1. [Changes to Other IHE Specifications](other.html)
   1. [Download and Analysis](download.html)

See also the [Table of Contents](toc.html) and the index of [Artifacts](artifacts.html) defined as part of this implementation guide.

### Conformance Expectations

IHE uses the normative words: Shall, Should, and May according to [standards conventions](https://profiles.ihe.net/GeneralIntro/ch-E.html).

#### Must Support

The use of ```mustSupport``` in StructureDefinition profiles equivalent to the IHE use of **R2** as defined in [Appendix Z](https://profiles.ihe.net/ITI/TF/Volume2/ch-Z.html#z.10-profiling-conventions-for-constraints-on-fhir).

mustSupport of true - only has a meaning on items that are minimal cardinality of zero (0), and applies only to the source actor populating the data. The source actor shall populate the elements marked with MustSupport, if the concept is supported by the actor, a value exists, and security and consent rules permit.
The consuming actors should handle these elements being populated or being absent/empty.
Note that sometimes mustSupport will appear on elements with a minimal cardinality greater than zero (0), this is due to inheritance from a less constrained profile.
