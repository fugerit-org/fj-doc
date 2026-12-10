<#import 'flavour-macro.ftl' as fhm>
---
flavour: ${context.flavour}
process:
  - from: flavour/quarkus-4/pom.ftl
    to: ${context.projectFolder}/pom.xml
  - from: flavour/quarkus-4/README.ftl
    to: ${context.projectFolder}/README.md
  - from: flavour/quarkus-3/gitignore.ftl
    to: ${context.projectFolder}/.gitignore
  - from: flavour/quarkus-3/GreetingConfig.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/GreetingConfig.java
  - from: flavour/quarkus-3/GreetingResource.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/GreetingResource.java
  - from: flavour/quarkus-3/GreetingResourceTest.ftl
    to: ${context.projectFolder}/src/test/java/test/<@fhm.toProjectPackageFolder context=context/>/GreetingResourceTest.java
  - from: flavour/quarkus-3/GreetingResourceIT.ftl
    to: ${context.projectFolder}/src/test/java/test/<@fhm.toProjectPackageFolder context=context/>/GreetingResourceIT.java
  - from: flavour/quarkus-3/DocResourceIT.ftl
    to: ${context.projectFolder}/src/test/java/test/<@fhm.toProjectPackageFolder context=context/>/DocResourceIT.java
  - from: flavour/quarkus-3/DocResource.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/DocResource.java
  - from: flavour/quarkus-3-properties/application.ftl
    to: ${context.projectFolder}/src/main/resources/application.properties
  - from: flavour/quarkus-3/AppInit.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/AppInit.java
  - from: flavour/quarkus-3/DocResourceTest.ftl
    to: ${context.projectFolder}/src/test/java/test/<@fhm.toProjectPackageFolder context=context/>/DocResourceTest.java
  - from: flavour/quarkus-3/DocHelper.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/DocHelper.java
