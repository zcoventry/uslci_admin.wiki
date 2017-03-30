

graph LR;
    L04_ops(USLCI-MS<br/>Operations) --> L05_arch(Architecture);
    L04_ops(USLCI-MS<br/>Operations) --> L05_manual(Operations<br/>Manual);

    classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
    classDef page fill:#dddddd,stroke:#333,stroke-width:2px;
    classDef ops fill:#c6e2ff,stroke:#333,stroke-width:4px;

    class L04_ops ops
    class L05_arch,L05_manual directory
    class L04_foot,L04_home,L04_side page
