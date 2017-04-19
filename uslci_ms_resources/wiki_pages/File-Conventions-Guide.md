This page sets forth file conventions for data contained in the USLCI-MS' data repositories.  Many of these conventions remain a work-in-progress particularly those related to binary files.  A discussion of the complexities surrounding binary files and git repositories is available [[here|binary-files-and-git-repositories]].

## Managing binary files related to a git repo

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