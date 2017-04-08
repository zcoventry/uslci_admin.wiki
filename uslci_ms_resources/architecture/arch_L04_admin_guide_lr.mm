graph LR;
L04_a_guide(Administration<br/>Guide);
L05_curation_workflow(Data Curation Workflow);
L06_ingest(Ingest);
L06_analysis(Analysis);
L06_editorial(Editorial);
L06_publication(Publication);
L06_preservation(Preservation);

L04_a_guide --> L05_curation_workflow;
L05_curation_workflow --> L06_ingest;
L05_curation_workflow --> L06_analysis;
L05_curation_workflow --> L06_editorial;
L05_curation_workflow --> L06_publication;
L05_curation_workflow --> L06_preservation;

classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
classDef page fill:#dddddd,stroke:#333,stroke-width:2px;
classDef wiki fill:#c6e2ff,stroke:#333,stroke-width:4px;

class L04_a_guide, directory
class L05_curation_workflow,L06_ingest,L06_analysis,L06_editorial,L06_publication,L06_preservation page
