ValueSet: DicomEndpointConnectionTypeValueSet
Id: dicom-endpoint-connectiontype-valueset
Title: "DICOM Endpoint ConnectionType ValueSet"
Description: "Connection types of the Endpoints from which the DICOM artifacts referenced in SMRT notifications are retrieved using Retrieve DICOM Artifacts [RO-SMRT-03]: DICOMweb WADO-RS, and DICOM DIMSE for C-MOVE and C-GET."
* ^status = #active
* ^experimental = false
* http://terminology.hl7.org/CodeSystem/endpoint-connection-type#dicom-wado-rs "DICOM WADO-RS"
* include codes from system DicomEndpointConnectionType
