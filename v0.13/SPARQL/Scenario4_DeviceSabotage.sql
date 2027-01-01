PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX LFTDO: <https://github.com/tumelomodise/LFTDO#>
#Scenario 4: Purpose is to retrieve sabotaged or offline devices, with the indicator, warnings and notified farmer.
SELECT DISTINCT ?Device ?PowerStatus ?Online ?Location ?SystemStatus ?TheftIndicator ?DetectionMethod ?SoftwareApp ?NotifiedParticipant
WHERE {
?Device LFTDO:hasLivestockIndicator ?TheftIndicator .
?Device LFTDO:hasPowerStatus ?PowerStatus .
?Device LFTDO:isDeviceOnline ?Online .
?Device LFTDO:hasCurrentLocation ?Location .
?Device LFTDO:hasSystemStatus ?SystemStatus .
?TheftIndicator LFTDO:isDetectedBy ?DetectionMethod .
?DetectionMethod LFTDO:isImplementedBy ?SoftwareApp .
?SoftwareApp LFTDO:notifies ?NotifiedParticipant .
}
ORDER BY ?SystemStatus
