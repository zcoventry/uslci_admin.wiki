This page provides the rationale behind the USLCI-MS' current [convention for managing binary files][binary_policy].  

For data curation projects which rely on the [git distributed version control system][git_system], the management of binary files presents unique challenges and tradeoffs.  Git was originally designed as a distributed version control tool for human readable (i.e., text) files.  However, the need to somehow accommodate binary files into the git workflow is well documented.  This tension between original design intent and actual use has fostered diverse opinions (e.g. *"Is this really a problem?  Shouldn't software developers just find another place to store their binaries?"*), various management strategies, and multiple software tools.

## Summary
For the USLCI-MS use case, a convention for managing binary files should optimize the following criteria: 
  * Data security (i.e., protection from loss and theft)
  * Workflow simplicity
  * Version control performance

Bearing these criteria in mind, Zac Coventry conducted an [inexhaustive literature review][lit_review] seeking to understand opinions surrounding the issue, identify potential management strategies, and compare software tools intended to mitigate the issue.

The literature review identified four generic strategies for managing binary files related to a git repo:  
  1. Keep binary files outside of the repository
  2. Keep binary files inside of the repository and manage them as if they are text files
  3. Keep binary files inside of the repository and manage them differently than text files
  4. Keep binary files inside of the repository and manage them with a dedicated software application

Each of the four strategies is discussed briefly in the section, [*Strategies for managing binary files associated with git repos*][strategies].

Zac used the literature review findings and his own experience to develop the USLCI-MS' [policy for managing binary files related to a git repo][binary_policy].

## Literature Review
The literature review only documented the most recent and relevant articles, and blog posts relevant to managing binary files associated with a git repo.

