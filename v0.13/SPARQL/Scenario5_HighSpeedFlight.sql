PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX LFTDO: <https://github.com/tumelomodise/LFTDO#>
#Scenario 5: Purpose is to retrieve livestock outside the geofence and moving faster than the baseline, with the theft event.
SELECT DISTINCT ?Livestock ?Behaviour ?Speed ?UoM ?NormalState ?AbnormalState ?TheftEvent
WHERE {
?TheftEvent LFTDO:isTriggeredBy ?AbnormalState .
?NormalState LFTDO:transitionsTo ?AbnormalState .
?Behaviour LFTDO:hasCurrentBehaviourState ?NormalState .
?Livestock LFTDO:exhibits ?Behaviour .
?Livestock LFTDO:isOutsideGeofence ?OutsideGeofence .
?Livestock LFTDO:hasCurrentStatus ?StatusUpdate .
?StatusUpdate LFTDO:hasStatus ?Status .
?Livestock LFTDO:isAttachedToDevice ?Device .
?Device LFTDO:hasComponent ?Sensor .
?Sensor LFTDO:generatesData ?SensorData .
?SensorData LFTDO:hasValue ?Speed .
?SensorData LFTDO:hasUoM ?UoM .
?NormalState LFTDO:hasBehaviourStateBaselineValues ?BaselineSpeed .
FILTER(?AbnormalState = LFTDO:HighSpeedTheftState)
FILTER(?OutsideGeofence = "true"^^<http://www.w3.org/2001/XMLSchema#boolean>)
FILTER(?Status = "Pending"^^<http://www.w3.org/2001/XMLSchema#string>)
FILTER(?UoM = "m/s"^^<http://www.w3.org/2001/XMLSchema#string>)
FILTER(?Speed > ?BaselineSpeed)
}
ORDER BY ?Livestock
