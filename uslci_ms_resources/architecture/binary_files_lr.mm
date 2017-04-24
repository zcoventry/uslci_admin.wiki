graph LR;
    Binary(Binary<br>File);
    D1{Data Review<br>Repo?}
    D2{Dependencies?};
    D3{Revised <br>< 1x/yr?};
    D4{Size<br><1 MB?};
    R1(USLCI-MS<br>storage);
    R2(Box.com<br>storage);

    Binary --> D1;
    D1 -->|Yes|R1;
    D1 -->|Yes|D2;
    D2 -->|Yes|R1;
    D2 -->|No|D3;
    D3 -->|Yes|D4;
    D3 -->|No|R2;
    D4 -->|Yes|R1;
    D4 -->|No|R2;



        classDef File fill:#dddddd,stroke:#333,stroke-width:2px;
        classDef Decision fill:#79ba88,stroke:#333,stroke-width:2px;
        classDef Repo fill:#f96,stroke:#333,stroke-width:2px;

        class Binary File
        class D1,D2,D3 Decision
        class R1,R2 Repo
