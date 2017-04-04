graph LR;
    L02_mgmt(Management) --> L03_external_communication(external communication);
    L02_mgmt(Management) --> L03_wiki(Wiki);
    L02_mgmt(Management) --> L03_templates(templates);
    L03_wiki(Wiki) --> L03_guidance(Guidance);
    L03_wiki(Wiki) --> L03_management(Management);
    L03_wiki(Wiki) --> L03_readme(ReadMe);

    classDef green fill:#9f6,stroke:#333,stroke-width:2px;
    classDef orange fill:#f96,stroke:#333,stroke-width:4px;
    class L03_wiki green
    class L02_mgmt orange
