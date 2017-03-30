graph TB;
    L01(USLCI-Management System);
    L02_aip(Archive Information<br/>Package);
    L02_review(Data Review);
    L02_mgmt(Management);
    L02_uslci(USLCI Versions);
    L03_wiki(Wiki);
    L03_mgmt_readme(ReadMe);

    L01 --> L02_aip;
    L01 --> L02_review;
    L01 --> L02_mgmt;
    L01 --> L02_uslci;
    L02_mgmt --> L03_wiki;
    L02_mgmt --> L03_mgmt_readme;

    classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
    classDef file fill:#dddddd,stroke:#333,stroke-width:2px;
    classDef head fill:#a0db8e,stroke:#333,stroke-width:4px;
    classDef repo fill:#f96,stroke:#333,stroke-width:2px;
    classDef wiki fill:#c6e2ff,stroke:#333,stroke-width:2px;

    class L03_data_rec,L03_data_pub,L03_external_comm,L03_images,L03_templates,L03_submission, directory
    class L03_aip_readme,L03_aip_ignore,L03_mgmt_readme,L03_mgmt_ignore,L03_review_readme,L03_review_ignore,L03_uslci_readme,L03_uslci_ignore,L03_version file
    class L01 head
    class L03_wiki wiki
    class L02_aip,L02_uslci,L02_mgmt,L02_review repo
