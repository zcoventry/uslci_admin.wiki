graph LR;
    L01(USLCI-Management System<br/>Landing Page);
    L02_admin(Admin);
    L02_aip(Archive Information<br/>Package);
    L02_review(Data Review);
    L02_uslci(USLCI Version);
    L03_data_rec(01_data_received);
    L03_data_pub(02_data_published);
    L03_aip_readme(ReadMe);
    L03_aip_ignore(GitIgnore);
    L03_external_comm(External<br/>Communication);
    L03_images(Images);
    L03_wiki(Wiki);
    L03_templates(Templates);
    L03_mgmt_readme(ReadMe);
    L03_mgmt_ignore(GitIgnore);
    L03_submission(Submission Files);
    L03_review_readme(ReadMe);
    L03_review_ignore(GitIgnore);
    L03_version(YYYYMMDD_uslci);
    L03_uslci_readme(ReadMe);
    L03_uslci_ignore(GitIgnore);

    L01 --> L02_admin;
    L01 --> L02_aip;
    L01 --> L02_review;
    L01 --> L02_uslci;
    L02_aip --> L03_data_rec;
    L02_aip --> L03_data_pub;
    L02_aip --> L03_aip_readme;
    L02_aip --> L03_aip_ignore;
    L02_admin --> L03_external_comm;
    L02_admin --> L03_images;
    L02_admin --> L03_wiki;
    L02_admin --> L03_templates;
    L02_admin --> L03_mgmt_readme;
    L02_admin --> L03_mgmt_ignore;
    L02_review --> L03_submission;
    L02_review --> L03_review_readme;
    L02_review --> L03_review_ignore;
    L02_uslci --> L03_version;
    L02_uslci --> L03_uslci_readme;
    L02_uslci --> L03_uslci_ignore;

    classDef directory fill:#ffdab9,stroke:#333,stroke-width:2px;
    classDef file fill:#dddddd,stroke:#333,stroke-width:2px;
    classDef head fill:#a0db8e,stroke:#333,stroke-width:4px;
    classDef repo fill:#f96,stroke:#333,stroke-width:2px;
    classDef wiki fill:#c6e2ff,stroke:#333,stroke-width:2px;

    class L03_data_rec,L03_data_pub,L03_external_comm,L03_images,L03_templates,L03_submission, directory
    class L03_aip_readme,L03_aip_ignore,L03_mgmt_readme,L03_mgmt_ignore,L03_review_readme,L03_review_ignore,L03_uslci_readme,L03_uslci_ignore,L03_version file
    class L01 head
    class L03_wiki wiki
    class L02_aip,L02_uslci,L02_admin,L02_review repo
