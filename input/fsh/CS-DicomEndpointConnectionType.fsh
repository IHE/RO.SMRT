CodeSystem: DicomEndpointConnectionType
Id: dicom-endpoint-connection-type
Title: "DICOM Endpoint Connection Type"
Description: "Concepts describing the connection types for DICOM endpoints."
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^hierarchyMeaning = #is-a
* ^content = #complete
* ^count = 1
* #dicom-dimse "DICOM DIMSE" "DICOM Message Service Element (DIMSE) communication, used for C-MOVE and C-GET retrieval."
  