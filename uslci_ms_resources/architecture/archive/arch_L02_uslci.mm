graph TD;
    L02_uslci(USLCI Versions) --> L03_version(YYYYMMDD_uslci);
    L02_uslci(USLCI Versions) --> L03_readme(ReadMe);
    L02_uslci(USLCI Versions) --> L03_ignore(.gitignore);

    classDef green fill:#9f6,stroke:#333,stroke-width:2px;
    classDef orange fill:#f96,stroke:#333,stroke-width:4px;
    class L02_uslci orange
