Instance: CTImagingStudy1
InstanceOf: CTImagingStudy
Usage: #example
Title: "Example CT Imaging Study"
Description: "Example of an Imaging Study for the planning CT image series that is referenced by the RT Structure Set."
* subject = Reference(Patient1)
* identifier[StudyUID].value = "urn:oid:2.16.124.113543.6003.2588828330.38160.1"
* identifier[StudyUID].system = "urn:dicom:uid"
* identifier[StudyUID].type.coding = $DCM#110180 "Study Instance UID"
* identifier[StudyUID].use = #official
* status = #available
* modality = $DCM#CT
* series[0].uid = "2.16.124.113543.6003.2588828330.38160.1.1"
* series[0].modality = $DCM#CT
* series[0].description = "Planning CT"
* series[0].numberOfInstances = 120
* endpoint = Reference(DICOMEndpoint1)
* started = "2026-09-02T08:30:00+01:00"
