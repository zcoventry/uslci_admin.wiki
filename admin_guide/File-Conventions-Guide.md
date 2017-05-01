This page sets forth file conventions for data contained in the USLCI-MS' data repositories.  Many of these conventions remain a work-in-progress.

## Managing binary files
Deciding where and how to store binary files related to a git repo is a complex issue.  *[[Binary files and git repositories]]* presents an in-depth consideration of this issue in the context of the USLCI-MS.

The USLCI-MS' convention for storing binary files is to place them inside a USLCI-MS repo or in a [Box.com folder][uslci_box].  The choice of storage location considers three criteria:
  1. Internal dependencies
  2. Frequency of revision 
  3. File size

The above criteria have been developed into a [decision tree][binary_tree_link] for storing binary files.  
![Binary file decision tree][binary_tree]   

***Data Review Repo?*** considers whether or not a binary file belongs in the Data Review Repo?  If it does, then the binary can be stored in the USLCI-MS without consideration of other storage location criteria.  ***Dependencies?*** considers if a file is a critical internal dependency for the USLCI-MS system.  By **critical internal dependency** we mean that if the file is removed from the USLCI-MS the system's intended performance and/or look and feel will be negatively affected.  An example of a file meeting this criteria is the [logo used on the wiki's footer][logo]. ***Revised < 1x/yr*** considers a file's frequency of revision.  If it is updated less than once a year it can be stored in a USLCI-MS repo (assuming it meets the File Size criterion); otherwise it should be stored in the Box.com folder.  Finally, ***Size < 1 MB*** considers file size.  The objective here is to minimize large files in the USLCI-MS' repositories so as to maintain a satisfactory level of performance (i.e., speed) in the git application.

### Files stored in a USLCI-MS repo
Storing files in a USLCI-MS repo is consistent with [Option 2 in Binary files and git repositories][option2].  This option calls for managing binary files as if they were text files.  This means that they should be indexed and tracked like any other file in the git repo.

### Files stored on Box.com
Storing files on Box.com is consistent with [Option 1 in Binary files and git repositories][option1].  Binaries should be appropriately named and then placed inside of the appropriate subfolder inside of the root folder, *[uslci][uslci_box]*.  These files can then be incorporated into the USLCI-MS by URL linking.  In practice this strategy has generally worked well, although occasionally a Box.com URL for for a stored binary fails to resolve and the file must be retrieved manually.

## [Admin Repo][admin]
The [Admin Repo][admin] is reserved for files relevant to the ongoing administration and development of the USLCI and the USLCI-MS.  Binary files pertaining to the Admin Repo which do not meet the criteria for storage inside of a USLCI-MS repo should be stored in the Box.com sub-directory, *[Admin Binaries][admin_binaries]*.

## [AIP Repo][aip]
The [AIP Repo][aip] serves as the authoritative archive of all data submitted to the USLCI and published in the USLCI.  Collectively it contains the authoritative version of the USLCI.  

Raw data should be stored in the format provided by the data provider even if that format is fundamentally volatile.  Published data should be stored as an unzipped json ld file structure.  Binary files pertaining to the AIP Repo which do not meet the criteria for storage inside of a USLCI-MS repo should be stored in the Box.com sub-directory, *[AIP Binaries][aip_binaries]*.

##[Data Review Repo][review]
The [Data Review Repo][review] serves as a temporary work space used by the data curator to conduct the data curation process.  Binary files may be stored in this repo without consideration of their size because this repo will be deleted and reinitialized if/when it becomes too large for the git application to run efficiently. When the curation process is finished for a given dataset, data intended for long-term storage and/or publication should be copied to the appropriate repo since the Data Review Repo is not intended for long-term data storage.

## [USLCI Version Repo][bad_link]
The [USLCI Version Repo][uslci_version] contains openLCA formatted (i.e., *.zolca) versions of previos published versions of the USLCI as well as the current published version.  This repo is intended to foster convenience in the sense that USLCI Administrators and data curators can go here to retrieve a particular instance of the published USLCI.  However, this repo should not be viewed as archival quality storage since the data is stored in a binary format.  The authoratative version of any given dataset and the USLCI as is contained in the AIP Repo.

## Links
This section contains the URLs for the linked text in this page. These URLs are intentionally not rendered when this page is viewed as HTML.  To see the URLs, view this page as a text file or [Markdown][markdown] file.
[admin]: https://github.nrel.gov/acarpent/uslci_mgmt  
[admin_binaries]: https://app.box.com/s/ybgv1wzf6ac8d2kmfpwhzvddsbv63wvo
[aip]: https://github.nrel.gov/acarpent/uslci_aip  
[aip_binaries]: https://app.box.com/s/kc508zu7t754fmd26wc8vmlr6adz197u  
[bad_link]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Bad-link  
[binary_tree]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/misc/binary_files_lr.png  
[binary_tree_link]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/misc/binary_files_lr.png  
[logo]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/icons/nrel_logo.png  
[markdown]: https://daringfireball.net/projects/markdown/  
[option1]:  https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Binary-files-and-git-repositories#option-1-keep-binary-files-outside-of-the-repository  
[option2]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Binary-files-and-git-repositories#option-2-keep-binary-files-inside-of-the-repository-and-manage-them-as-if-they-are-text-files  
[review]: https://github.nrel.gov/acarpent/uslci_curation   
[simple]: https://github.nrel.gov/acarpent/uslci_mgmt/blob/master/images/arch_L01_simple.png   
[uslci]: https://uslci.lcacommons.gov/  
[uslci_version]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Bad-link