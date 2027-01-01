PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX LFTDO: <https://github.com/tumelomodise/LFTDO#>
#Scenario 3: Purpose is to retrieve livestock resting longer than the baseline, with the health alert they lead to.
SELECT DISTINCT ?Livestock ?Behaviour ?Duration ?SensorValue ?UoM ?AbnormalState ?HealthIndicator ?AlertLevel ?HealthEvent
WHERE {
?HealthEvent LFTDO:isTriggeredBy ?AbnormalState .
?NormalState LFTDO:transitionsTo ?AbnormalState .
?AbnormalState LFTDO:hasHealthIndicator ?HealthIndicator .
?HealthIndicator LFTDO:triggersAlertLevel ?AlertLevel .
?Behaviour LFTDO:hasCurrentBehaviourState ?NormalState .
?Livestock LFTDO:exhibits ?Behaviour .
?Livestock LFTDO:isAttachedToDevice ?Device .
?Device LFTDO:hasComponent ?Sensor .
?Sensor LFTDO:generatesData ?SensorData .
?SensorData LFTDO:hasValue ?SensorValue .
?SensorData LFTDO:hasUoM ?UoM .
?Behaviour LFTDO:hasDuration ?Duration .
?NormalState LFTDO:hasDurationBaseline ?BaselineDuration .
FILTER(?Duration > ?BaselineDuration)
}
ORDER BY ?Livestock
