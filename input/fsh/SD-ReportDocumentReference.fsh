Profile: SMRTReportDocumentReference
Parent: DocumentReference
Id: smrt-report-documentreference
Title: "SMRT Report DocumentReference Profile"
Description: "The SMRT Report DocumentReference Profile defines expectations for the FHIR DocumentReference resource to represent a report, such as a treatment plan report or a treatment session report, that is exchanged within SMRT workflows. The report is a PDF document embedded in the resource, so that the Receiver does not need to retrieve it separately."
* ^status = #active
* id 1.. MS
* status MS
* type MS
* date MS
* description MS
* subject 1..1 MS
* subject only Reference(SMRTPatient)
* subject ^type.aggregation = #bundled
* content 1..1 MS
* content.attachment MS
* content.attachment.contentType 1..1 MS
* content.attachment.contentType = #application/pdf
* content.attachment.data 1..1 MS
* content.attachment.title MS
* content.attachment.creation MS
