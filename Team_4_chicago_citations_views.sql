CREATE DATABASE  IF NOT EXISTS `chicago_citations` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `chicago_citations`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: chicago_citations
-- ------------------------------------------------------
-- Server version	8.1.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `citation_fine_at_locations`
--

DROP TABLE IF EXISTS `citation_fine_at_locations`;
/*!50001 DROP VIEW IF EXISTS `citation_fine_at_locations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `citation_fine_at_locations` AS SELECT 
 1 AS `violation_description`,
 1 AS `base_fine`,
 1 AS `elevated_fine`,
 1 AS `violation_location`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `common_vehicle_violations`
--

DROP TABLE IF EXISTS `common_vehicle_violations`;
/*!50001 DROP VIEW IF EXISTS `common_vehicle_violations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `common_vehicle_violations` AS SELECT 
 1 AS `violation_ID`,
 1 AS `make_ID`,
 1 AS `vehicle_make`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `cpd_citations`
--

DROP TABLE IF EXISTS `cpd_citations`;
/*!50001 DROP VIEW IF EXISTS `cpd_citations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `cpd_citations` AS SELECT 
 1 AS `issuer_ID`,
 1 AS `unit`,
 1 AS `officer`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `num_violations_per_make`
--

DROP TABLE IF EXISTS `num_violations_per_make`;
/*!50001 DROP VIEW IF EXISTS `num_violations_per_make`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `num_violations_per_make` AS SELECT 
 1 AS `COUNT(make_ID)`,
 1 AS `make_ID`,
 1 AS `vehicle_make`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `repeat_officer_citations`
--

DROP TABLE IF EXISTS `repeat_officer_citations`;
/*!50001 DROP VIEW IF EXISTS `repeat_officer_citations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `repeat_officer_citations` AS SELECT 
 1 AS `officer`,
 1 AS `num_citations_given`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_num_violations`
--

DROP TABLE IF EXISTS `total_num_violations`;
/*!50001 DROP VIEW IF EXISTS `total_num_violations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_num_violations` AS SELECT 
 1 AS `num_violations`,
 1 AS `violation_description`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `unpaid_fines`
--

DROP TABLE IF EXISTS `unpaid_fines`;
/*!50001 DROP VIEW IF EXISTS `unpaid_fines`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `unpaid_fines` AS SELECT 
 1 AS `fine_id`,
 1 AS `current_due`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `unpaid_violations`
--

DROP TABLE IF EXISTS `unpaid_violations`;
/*!50001 DROP VIEW IF EXISTS `unpaid_violations`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `unpaid_violations` AS SELECT 
 1 AS `violation_description`,
 1 AS `num_unpaid`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `citation_fine_at_locations`
--

/*!50001 DROP VIEW IF EXISTS `citation_fine_at_locations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `citation_fine_at_locations` AS select `violation_type`.`violation_description` AS `violation_description`,`fines`.`base_fine` AS `base_fine`,`fines`.`elevated_fine` AS `elevated_fine`,`locations`.`violation_location` AS `violation_location` from (((`citations` join `locations` on((`citations`.`location_ID` = `locations`.`location_ID`))) join `violation_type` on((`citations`.`violation_type_ID` = `violation_type`.`violation_type_ID`))) join `fines` on((`citations`.`fine_ID` = `fines`.`fine_ID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `common_vehicle_violations`
--

/*!50001 DROP VIEW IF EXISTS `common_vehicle_violations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `common_vehicle_violations` AS select `vehicle_violations`.`violation_ID` AS `violation_ID`,`vehicle_violations`.`make_ID` AS `make_ID`,`vehicle_makes`.`vehicle_make` AS `vehicle_make` from (`vehicle_violations` join `vehicle_makes` on((`vehicle_violations`.`make_ID` = `vehicle_makes`.`make_ID`))) order by `vehicle_violations`.`make_ID` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `cpd_citations`
--

/*!50001 DROP VIEW IF EXISTS `cpd_citations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `cpd_citations` AS select `issuers`.`issuer_ID` AS `issuer_ID`,`issuers`.`unit` AS `unit`,`issuers`.`officer` AS `officer` from (`citations` join `issuers` on((`citations`.`location_ID` = `issuers`.`location_ID`))) where (`issuers`.`unit_description` = 'CPD') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `num_violations_per_make`
--

/*!50001 DROP VIEW IF EXISTS `num_violations_per_make`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `num_violations_per_make` AS select count(`vehicle_makes`.`make_ID`) AS `COUNT(make_ID)`,`vehicle_makes`.`make_ID` AS `make_ID`,`vehicle_makes`.`vehicle_make` AS `vehicle_make` from (`vehicle_makes` join `vehicle_violations` on((`vehicle_makes`.`make_ID` = `vehicle_violations`.`make_ID`))) group by `vehicle_makes`.`make_ID`,`vehicle_makes`.`vehicle_make` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `repeat_officer_citations`
--

/*!50001 DROP VIEW IF EXISTS `repeat_officer_citations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `repeat_officer_citations` AS select `issuers`.`officer` AS `officer`,count(`issuers`.`officer`) AS `num_citations_given` from `issuers` where `issuers`.`officer` in (select `issuers`.`officer` from `issuers` where ((`issuers`.`officer` = 'SPEED') or (`issuers`.`officer` = 'CNDT'))) is false group by `issuers`.`officer` having (`num_citations_given` > 1) order by `num_citations_given` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_num_violations`
--

/*!50001 DROP VIEW IF EXISTS `total_num_violations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `total_num_violations` AS select count(`citations`.`violation_type_ID`) AS `num_violations`,`violation_type`.`violation_description` AS `violation_description` from (`citations` join `violation_type` on((`citations`.`violation_type_ID` = `violation_type`.`violation_type_ID`))) group by `citations`.`violation_type_ID`,`violation_type`.`violation_description` order by `num_violations` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `unpaid_fines`
--

/*!50001 DROP VIEW IF EXISTS `unpaid_fines`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `unpaid_fines` AS select `money_due`.`fine_ID` AS `fine_id`,`money_due`.`current_due` AS `current_due` from `money_due` where (`money_due`.`current_due` > 0) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `unpaid_violations`
--

/*!50001 DROP VIEW IF EXISTS `unpaid_violations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `unpaid_violations` AS select `violation_type`.`violation_description` AS `violation_description`,count(`violation_type`.`violation_type_ID`) AS `num_unpaid` from ((`violation_type` join `citations` on((`violation_type`.`violation_type_ID` = `citations`.`violation_type_ID`))) join `money_due` on((`citations`.`fine_ID` = `money_due`.`fine_ID`))) where (`money_due`.`current_due` > 0) group by `violation_type`.`violation_description`,`violation_type`.`violation_type_ID` order by `num_unpaid` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-12-09 18:09:33
