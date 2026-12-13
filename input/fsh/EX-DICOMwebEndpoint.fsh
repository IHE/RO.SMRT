Instance: DICOMwebEndpoint1
InstanceOf: SMRTEndpoint
Usage: #example
Title: "Example DICOMweb Endpoint"
Description: "An example of a DICOMweb endpoint of the OST, from which DICOM artifacts are retrieved using WADO-RS."
* connectionType = http://terminology.hl7.org/CodeSystem/endpoint-connection-type#dicom-wado-rs "DICOM WADO-RS"
* name = "OST DICOMweb service"
* payloadType.text = "DICOM"
* payloadMimeType = urn:ietf:bcp:13#application/dicom
* address = "https://ost.example.org/dicom-web"
