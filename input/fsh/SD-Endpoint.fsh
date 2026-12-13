Profile: SMRTEndpoint
Parent: Endpoint
Id: smrt-endpoint
Title: "SMRT Endpoint"
Description: "The SMRT Endpoint Profile identifies the DICOM service of the Object Storage (OST) from which the DICOM artifacts referenced by the ImagingStudy resources of an SMRT notification are retrieved using Retrieve DICOM Artifacts [RO-SMRT-03]. With the connection type `dicom-wado-rs`, the address is the base URL of the DICOMweb Studies Service. With the connection type `dicom-dimse`, the Endpoint identifies the DICOM Application Entity of the OST for C-MOVE and C-GET."
* ^status = #active
* status = #active
* connectionType from DicomEndpointConnectionTypeValueSet (required)
