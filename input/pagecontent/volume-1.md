
In contemporary radiation oncology clinics, a single Radiation Oncology Information System (ROIS)
is deployed to manage the electronic medical records (EMR) for all patients. This centralized
system is used by radiation oncologists and departmental staff to prescribe, schedule, and track
the complete course of treatment for each patient.

For an optimal workflow, all treatment devices should be interfaced with the ROIS to enable
scheduling, prescription management, and treatment progress monitoring to be performed directly
within that single, centralized system.

While some treatment devices interact with a Treatment Management System (TMS) integrated with
the ROIS via the IHE-RO TDW-II profile or any proprietary interface, many others connect
exclusively with a device-specific TMS or have an integrated TMS.
This is increasingly common with the emergence of treatment devices for novel techniques like
Online Adaptive Radiation Therapy (OART), which utilizes imaging such as CBCT, CT, or MRI,
and PET-based Dose-Guided Radiation Therapy (DGRT), which often bundle the TMS, Treatment Planning
System (TPS), and TDD actors.

These standalone TDDs are frequently disconnected from the departmental ROIS, creating isolated
"islands" where treatments must be scheduled and tracked separately. This forces staff to rely on
inefficient and error-prone workarounds, such as manual data entry or ad-hoc software bridges.
Integrating these devices into the main ROIS is therefore essential to provide the same unified
scheduling, review, and tracking capabilities available for the standard treatment device fleet.

The SMRT profile provides the necessary mechanisms for exchanging scheduling, planning, and
treatment delivery artifacts to support these scenarios, thereby enabling a holistic and unified
view of all ongoing treatments within the ROIS.

This profile is a Workflow and Content Profile.

{% include vol1-actors-and-transactions.md %}

{% include vol1-actor-options.md %}

{% include vol1-required-groupings.md %}

{% include vol1-overview.md %}

{% include vol1-security.md %}

{% include vol1-cross-profile.md %}

{% include link-list.md %}