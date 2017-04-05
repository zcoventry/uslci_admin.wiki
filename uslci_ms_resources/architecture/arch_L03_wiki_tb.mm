

    graph TB;
    L03_wiki(Wiki)
    L04_a_guide(Administration<br/>Guide);
    L04_c_guide(Curation Guide);
    L04_resources(USLCI-MS<br>Resources);
    L05_arch(Architecture);
    L05_images(Images);
    L05_meetings(Meetings);
    L05_temp(Templates);
    L05_pages(Wiki Pages);

    L03_wiki --> L04_a_guide;
    L03_wiki --> L04_c_guide;
    L03_wiki --> L04_resources;
    L04_resources --> L05_arch;
    L04_resources --> L05_images;
    L04_resources --> L05_meetings;
    L04_resources --> L05_temp;
    L04_resources --> L05_pages;

    classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
    classDef page fill:#dddddd,stroke:#333,stroke-width:2px;
    classDef wiki fill:#c6e2ff,stroke:#333,stroke-width:4px;

    class L03_wiki wiki
    class L04_qs_guide,L04_a_guide,L04_c_guide,L04_resources,L05_arch,L05_pages,L05_images,L05_meetings,L05_temp directory
    class L06_qs_guide page
