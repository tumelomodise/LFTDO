# LFTDO - Livestock Farming Theft Detection Ontology

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25212071.svg)](https://doi.org/10.5281/zenodo.25212071)
[![WIDOCO](https://img.shields.io/badge/Documentation-WIDOCO-blue)](https://github.com/tumelomodise/LFTDO/blob/main/v0.13/docs/widoco/index-en.html)
[![OWL 2 DL](https://img.shields.io/badge/OWL-2%20DL%20(SROIQ(D))-1F4E79)](https://www.w3.org/TR/owl2-profiles/)
[![OOPS!](https://img.shields.io/badge/OOPS!-no%20critical%20pitfalls-brightgreen)](https://oops.linkeddata.es/)
[![License](https://img.shields.io/badge/License-CC%20BY%204.0-blue)](https://creativecommons.org/licenses/by/4.0/)
[![Protégé](https://img.shields.io/badge/Developed%20with-Protégé%205.5.0-orange)](https://protege.stanford.edu/)
[![Reasoner](https://img.shields.io/badge/Reasoner-Pellet%20%7C%20HermiT-purple)](https://github.com/stardog-union/pellet)
[![OWL](https://img.shields.io/badge/Ontology-OWL%202-green)](https://www.w3.org/OWL/)
[![RDF](https://img.shields.io/badge/Data-RDF-orange)](https://www.w3.org/RDF/)
[![SPARQL](https://img.shields.io/badge/Query-SPARQL-purple)](https://www.w3.org/TR/sparql11-query/)
[![SWRL](https://img.shields.io/badge/Rules-SWRL-red)](https://www.w3.org/submissions/SWRL/)
[![LLM Evaluation](https://img.shields.io/badge/LLM%20Evaluation-ChatGPT%20%7C%20Claude.AI%20%7C%20DeepSeek%20%7C%20Gemini%20%7C%20CoPilot-blueviolet)](#llm-evaluation)
---

## Overview

The **Livestock Farming Theft Detection Ontology (LFTDO)** is a domain-specific OWL 2 DL ontology designed to support intelligent, semantically-driven livestock theft detection in rural South Africa. It provides a formal knowledge representation of livestock behaviour, IoT sensor data, geofence monitoring, and theft event classification enabling AI-driven reasoning over real-time sensor streams from GPS tracking collars and IoT devices.

The LFTDO is the knowledge core of the **Onto-AIoTA** (Ontology-based IoT AI Architecture), where it functions as the Semantic Layer transforming raw sensor data into classified, severity-graded theft alerts through 27 SWRL inference rules.

> **Research Context:**  Master of Computer Science dissertation - Tshwane University of Technology (TUT). 
> **Researcher:** Mr. Tumelo Modise 
> **Supervisors:** Dr. A Buitendag   
> **Co-Supervisors:** Prof JC Jansen van Vuuren and Dr. Z Dawood   
> **Namespace:** `https://github.com/tumelomodise/LFTDO#`  
> **DOI:** v0.13 [10.5281/zenodo.25212071](https://doi.org/10.5281/zenodo.25212071); all versions [10.5281/zenodo.25212070](https://doi.org/10.5281/zenodo.25212070)  
---
## Repository Structure
```
LFTDO/
├── README.md                   ← This file — repository overview
├── LICENSE                     ← CC BY 4.0
├── v0.04/
│   ├── README.md               ← v0.04 release notes and metrics
│   ├── LFTDO_v0.04.owl         ← Initial validated OWL file
│   └── ABox/
│       └── Scenario1_2/        ← Manual Protégé ABox (Scenarios 1 & 2)
├── v0.05/
│   ├── README.md               ← v0.05 release notes and metrics
│   ├── LFTDO_v0.05.owl         ← Revised OWL file
│   └── ABox/
│       └── Scenario1_2/
├── ...
├── v0.12/
├── v0.13/
│   ├── README.md               ← v0.13 current release
│   ├── LFTDO_v0.13.owl         ← Final production OWL file
│   ├── LFTDO_v0.13.ttl         ← Turtle serialisation
│   ├── ABox/
│   │   ├── Cellfie/
│   │   │   ├── 1_Sheep_SensorData_LoadData.xls
│   │   │   ├── 1_SensorData_MAPPING_RULE.json
│   │   │   └── [additional entity file pairs]
│   │   └── Scenarios/
│   │       ├── Scenario1_Goat_BehaviouralAnomaly.owl
│   │       ├── Scenario2_Cow_ComplexTheft.owl
│   │       ├── Scenario3_Sheep_RestingHealthCheck.owl
│   │       ├── Scenario4_Sabotage_DeviceTamper.owl
│   │       └── Scenario5_Sheep100_HighSpeedFlight.owl
│   ├── SWRL/
│   │       ├── RL_FENCE_BREACH_THEFT_SIGNAL.json
│   │       └── [additional files]
│   ├── SPARQL/
│   │   ├── CQ1.sql
│   │   ├── CQ2.sql
│   │   ├── CQ3.sql
│   │   ├── CQ4.sql
│   │   ├── CQ5.sql
│   │   ├── CQ6.sql
│   │   ├── CQ7.sql
│   │   ├── CQ8.sql
│   │   ├── Scenario3_RestingHealthCheck.sql
│   │   ├── Scenario4_DeviceSabotage.sql
│   │   └── Scenario5_HighSpeedFlight.sql
│   └── docs/
│       ├── LFTDO_Conceptual_Diagram.png          ← v0.13 conceptual model
│       ├── Scenario1_Goat_BehaviouralAnomaly.png ← ABox Scenario 1 reasoning chain
│       ├── Scenario2_Cow_ComplexTheft.png        ← ABox Scenario 2 reasoning chain
│       ├── Scenario4_Sabotage_DeviceTamper.png   ← ABox Scenario 4 (Scenario 3 in the JoWS article)
│       └── widoco/
│           ├── index-en.html
│           └── [additional files]
├── evaluation/
│   ├── Section_A_LLM_Agent_Profiling_Onto-AIoTA_LFTDO.docx   ← Agent profiling questionnaire & responses
│   ├── Section_B_Constructs_Assessment_FinalV0_01.docx        ← Constructs evaluation questionnaire & results
│   ├── Section_C_Artefacts_Evaluation_Onto-AIoTA_LFTDO.docx  ← Artefact evaluation questionnaire & results
│   ├── resultsWorkbook.xls 								  ← Evaluation results sheets ← SRQ Alignment ← Theme Alignment ← LFTDO Construct ← Onto-AIoTA Construct 
│	├── Claude
│	│	├── Section_A_claude.AI_agent_profile.html
│	│	├── Section_B_Evaluation_Response_Claude.html
│	│	└── Section_C_Evaluation_Response_Claude.html
│	├── ChatGPT
│	│	├── Section_A_ChatGPT_Agent_Profile.pdf
│	│	├── Section_B_Constructs_Assessment_ChatGPT.html
│	│	└── Section_C_ChatGPT_Assessment.html
│	│
│	├── CoPilot
│	│	├── Section_A_LLM_Agent_Profile_M365_Copilot.html
│	│	├── Section_B_Constructs_Assessment_CoPilot.html
│	│	└── Section_C_Assessment_M365_Copilot_V0.1.html
│	│
│	├── DeepSeek
│	│	├── Section_A_DeepSeek_Agent_Profile.html
│	│	├── Section_B_Constructs_Assessment_DeepSeek.html
│	│	└── Section_C_deepseek_Assessment_20260324.html
│	│
│   └── Gemini
│		├── Section_A_Gemini_Agent_Profile.html
│		├── Section_B_Constructs_Assessment.html
│		└── Section_C_Assessment_Gemini.html 
└── docs/
    ├── LFTDO_Architecture_(Onto_AIoTA)_Diagram.png
    ├── LFTDO_Conceptual_Diagram.png
    └── LFTDO_OntoGraf_Visualisation.png

```

---

## Current Version

| Attribute | Value |
|---|---|
| **Current Version** | v0.13 |
| **OWL Profile** | OWL 2 DL (SROIQ(D)) |
| **Reasoner** | Pellet (primary) \| HermiT (secondary validation) |
| **Total Axioms** | 22,770 (15,967 logical, 2,399 declaration, 4,404 annotation) |
| **Classes** | 105 |
| **Object Properties** | 107 (Protégé shows 108, as it also counts owl:topObjectProperty) |
| **Data Properties** | 173 (Protégé shows 174, as it also counts owl:topDataProperty) |
| **SWRL Rules** | 27 |
| **ABox Individuals** | 2,011 (after Cellfie loading) |
| **Annotation Assertions** | 4,404 |
| **Class Assertions** | 2,015 |
| **ObjectProperty Assertions** | 4,786 |
| **DataProperty Assertions** | 7,910 |
| **OOPS! (v0.13)** | No critical pitfalls. Remaining: P11 missing domain/range (important, 32), P13 inverse not declared (minor, 27), P22 naming conventions (minor). Scanned on the TBox/RBox copy, as the full file exceeds the online scanner's limit |
| **Development Tools** | Protégé 5.5.0 \| Cellfie plugin \| OOPS! v3.0 |
| **Namespace Prefix** | `LFTDO:` |

---

## Key Features

- **Two-subdomain architecture:** Livestock Management & Environment (contextual baseline) and Livestock Theft Detection (detection logic)
- **27 SWRL rules** across 6 functional groups: Theft Detection (10), Health Anomaly (4), Escape Detection (6), Environmental Context (3), Normal Baseline (2), Abnormal State & System Integrity (2)
- **Fever classes:** CattleWithFever, SheepWithFever and GoatWithFever (body temperature > 39.3 °C for all three species in v0.13) record a health explanation alongside theft indicators
- **Four-directional geofence monitoring** via GPS latitude/longitude boundary rules
- **False-alarm reduction** through health disambiguation and environmental contextualisation
- **Forensic readiness** via SPARQL temporal path queries (CQ5) and TheftEvent audit trail
- **Scalable ABox population** via Cellfie plugin with structured XLS + JSON file pairs

---

## Ontology Subdomains

### Subdomain 1 - Livestock Management & Environment
Provides the contextual baseline: `Livestock`, `Behaviour`, `BehaviourState`, `Participant`, `Location`, `HealthCondition`, `EnvironmentalCondition`, `Device`, `SensorData`, `SoftwareApplication`

### Subdomain 2 - Livestock Theft Detection
Provides the detection logic: `NormalState`, `AbnormalState`, `TheftIndicator`, `TheftEvent`, `CattleWithFever`, `SheepWithFever`, `GoatWithFever`, `ExtremeDayTimeHeat`, `ExtremeNightTimeHeat`

---

## Semantic Detection Chain

```
Livestock
  └─ exhibits ──► Behaviour
       └─ hasCurrentBehaviourState ──► NormalState
            └─ transitionsTo ──► AbnormalState      ← SWRL fires
                 ├─ isCharacterisedBy ──► TheftIndicator
                 └─ triggers ──► TheftEvent
                      └─ isSupportedBy ──► TheftIndicator
                           └─ isDetectedBy ──► DetectionMethod
                                └─ isImplementedBy ──► SoftwareApplication
                                     └─ notifies ──► Participant
```

---
## ABox Scenarios

| # | Scenario | Species | SWRL Rules Triggered | Expected Output |
|---|---|---|---|---|
| 1 | Behavioural Anomaly Detection | Goat | RL_GOAT_ANOMALY_TRANSITION | HighSpeedTheftEvent  |
| 2 | Multi-Factor Complex Theft | Cattle | RL_COMPLEXTHEFT_CORRELATION, RL_LIVESTOCK_FEVER_DETECTION  | ComplexTheftEvent001  |
| 3 | Resting Behaviour Health Check | Sheep/Goat/Cattle | RL_PROLONGED_RESTING_DEVIATION_* | HighHealthAlertEvent (not HighSpeedTheftEvent) |
| 4 | Sabotage / Device Tamper Detection | - | RL_DEVICE_SABOTAGE_CHECK, RL_SYSTEM_INTEGRITY_CHECK | SabotageTheftIndicator001, with DeviceSabotageWarning or DeviceOfflineWarning |
| 5 | High-Speed Flight (Cellfie scale, 100 Sheep) | Sheep | RL_THEFT_IN_PROGRESS, RL_FENCE_BREACH_THEFT_SPEED | HighSpeedTheftEvent |

Reasoning-chain diagrams for Scenarios 1, 2 and 4 are in [v0.13/docs/](https://github.com/tumelomodise/LFTDO/tree/main/v0.13/docs). The JoWS article numbers the sabotage case (ABox Scenario 4) as Scenario 3.

---

## Loading the ABox via Cellfie (Protégé 5.5.0)

> ⚠️ **Important:** The single-sheet MappingMasterDSL approach does **not** work in Protégé 5.5.0. Each entity type requires a **separate `.xls` data file paired with its own `.json` mapping rule file.**

```
File pair structure:
  [EntityType]_LoadData.xls        ← structured data (column headers = property names)
  [EntityType]_MAPPING_RULE.json   ← Cellfie DSL rules referencing column addresses
```

**Steps:**
1. Open Protégé 5.5.0 with `LFTDO_v0.13.owl` loaded
2. Go to `Tools > Cellfie`
3. Click `Open Spreadsheet` → select `.xls` file
4. Click `Load Rule File` → select matching `.json` file
5. Click `Generate Axioms`
6. Repeat for each entity type
7. Run Pellet reasoner to validate SWRL inference

---

## SPARQL Queries (CQ1 to CQ8)

All eight Competency Questions are implemented as SPARQL queries. See `v0.13/SPARQL/`. CQ8 shows the reasoning chain for ABox Scenarios 1 and 2; `Scenario3_RestingHealthCheck.sql`, `Scenario4_DeviceSabotage.sql` and `Scenario5_HighSpeedFlight.sql` do the same for Scenarios 3 to 5. Run them in the Snap SPARQL Query view after Pellet has classified the ontology.

| CQ | Purpose |
|---|---|
| CQ1 | List all livestock and their farm location |
| CQ2 | Retrieve all TheftEvents with time, location, and affected livestock |
| CQ3 | Retrieve livestock with sensor anomalies outside geo-fence |
| CQ4 | Retrieve livestock behaviour with start/end times |
| CQ5 | Retrieve ordered movement path during TheftEvent window |
| CQ6 | Retrieve individual livestock profile (ID, species, breed, location) |
| CQ7 | Retrieve historical TheftEvent types and counts |
| CQ8 | Retrieve specific livestock TheftEvent chain including indicators and severity |

---

## Version History

| Version | Key Change | OOPS! TOQS | Axioms |
|---|---|---|---|
| v0.00 | Initial class skeleton (78 classes) | Partial | ~800 |
| v0.01 | Object and data properties added | Partial | ~3,200 |
| v0.02 | BehaviourState refactoring: NormalState/AbnormalState model | Partial | ~6,400 |
| v0.03 | 27 SWRL rules + primitive classes complete | Partial | ~12,000 |
| v0.04 | Initial ABox (Scenarios 1 to 2) + Annotation Assertions | 100% | ~14,000 |
| v0.05–v0.11 | Iterative OOPS! maintenance cycles + ABox expansion | 100% | Incremental |
| v0.12 | Cellfie ABox loading (1,999 individuals) + full CQ validation | 100% | 22,589 |
| **v0.13** | **Final: 2,011 individuals (Cellfie), full CQ validation (Snap SPARQL over Pellet), OOPS! P05/P19/P20/P08 fixes** | **No critical pitfalls (P11, P13, P22 remain)** | **22,770** |
---

## LLM Evaluation

The Onto-AIoTA and LFTDO artefacts were evaluated by five LLM agents - **ChatGPT**, **Claude.AI**, **DeepSeek**, **Gemini**, and **CoPilot** : following the Matshaba (2021) evaluation pattern and Gregor & Hevner (2013) DSR framework. Evaluation is structured across three sections:

| Section | Document | Description |
|---|---|---|
| **A** | [`Section_A_LLM_Agent_Profiling_Onto-AIoTA_LFTDO.docx`](evaluation/Section_A_LLM_Agent_Profiling_Onto-AIoTA_LFTDO.docx) | Agent profiling - identity, capabilities, hallucination rate, modality, and role in evaluation |
| **B** | [`Section_B_Constructs_Assessment_FinalV0_01.docx`](evaluation/Section_B_Constructs_Assessment_FinalV0_01.docx) | Constructs assessment - vocabulary, structural relationships, requirement & theme alignment, design quality (BQ-L1 to BQ-L12, BQ-A1 to BQ-A12) |
| **C** | [`Section_C_Artefacts_Evaluation_Onto-AIoTA_LFTDO.docx`](evaluation/Section_C_Artefacts_Evaluation_Onto-AIoTA_LFTDO.docx) | Artefact evaluation - DSR metrics (Validity, Quality, Utility, Efficacy) for both Onto-AIoTA (CQ-A1 to CQ-A10) and LFTDO (CQ-L1 to CQ-L14) |

### Evaluation Results · March 2026
| LLM Agent | Section A | Section B | Section C |
|---|---|---|---|
| **Claude.AI** | [`Section_A_claude.AI_agent_profile.html`](evaluation/Claude/Section_A_claude.AI_agent_profile.html) |[`Section_B_Evaluation_Response_Claude.html`](evaluation/Claude/Section_B_Evaluation_Response_Claude.html)|[`Section_C_Evaluation_Response_Claude.html`](evaluation/Claude/Section_C_Evaluation_Response_Claude.html)|
| **ChatGPT** | [`Section_A_ChatGPT_Agent_Profile.pdf`](evaluation/chatGPT/Section_A_ChatGPT_Agent_Profile.pdf) |[`Section_B_Constructs_Assessment_ChatGPT.html`](evaluation/chatGPT/Section_B_Constructs_Assessment_ChatGPT.html)|[`Section_C_ChatGPT_Assessment.html`](evaluation/chatGPT/Section_C_ChatGPT_Assessment.html)|
| **CoPilot** | [`Section_A_LLM_Agent_Profile_M365_Copilot.html`](evaluation/CoPilot/Section_A_LLM_Agent_Profile_M365_Copilot.html) |[`Section_B_Constructs_Assessment_CoPilot.html`](evaluation/CoPilot/Section_B_Constructs_Assessment_CoPilot.html)|[`Section_C_Assessment_M365_Copilot_V0.1.html`](evaluation/CoPilot/Section_C_Assessment_M365_Copilot_V0.1.html)|
| **DeepSeek** | [`Section_A_DeepSeek_Agent_Profile.html`](evaluation/DeepSeek/Section_A_DeepSeek_Agent_Profile.html) |[`Section_B_Constructs_Assessment_DeepSeek.html`](evaluation/DeepSeek/Section_B_Constructs_Assessment_DeepSeek.html)|[`Section_C_deepseek_Assessment_20260324.html`](evaluation/DeepSeek/Section_C_deepseek_Assessment_20260324.html)|
| **Gemini** | [`Section_A_Gemini_Agent_Profile.html`](evaluation/Gemini/Section_A_Gemini_Agent_Profile.html) |[`Section_B_Constructs_Assessment.html`](evaluation/Gemini/Section_B_Constructs_Assessment.html)|[`Section_C_Assessment_Gemini.html`](evaluation/Gemini/Section_C_Assessment_Gemini.html)|
---

## Citation

To cite the ontology release, use the Zenodo record (version 0.13: [10.5281/zenodo.25212071](https://doi.org/10.5281/zenodo.25212071); all versions: [10.5281/zenodo.25212070](https://doi.org/10.5281/zenodo.25212070)).

```bibtex
@dataset{modise_2027_lftdo_v013,
  author    = {Tumelo Modise},
  title     = {LFTDO: Livestock Farming Theft Detection Ontology},
  year      = {2027},
  version   = {0.13},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25212071},
  url       = {https://doi.org/10.5281/zenodo.25212071}
}

@mastersthesis{LFTDO2024,
  title     = {An Ontology-based model for livestock tracking and monitoring to reduce livestock theft},
  author    = {Tumelo Modise},
  school    = {Tshwane University of Technology (TUT)},
  year      = {2026},
  note      = {LFTDO v0.13. Available at: 
               https://github.com/tumelomodise/LFTDO}
}
```

---
## License

This ontology is released under the [Creative Commons Attribution 4.0 International License (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).  
You are free to share and adapt the material for any purpose, provided appropriate credit is given.

---

## Contact

For questions, issues, or collaboration:  
📧 tumelomodise4@gmail.com 

🏛️ Department of Computer Science, Tshwane University of Technology(TUT)

🔗 AgroPortal submission link — (https://agroportal.eu/ontologies/LFTDO)

