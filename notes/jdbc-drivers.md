# JDBC drivers

Where to download the JDBC driver of each database.
The jars are **not committed**: most vendor licences forbid redistributing them.

Versions checked on Maven Central on 2026-12-14.

| Database | Maven coordinates | Version I use | Latest stable | Download |
|---|---|---|---|---|
| MySQL 8 / 9 | `com.mysql:mysql-connector-j` | — | 26.10.0 | [jar 26.10.0](https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/26.10.0/mysql-connector-j-26.10.0.jar) · [all versions](https://mvnrepository.com/artifact/com.mysql/mysql-connector-j) |
| Oracle (XE / Free) | `com.oracle.database.jdbc:ojdbc11` | 23.8.0.25.04 | 23.26.4.0.0 | [jar 23.8.0.25.04](https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc11/23.8.0.25.04/ojdbc11-23.8.0.25.04.jar) · [all versions](https://mvnrepository.com/artifact/com.oracle.database.jdbc/ojdbc11) |
| SQL Server | `com.microsoft.sqlserver:mssql-jdbc` | 13.2.1.jre11 | 13.6.3.jre11 | [jar 13.2.1.jre11](https://repo1.maven.org/maven2/com/microsoft/sqlserver/mssql-jdbc/13.2.1.jre11/mssql-jdbc-13.2.1.jre11.jar) · [all versions](https://mvnrepository.com/artifact/com.microsoft.sqlserver/mssql-jdbc) |
| DB2 LUW | `com.ibm.db2:jcc` | 11.5.8.0 (JCC 4.32.28) | 12.1.5.0 | [jar 11.5.8.0](https://repo1.maven.org/maven2/com/ibm/db2/jcc/11.5.8.0/jcc-11.5.8.0.jar) · [all versions](https://mvnrepository.com/artifact/com.ibm.db2/jcc) |
| SAP HANA | `com.sap.cloud.db.jdbc:ngdbc` | 2.27.6 | 2.30.12 | [jar 2.27.6](https://repo1.maven.org/maven2/com/sap/cloud/db/jdbc/ngdbc/2.27.6/ngdbc-2.27.6.jar) · [all versions](https://mvnrepository.com/artifact/com.sap.cloud.db.jdbc/ngdbc) |
| H2 | `com.h2database:h2` | 2.3.232 | 2.5.252 | [jar 2.3.232](https://repo1.maven.org/maven2/com/h2database/h2/2.3.232/h2-2.3.232.jar) · [all versions](https://mvnrepository.com/artifact/com.h2database/h2) |
| SAP MaxDB | — | 7.6.11 (`sapdbc.jar`) | — | Not on Maven Central: take `sapdbc.jar` from a MaxDB install (`<install path>/runtime/jar/sapdbc.jar`) |

## Notes

- **Oracle**: `ojdbc11` targets JDK 11+, `ojdbc17` (same versions) targets JDK 17+.
  `ojdbc11` 23.8.0.25.04 is tested with JDK 17.0.12 LTS (see [`oracle.md`](oracle.md)).
- **SQL Server**: pick the `.jre11` build for JDK 11+. Versions ending in `-preview` are not stable.
- **DB2**: the old `db2jcc4.jar` of a Db2 install is the same driver as `com.ibm.db2:jcc`.
  `java -cp db2jcc4.jar com.ibm.db2.jcc.DB2Jcc -version` prints the JCC version.
- **MySQL**: Connector/J 9.x supports MySQL 8.0 and later; check the release notes before moving to 26.x.

## Maven / Gradle

```xml
<dependency>
  <groupId>com.oracle.database.jdbc</groupId>
  <artifactId>ojdbc11</artifactId>
  <version>23.8.0.25.04</version>
</dependency>
```

```groovy
implementation 'com.oracle.database.jdbc:ojdbc11:23.8.0.25.04'
```

Same pattern for the other coordinates in the table.

Download a single jar from the command line:
```bash
mvn dependency:copy -Dartifact=com.oracle.database.jdbc:ojdbc11:23.8.0.25.04 -DoutputDirectory=.
```
