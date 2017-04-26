*Digital curation involves maintaining, preserving and adding value to digital research data throughout its lifecycle.<br><br>The active management of research data reduces threats to their long-term research value and mitigates the risk of digital obsolescence. Meanwhile, curated data in trusted digital repositories may be shared among the wider UK research community.<br><br>As well as reducing duplication of effort in research data creation, curation enhances the long-term value of existing data by making it available for further high quality research (Digital Curation Centre 2017).*

---

The USLCI-MS Digital Curation Workflow is concerned with publishing and preserving life cycle inventory (LCI) data submitted to the [U.S. Life Cycle Inventory Datatabase (USLCI)][uslci].  This document summarizes preceeding curation projects which inform the current workflow.  It then sets forth the high-level objectives of the Curation Workflow and then provides a detailed functional description of the workflow in its current state.  Finally, it suggests challenges and priorities for the Curation Workflow's ongoing development.

## Background
The field of environmental life cycle assessment (LCA) is a relatively young science whose standards for data development and publication remain in flux.  This has fostered heterogeneity among the data formats and database schemas used by LCA software.  This heterogeneity creates challenges for both LCA practitioners and LCI data publishers.  Data publishers are presented with the broach challenge of accomodating the needs of both data providers and data users.  Both groups are interested in minimizing the transactions costs associated with publishing or acquiring data, respectively.  

At a more granular level, a sample of challenges regularly encountered by data publishers includes:
* Ingesting data from different LCA software applications
* Wrangling inconsistent data and metadata standards into a cohesive data model
* Maintaining proper linkages between discrete data elements
* Protecting data integrity through a formal review process
* Publishing the data in a format that can be used in multiple software applications
* Maintaining an audit trail of changes to the data over time
* Preserving the data in a non-volatile format

One response to the above challenges has been the formation of an "informal ad hoc working group on LCA data interoperability to focus on enabling data interchange," (Carpenter et al., 2016).  Constituents of this working group have undertaken a series of projects which addressed one or more of the above challenges.  A brief discussion of some of projects most relevant to the USLCI-MS' Digital Curation Workflow is presented below.

### NETL coal data curation
>Note: The contents of this section synopsize previous work from:
* Coal Database Conversion: Final Comments (Jones, 2014)
* NETL Coal Life Cycle Inventory openLCA Database: A Plan for Moving Forward (Coventry, 2015)
* NETL Coal Life Cycle Inventory: Project Update (7/16/2014) (Coventry, Jones, & Cooney, 2014)

The objective of the NETL coal data curation project was a collaborative effort between the National Agricultural Library (NAL), the National Energy Technology Laboratory (NETL), and the National Renewable Energy Laboratory (NREL).  The project's objective was to publish an open source version of NETL's existing coal LCI database.  In particular, the open source version was intended to be machine readable and paired with robust metadata.

Due to coordination challenges, the project was divided into two phases.  Phase I began in November 2013 and extended into September 2014.  This phase produced a manual method for converting NETL LCI datasets into the openLCA format, an incomplete openLCA Database, and a summary document entitled, NETL Coal Life Cycle Inventory: Project Update (Coventry, Jones, & Cooney, 2014).   

Phase II began in February 2015 at the Meeting of the Technical Working Group on Federal Data Interoperability in Golden, CO.  Following the meeting a plan was set forth which clarified institutional roles, reorganized workflows, and established concrete steps toward publishing the open source version of the coal LCI database (Coventry, 2015).  The database was published on a rebranded version of the USLCI in February 2016.

Key lessons learned from the NETL coal data curation project were:
  * A dedicated project manager helped maintain institutional focus in the midst of competing priorities
  * Active management-level support permitted lower-level engineers to engage and make progress
  * Access to the original LCI data modelers permitted rapid resolution of modeling questions and discrepancies

### University of Arkansas swine data curation
The Swine Data Curation project began in 2013 as a cooperative agreement between the University of Arkansas and the National Agricultural Library to prepare animal production datasets for the LCA Commons.  Zac Coventry joined the project in September 2015.  This project summary focuses on the project's development after Zac's arrival.

Zac's curation efforts spanned four different curation iterations (Table XX) which reflect the project's progression over time.  The project began with basic questions about how well the Swine data conformed with the LCA Commons Submission Guidelines, progressed to the development of data curation tools and workflows, and culminated with a curated dataset ready for publication.

