# Spark 2 to 3 Migration - Codebase Analysis

## Project Overview
- **Language**: Scala 2.11.6
- **Current Spark Version**: 2.0.0
- **Target Spark Version**: 3.0.x
- **Build Tool**: Maven
- **Test Framework**: ScalaTest

## Key Files Analyzed

### Main Application Files
1. **ProcessData.scala** - Main ETL processing logic
   - Uses SparkSession, DataFrame, Dataset APIs
   - Heavy use of SQL functions and transformations
   - Custom UDFs for data processing
   - Avro format for data persistence

2. **LoadToHive.scala** - Hive integration utilities
   - DataFrame operations for upsert functionality
   - Hive table operations

3. **HiveSetup.scala** - Hive table setup
4. **DemoRunner.scala** - Demo execution
5. **Constants.scala** - Configuration constants

### Test Files
1. **ProcessDataTest.scala** - Unit tests for main processing logic
2. **SparkTestUtils.scala** - Test utilities

## Spark API Usage Patterns Found

### DataFrame/Dataset APIs
- Extensive use of `DataFrame` and `Dataset[Row]`
- SQL functions: `count`, `sum`, `max`, `min`, `desc`, `asc`
- String functions: `substring_index`, `split`, `concat`
- Column operations and transformations
- `groupBy`, `agg`, `filter`, `select`, `withColumn`
- `cache()` and `unpersist()` for memory management

### SparkSession Usage
- Standard SparkSession creation pattern
- Configuration: `spark.sql.crossJoin.enabled = true`
- Local mode configuration for development

### Data Sources
- CSV reading with schema inference
- Avro format for output (using Databricks spark-avro)
- Hive integration

### UDFs and Custom Functions
- Custom UDF definitions using `udf()` function
- Date/time processing with Joda Time
- Email validation and cleaning logic

## Dependencies Analysis

### Current Dependencies (pom.xml)
- `spark-core_2.11:2.0.0`
- `spark-sql_2.11:2.0.0`
- `spark-hive_2.11:2.0.0`
- `spark-avro_2.11:3.1.0` (Databricks)
- `scala-library:2.11.6`
- `scalatest_2.11:2.2.5`
- `joda-time` (implicit dependency)

### Build Issues Identified
- Java 21 compatibility issues with Scala 2.11.6
- Old Maven Scala plugin version
- Deprecated repository URLs

## Migration Impact Assessment

### High Impact Changes Required
1. **Scala Version Upgrade**: 2.11.6 → 2.12.x (required for Spark 3.0)
2. **Spark Dependencies**: 2.0.0 → 3.0.x
3. **Avro Integration**: Databricks spark-avro → built-in Spark 3.0 Avro
4. **Calendar System**: Potential date/time behavior changes
5. **Build Configuration**: Maven plugin updates

### Medium Impact Changes
1. **API Deprecations**: Some DataFrame APIs may be deprecated
2. **Configuration Changes**: Spark SQL configuration updates
3. **Test Framework**: ScalaTest version compatibility

### Low Impact Changes
1. **Import Statements**: Minor import path changes
2. **Function Names**: Case sensitivity changes

## Test Coverage Analysis
- Good test coverage for core business logic
- Unit tests for all major functions
- DataFrame comparison utilities
- Test data in resources folder

## Next Steps for Migration
1. Update build configuration (Maven, Scala, Java compatibility)
2. Upgrade Spark dependencies to 3.0.x
3. Update Scala version to 2.12.x
4. Apply automated fixes for API changes
5. Manual fixes for semantic changes
6. Update test dependencies
7. Verify functionality with updated dependencies