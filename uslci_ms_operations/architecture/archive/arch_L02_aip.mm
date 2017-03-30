graph TD;
    L02_aip(Archive Information Package) --> L03_data_rec(01_data_received);
    L02_aip(Archive Information Package) --> L03_data_pub(02_data_published);
    L02_aip(Archive Information Package) --> L03_aip_readme(ReadMe);
    L02_aip(Archive Information Package) --> L03_ignore(.gitignore);

    classDef green fill:#9f6,stroke:#333,stroke-width:2px;
    classDef orange fill:#f96,stroke:#333,stroke-width:4px;
    class L02_aip orange
