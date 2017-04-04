graph TD;
    L02_review(Review) --> L03_submission(YYYYMMDD_owner_datadescription);
    L02_review(Review) --> L03_readme(ReadMe);
    L02_review(Review) --> L03_gitignore(.gitignore);

    classDef green fill:#9f6,stroke:#333,stroke-width:2px;
    classDef orange fill:#f96,stroke:#333,stroke-width:4px;
    class L02_review orange
