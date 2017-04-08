graph LR;
L04_c_guide(Curation<br/>Guide);
L05_sg_compare(NAL/EPA Submission<br>Guidelines Comparison);
L05_sg_prescribe(Submission Guidelines<br>Recommendation);

L04_c_guide --> L05_sg_compare;
L04_c_guide --> L05_sg_prescribe;

classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
classDef page fill:#dddddd,stroke:#333,stroke-width:2px;
classDef wiki fill:#c6e2ff,stroke:#333,stroke-width:4px;

class L04_c_guide,L05_sg_compare,L05_sg_prescribe page
