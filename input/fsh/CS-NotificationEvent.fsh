CodeSystem: NotificationEventCodeSystem
Id: notification-event-codesystem
Title: "Event Notification CodeSystem"
Description: "Concepts describing the purpose of the SMRT Event Notification. Note these concepts are 'pre-coordinated' to represent the concept of notification message *AND* the event that triggers the notification."
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^hierarchyMeaning = #is-a
* ^content = #complete
* ^count = 5
* #notification-planning-artifacts-ready "Planning Artifacts Ready Notification" "Notify the ROIS that treatment planning artifacts are available for retrieval."
* #notification-deliverable-plan-ready "Deliverable Plan Ready Notification" "Notify the ROIS that the deliverable plan is available for retrieval."
* #notification-delivery-artifacts-ready "Delivery Artifacts Ready Notification" "Notify the ROIS that treatment delivery artifacts are available for retrieval."
* #notification-plan-approval "Plan Approval Notification" "Notify the Receiver that the approval status of a treatment plan has changed."
* #notification-patient-face-photo "Patient Face Photo Notification" "Notify the TMS of the current face photo of a patient, or that the face photo of the patient has been removed."
