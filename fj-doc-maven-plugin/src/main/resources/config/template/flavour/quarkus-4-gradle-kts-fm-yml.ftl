<#import 'flavour-macro.ftl' as fhm>
---
flavour: ${context.flavour}
process:
  - from: flavour/quarkus-3-gradle-kts/settings.gradle.ftl
    to: ${context.projectFolder}/settings.gradle.kts
  - from: flavour/quarkus-3-gradle/gradle.ftl
    to: ${context.projectFolder}/gradle.properties
  - from: flavour/quarkus-4-gradle-kts/build.gradle.ftl
    to: ${context.projectFolder}/build.gradle.kts
  - from: flavour/quarkus-4-gradle/README.ftl
    to: ${context.projectFolder}/README.md
  - from: flavour/quarkus-3-gradle/gitignore.ftl
    to: ${context.projectFolder}/.gitignore
  - from: flavour/quarkus-3/GreetingConfig.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/GreetingConfig.java
  - from: flavour/quarkus-3/GreetingResource.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/GreetingResource.java
  - from: flavour/quarkus-3/GreetingResourceTest.ftl
    to: ${context.projectFolder}/src/test/java/test/<@fhm.toProjectPackageFolder context=context/>/GreetingResourceTest.java
  - from: flavour/quarkus-3/GreetingResourceIT.ftl
    to: ${context.projectFolder}/src/integrationTest/java/test/<@fhm.toProjectPackageFolder context=context/>/GreetingResourceIT.java
  - from: flavour/quarkus-3/DocResourceIT.ftl
    to: ${context.projectFolder}/src/integrationTest/java/test/<@fhm.toProjectPackageFolder context=context/>/DocResourceIT.java
  - from: flavour/quarkus-3/DocResource.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/DocResource.java
  - from: flavour/quarkus-3/application.ftl
    to: ${context.projectFolder}/src/main/resources/application.yml
  - from: flavour/quarkus-3/AppInit.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/AppInit.java
  - from: flavour/quarkus-3/DocResourceTest.ftl
    to: ${context.projectFolder}/src/test/java/test/<@fhm.toProjectPackageFolder context=context/>/DocResourceTest.java
  - from: flavour/quarkus-3/DocHelper.ftl
    to: ${context.projectFolder}/src/main/java/<@fhm.toProjectPackageFolder context=context/>/DocHelper.java
