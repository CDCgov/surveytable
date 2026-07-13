## R CMD check results

0 errors ✔ | 0 warnings ✔ | 3 notes ✖

Duration: 4m 2.9s

❯ checking CRAN incoming feasibility ... [29s] NOTE
  Maintainer: 'Alex Strashny <alex.strashny@gmail.com>'

## Note 1
  
  Reading CITATION file fails with
    there is no package called 'surveytable'
  when package is not installed.

### Response

When the package *is* installed, there is no issue. 

## Note 2
  
  Found the following (possibly) invalid URLs:
    URL: https://ftp.cdc.gov/pub/Health_Statistics/NCHS/Dataset_Documentation/NAMCS/doc2019-508.pdf
      From: man/namcs2019sv.Rd
      Status: 404
      Message: Not Found
    URL: https://ftp.cdc.gov/pub/Health_Statistics/NCHS/Dataset_Documentation/NAMCS/sas/nam19for.txt
      From: man/namcs2019sv.Rd
      Status: 404
      Message: Not Found
    URL: https://ftp.cdc.gov/pub/Health_Statistics/NCHS/Dataset_Documentation/NAMCS/sas/namcs2019_sas.zip
      From: man/namcs2019sv.Rd
      Status: 404
      Message: Not Found
    URL: https://ftp.cdc.gov/pub/Health_Statistics/NCHS/Dataset_Documentation/NAMCS/sas/readme2019-sas.txt
      From: man/namcs2019sv.Rd
      Status: 404
      Message: Not Found
  
  Found the following (possibly) invalid DOIs:
    DOI: 10.15620/cdc:124368
      From: DESCRIPTION
            man/surveytable-package.Rd
      Status: Error
      Message: libcurl error code 35:
      	schannel: next InitializeSecurityContext failed: CRYPT_E_NO_REVOCATION_CHECK (0x80092012) - The revocation function was unable to check revocation for the certificate.
    DOI: 10.18637/jss.v009.i08
      From: DESCRIPTION
            man/surveytable-package.Rd
      Status: Error
      Message: libcurl error code 35:
      	schannel: next InitializeSecurityContext failed: CRYPT_E_NO_REVOCATION_CHECK (0x80092012) - The revocation function was unable to check revocation for the certificate.
    DOI: 10.32614/CRAN.package.surveytable
      From: inst/CITATION
      Status: Error
      Message: libcurl error code 35:
      	schannel: next InitializeSecurityContext failed: CRYPT_E_NO_REVOCATION_CHECK (0x80092012) - The revocation function was unable to check revocation for the certificate.

### Response

The flagged DOIs are valid.

## Note 3

❯ checking for future file timestamps ... NOTE
  unable to verify current time

❯ checking sizes of PDF files under 'inst/doc' ... NOTE
  Unable to find GhostScript executable to run checks on size reduction
  
### Response

No problem here.
