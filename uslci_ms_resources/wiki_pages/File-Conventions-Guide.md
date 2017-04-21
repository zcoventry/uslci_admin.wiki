This page sets forth file conventions for data contained in the USLCI-MS' data repositories.  Many of these conventions remain a work-in-progress.

## Managing binary files
Deciding where and how to store binary files related to a git repo is a complex issue.  *[[Binary files and git repositories]]* presents an in-depth consideration of this issue in the context of the USLCI-MS.

The USLCI-MS' convention for storing binary files is to place them inside a USLCI-MS repo or in a [Box.com folder][uslci_box].  The choice of storage location considers three criteria:
  1. File size
  2. Frequency of revision
  3. Internal dependencies

The above criteria have been developed into a decision tree for storing binary files.
![Binary file decision tree][binary_tree] 

### Files stored in a USLCI-MS repo
Storing files in a USLCI-MS repo is consistent with [Option 2 in Binary files and git repositories][option2].  This option calls for managing binary files as if they were text files.  This means that they should be indexed and tracked like any other file in the git repo.  Examples o

### Files stored on Box.com
Storing files on Box.com is consistent with [Option 1 in Binary files and git repositories][option1].  Binaries should be appropriately named and then placed inside of the appropriate subfolder inside of the root folder, *[uslci][uslci_box]*.  These files can then be incorporated into the USLCI-MS through linking their URL.  In practice this strategy has generally worked well, although occasionally a Box.com url for one of the stored binaries fails to resolve and the file must be retrieved manually.  Examples of files belonging outside of the USLCI-MS' repos would include openLCA databases (.zolca), Microsoft Office files (.docx; .xlsx; etc.), and .pdf files.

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
 [binary_files]:  
[binary_tree]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/misc/binary_files_lr.png  
[markdown]: https://daringfireball.net/projects/markdown/  
[option1]:  https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Binary-files-and-git-repositories#option-1-keep-binary-files-outside-of-the-repository  
   [option2]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Binary-files-and-git-repositories#option-2-keep-binary-files-inside-of-the-repository-and-manage-them-as-if-they-are-text-files  
[review]: https://github.nrel.gov/acarpent/uslci_curation    
[simple]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/arch_L01_simple.png   
[uslci]: https://uslci.lcacommons.gov/  