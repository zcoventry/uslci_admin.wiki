This page provides the rationale behind the current [policy for managing binary files related to the USLCI-MS][binary_policy].

## Summary
A policy for managing binary files related to a git repo should consider the following criteria: 
* Data security (i.e. protection from theft or accidental loss)
* Workflow simplicity
* Version control performance

Bearing these criteria in mind, there are three generic strategies for managing binary files related to a git repo:
1. Keep binary files outside of the repository
2. Keep binary files inside of the repository
3. Use a dedicated application (e.g., [git-lfs][lfs] to manage the files inside of the repository)

Zac Coventry conducted an [inexhaustive literature review][lit_review] focusing on philosophical approaches, strategies, and applications for managing binary files related to git repositories.  He learned that each of the three options is coupled with significant trade offs which are briefly discussed below.

Following the literature review Zac developed a [policy for managing binary files related to a git repo][binary_policy].

## Literature Review

| Date | Author(s) | Title | Summary |
|:----:|:---------:|:------|:---------------------|  
| 11/06/2013 | Robin Winslow | [_Don't ever commit binary files to Git!  Or what to do if you do._][winslow] | Recommends not storing binary files in Git repo and describes a complicated fix for removing binary files from a Git repo |  
|7/28/2015|Ilmari Kontulainen | [Storing large binary files in git repositories][Kontulainen]|<ul><li>Concise review of the most viable options for integrating binary files into a Git workflow</li><li>First recommendation: git-annex because "_it has the largest community and support for various backends_"</li><li>Second recommendation: Git LFS because of its connection with GitHub, its transparency, and its Windows compatibility</li></ul> |
|03/11/2016|Vorac|[Optimize a git repo, containing large binary files][Vorac]|Recommends "_git-lfs or similar tools (git-fat, git-annex, etc.)_"|
|04/20/2016  | Dan Feldman | [If You’re Not Using Git LFS, You’re Already Behind!][Feldman] |Recommends Git LFS, however this author has a vested interest in Git LFS' success since his company's (i.e. Artifactory) software has built-in support for Git LFS.  |
|7/17/2016|Linuxaria|[Update to Storing large binary files in git repositories][Linuxaria]| Updates [Kontulainen]'s original post one year later |
|12/8/2016 | Visual Studio |[Manage and store large files in Git][visual_studio]|Discusses what kinds of files should be stored in Git, strategies for working with large binary files, and git-lfs.  Recommends git-lfs and also lists its limitations |

## Software Products
The literature review identified the following products as potential solutions:
* [git-fat][fat]
* [git-media][media]
* [git-bigstore][bigstore]
* [git-sym][sym]
* [git-annex][annex]
* [Git LFS][lfs]

Based on the literature review, Zac Coventry concludes that two software products merit further consideration: [git-annex][annex] and [Git LFS][lfs].  At a conceptual level, both products handle binaries by placing a reference (or _pointer_) to binary files inside of the Git repo and then storing the binaries in a different, centralized location ([Sijbrandij 2015][Sijbrandij], [Kontulainen 2015][Kontulainen]).

### [git-annex][annex]  

#### Pros  
 * Supports multiple remote types and remote services for storing binaries ([git-annex 2016][annex_remote]).
* Software performs well, especially with Mac OS ([GitLab University 2016][gitlab_u]).
* Supported by [GitLab][gitlab] ([Linuxaria 2016][Linuxaria], [GitLab University 2016][gitlab_u]).  

#### Cons
* Little industry support ([GitLab University 2016][gitlab_u]).
* Complicates the Git workflow.  Requires a different different commands than Git. ([GitLab University 2016][gitlab_u], [Linuxaria 2016][Linuxaria]).
* Windows support is mediocre ([GitLab University 2016][gitlab_u]).

#### Cost
The software is free ([git-annex 2016][annex]), but it requires a location to store the binary files.

### [Git LFS][lfs]

#### Pros
* Maintains the Git workflow.  No additional Git-type commands are required after it is set up ([Kontulainen 2015][Kontulainen], [GitLab University 2016][gitlab_u]).
* Supported by GitHub, GitLab and other key players ([Kontulainen 2015][Kontulainen], [GitLab University 2016][gitlab_u], [Linuxaria 2016][Linuxaria]).
* Works easily with multiple operating systems ([Kontulainen 2015][Kontulainen], [GitLab University 2016][gitlab_u], [Linuxaria 2016][Linuxaria]).
* Large scale development effort ([GitLab University 2016][gitlab_u].)
* Scalable cost structure. See _Git LFS Cost_ discussion below.

#### Cons
* May require a custom server implementation to work ([Kontulainen 2015][Kontulainen], [GitHub 2016][github_server]).  See [[# Server Implementation | Server Implementation]] section for details. .  
 * Newer than git-annex and, therefore, not as widely used.  However, this is projected to change [GitLab University 2016][gitlab_u].

#### Cost
Cost is based on both storage and bandwidth use.  Storage and bandwidth use of less than one GB/me is free. Above this threshold users can purchase one or more "datapacks" ($5/mo) which provide an additional 50 GB/mo of bandwidth and storage ([GitHub 2016][lfs_cost]).  

#### Server Implementation Resources
* [GitHub Server Implementations (GitHub 2016)][github_server]
* [SQR-001: Git LFS Architecture Note (Economou et al. 2015)][sqr]
* [Using Git Large File Storage (LFS) for Data Repositories (AURA/LSST 2016)][aura]

## Tradeoffs associated with binary files associated with git repos

### Option 1: Keep binary files insdie of the repository
Integrating binary files into a git repo provides strong data security since, in NREL's case, the data sit behind NREL's firewall and there are at least two copies of the data (i.e., the remote and local *master* branches) in separate locations.  Moreover, this strategy simplifies the management and curation workflows since all data is contained at a single location.  

Storing binary files inside of a git repo carries advantages and disadvantages related to version control performance.  On the positive side, all data (including binary files) is placed under the git version control system.  On the negative side, git version control is not able to graphically display version differences in binary files.  Moreover, storing large and/or frequently modified binary files in a git repo tends to rapidly inflate the size of the repo which slows the performance of the git version control application.   

>Because of the decentralized nature of Git...changes in large binary files cause Git repositories to grow by the size of the file in question every time the file is changed and the change is committed. The growth directly affects the amount of data end users need to retrieve when they need to clone the repository [(Kontulainen 2015)][Kontulainen].

<br>  
> Git can store binary files, but you lose a lot of the functionality when you do so. As an example, if you store an .xlsx file in git, it won't be able to do any intelligent merging of changes to the file, which may undermine the usefulness of storing the file in git.
>
>Git also degrades performance when storing large binary files, because it ends up storing all the historical versions independently and transmitting them all any time you clone the repository. This problem is bad enough that recent versions of git have special large file support to work around the issue [(Popiel 2016)][Popiel]

### Option 2: Keep binary files outside of the repository carries one obvious advantage and several disadvantages.  
The advantage is that the size of the repo is not inflated by large or frequently modifed binary files which means faster performance of the git version control application. The disadvantage is that all data related to the repo is no longer stored in a central location.  This adds complexity to the management and data curation processes and, potentially, decreases data security depending on where and how the data is stored.  A second disadvantage is that the data is no longer indexed within the git version control system.  Even though this system is imperfect for binary files, there may be no better version control option for such files.

### Option 3: Use a dedicated application for binary files
Using a dedicated application (e.g., [git-lfs][lfs] for managing binary files related to a repository would seem to offer the most or all of the advantages of Options 1 and 2 and few of the disadvantages.  In particular, [git-lfs][lfs] appears to be particularly well suited the the USLCI-MS's use case.  However, a March 2017 phone conversation with NREL's enterprise GitHub Administrator, T.J. (Martin) Rowe (TJ.Rowe@nrel.gov) revealed that NREL's GitHub version does not permit git-lfs.  Mr. Rowe's rationale behind not allowing git-lfs is as follows:
* Git was not designed to handle binary files
* Currently the NREL account is not licensed to run git-lfs
* NREL's current GitHub version does not support git-lfs
* Mr. Rowe doesn't want to break NREL's GitHub account for the sake of a small number of users who want to store binaries

However, Mr. Rowe also disclosed that there are others at NREL (e.g., Nick Muerdter; Nick.Muerdter@nrel.gov) who want to use git-lfs for their own data management and/or software development projects.

N.B. The best day to meet with Martin is generally on Thursday

## Option testing  
[[NREL's enterprise GitHub account manager is currently not open to enabling git-lfs on NREL's enterprise version of GitHub|201703 NREL git lfs conversation]].  This creates a quandary of where to story binary files associated with a repository.  Since git-lfs is not an option, the initial strategy was to store all binaries on a Box.com folder entitled, *uslci*.  However this created two new problems: 1) The Box.com url for at least one file did not consistently resolve even though the url was verified as correct by Zac Coventry; 2) Files related to the USLCI-MS were now being stored outside of the USLCI-MS.  The current policy for handling binary files is as follows:
* Admin Repo: Binary files are stored inside of the repository at the filepaths listed below:
  * Non-image binary files: *C:\Users\zcoventr\Documents\GitHub\uslci_mgmt\binaries*
  * Images: *C:\Users\zcoventr\Documents\GitHub\uslci_mgmt\images*
* AIP: Binary files stored at [Box.com/uslci/aip_binaries](aip_binaries)
  * For the time being, AIP binaries were left outside of the repo because of their relatively large file size (*aip_binaries* = 7.8 MB)
* All binary files inside of a repo are set to...

No other repos currently contain binaries. The policy for binary files is likely to change in the future

It is difficult to remove binary files from a repo once they have been committed ([Winslow 2013][winslow]).  Consequently, we will probably need to retire the LCACData repo and start with a fresh repo.

 It is Zac Coventry's opinion that a combination of Options 1 and 2 best fits the USLCI-MS' use case.  Option 3 is not a viable option for the USLCI-MS because NREL's Enterprise GitHub version does not support [git-lfs][lfs]. See [Option 3](#option-3) for details

## Links
This section contains the URLs for the linked text in this page. These URLs are intentionally not rendered when this page is viewed as HTML.  To see the URLs, view this page as a text file or [Markdown][markdown] file.
[annex]: https://git-annex.branchable.com/
[annex_remote]: http://git-annex.branchable.com/special_remotes/
[aura]: https://developer.lsst.io/v/DM-7919/tools/git_lfs.html#using-git-large-file-storage-lfs-for-data-repositories
[bigstore]: https://github.com/lionheart/git-bigstore
[binary_policy]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/File-Conventions-Guide#managing-binary-files-related-to-a-git-repo
[fat]: https://github.com/jedbrown/git-fat
[Feldman]: https://www.jfrog.com/blog/git-lfs/
[github_server]: https://github.com/git-lfs/git-lfs/wiki/Implementations
[gitlab]: https://about.gitlab.com/
[gitlab_u]: https://www.youtube.com/watch?v=DawznUxYDe4
[Kontulainen]: http://blog.deveo.com/storing-large-binary-files-in-git-repositories/
[lfs]: https://git-lfs.github.com/
[lfs_cost]: https://help.github.com/articles/about-storage-and-bandwidth-usage/
[lit_review]: https://github.nrel.gov/acarpent/uslci_mgmt/wiki/Binary-files-and-git-repositories#literature-review
[Linuxaria]: https://linuxaria.com/recensioni/storing-large-binary-files-in-git-repositories
[markdown]: https://daringfireball.net/projects/markdown/  
[media]: https://github.com/alebedev/git-media
[Popiel]: https://www.quora.com/Should-binary-files-be-stored-in-a-Git-repository
[Sijbrandij]: https://about.gitlab.com/2015/02/17/gitlab-annex-solves-the-problem-of-versioning-large-binaries-with-git/
[sqr]: https://sqr-001.lsst.io/
[sym]: https://github.com/cdunn2001/git-sym
[visual_studio]: https://www.visualstudio.com/en-us/docs/git/manage-large-files
[Vorac]: http://softwareengineering.stackexchange.com/questions/312475/optimize-a-git-repo-containing-large-binary-files
[winslow]: https://robinwinslow.uk/2013/06/11/dont-ever-commit-binary-files-to-git/