###### Table XX. Swine data curation iterations, dates, objectives, and findings
| Start Date | End Date | Iteration | Objective(s) | Key Finding(s) and/or Outputs
|:---:|:---:|:---:|:---|:---|
| 10/20/2015 | 1/26/2016 | Swine v1 | Answer the following questions:<br>**1.** Are the Submission Guidelines comprehendable?<br>**2.** How much of the data verification process can be automated?<br>**3.** Does the swine dataset comply with the LCA Commons Submission Guidelines? | 84% (n=1345) of SWINE_1's elementary flows were not connecting with impact methods |
| 02/22/2016 | 03/22/2016 | Swine v2 | Identify strategy for resolving dangling flows | 85% (n=1354) of SWINE_2 elementary flows could potentially be replaced with surrogate flows from METHODS_1 |
| 05/23/2016 | 10/06/2016 | Swine v3| **1.** Replace Swine dangling elementary flows with openLCA surrogates<br>**2.** Analyze the fidelity of the openLCA version of the Swine database vis-a-vis the SimaPro version | **1a.** SQL script that generates pairings between Swine dangling flows and recommended surrogates<br>**1b.** Process for validating/editing the flow pairings<br>**1c.** Replacement of dangling elementary flows with their surrogates |
| 10/12/2016 | 12/29/2016 | Swine v4 | **1.** Correct a handful of errors discovered in the SimaPro model<br>**2.** Replace as many CUTOFF technosphere flows as possible with surrogates developed by the University of Arkansas | **1.** Modelling errors corrected<br>**2.** Cut-off flows replaced with the DataSmart version of the University of Arkansas flows.

The curation process was formally documented in the University of Arkansas Swine Project Report (Coventry, Kahn, & Arbuckle, 2017b) and in a supplementary document, the Dangling Flow Replacement Workflow (Coventry, Kahn, & Arbuckle, 2017a).  These documents were key sources for the development of the digital curation strategy set forth in this document.

## Philosophical approach
Previous data curation experience has produced a philosophical approach to data curation.  This approach is inspired by Tim Peters' [Zen of Python][zen_of_python] and it remains a work-in-progress.  The current list of principles includes:
  1. *Mutual interest*
  2. *Repeatable is better than ad-hoc*
  2. *Text files are better than binaries*
  3. *Structured is better than unstructured*
  4. *Metadata matters*

*Mutual interest* describes the working relationship between data providers and the data publisher (i.e., NREL).  Both parties in the relationship should understand and accept that they each must play an active role in the digital curation process and, upon it culmination, both parties will benefit from the dataset's publication.

*Repeatable is better than ad-hoc* refers to an ongoing, iterative effort to develop repeatable curation processes.  On the front-end, developing repeatable processes requires more time to develop cohesive processes and to properly document them.  However, this initial effort pays big dividends in the form of shorter curation lifecycles and reduced ambiguity regarding how a given dataset was curated.

*Text files are better than binaries* refers to the inherent advantages with using text files vis-a-vis binary files for data curation and storage.  First, text files are less volatile than binary files and can often still be interpreted in the event of data corruption.  Second, text files are application agnostic whereas binary files often require interpretation from proprietary software.  Finally, the USLCI's chosen version control method, git-based distributed version control, was designed to handle text files and is not able to efficiently track changes in binary files without additional software (e.g., git-lfs).  This latter issue is discussed further in [[Binary files and git repositories]].

3. *Structured is better than unstructured* stems from the opportunity to increase the readability of text file for both humans and machines by adding structure to them.

4. *Metadata matters* refers to the reality that data without context offers little value to the end user.

## Functional description
The Digital Curation Workflow is divided into four phases:
  1. Ingest
  2. Review
  3. Publication
  4. Preservation

### Ingest
From a functional perspective, Ingest is concerned with receiving and storing data submissions and beginning the audit trail that records changes of the data from initial submission to finished product.  

From a relational perspective, ingest also involves effective communication so that both data providers

data providers are fully informed of

#### Receiving
Receiving is concerned with the process for receiving data from external data providers.  The *mutual interest* philosophy implies that both data providers and USLCI administrators have roles to play in the Receiving process.  USLCI administrators must effectively communicate USLCI submission protocols, data quality requirements, and the general publication timeline and the beginning of the curation process.  **It is recommended that USLCI submission protocols, data quality requirements, and the general publication timeline be incorporated into the [[USLCI Submission Guidance]]**  In turn, data providers must use the *USLCI Submission Guidance* to make an informed decision regarding whether-or-not to pursue the publication of their data in the USLCI.  Moreover, submissions to the USLCI must comply with the *USLCI Submission Guidance*.

