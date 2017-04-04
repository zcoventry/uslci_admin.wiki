2017/03/13 | 1400 hrs MT| NREL

## Meeting recap

### Action Items
* (ZC) Make BC the owner of the repos to avoid broken links in the Wiki.
* (ZC) Calculate a rough mass balance and then follow-up with Roy

### Key discussion and decisions
* Concern over how much old data (e.g. previous versions) to keep

## People
* NREL: Birdie Carpenter
* LAC Group: Zac Coventry

## Recap:[[3/6 meeting between NREL & NAL | 2017_03_06_nrel_nal_conversation]]
* Review of our expectations for the Federal Data Commons

## Set BC up with openLCA v1.5.0

## [Contract Task Update][contract_task]
(BC) Does incomplete/non-conforming data really need to be put in a separate database (i.e., openEI)?  What about adding the ability to filter based on data completeness?  For example, many datasets only consider GHGs.  These could be put into the USLC and users could be warned that *"This dataset only considers GHGs and is not a complete LCA"*.  Then, we could have filters so that users could filter out (or in) datasets based on their completeness (e.g., GHGs only).

### [Deliverables calendar][deliverables]
Deliverable 1 (Task 4.1) is due on March 31.

#### Task 4.1 Alignment of USLCI with LCA Commons
* Deliverable 1: USLCI/Federal LCA Commons management document -- DRAFT
  * Early data submissions have forced ZC to build the architecture before writing about it
  * Plan to fulfill Deliverable 1 is to write up what has already been built

* Overview of USLCI repos
  * Repos
    * [uslci_mgmt][mgmt]
    * [uslci_aip][aip]
    * [uslic_curation][curation]
  * Discussion
    * Advantages and trade-offs with git-style version control
      ** BC understands that managing data in Git is more complicated, but it seems like this is the direction that several of her projects are taking.
    * **We should probably make BC the repo owner to avoid broken links in the Wiki.**  
    `https://github.nrel.gov/zcoventr/uslci_aip`

* Feedback: **Concern over how much *old* data (e.g. previous versions) to keep.**

#### Task 4.2 Develop a data development and submitted guidance document
This is a WIP, but is not a priority until Deliverable 1 is completed

## Kodak Data

### Status Update
* RW has been oriented to openLCA
* Next steps
  * ZC will send RW updated template
  * RW will use this template to model the remaining UPs

### Review Notes: Requesting BC's Input
* Data completeness: Update mass balance language
  * **ZC will calculate a rough mass balance and then follow-up with Roy**
* (Input) *CUTOFF municipal solid waste landfill, operation - US*: Is landfill operation typically reported on a mass basis?
  * (BC) Yes, this seems to be a reasonable unit for landill ops.
* (Output) *Scanner, i940 desktop - GLO*: Recommend change to "Item".  It seems more reasonable to think of scanners in terms of discrete units as opposed to a mass basis.
  * E.g., Infrastructure process: Is based on the percent of the plant used for an item.

## Industrial Minerals Assoc. CaCO3 Data
Friday (3/17) meeting
* Goal: Get them up and running in openLCA
* Tentative agenda
  * Review *calcium carbonate, ground, 20 micron, at plant*
  * OpenLCA orientation

## Links
This section holds the URLs for the linked text in this page.  To see the URLs, view this page as a text file.
[aip]: https://github.nrel.gov/zcoventr/uslci_aip
[contract_task]: https://app.box.com/s/muyhp6rckvoobs031x0vs2t5ga96c5a7
[curation]: https://github.nrel.gov/zcoventr/uslci_curation
[deliverables]: https://app.box.com/files/0/f/20826158974/1/f_133252897180
[mgmt]: https://github.nrel.gov/zcoventr/uslci_mgmt
