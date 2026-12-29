PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX LFTDO: <https://github.com/tumelomodise/LFTDO#>
#CQ8: Purpose is to retrieve a specific livestock TheftEvent chain including indicators and severity.
SELECT DISTINCT ?AffectedLivestock ?LivestockSpecies ?AnimalID ?TheftIndicator ?AlertLevel ?TheftEvent 
?TheftEventStatus ?TheftEventTime ?Location ?Latitude ?Longitude ?NotifiedParticipant ?ParticipantRole ?SensorValue ?representsDataType ?hasUoM
#?inferredByRule
WHERE {
?TheftEvent a LFTDO:TheftEvent .
?TheftEvent LFTDO:affectsLivestock ?AffectedLivestock .
?TheftEvent LFTDO:isTriggeredBy ?AbnormalState .
?AbnormalState LFTDO:isTransitionedFrom ?NormalState .
#?AbnormalState LFTDO:inferredByRule ?inferredByRule.
?NormalState LFTDO:isCurrentBehaviourStateOf ?Behaviour .
?AffectedLivestock LFTDO:exhibits ?Behaviour .
?TheftEvent LFTDO:isSupportedBy ?TheftIndicator .
#?TheftEvent LFTDO:hasTheftEventTime ?TheftEventTime .
#?TheftEvent LFTDO:hasTheftEventStatus ?TheftEventStatus .
?AffectedLivestock LFTDO:hasSpecies ?LivestockSpecies .
?AffectedLivestock LFTDO:hasAnimalID ?AnimalID .
?AffectedLivestock LFTDO:hasCurrentLocation ?Location .
?AffectedLivestock LFTDO:isAttachedToDevice ?AttachedToDevice .
?AttachedToDevice LFTDO:hasLatitude ?Latitude .
?AttachedToDevice LFTDO:hasLongitude ?Longitude .
#?AttachedToDevice LFTDO:generatesData ?SensorData .
{?AttachedToDevice LFTDO:generatesData ?SensorData . }
UNION
{
?AttachedToDevice LFTDO:hasComponent ?Sensor .
?Sensor LFTDO:generatesData ?SensorData . }
?AttachedToDevice LFTDO:hasSystemStatus ?TheftEventStatus .
?SensorData LFTDO:hasSensorTimeStamp ?TheftEventTime .
?SensorData LFTDO:representsDataType ?representsDataType .
?SensorData LFTDO:hasValue ?SensorValue .
?SensorData LFTDO:hasUoM ?hasUoM .
?TheftIndicator LFTDO:triggersAlertLevel ?AlertLevel .
?TheftIndicator LFTDO:isDetectedBy ?DetectionMethod .
?DetectionMethod LFTDO:isImplementedBy ?SoftwareApp .
?SoftwareApp LFTDO:notifies ?NotifiedParticipant .
?NotifiedParticipant LFTDO:hasParticipantRole ?ParticipantRole .
}
ORDER BY ?AffectedLivestock