A cursory survey of previous USLCI data submissions suggests that most submitted data will have been developed in either SimaPro or GaBi LCA modeling software.  This reality leads to an important consideration -- in what format should USLCI administrators accept data submissions?  We set forth two options for dealing with this question:
  1. Accept data in a short list of data formats which are exportable from the most common LCA software applications.
  2. Require data providers to submit their data as an export (e.g., json-ld format) from openLCA.  

Option 1 is consistent with how data has historically been received for curation and it is probably more convenient for data providers.  However, this option does not permit data providers to supply all required metadata except in the unlikely case where metadata fields match perfectly between the data provider's software application and the openLCA application.  Finally, this option fails to give data providers a clear idea of what their published data will look like on the USLCI website.

Option 2 follows the data ingest model developed by NAL.  This option reduces the curation burden passed on to USLCI data curators, facilitates the submission of all required metadata, and helps data providers understand what their published data will look like on the USLCI website.

This document advocates adopting Option 1 as a short-term (i.e., 6-12 months) ingest strategy and Option 2 for a medium-to-long-term (i.e., > 12 months) ingest strategy.  This tiered approach softens the transition for data providers and gives USLCI administrators opportunities to train data providers in openLCA and in the overall data curation process.

#### Storage
  Data is stored in a Submission Information Package via a manual and/or automated process.
  * Receive and archive raw LCI data and supplementary information
  * Where possible, data are stored in a non-volatile format

### Review
The following are the high level objects for these review activities:
  * Verify the dataset is complete wrt openLCA data model (are all the dependencies present in the dataset?)
  * Verify the presence of all required metadata fields
  * Check submission against reference for ID consistency
  * Get the data working in openLCA as it's supposed to
  * Monitoring and documentation of changes made to datasets.

  * Getting the data into openLCA and having it function correctly requires monitoring of the dataset, and documentation of the changes made.

#### Analysis

#### Revision


Transformation of raw LCI data into a publication-ready product

