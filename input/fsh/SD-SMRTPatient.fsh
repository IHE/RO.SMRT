Profile: SMRTPatient
Parent: Patient
Id: smrt-patient
Title: "SMRT Patient Profile"
Description: "The SMRT Patient Profile identifies the patient that an SMRT notification message concerns. The patient identity and demographics are synchronized between the actors through Patient Identity Management [ITI-30]; the message therefore only needs to carry the identifiers required to match the patient."
* ^status = #active
* identifier 1..* MS