### Selected list of reviewed literature
| Publication<br>Date | Author(s) | Title | Summary |
|:----:|:---------:|:------|:---------------------|  
| 11/06/2013 | Robin Winslow | [_Don't ever commit binary files to Git!  Or what to do if you do._][winslow] | Recommends not storing binary files in Git repo and describes a complicated fix for removing binary files from a Git repo |  
|7/28/2015|Ilmari Kontulainen | [Storing large binary files in git repositories][Kontulainen]|<ul><li>Concise review of the most viable options for integrating binary files into a Git workflow</li><li>First recommendation: git-annex because "_it has the largest community and support for various backends_"</li><li>Second recommendation: Git LFS because of its connection with GitHub, its transparency, and its Windows compatibility</li></ul> |
|03/11/2016|Vorac|[Optimize a git repo, containing large binary files][Vorac]|Recommends "_git-lfs or similar tools (git-fat, git-annex, etc.)_"|
|04/20/2016  | Dan Feldman | [If You’re Not Using Git LFS, You’re Already Behind!][Feldman] |Recommends Git LFS, however this author has a vested interest in Git LFS' success since his company's (i.e. Artifactory) software has built-in support for Git LFS.  |
|7/17/2016|Linuxaria|[Update to Storing large binary files in git repositories][Linuxaria]| Updates [Kontulainen]'s original post one year later |
|12/8/2016 | Visual Studio |[Manage and store large files in Git][visual_studio]|Discusses what kinds of files should be stored in Git, strategies for working with large binary files, and git-lfs.  Recommends git-lfs and also lists its limitations |

### Software Products
The literature review identified the following products as potential solutions:
* [git-fat][fat]
* [git-media][media]
* [git-bigstore][bigstore]
* [git-sym][sym]
* [git-annex][annex]
* [Git LFS][lfs]

Based on his initial research, Zac concluded that two software products merited further consideration: [git-annex][annex] and [Git LFS][lfs].  At a conceptual level, both products handle binaries by placing a reference (or *pointer*) to binary files inside of the Git repo and then storing the binaries in a different, centralized location ([Sijbrandij 2015][Sijbrandij], [Kontulainen 2015][Kontulainen]).

#### [git-annex][annex]  

##### Pros  
* Supports multiple remote types and remote services for storing binaries ([git-annex 2016][annex_remote]).
* Software performs well, especially with Mac OS ([GitLab University 2016][gitlab_u]).
* Supported by [GitLab][gitlab] ([Linuxaria 2016][Linuxaria], [GitLab University 2016][gitlab_u]).  

##### Cons
* Little industry support ([GitLab University 2016][gitlab_u]).
* Complicates the Git workflow.  Requires a different different commands than Git. ([GitLab University 2016][gitlab_u], [Linuxaria 2016][Linuxaria]).
* Windows support is mediocre ([GitLab University 2016][gitlab_u]).

##### Cost
The software is free ([git-annex 2016][annex]), but it requires a location to store the binary files.

#### [Git LFS][lfs]

##### Pros
* Maintains the Git workflow.  No additional Git-type commands are required after it is set up ([Kontulainen 2015][Kontulainen], [GitLab University 2016][gitlab_u]).
* Supported by GitHub, GitLab and other key players ([Kontulainen 2015][Kontulainen], [GitLab University 2016][gitlab_u], [Linuxaria 2016][Linuxaria]).
* Works easily with multiple operating systems ([Kontulainen 2015][Kontulainen], [GitLab University 2016][gitlab_u], [Linuxaria 2016][Linuxaria]).
* Large scale development effort ([GitLab University 2016][gitlab_u].)
* Scalable cost structure. See _Git LFS Cost_ discussion below.

##### Cons
* May require a custom server implementation to work ([Kontulainen 2015][Kontulainen], [GitHub 2016][github_server]).  See [[# Server Implementation | Server Implementation]] section for details. .  
 * Newer than git-annex and, therefore, not as widely used.  However, this is projected to change [GitLab University 2016][gitlab_u].

##### Cost
Cost is based on both storage and bandwidth use.  Storage and bandwidth use of less than one GB/me is free. Above this threshold users can purchase one or more "datapacks" ($5/mo) which provide an additional 50 GB/mo of bandwidth and storage ([GitHub 2016][lfs_cost]).  

##### Server Implementation Resources
* [GitHub Server Implementations (GitHub 2016)][github_server]
* [SQR-001: Git LFS Architecture Note (Economou et al. 2015)][sqr]
* [Using Git Large File Storage (LFS) for Data Repositories (AURA/LSST 2016)][aura]

### Strategies for managing binary files associated with git repos

#### Option 1: Keep binary files outside of the repository
The advantage of this option is performance since git runs faster on smaller repositories.

The disadvantages of this option are:
  * Complexity: Keeping binary files in a separate location complicates the project management/development workflow.
  * Security: Keeping binary files in a separate location potentially decreases data security depending on where and how the data is stored.
  * Poor versioning: Binary files' version history may be compromised (or lost altogether) since they are not indexed within the git version control system.

#### Option 2: Keep binary files inside of the repository and manage them as if they are text files
The advantages of this option are:
* Security: All data (i.e., text files + binary files) are stored in a single location.
* Simplicity.  No changes are required in the project management workflow.  
* Comprehensive versioning: All files (including binaries) are indexed with the git version control system

The disadvantages of this option are:
* Version control limitation: In most cases git is not able to graphically display version differences for binary files.
* Poor performance: The git application may run slowly if binary files asymmetrically increase the size of the repo.

>Because of the decentralized nature of Git...changes in large binary files cause Git repositories to grow by the size of the file in question every time the file is changed and the change is committed. The growth directly affects the amount of data end users need to retrieve when they need to clone the repository [(Kontulainen 2015)][Kontulainen].

<br>  
> Git can store binary files, but you lose a lot of the functionality when you do so. As an example, if you store an .xlsx file in git, it won't be able to do any intelligent merging of changes to the file, which may undermine the usefulness of storing the file in git.
>
>Git also degrades performance when storing large binary files, because it ends up storing all the historical versions independently and transmitting them all any time you clone the repository. This problem is bad enough that recent versions of git have special large file support to work around the issue [(Popiel 2016)][Popiel]

#### Option 3: Keep binary files inside of the repository and manage them differently than text files
The advantages of this option are:
* Security: All data (i.e., text files + binary files) are stored in a single location.
* Simplicity.  Few changes are required in the project management workflow. 
Strong versioning: All files (except those intentionally excluded) are indexed with the git version control system

The disadvantages of this option are:
* Complexity: This workflow is slightly more complex than Option 2
* Performance: The git application may run slowly if binary files asymmetrically increase the size of the repo.
* Reduced control: Git contains functionality for [ignoring certain file types][git_ignore] or preventing them from being updated ([FALLENGAMER 2011][fallengamer], [Partzsch 2015][partzsch] ).   However, this functionality may not be sufficient if binary files are frequently modified.
* Version control limitation: In most cases git is not able to graphically display version differences for binary files.

#### Option 4: Keep binary files inside of the repository and manage them with a dedicated software application
The advantages of this option are:
  * Security: All data (i.e., text files + binary files) are stored in a single location.
  * Simplicity.  Few changes are required in the project management workflow.  
  * Comprehensive versioning: All files (including binaries) are indexed with the git version control system
  * Performance: The presence of binary files does not appreciably affect git performance

The disadvantages of this option are:
  * Complexity: Adding another software application to the development stack creates a minor increase in complexity
  * Version control limitation: In most cases git is not able to graphically display version differences for binary files.

[Ggit-lfs][lfs] and [git-annex][annex] are two examples of software applications intended to ease the burden of managing binary files.

## Findings

### Why not use git-lfs?
Based on the literature review and personal experience, it is Zac Coventry's opinion that Option 4 is the best option for managing binary files related to the USLCI-MS.  In particular, [git-lfs][lfs] appears to be particularly well suited the the USLCI-MS's use case due to its deep integration with GitHub.  However, a March 2017 phone conversation with NREL's enterprise GitHub Administrator, T.J. (Martin) Rowe (TJ.Rowe@nrel.gov) revealed that NREL's GitHub version does not permit git-lfs now will this functionality be added in the foreseeable future.  Mr. Rowe's rationale behind not allowing git-lfs is as follows:
* Git was not designed to handle binary files
* Currently the NREL account is not licensed to run git-lfs
* NREL's current GitHub version does not support git-lfs
* Mr. Rowe doesn't want to break NREL's GitHub account for the sake of a small number of users who want to store binaries

Mr. Rowe also disclosed that there are others at NREL (e.g., Nick Muerdter; Nick.Muerdter@nrel.gov) who want to use git-lfs for their own data management and/or software development projects.

N.B. The best day to meet with Martin is generally on Thursday

### Reconsidering Options 2 and 3
Since git-lfs is not a viable option, Zac Coventry developed a binary file management strategy around Options 2 and 3.  Specifically, Option 2 is used for small binary files that are infrequently updated.  Examples of such files would be icons, logos, and images used to enhance the USLCI-MS' look and feel.

Option 3 is used for all other binary files such as openLCA databases (.zolca), Microsoft Office files (.docx; .xlsx; etc.), etc.  These binaries are stored inside of a Box.com folder entitled, *uslci*.  This approach has worked well although occasionally a Box.com url for one of the stored binaries fails to resolve and the file must be retrieved manually.

However this created two new problems: 1) The Box.com url for at least one file did not consistently resolve even though the url was verified as correct by Zac Coventry; 2) Files related to the USLCI-MS were now being stored outside of the USLCI-MS.  The current policy for handling binary files is as follows:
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