Three classes of validation tests:
  * Internal consistency
  * External consistency
    * Impact methods
    * List of flows
  * Curation metrics

  === Screening ===
  The purpose of this step is to:
  * Take a detailed inventory of what is contained in the data in its ''as submitted'' condition.  
  * Flag potential problems with the data submission

  The input for this step is the unzipped JSON file submitted by the data provider.  The output is a report containing outputs from the metrics outlined in the table below.  It is anticipated that the screening will be driven by a python script that is manually executed.

  * The primary purpose of this table is to outline specifications for verifying a submission loads and works in openLCA, and actions necessary to close the gap if it doesn't
  ** Curation monitoring: there is also a set of checks for monitoring progress towards goals, and documenting changes with curation.

  [I appreciate the rationale for how this logic was produced.  For each element, verify its "sub elements" or attributes are represented correctly.  '''Action:''' expand this logic out a little bit, for example, what defines dangling?]

  {| class="wikitable"
  |+ style="text-align:left"    | Table XX: Curation questions, their metrics, and their rationale
  ! style="text-align: center; font-weight: bold;" | LCA Component
  ! style="text-align: center; font-weight: bold;" | Curation Question
  ! style="text-align: center; font-weight: bold;" | Metric ID
  ! style="text-align: center; font-weight: bold;" | Metric
  ! style="text-align: center; font-weight: bold;" | Rationale
  ! style="text-align: center; font-weight: bold;" | Notes
  |-
  | rowspan="3" | Project
  | Does the database contain any projects?
  | style="text-align: center;" | PJ_01
  | Count of projects
  | If PJ_01 = 0, then projects can be excluded from curation workflow
  | rowspan="3" |  I'm not sure if, when, or how projects fit in. Currently have no guidance on projects in submissions.  Potential actions: What kind of LCA metadata is contained in the project class?
  |-
  | Are there any dangling projects?
  | style="text-align: center;" | PJ_02
  | Count of projects called by < 1 product system.
  | If PJ_01 > 0 and PJ_02 = 0, there are no dangling projects
  |-
  | What are the dangling projects?
  | style="text-align: center;" | PJ_03
  | List of projects called by < 1 product system
  | All dangling projects should be identified
  |-
  | rowspan="3" | Product System
  | Does the database contain any product systems?
  | style="text-align: center;" | PS_01
  | Count of product systems
  | If PS_01 = 0, product systems can be excluded from curation workflow
  | Not sure this is 100%, there can be a case where datasets are supposed to be a products system but the product system class is missing
  |-
  | Are there any dangling product systems?
  | style="text-align: center;" | PS_02
  | Count of product systems called by < 1 process
  | If PS_01 > 0 and PS_02 = 0, there are no dangling product systems
  | This test if pretty minimal.  '''ToDo:''' define a dangling process test, find processes associated with a product system submission that do not reference a product system
  |-
  | What are the dangling product systems?
  | style="text-align: center;" | PS_03
  | List of product systems called by < 1 process
  | All dangling product systems should be identified
  | If there is a product system with no processes, identify why
  |-
  | rowspan="6" | Impact Assessment Method
  | Does the database contain any impact assessment methods?
  | style="text-align: center;" | IA_01
  | Count of impact assessment methods
  | If IA_01 = 0:
  * Impact assessment methods can be excluded from curation workflow
  * Dangling flow testing will require external impact methods
  | If we get an impact method with a submission, we need to check it against olca methods. Don't want to republish them. Also, need to consider this as a business model
  |-
  | Need to deal with non-zero impact method case.  Do we want "unique" impact methods?
  | style="text-align: center;" |
  |
  |
  | rowspan="2" |
  |-
  | rowspan="6" | Process
  | Does the database contain any processes?
  | style="text-align: center;" | PC_01
  | Count of processes
  | If PC_01 = 0, there is a problem with the data submission
  |-
  | rowspan="2" | Are there any dangling processes?
  | style="text-align: center;" | PC_02
  | Count of processes which call < 1 input exchange
  | If PC_02 > 0, there is a problem with the data submission
  | rowspan="2" | No input or out exchanges are a mass balance issue, or weird modeling
  |-
  | style="text-align: center;" | PC_03
  | Count of processes which call < 1 output exchange
  | If PC_03 > 0, there is a problem with the data submission
  |-
  | What are the dangling processes?
  | style="text-align: center;" | PC_04
  | List of processes which call < 1 input exchange and/or < 1 output exchange
  | All dangling processes should be identified
  |-
  | Are there processes that belong in a product system, but aren't in a product system?
  | style="text-align: center;" | PC_05
  | TBD
  | All processes submitted should belong to a product system in a product system submission [Product systems are defined as submission units. Are they always coming in as such?
  |-
  | Are there missing provider/receiver links?
  | style="text-align: center;" | PC_06
  | TBD
  | If a process has a flow as an output, and another process has the flow as an input, they should link
  | This is the mechanism for building a model. This is minimal functionality for using openLCA.  The meat of the work in the USLCI revision.
  |-
  | rowspan="8" | Flow
  | Does the database contain any flows?
  | style="text-align: center;" | FL_01
  | Count of flows
  | If FL_01 = 0, there is a problem with the data submission
  |-
  | Does the database contain any elementary flows?
  | style="text-align: center;" | FL_02
  | Count of elementary flows
  | If FL_02 = 0, there may be a problem with the data submission
  |-
  | Does the database contain any technosphere flows?
  | style="text-align: center;" | FL_03
  | Count of technosphere flows
  | If FL_03 = 0, there is a problem with the data submission
  |-
  | rowspan="2" | Does the quantity of dangling elementary flows merit further investigation?
  | FL_04
  | Count of elementary flows called by >= 1 exchange
  | rowspan="2" | If FL_05 >> FL_04, there is likely an impact method connectivity problem
  |-
  | FL_05
  | Count of elementary flows which:
  * Are called by >= 1 exchange
  * Call < 1 impact method
  |-
  | What are the dangling elementary flows?
  | FL_06
  | List flows which:
  * Are called by >= 1 exchange
  * Call < 1 impact method
  | All dangling elementary flows should be identified
  |-
  | Are there dangling technosphere flows?
  | style="text-align: center;" | FL_07
  | Count of technosphere flows called by < 1 exchange
  | If FL_07 > 0, there may be a problem with the data submission
  |-
  | What are the dangling technosphere flows?
  | style="text-align: center;" | FL_08
  | List of technosphere flows called by < 1 exchange
  | All dangling technosphere flows should be identified
  |-
  | rowspan="3" | Exchange
  | Does the database contain any exchanges?
  | style="text-align: center;" | EX_01
  | Count of exchanges
  | If EX_01 = 0, there is a problem with the database
  |-
  | Are there any dangling exchanges?
  | style="text-align: center;" | EX_02
  | Count of exchanges where ''flow'' meets one of the following criteria:
  * = <NULL>
  * References a flow that does not exist in the database
  | If EX_02 > 0, there is a problem with the database.
  | rowspan="2" | Modified EX_02 and EX_03 to not reference database schema attributes.  Good example of doing this outside of openLCA, to head this off before data loss.
  |-
  | What are the dangling exchanges?
  | style="text-align: center;" | EX_03
  | List exchanges where F_FLOW meets one of the following criteria:
  * = <NULL>
  * References a flow that does not exist in the database
  | If EX_02 > 0, all dangling exchanges should be identified
  |-
  | rowspan="3" | Source
  | Does the database contain any sources?
  | style="text-align: center;" | SC_01
  | Count of sources
  | If SC_01 = 0, there is a problem with the database
  | rowspan="6" | These are important a priority from a metadata fidelity perspective.
  |-
  | Are there any dangling sources?
  | style="text-align: center;" | SC_02
  | Count of sources called by < 1 process
  | If SC_02 > 0, there is a problem with the database
  |-
  | List dangling sources
  | style="text-align: center;" | SC_03
  | List of sources called by < 1 process
  | All dangling sources should be identified
  |-
  | rowspan="3" | Actor
  | Does the database contain any actors?
  | style="text-align: center;" | AC_01
  | Count of actors
  | If AC_01 = 0, there is a problem with the database
  |-
  | Are there any dangling actors?
  | style="text-align: center;" | AC_02
  | Count of actors called by < 1 process
  | If AC_02 > 0, there is a problem with the database
  |-
  | List dangling actors
  | style="text-align: center;" | AC_03
  | List of actors called by < 1 process
  | All dangling actors should be identified
  |}

  === Validation ===
  Data validation tests verify the basic minimum requirements are meet by a submission: they are consistent with respect to the openLCA data model, they contain all required metadata fields, and they are consistent with the LCA Commons reference list.

  ==== Checking for dataset completeness ====
  '''The workflow for data validation and review is still a work in progress, and it remains TBD which tests need to be performed, and how do they need to be performed.'''

  For example: checking the completeness of a submission wrt to the openLCA data model depends on the form of the submission.
  * A dataset received as json-ld/ILCD should be checked against itself for completeness.
  * A dataset received as a commit to a collab server repo will not.  
  * A dataset received as a simapro CSV will need to be loaded into openLCA as a preliminary step, and then a review will need to be conducted to verify all of the elements in the csv are represented in openLCA

  Data validation tests are intended to minimize data duplication by determining the provenance of submitted data [Not sure about this ~Ezra].  From a functional perspective, these tests take discrete data elements in the submitted data and compare them against data elements contained within a reference list.  These comparisons are not exhaustive; instead they only consider a subset of metadata fields within each discrete element.

  ==== Consistency with reference elements ====
  Currently the openLCA reference list serves as the the official reference list for environmental flows, however [[#What constitutes the reference list? | this decision may be reconsidered at a later date]].  Moreover, [[#Data validation | a comprehensive set of validation tests have been considered]], but not adopted.

  ''While LCA Commons data is being published from an openLCA database, it will be necessary to check new datasets against data already published/staged to verify unwanted collisions do not occur before data merging''

  Fundamentals of consistency checks:
  * Is the UUID consistent with the object it is associated with?  
  **Action: Compare the UUID and a set of known metadata to a reference list that contains all the same classes of information.

  '''Data elements to be checked against reference for consistency'''
  * Submitted Unit Processes must be checked against staging/published data (for current database publishing architecture, and against anything else?)
  * Flows from submitted unit processes must be checked against reference flow list

  ===== ''Data validation test 1: UUID matching'' =====
  Data validation test 1 (DV1) seeks to identify matching UUIDs.  There are two possible outcomes for this test: ''Positive'' and ''Negative''.  A ''Positive''  result indicates that a given data element in the submitted data has a matching UUID with an element in the reference list. A ''Negative'' result indicates that no such match exists.

  ===== ''Data validation test 2: metadata matching'' =====
  Data validation test 2 (DV2) seeks to identify matching metadata.  This test only considers a select number of metadata fields: name; classification; general description;...  These metadata fields are concatenated into a unique string of metadata.

  There are two possible outcomes for this test: ''True'' and ''False''.  A ''True'' result indicates that the metadata string for a given data element in the submitted data exactly matches the metadata string from an element in the reference list.  A ''False'' result indicates that no such match exists.

  ===== ''Data validation test outcomes'' =====
  There are four possible outcomes to DV1 and DV2 (Table XX).  

  {| class="wikitable"
  |+ style="text-align:left"   | Table XX: Data validation test outcomes
  ! style="font-weight: bold;" |
  ! style="font-weight: bold;" | Positive
  ! style="font-weight: bold;" | Negative
  |-
  | style="font-weight: bold;" | Positive
  | True-Positive
  | False-Positive
  |-
  | style="font-weight: bold;" | Negative
  | False-Negative
  | True-Negative
  |}

  ====== True-Positive ======
  * The UUIDs match and the metadata match.
  ** The UUID is consistent with the object it represents.
  * When we merge the data, the incoming element will not be loaded and the existing element will persist.
  * '''Danger zone''': Possibility of losing data unless we do a comprehensive check.  
  ** Action: Verify that this is, indeed, a true positive.'''
  ** How much metadata needs to be compared?

  ====== True-Negative ======
  The UUIDs match, but the metadata do not match
  * '''Danger Zone''': When we merge the data, there will be a loss of data because the submitted data will not be loaded in.
  * E.g., Someone took an existing USLCI process and modified it.

  ====== False-Positive ======
  The UUIDs are not consistent.  The metadata matches, but the UUIDs do not match.
  * E.g. Someone is using ILCD data, but they send it to us in ecoSpold v1.
  * E.g. Two (essentially identical) CO2 flows, but with different UUIDs

  ====== False-Negative ======
  The <NULL> case.  These are, indeed, different elements, and no further action needs to be taken.

  ===== Metadata Validation =====
  Below are the element attributes to be used in the '''DV2''' test:
  * Flows:
  ** Category (top level)
  ** Sub-category (first child)
  ** Name
  ** Unit (flow property name)
  ** Type (flowType)
  ** Infrastructure flow (True/False)
  * Processes:
  ** Category (top level)
  ** Sub-category (first child)
  ** Name
  ** Unit (flow property name)
  ** Location
  ** Infrastructure process (True/False)
  ** Process type (U/S)



  == Editorial ==
  * The editorial workflow is still a WIP.  
  * The following issues still need resolution and/or greater clarity:
  ** How do we operationalize the editorial work?
  *** Do we make edits directly in the JSON files, using the openLCA GUI, or both?
  ** How do we represent the edited data to data providers?
  *** Do data providers need to see changes to the data over time (i.e., ''diffs'') and the final version of the reviewed data?  Or is it sufficient to only show the final version?
  *** Observation: '''Data providers are probably most concerned with viewing their data as a final product.'''  They are probably less concerned with being able to see ''diffs'' in their data over time.  If this is true, it will simplify our workflow.  We can show the data providers the edited data and simply allow git version control (and good commit messages!) to keep track of changes so that we can roll-back if necessary.
  ** Versioning: Resolve ambiguity regarding GitHub functionality.  
  *** '''How do we force git to recognize a new directory as an updated version of a previous directory?'''  
  *** Here is the use case:
  **** Old directory name = new directory name
  **** Old directory structure ~= New directory structure
  **** Old directory file contents ~= New directory file contents
  **** Old directory metadata (probably) != New directory metadata
  *** '''(ZC) Reach out to Ursula with this question and bring this up at the Thursday meeting.'''
  **** Ursula may know the answer to this question off-hand

  === Editing JSON files directly ===
  * Firefox plugin -- JSONView
  * Need for a JSON editor that allows the non-technical user to view diffs in the metadata
  ** Something similar to MS Word's ''Track Changes'' feature

  Review specification workflow

  === DS-0 ===
  * Submitted data are stored in an submission information package (SIP) as JSON files.

  === CM-0 ===
  * Metrics derived from original (i.e., unmodified) submission (JSON)
  * This is the baseline

  === CM-1 ===
  * Load JSON files into Derby
  * Metrics derived from Derby instance

  === Manual cleanup ===

  === CM-2 ===

  === Scripted cleanup ===

  === CM-3 ===

  === DS-1 ===

### Publication
  * USLCI Downloads folder should be updated as part of the Staging -> Production workflow

### Preservation
* Preservation of raw data and published data in a non-volatile format.
* Testing to confirm that AIP record is viable

## Links
This section contains the URLs for the linked text in this page. These URLs are intentionally not rendered when this page is viewed as HTML.  To see the URLs, view this page as a text file or [Markdown][markdown] file.
[markdown]: https://daringfireball.net/projects/markdown/  
[uslci]: https://uslci.lcacommons.gov/uslci/search  
[zen_of_python]: https://www.python.org/dev/peps/pep-0020/#id4  
