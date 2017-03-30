

graph LR;
    L03_wiki(Wiki)
    L04_cur_guide(Curation<br/>Guidance);
    L04_foot(Footer);
    L04_home(Home);
    L04_meet(Meetings);
    L04_side(Side Bar);
    L04_tech_guide(Technical<br/>Guidance);
    L04_ops(USLCI-MS<br/>Operations);
    L05_sub_guide(Submission<br/>Guidelines);
    L05_arch(Architecture);
    L05_manual(Operations<br/>Manual);

    L03_wiki --> L04_cur_guide;
    L03_wiki --> L04_foot;
    L03_wiki --> L04_home;
    L03_wiki --> L04_meet;
    L03_wiki --> L04_side;
    L03_wiki --> L04_tech_guide;
    L03_wiki --> L04_ops;
    L04_cur_guide --> L05_sub_guide;
    L04_ops --> L05_arch;
    L04_ops --> L05_manual;

    classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
    classDef page fill:#dddddd,stroke:#333,stroke-width:2px;
    classDef wiki fill:#c6e2ff,stroke:#333,stroke-width:4px;

    class L03_wiki wiki
    class L04_cur_guide,L04_meet,L04_tech_guide,L04_ops,L05_sub_guide,L05_arch,L05_manual directory
    class L04_foot,L04_home,L04_side page
