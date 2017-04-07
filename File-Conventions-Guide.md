## Binary files
Binary files are further discussed in [[Binary files and git repositories]].

The USLCI-MS needs a long-term policy for how binary files are stored.  
[[NREL's enterprise GitHub account manager is currently not open to enabling git-lfs on NREL's enterprise version of GitHub|201703 NREL git lfs conversation]].  This creates a quandary of where to story binary files associated with a repository.  Since git-lfs is not an option, the initial strategy was to store all binaries on a Box.com folder entitled, *uslci*.  However this created two new problems: 1) The Box.com url for at least one file did not consistently resolve even though the url was verified as correct by Zac Coventry; 2) Files related to the USLCI-MS were now being stored outside of the USLCI-MS.  The current policy for handling binary files is as follows:
* Admin Repo: Binary files are stored inside of the repository at the filepaths listed below:
  * Non-image binary files: *C:\Users\zcoventr\Documents\GitHub\uslci_mgmt\binaries*
  * Images: *C:\Users\zcoventr\Documents\GitHub\uslci_mgmt\images*
* AIP: Binary files stored at [Box.com/uslci/aip_binaries](aip_binaries)
  * For the time being, AIP binaries were left outside of the repo because of their relatively large file size (*aip_binaries* = 7.8 MB)
* All binary files inside of a repo are set to...

No other repos currently contain binaries. The policy for binary files is likely to change in the future

## Links
[aip_binaries]: https://app.box.com/s/kc508zu7t754fmd26wc8vmlr6adz197u
[git-lfs]