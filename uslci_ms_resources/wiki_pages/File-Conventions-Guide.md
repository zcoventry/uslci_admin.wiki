This page sets forth file conventions for data contained in the USLCI-MS' data repositories.  Many of these conventions remain a work-in-progress.

## Managing binary files
The challenge of managing binary files related to the USLCI-MS and potential solutions to that challenge are discussed in [Binary files and git repositories][binary_files].  The conventions for managing binary files are detailed below:

### Large and/or frequently updated binary files
Large and/or frequently updated binary files should be handled in accordance with [Option 1 in Binary files and git repositories][option1] which calls for storing binary files outside of a git repository. These binaries should appropriately named and then placed inside of a Box.com folder entitled, *[uslci][uslci_box]*.  In practice this approach has worked well although occasionally a Box.com url for one of the stored binaries fails to resolve and the file must be retrieved manually.

Establishing clear criteria for what constitutes a *large and/or frequently updated* binary file is subjective.  A good rule of thumb is that the file should be greater than or equal to 1 MB and/or should be updated at least once a year.
 Examples of files belonging outside of the USLCI-MS' repos would include openLCA databases (.zolca), Microsoft Office files (.docx; .xlsx; etc.), and .pdf files.

### Small and rarely updated or binary files
Small and rarely updated binary files should be handled in accordance with [Option 2 in Binary files and git repositories][option2] which calls for managing binary files as if they were text files.  This means that they should be indexed and tracked like any other file in the git repo.  

The criteria for what constitutes a *"small and rarely updated* binary file is subjective.  A good rule of thumb is that the file should be less than 1 MB and should be updated less than once a year.  Examples of files which should be managed as if they were text files would




## [Admin Repo][admin]
Binary files
  * Small binary files that are rarely updated are permitted inside this repo at the filepath shown below.  Examples of such files include icons and small images which contribute to core components of the Wiki
    * Non-image binary files: https://github.nrel.gov/acarpent/uslci_mgmt/tree/master/binaries  
    * Images: https://github.nrel.gov/acarpent/uslci_mgmt/tree/master/images
  * Large binary files or those that are frequently updated should be stored externally on Box.com at the following filepath:
  [Box.com/.../uslci/admin_binaries][admin_binaries_large]

## [AIP Repo][aip]
Binary files  
All binary files pertaining to the AIP should be stored externally on Box.com at the following filepath:
  [Box.com/.../uslci/aip_binaries][aip_binaries]

##[Data Review Repo][review]
All binary files pertaining to data review should be stored inside this repo.  The rationale behind this decision is that the Data Review repo is a temporary repo that will be periodically deleted and created anew.

## [USLCI Version Repo][uslci_version]
All binary files pertaining to USLCI versions should be stored inside this repo.

## Links
This section contains the URLs for the linked text in this page. These URLs are intentionally not rendered when this page is viewed as HTML.  To see the URLs, view this page as a text file or [Markdown][markdown] file.
[admin]: https://github.nrel.gov/acarpent/uslci_mgmt  
[admin_binaries_large]: https://app.box.com/s/ybgv1wzf6ac8d2kmfpwhzvddsbv63wvo  
[aip]: https://github.nrel.gov/acarpent/uslci_aip  
[aip_binaries]: https://app.box.com/s/kc508zu7t754fmd26wc8vmlr6adz197u  
[bad_link]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Bad-link  
[markdown]: https://daringfireball.net/projects/markdown/  
[review]: https://github.nrel.gov/acarpent/uslci_curation  
[simple]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/arch_L01_simple.png  
[uslci]: https://uslci.lcacommons.gov/  