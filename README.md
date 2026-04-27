# Project contains infos to setup the dev environment for Verzollung Team make developers
Here you find information how to use docker for your work and how to setup your windows pc and checkout all the repos.

## Docker environment for the Verzollungs micro services 

This projects contains the docker environment for all the Verzollungs applications.

## Stack
  - Kafka (incl. zookeepter)
  - Postgres DB for all Verzollung microservices were createt at 
    first start. It initializes the Postgres DBs and rw/ro Roles for 
     - Ident (inventory and cclearance-assist)
     - ITMATT+ Generator (connect)
     - EVD

    The DB init scripts you will find in the folder [init-verzollung-db/*](https://gitit.post.ch/projects/IDENT/repos/verzollung-dev-infra/browse/init-verzollung-db)
---
Development Tools 
  - Conduktor Platform (a Kafka explorer) [localhost:9080](http://localhost:9080/)


## Run
```
docker compose up -d
```

## Stop
```
docker compose stop
```

## Remove everything (data will be lost)
```
docker compose down
```

---
# Setup development environment for Verzollung Team Make and for all applications ident, itmatt+ (connect) and evd

- Hope the repo names won't change to often and when they hopefully get adjusted here.
- You have to configure bitbucket if you want to use the commands below to use your public ssh key.
  (you have to generate one and configure your ssh client. google or ask Andres)
- make sure you configured git with your email, your name and long paths true. see devplat git installation.

## Install needed dev tools

Install these by hand or with winget (recommended for easier updating it)

- make sure that you have admin rights on your machine.
- intellij
- jdk17+ ~
- maven ~
- nvm (node/npm) ~
- docker desktop
- git ~
- px proxy
- sql tool (intellij, pgAdmin)
- python and robot (testing)
- SoapUI (opt)
- notepad++ (opt)
- cmder (opt)
- kdiff (opt)
- PowerToys (opt)
- draw.io (opt)

~ make sure is in the path

Here some 
```
winget install -e --id JetBrains.Toolbox
winget install -e --id EclipseAdoptium.Temurin.17.JDK
winget install -e --id Git.Git
winget install -e --id Python.Python.3.12
winget install -e --id CoreyButler.NVMforWindows
winget install -e --id Notepad++.Notepad++
winget install -e --id JGraph.Draw
```
Hint: You can search for the newest version of a packacke with
```
winget search --id Python.Python
```
to update the packages use 
```
winget update ...
```


## Clone Verzollung infrastructure projects and forks for aws, k8s and kafka adjusments


Probably you want to organize them in a folder like 'verzollung-infra'
```
git clone ssh://git@gitit.post.ch:7999/vtmake/verzollung-dev-infra.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-awsm01cn0001-resources.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-awsm01cp0001-resources.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-eks-int-m01cn0001.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-eks-prod-m01cp0001.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-strm-resources-gandalf-int.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-strm-resources-gandalf-prod.git
git clone ssh://git@gitit.post.ch:7999/vtmake/fork-terraform-vault-config.git
```

## Clone Ident repos

### Infra
Probably you want to organize them in a folder like 'ident-infra'
```
git clone ssh://git@gitit.post.ch:7999/aws/awsm01ln0010-resources.git
git clone ssh://git@gitit.post.ch:7999/aws/awsm01lp0010-resources.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-aws-test.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-aws-int.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-aws-prod.git
git clone ssh://git@gitit.post.ch:7999/ident/cclearance-assist-kustomize.git
git clone ssh://git@gitit.post.ch:7999/ident/cclearance-kustomize.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-inventory-kustomize.git
```

### APIs
Probably you want to organize them in a folder like 'ident-apis'
```
git clone ssh://git@gitit.post.ch:7999/ident/customs-clearance-rest-api.git
git clone ssh://git@gitit.post.ch:7999/ident/customs-clearance-stream-api.git
git clone ssh://git@gitit.post.ch:7999/ident/customs-export-clearance-rest-api.git
git clone ssh://git@gitit.post.ch:7999/ident/customs-export-clearance-stream-api.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-inventory-state-shared-stream-api.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-inventory-state-stream-api.git
```

## microservices

Probably you want to organize them in a folder like 'ident'
```
git clone ssh://git@gitit.post.ch:7999/ident/ident-cclearance.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-cclearance-assist.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-inventory.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-manual-clearance.git
git clone ssh://git@gitit.post.ch:7999/ident/ident-db-cleanup.git
git clone ssh://git@gitit.post.ch:7999/ident/assistemulator.git
```

## Clone ITMATT+ (connect) repos
### Infra
Probably you want to organize them in a folder like 'connect-infra'
```
git clone ssh://git@gitit.post.ch:7999/aws/awsm01ln0046-resources.git
git clone ssh://git@gitit.post.ch:7999/aws/awsm01lp0046-resources.git
git clone ssh://git@gitit.post.ch:7999/connect/connect-aws-test.git
git clone ssh://git@gitit.post.ch:7999/connect/connect-aws-int.git
git clone ssh://git@gitit.post.ch:7999/connect/connect-aws-prod.git
```

## APIs
Probably you want to organize them in a folder like 'connect-apis'
```
ssh://git@gitit.post.ch:7999/connect/inbound-customs-estimation-stream-api.git
ssh://git@gitit.post.ch:7999/connect/itmattplus-stream-api.git
```

## microservices
Probably you want to organize them in a folder like 'connect'
```
ssh://git@gitit.post.ch:7999/connect/connect-vms.git
ssh://git@gitit.post.ch:7999/connect/connect-ml.git
ssh://git@gitit.post.ch:7999/connect/connect-db-init.git
ssh://git@gitit.post.ch:7999/connect/connect-db-cleanup.git
```


## Clone EVD repos
### Infra
Probably you want to organize them in a folder like 'evd-infra'

ccd (deprecated)
```
git clone ssh://git@gitit.post.ch:7999/aws/awsm01ln0049-resources.git
git clone ssh://git@gitit.post.ch:7999/aws/awsm01lp0049-resources.git
git clone ssh://git@gitit.post.ch:7999/elfa/ccd-aws-test.git
git clone ssh://git@gitit.post.ch:7999/elfa/ccd-aws-int.git
git clone ssh://git@gitit.post.ch:7999/elfa/ccd-aws-prod.git
```

evd (new)
```
git clone ssh://git@gitit.post.ch:7999/aws/awsm01ln0110-resources.git
git clone ssh://git@gitit.post.ch:7999/aws/awsm01lp0110-resources.git
git clone ssh://git@gitit.post.ch:7999/elfa/evd-aws-test.git
git clone ssh://git@gitit.post.ch:7999/elfa/evd-aws-int.git
git clone ssh://git@gitit.post.ch:7999/elfa/evd-aws-prod.git
```

### APIs

Probably you want to organize them in a folder like 'evd-apis'
```
git clone ssh://git@gitit.post.ch:7999/elfa/customs-clearance-document-rest-api.git
git clone ssh://git@gitit.post.ch:7999/elfa/customs-office-document-rest-api.git
```

### microservices
Probably you want to organize them in a folder like 'evd'
```
git clone ssh://git@gitit.post.ch:7999/elfa/customs-clearance-document.git
git clone ssh://git@gitit.post.ch:7999/elfa/evd.git
git clone ssh://git@gitit.post.ch:7999/elfa/evd-database.git
git clone ssh://git@gitit.post.ch:7999/elfa/evd-db-init.git

```

### on-prem (deprecated)
Probably you want to organize them in a folder like 'evd-on-prem'
```
git clone ssh://git@gitit.post.ch:7999/elfa/ehr.git
```
