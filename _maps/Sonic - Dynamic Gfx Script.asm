; ---------------------------------------------------------------------------
; Uncompressed graphics loading array for Sonic
; ---------------------------------------------------------------------------
SonicDynPLC_internal:	mappingsTable
	mappingsTableEntry.w	SonPLC_Null
	mappingsTableEntry.w	SonPLC_Stand
	mappingsTableEntry.w	SonPLC_Wait1
	mappingsTableEntry.w	SonPLC_Wait2
	mappingsTableEntry.w	SonPLC_Wait3
	mappingsTableEntry.w	SonPLC_LookUp
	mappingsTableEntry.w	SonPLC_Walk11
	mappingsTableEntry.w	SonPLC_Walk12
	mappingsTableEntry.w	SonPLC_Walk13
	mappingsTableEntry.w	SonPLC_Walk14
	mappingsTableEntry.w	SonPLC_Walk15
	mappingsTableEntry.w	SonPLC_Walk16
	mappingsTableEntry.w	SonPLC_Walk21
	mappingsTableEntry.w	SonPLC_Walk22
	mappingsTableEntry.w	SonPLC_Walk23
	mappingsTableEntry.w	SonPLC_Walk24
	mappingsTableEntry.w	SonPLC_Walk25
	mappingsTableEntry.w	SonPLC_Walk26
	mappingsTableEntry.w	SonPLC_Walk31
	mappingsTableEntry.w	SonPLC_Walk32
	mappingsTableEntry.w	SonPLC_Walk33
	mappingsTableEntry.w	SonPLC_Walk34
	mappingsTableEntry.w	SonPLC_Walk35
	mappingsTableEntry.w	SonPLC_Walk36
	mappingsTableEntry.w	SonPLC_Walk41
	mappingsTableEntry.w	SonPLC_Walk42
	mappingsTableEntry.w	SonPLC_Walk43
	mappingsTableEntry.w	SonPLC_Walk44
	mappingsTableEntry.w	SonPLC_Walk45
	mappingsTableEntry.w	SonPLC_Walk46
	mappingsTableEntry.w	SonPLC_Run11
	mappingsTableEntry.w	SonPLC_Run12
	mappingsTableEntry.w	SonPLC_Run13
	mappingsTableEntry.w	SonPLC_Run14
	mappingsTableEntry.w	SonPLC_Run21
	mappingsTableEntry.w	SonPLC_Run22
	mappingsTableEntry.w	SonPLC_Run23
	mappingsTableEntry.w	SonPLC_Run24
	mappingsTableEntry.w	SonPLC_Run31
	mappingsTableEntry.w	SonPLC_Run32
	mappingsTableEntry.w	SonPLC_Run33
	mappingsTableEntry.w	SonPLC_Run34
	mappingsTableEntry.w	SonPLC_Run41
	mappingsTableEntry.w	SonPLC_Run42
	mappingsTableEntry.w	SonPLC_Run43
	mappingsTableEntry.w	SonPLC_Run44
	mappingsTableEntry.w	SonPLC_Roll1
	mappingsTableEntry.w	SonPLC_Roll2
	mappingsTableEntry.w	SonPLC_Roll3
	mappingsTableEntry.w	SonPLC_Roll4
	mappingsTableEntry.w	SonPLC_Roll5
	mappingsTableEntry.w	SonPLC_Warp1
	mappingsTableEntry.w	SonPLC_Warp2
	mappingsTableEntry.w	SonPLC_Warp3
	mappingsTableEntry.w	SonPLC_Warp4
	mappingsTableEntry.w	SonPLC_Stop1
	mappingsTableEntry.w	SonPLC_Stop2
	mappingsTableEntry.w	SonPLC_Duck
	mappingsTableEntry.w	SonPLC_Balance1
	mappingsTableEntry.w	SonPLC_Balance2
	mappingsTableEntry.w	SonPLC_Float1
	mappingsTableEntry.w	SonPLC_Float2
	mappingsTableEntry.w	SonPLC_Float3
	mappingsTableEntry.w	SonPLC_Float4
	mappingsTableEntry.w	SonPLC_Spring
	mappingsTableEntry.w	SonPLC_Hang1
	mappingsTableEntry.w	SonPLC_Hang2
	mappingsTableEntry.w	SonPLC_Leap1
	mappingsTableEntry.w	SonPLC_Leap2
	mappingsTableEntry.w	SonPLC_Push1
	mappingsTableEntry.w	SonPLC_Push2
	mappingsTableEntry.w	SonPLC_Push3
	mappingsTableEntry.w	SonPLC_Push4
	mappingsTableEntry.w	SonPLC_Surf
	mappingsTableEntry.w	SonPLC_BubStand
	mappingsTableEntry.w	SonPLC_Death
	mappingsTableEntry.w	SonPLC_Drown
	mappingsTableEntry.w	SonPLC_Burnt
	mappingsTableEntry.w	SonPLC_Shrink1
	mappingsTableEntry.w	SonPLC_Shrink2
	mappingsTableEntry.w	SonPLC_Shrink3
	mappingsTableEntry.w	SonPLC_Shrink4
	mappingsTableEntry.w	SonPLC_Shrink5
	mappingsTableEntry.w	SonPLC_Float1
	mappingsTableEntry.w	SonPLC_Float3
	mappingsTableEntry.w	SonPLC_Injury
	mappingsTableEntry.w	SonPLC_GetAir
	mappingsTableEntry.w	SonPLC_WaterSlide

SonPLC_Null:	dplcHeader
SonPLC_Null_End

SonPLC_Stand:	dplcHeader
	dplcEntry	1, 1290
	dplcEntry	1, 1289
	dplcEntry	2, 1291
	dplcEntry	1, 1295
	dplcEntry	1, 1293
	dplcEntry	1, 1297
	dplcEntry	1, 1294
	dplcEntry	1, 1296
	dplcEntry	3, 9
	dplcEntry	3, 1298
	dplcEntry	2, 15
SonPLC_Stand_End

SonPLC_Wait1:	dplcHeader
	dplcEntry	1, 17
	dplcEntry	1, 1305
	dplcEntry	1, 1301
	dplcEntry	1, 1303
	dplcEntry	1, 1302
	dplcEntry	1, 1304
	dplcEntry	1, 1306
	dplcEntry	1, 1309
	dplcEntry	1, 1307
	dplcEntry	1, 1310
	dplcEntry	1, 1308
	dplcEntry	1, 1311
	dplcEntry	1, 1313
	dplcEntry	1, 1312
	dplcEntry	1, 1314
SonPLC_Wait1_End

SonPLC_Wait2:	dplcHeader
	dplcEntry	1, 1316
	dplcEntry	1, 1318
	dplcEntry	1, 1315
	dplcEntry	1, 1319
	dplcEntry	1, 1317
	dplcEntry	2, 1320
	dplcEntry	1, 24
	dplcEntry	1, 1322
	dplcEntry	1, 1324
	dplcEntry	1, 1323
	dplcEntry	4, 1325
SonPLC_Wait2_End

SonPLC_Wait3:	dplcHeader
	dplcEntry	1, 1331
	dplcEntry	1, 1334
	dplcEntry	1, 1330
	dplcEntry	1, 1333
	dplcEntry	1, 1329
	dplcEntry	1, 1332
	dplcEntry	1, 1335
	dplcEntry	1, 24
	dplcEntry	1, 1336
	dplcEntry	1, 1338
	dplcEntry	1, 1337
	dplcEntry	1, 1339
	dplcEntry	3, 38
SonPLC_Wait3_End

SonPLC_LookUp:	dplcHeader
	dplcEntry	2, 1342
	dplcEntry	1, 1346
	dplcEntry	1, 1340
	dplcEntry	1, 1344
	dplcEntry	1, 1347
	dplcEntry	1, 1341
	dplcEntry	1, 1345
	dplcEntry	1, 49
	dplcEntry	1, 11
	dplcEntry	3, 1348
	dplcEntry	2, 15
SonPLC_LookUp_End

SonPLC_Walk11:	dplcHeader
	dplcEntry	1, 50
	dplcEntry	1, 1357
	dplcEntry	1, 1351
	dplcEntry	1, 1354
	dplcEntry	1, 1352
	dplcEntry	1, 1355
	dplcEntry	1, 1353
	dplcEntry	1, 1356
	dplcEntry	2, 1362
	dplcEntry	1, 1358
	dplcEntry	1, 1364
	dplcEntry	1, 1359
	dplcEntry	1, 1365
	dplcEntry	1, 1360
	dplcEntry	1, 1366
	dplcEntry	1, 1370
	dplcEntry	1, 1361
	dplcEntry	1, 1367
	dplcEntry	1, 1371
	dplcEntry	2, 1368
SonPLC_Walk11_End

SonPLC_Walk12:	dplcHeader
	dplcEntry	1, 50
	dplcEntry	1, 1378
	dplcEntry	1, 1372
	dplcEntry	1, 1375
	dplcEntry	1, 1373
	dplcEntry	1, 1376
	dplcEntry	1, 1374
	dplcEntry	1, 1377
	dplcEntry	1, 1379
	dplcEntry	1, 1383
	dplcEntry	1, 1387
	dplcEntry	1, 1380
	dplcEntry	1, 1384
	dplcEntry	1, 1388
	dplcEntry	1, 1381
	dplcEntry	1, 1385
	dplcEntry	1, 1389
	dplcEntry	1, 1382
	dplcEntry	1, 1386
	dplcEntry	1, 1390
SonPLC_Walk12_End

SonPLC_Walk13:	dplcHeader
	dplcEntry	1, 1392
	dplcEntry	1, 1394
	dplcEntry	1, 1391
	dplcEntry	1, 1395
	dplcEntry	1, 1393
	dplcEntry	2, 1396
	dplcEntry	1, 1400
	dplcEntry	1, 1403
	dplcEntry	1, 1398
	dplcEntry	1, 1401
	dplcEntry	1, 1404
	dplcEntry	1, 1399
	dplcEntry	1, 1402
	dplcEntry	1, 1405
SonPLC_Walk13_End

SonPLC_Walk14:	dplcHeader
	dplcEntry	1, 1406
	dplcEntry	1, 1409
	dplcEntry	1, 1407
	dplcEntry	1, 1410
	dplcEntry	1, 1408
	dplcEntry	1, 1411
	dplcEntry	2, 1416
	dplcEntry	1, 1412
	dplcEntry	1, 1418
	dplcEntry	1, 1413
	dplcEntry	1, 1419
	dplcEntry	1, 1414
	dplcEntry	1, 1420
	dplcEntry	1, 1424
	dplcEntry	1, 1415
	dplcEntry	1, 1421
	dplcEntry	1, 1425
	dplcEntry	2, 1422
SonPLC_Walk14_End

SonPLC_Walk15:	dplcHeader
	dplcEntry	1, 1427
	dplcEntry	1, 1429
	dplcEntry	1, 1426
	dplcEntry	1, 1430
	dplcEntry	1, 1428
	dplcEntry	1, 1431
	dplcEntry	2, 1435
	dplcEntry	1, 1440
	dplcEntry	1, 1432
	dplcEntry	1, 1437
	dplcEntry	1, 1441
	dplcEntry	1, 1433
	dplcEntry	1, 1438
	dplcEntry	1, 1442
	dplcEntry	1, 1434
	dplcEntry	1, 1439
	dplcEntry	1, 1443
SonPLC_Walk15_End

SonPLC_Walk16:	dplcHeader
	dplcEntry	1, 50
	dplcEntry	1, 1450
	dplcEntry	1, 1444
	dplcEntry	1, 1447
	dplcEntry	1, 1445
	dplcEntry	1, 1448
	dplcEntry	1, 1446
	dplcEntry	1, 1449
	dplcEntry	5, 1451
	dplcEntry	1, 1458
	dplcEntry	1, 1456
	dplcEntry	1, 1459
	dplcEntry	1, 1457
	dplcEntry	1, 1460
SonPLC_Walk16_End

SonPLC_Walk21:	dplcHeader
	dplcEntry	2, 1464
	dplcEntry	1, 1461
	dplcEntry	1, 1466
	dplcEntry	1, 1462
	dplcEntry	1, 1467
	dplcEntry	1, 1463
	dplcEntry	1, 142
	dplcEntry	1, 1471
	dplcEntry	3, 144
	dplcEntry	3, 1468
	dplcEntry	1, 1472
	dplcEntry	1, 151
	dplcEntry	1, 1473
	dplcEntry	1, 153
	dplcEntry	1, 1474
	dplcEntry	2, 155
SonPLC_Walk21_End

SonPLC_Walk22:	dplcHeader
	dplcEntry	2, 1478
	dplcEntry	1, 1475
	dplcEntry	1, 1480
	dplcEntry	1, 1476
	dplcEntry	1, 1481
	dplcEntry	1, 1477
	dplcEntry	1, 158
	dplcEntry	3, 1482
	dplcEntry	1, 162
	dplcEntry	1, 1485
	dplcEntry	1, 164
	dplcEntry	1, 1486
	dplcEntry	1, 166
	dplcEntry	1, 1487
	dplcEntry	6, 168
SonPLC_Walk22_End

SonPLC_Walk23:	dplcHeader
	dplcEntry	2, 1490
	dplcEntry	1, 1488
	dplcEntry	1, 1492
	dplcEntry	1, 1489
	dplcEntry	1, 1493
	dplcEntry	2, 180
	dplcEntry	1, 1494
	dplcEntry	1, 1496
	dplcEntry	1, 1495
	dplcEntry	1, 1497
	dplcEntry	7, 186
SonPLC_Walk23_End

SonPLC_Walk24:	dplcHeader
	dplcEntry	2, 1500
	dplcEntry	1, 1498
	dplcEntry	1, 1502
	dplcEntry	1, 1499
	dplcEntry	1, 1503
	dplcEntry	4, 199
	dplcEntry	1, 1504
	dplcEntry	1, 1508
	dplcEntry	1, 1505
	dplcEntry	1, 1509
	dplcEntry	1, 1506
	dplcEntry	1, 1510
	dplcEntry	1, 1507
	dplcEntry	6, 210
SonPLC_Walk24_End

SonPLC_Walk25:	dplcHeader
	dplcEntry	2, 1513
	dplcEntry	1, 1511
	dplcEntry	1, 1515
	dplcEntry	1, 1512
	dplcEntry	1, 1516
	dplcEntry	2, 216
	dplcEntry	1, 1517
	dplcEntry	1, 1520
	dplcEntry	1, 1518
	dplcEntry	1, 1521
	dplcEntry	1, 1519
	dplcEntry	1, 1522
	dplcEntry	5, 224
SonPLC_Walk25_End

SonPLC_Walk26:	dplcHeader
	dplcEntry	2, 1526
	dplcEntry	1, 1523
	dplcEntry	1, 1528
	dplcEntry	1, 1524
	dplcEntry	1, 1529
	dplcEntry	1, 1525
	dplcEntry	1, 158
	dplcEntry	2, 1530
	dplcEntry	1, 1533
	dplcEntry	1, 1532
	dplcEntry	1, 1534
	dplcEntry	1, 233
	dplcEntry	1, 1535
	dplcEntry	5, 235
SonPLC_Walk26_End

SonPLC_Walk31:	dplcHeader
	dplcEntry	1, 1537
	dplcEntry	1, 1539
	dplcEntry	1, 1543
	dplcEntry	1, 243
	dplcEntry	1, 1536
	dplcEntry	1, 1540
	dplcEntry	1, 1544
	dplcEntry	1, 1547
	dplcEntry	1, 248
	dplcEntry	1, 1538
	dplcEntry	4, 250
	dplcEntry	2, 1541
	dplcEntry	1, 1545
	dplcEntry	1, 257
	dplcEntry	1, 1546
	dplcEntry	3, 259
SonPLC_Walk31_End

SonPLC_Walk32:	dplcHeader
	dplcEntry	1, 1549
	dplcEntry	1, 1551
	dplcEntry	1, 1555
	dplcEntry	1, 243
	dplcEntry	1, 1548
	dplcEntry	1, 1552
	dplcEntry	1, 1556
	dplcEntry	1, 1559
	dplcEntry	1, 262
	dplcEntry	1, 1550
	dplcEntry	1, 1553
	dplcEntry	1, 1557
	dplcEntry	2, 266
	dplcEntry	1, 1554
	dplcEntry	1, 1558
	dplcEntry	4, 270
SonPLC_Walk32_End

SonPLC_Walk33:	dplcHeader
	dplcEntry	1, 1561
	dplcEntry	1, 1563
	dplcEntry	1, 1567
	dplcEntry	1, 1560
	dplcEntry	1, 1564
	dplcEntry	1, 1568
	dplcEntry	1, 1562
	dplcEntry	1, 1565
	dplcEntry	1, 1569
	dplcEntry	1, 283
	dplcEntry	1, 1566
	dplcEntry	1, 1570
	dplcEntry	3, 286
SonPLC_Walk33_End

SonPLC_Walk34:	dplcHeader
	dplcEntry	1, 1572
	dplcEntry	1, 1575
	dplcEntry	1, 1579
	dplcEntry	1, 1571
	dplcEntry	1, 1576
	dplcEntry	1, 1580
	dplcEntry	1, 289
	dplcEntry	1, 1574
	dplcEntry	1, 291
	dplcEntry	1, 1573
	dplcEntry	2, 293
	dplcEntry	1, 1578
	dplcEntry	1, 1577
	dplcEntry	1, 1581
	dplcEntry	1, 298
	dplcEntry	1, 1582
	dplcEntry	3, 300
SonPLC_Walk34_End

SonPLC_Walk35:	dplcHeader
	dplcEntry	1, 1584
	dplcEntry	1, 1586
	dplcEntry	1, 1590
	dplcEntry	1, 1583
	dplcEntry	1, 1587
	dplcEntry	1, 1591
	dplcEntry	1, 1585
	dplcEntry	1, 1588
	dplcEntry	1, 1592
	dplcEntry	2, 306
	dplcEntry	1, 1589
	dplcEntry	1, 1593
	dplcEntry	5, 310
SonPLC_Walk35_End

SonPLC_Walk36:	dplcHeader
	dplcEntry	1, 1595
	dplcEntry	1, 1597
	dplcEntry	1, 1602
	dplcEntry	1, 243
	dplcEntry	1, 1594
	dplcEntry	1, 1598
	dplcEntry	1, 1603
	dplcEntry	1, 1606
	dplcEntry	1, 262
	dplcEntry	1, 1596
	dplcEntry	1, 1599
	dplcEntry	1, 1604
	dplcEntry	1, 318
	dplcEntry	1, 1600
	dplcEntry	1, 1605
	dplcEntry	1, 321
	dplcEntry	1, 1601
	dplcEntry	1, 323
SonPLC_Walk36_End

SonPLC_Walk41:	dplcHeader
	dplcEntry	1, 1610
	dplcEntry	1, 1614
	dplcEntry	1, 1618
	dplcEntry	1, 1612
	dplcEntry	1, 1615
	dplcEntry	1, 1619
	dplcEntry	2, 330
	dplcEntry	1, 1609
	dplcEntry	1, 333
	dplcEntry	1, 1607
	dplcEntry	1, 1613
	dplcEntry	1, 1616
	dplcEntry	1, 1608
	dplcEntry	1, 1611
	dplcEntry	1, 1617
	dplcEntry	3, 340
	dplcEntry	1, 1620
	dplcEntry	1, 344
SonPLC_Walk41_End

SonPLC_Walk42:	dplcHeader
	dplcEntry	1, 1623
	dplcEntry	1, 1627
	dplcEntry	1, 1631
	dplcEntry	1, 1626
	dplcEntry	1, 1628
	dplcEntry	1, 1632
	dplcEntry	5, 345
	dplcEntry	1, 1621
	dplcEntry	2, 351
	dplcEntry	1, 1624
	dplcEntry	1, 1629
	dplcEntry	1, 1622
	dplcEntry	1, 1625
	dplcEntry	1, 1630
	dplcEntry	3, 358
	dplcEntry	1, 1633
SonPLC_Walk42_End

SonPLC_Walk43:	dplcHeader
	dplcEntry	1, 1634
	dplcEntry	1, 1638
	dplcEntry	1, 1642
	dplcEntry	1, 1636
	dplcEntry	1, 1639
	dplcEntry	1, 1643
	dplcEntry	4, 367
	dplcEntry	1, 1637
	dplcEntry	2, 372
	dplcEntry	1, 1635
	dplcEntry	3, 375
	dplcEntry	2, 1640
SonPLC_Walk43_End

SonPLC_Walk44:	dplcHeader
	dplcEntry	1, 1647
	dplcEntry	1, 1651
	dplcEntry	1, 1655
	dplcEntry	1, 1649
	dplcEntry	1, 1652
	dplcEntry	1, 1656
	dplcEntry	1, 386
	dplcEntry	1, 1644
	dplcEntry	3, 388
	dplcEntry	1, 1645
	dplcEntry	1, 1650
	dplcEntry	1, 1646
	dplcEntry	1, 1648
	dplcEntry	4, 395
	dplcEntry	2, 1653
	dplcEntry	1, 401
SonPLC_Walk44_End

SonPLC_Walk45:	dplcHeader
	dplcEntry	1, 1659
	dplcEntry	1, 1663
	dplcEntry	1, 1667
	dplcEntry	1, 1661
	dplcEntry	1, 1664
	dplcEntry	1, 1668
	dplcEntry	3, 402
	dplcEntry	1, 1658
	dplcEntry	1, 1662
	dplcEntry	1, 407
	dplcEntry	1, 1657
	dplcEntry	1, 1660
	dplcEntry	3, 410
	dplcEntry	2, 1665
SonPLC_Walk45_End

SonPLC_Walk46:	dplcHeader
	dplcEntry	1, 1671
	dplcEntry	1, 1675
	dplcEntry	1, 1679
	dplcEntry	1, 1673
	dplcEntry	1, 1676
	dplcEntry	1, 1680
	dplcEntry	2, 415
	dplcEntry	1, 1674
	dplcEntry	1, 418
	dplcEntry	1, 1669
	dplcEntry	1, 1672
	dplcEntry	3, 421
	dplcEntry	1, 1670
	dplcEntry	1, 351
	dplcEntry	2, 1677
	dplcEntry	1, 1681
SonPLC_Walk46_End

SonPLC_Run11:	dplcHeader
	dplcEntry	1, 1682
	dplcEntry	1, 1685
	dplcEntry	1, 1683
	dplcEntry	1, 1686
	dplcEntry	1, 1684
	dplcEntry	1, 1687
	dplcEntry	2, 1691
	dplcEntry	1, 434
	dplcEntry	1, 1688
	dplcEntry	1, 1693
	dplcEntry	1, 437
	dplcEntry	1, 1689
	dplcEntry	1, 1694
	dplcEntry	1, 440
	dplcEntry	1, 1690
	dplcEntry	2, 442
SonPLC_Run11_End

SonPLC_Run12:	dplcHeader
	dplcEntry	1, 1696
	dplcEntry	1, 1698
	dplcEntry	1, 1695
	dplcEntry	1, 1699
	dplcEntry	1, 1697
	dplcEntry	1, 1700
	dplcEntry	3, 444
	dplcEntry	1, 1701
	dplcEntry	1, 1704
	dplcEntry	1, 449
	dplcEntry	1, 1702
	dplcEntry	1, 1705
	dplcEntry	1, 452
	dplcEntry	1, 1703
	dplcEntry	2, 454
SonPLC_Run12_End

SonPLC_Run13:	dplcHeader
	dplcEntry	1, 1706
	dplcEntry	1, 1709
	dplcEntry	1, 1707
	dplcEntry	1, 1710
	dplcEntry	1, 1708
	dplcEntry	1, 1711
	dplcEntry	1, 1715
	dplcEntry	2, 457
	dplcEntry	1, 1712
	dplcEntry	1, 1716
	dplcEntry	1, 461
	dplcEntry	1, 1713
	dplcEntry	1, 1717
	dplcEntry	1, 464
	dplcEntry	1, 1714
	dplcEntry	2, 466
SonPLC_Run13_End

SonPLC_Run14:	dplcHeader
	dplcEntry	1, 1719
	dplcEntry	1, 1721
	dplcEntry	1, 1718
	dplcEntry	1, 1722
	dplcEntry	1, 1720
	dplcEntry	1, 1723
	dplcEntry	3, 468
	dplcEntry	1, 1724
	dplcEntry	1, 1727
	dplcEntry	1, 473
	dplcEntry	1, 1725
	dplcEntry	1, 1728
	dplcEntry	1, 476
	dplcEntry	1, 1726
	dplcEntry	2, 478
SonPLC_Run14_End

SonPLC_Run21:	dplcHeader
	dplcEntry	1, 480
	dplcEntry	1, 1731
	dplcEntry	1, 1729
	dplcEntry	1, 1732
	dplcEntry	1, 1730
	dplcEntry	1, 1733
	dplcEntry	2, 486
	dplcEntry	1, 1734
	dplcEntry	1, 1737
	dplcEntry	1, 490
	dplcEntry	1, 1735
	dplcEntry	1, 1738
	dplcEntry	1, 1740
	dplcEntry	1, 494
	dplcEntry	1, 1739
	dplcEntry	4, 496
	dplcEntry	1, 1736
SonPLC_Run21_End

SonPLC_Run22:	dplcHeader
	dplcEntry	2, 1743
	dplcEntry	1, 1741
	dplcEntry	1, 1745
	dplcEntry	1, 1742
	dplcEntry	1, 1746
	dplcEntry	2, 507
	dplcEntry	1, 1747
	dplcEntry	2, 510
	dplcEntry	2, 1748
	dplcEntry	2, 514
	dplcEntry	1, 1750
	dplcEntry	4, 517
SonPLC_Run22_End

SonPLC_Run23:	dplcHeader
	dplcEntry	1, 480
	dplcEntry	1, 1753
	dplcEntry	1, 1751
	dplcEntry	1, 1754
	dplcEntry	1, 1752
	dplcEntry	1, 1755
	dplcEntry	2, 521
	dplcEntry	1, 1756
	dplcEntry	1, 1759
	dplcEntry	1, 525
	dplcEntry	1, 1757
	dplcEntry	1, 1761
	dplcEntry	2, 528
	dplcEntry	1, 1760
	dplcEntry	4, 531
	dplcEntry	1, 1758
SonPLC_Run23_End

SonPLC_Run24:	dplcHeader
	dplcEntry	2, 1764
	dplcEntry	1, 1762
	dplcEntry	1, 1766
	dplcEntry	1, 1763
	dplcEntry	1, 1767
	dplcEntry	2, 507
	dplcEntry	1, 1768
	dplcEntry	2, 536
	dplcEntry	2, 1769
	dplcEntry	2, 540
	dplcEntry	2, 1771
	dplcEntry	3, 544
SonPLC_Run24_End

SonPLC_Run31:	dplcHeader
	dplcEntry	1, 1774
	dplcEntry	1, 1776
	dplcEntry	1, 1780
	dplcEntry	1, 1773
	dplcEntry	1, 1777
	dplcEntry	1, 1781
	dplcEntry	1, 1775
	dplcEntry	1, 1778
	dplcEntry	2, 1783
	dplcEntry	1, 557
	dplcEntry	1, 1779
	dplcEntry	1, 1782
	dplcEntry	1, 1785
	dplcEntry	4, 561
SonPLC_Run31_End

SonPLC_Run32:	dplcHeader
	dplcEntry	1, 1787
	dplcEntry	1, 1789
	dplcEntry	1, 1793
	dplcEntry	1, 1786
	dplcEntry	1, 1790
	dplcEntry	1, 1794
	dplcEntry	1, 1788
	dplcEntry	1, 1791
	dplcEntry	1, 1796
	dplcEntry	2, 568
	dplcEntry	1, 1792
	dplcEntry	1, 1795
	dplcEntry	5, 572
SonPLC_Run32_End

SonPLC_Run33:	dplcHeader
	dplcEntry	1, 1798
	dplcEntry	1, 1800
	dplcEntry	1, 1804
	dplcEntry	1, 1797
	dplcEntry	1, 1801
	dplcEntry	1, 1805
	dplcEntry	1, 1799
	dplcEntry	1, 1802
	dplcEntry	2, 1807
	dplcEntry	1, 581
	dplcEntry	1, 1803
	dplcEntry	1, 1806
	dplcEntry	5, 584
SonPLC_Run33_End

SonPLC_Run34:	dplcHeader
	dplcEntry	1, 1810
	dplcEntry	1, 1812
	dplcEntry	1, 1816
	dplcEntry	1, 1809
	dplcEntry	1, 1813
	dplcEntry	1, 1817
	dplcEntry	1, 1811
	dplcEntry	1, 1814
	dplcEntry	1, 1819
	dplcEntry	2, 592
	dplcEntry	1, 1815
	dplcEntry	1, 1818
	dplcEntry	5, 596
SonPLC_Run34_End

SonPLC_Run41:	dplcHeader
	dplcEntry	1, 1821
	dplcEntry	1, 1826
	dplcEntry	1, 603
	dplcEntry	1, 1823
	dplcEntry	1, 1827
	dplcEntry	1, 1830
	dplcEntry	4, 607
	dplcEntry	1, 1825
	dplcEntry	1, 1828
	dplcEntry	1, 613
	dplcEntry	1, 1820
	dplcEntry	1, 1822
	dplcEntry	1, 1829
	dplcEntry	2, 617
	dplcEntry	1, 1824
	dplcEntry	1, 620
	dplcEntry	1, 1831
SonPLC_Run41_End

SonPLC_Run42:	dplcHeader
	dplcEntry	1, 622
	dplcEntry	1, 1833
	dplcEntry	1, 1837
	dplcEntry	1, 1840
	dplcEntry	1, 626
	dplcEntry	1, 1835
	dplcEntry	1, 1838
	dplcEntry	1, 1841
	dplcEntry	2, 630
	dplcEntry	1, 1836
	dplcEntry	1, 1839
	dplcEntry	1, 634
	dplcEntry	1, 1832
	dplcEntry	1, 1834
	dplcEntry	5, 637
SonPLC_Run42_End

SonPLC_Run43:	dplcHeader
	dplcEntry	1, 1843
	dplcEntry	1, 1847
	dplcEntry	1, 603
	dplcEntry	1, 1845
	dplcEntry	1, 1848
	dplcEntry	1, 1851
	dplcEntry	4, 642
	dplcEntry	1, 1846
	dplcEntry	1, 1849
	dplcEntry	1, 648
	dplcEntry	1, 1842
	dplcEntry	1, 1844
	dplcEntry	1, 1850
	dplcEntry	4, 652
	dplcEntry	1, 1852
SonPLC_Run43_End

SonPLC_Run44:	dplcHeader
	dplcEntry	1, 622
	dplcEntry	1, 1855
	dplcEntry	1, 1859
	dplcEntry	1, 1862
	dplcEntry	1, 626
	dplcEntry	1, 1857
	dplcEntry	1, 1860
	dplcEntry	1, 1863
	dplcEntry	2, 656
	dplcEntry	1, 1858
	dplcEntry	1, 1861
	dplcEntry	1, 660
	dplcEntry	1, 1853
	dplcEntry	1, 1856
	dplcEntry	2, 663
	dplcEntry	1, 1854
	dplcEntry	2, 666
SonPLC_Run44_End

SonPLC_Roll1:	dplcHeader
	dplcEntry	1, 1866
	dplcEntry	1, 1868
	dplcEntry	1, 1872
	dplcEntry	1, 671
	dplcEntry	1, 1864
	dplcEntry	1, 1869
	dplcEntry	1, 1873
	dplcEntry	1, 1875
	dplcEntry	1, 1865
	dplcEntry	1, 1870
	dplcEntry	1, 1874
	dplcEntry	1, 1876
	dplcEntry	1, 1867
	dplcEntry	1, 1871
	dplcEntry	2, 682
SonPLC_Roll1_End

SonPLC_Roll2:	dplcHeader
	dplcEntry	1, 1880
	dplcEntry	2, 1884
	dplcEntry	1, 687
	dplcEntry	1, 1877
	dplcEntry	1, 1881
	dplcEntry	1, 1886
	dplcEntry	1, 691
	dplcEntry	1, 1878
	dplcEntry	1, 1882
	dplcEntry	1, 1887
	dplcEntry	1, 1889
	dplcEntry	1, 1879
	dplcEntry	1, 1883
	dplcEntry	1, 1888
	dplcEntry	1, 1890
SonPLC_Roll2_End

SonPLC_Roll3:	dplcHeader
	dplcEntry	2, 700
	dplcEntry	1, 1900
	dplcEntry	1, 703
	dplcEntry	1, 1892
	dplcEntry	1, 1894
	dplcEntry	1, 1897
	dplcEntry	1, 1901
	dplcEntry	1, 1891
	dplcEntry	1, 1895
	dplcEntry	1, 1898
	dplcEntry	1, 1902
	dplcEntry	1, 1893
	dplcEntry	1, 1896
	dplcEntry	1, 1899
	dplcEntry	1, 1903
SonPLC_Roll3_End

SonPLC_Roll4:	dplcHeader
	dplcEntry	2, 1905
	dplcEntry	1, 1910
	dplcEntry	1, 719
	dplcEntry	1, 1904
	dplcEntry	1, 1907
	dplcEntry	1, 1911
	dplcEntry	2, 723
	dplcEntry	1, 1908
	dplcEntry	1, 1912
	dplcEntry	2, 727
	dplcEntry	1, 1909
	dplcEntry	1, 1913
	dplcEntry	1, 731
SonPLC_Roll4_End

SonPLC_Roll5:	dplcHeader
	dplcEntry	1, 1916
	dplcEntry	1, 1918
	dplcEntry	1, 1922
	dplcEntry	1, 1926
	dplcEntry	1, 1914
	dplcEntry	1, 1919
	dplcEntry	1, 1923
	dplcEntry	1, 1927
	dplcEntry	1, 1915
	dplcEntry	1, 1920
	dplcEntry	1, 1924
	dplcEntry	1, 1928
	dplcEntry	1, 1917
	dplcEntry	1, 1921
	dplcEntry	1, 1925
	dplcEntry	1, 1929
SonPLC_Roll5_End

SonPLC_Warp1:	dplcHeader
	dplcEntry	1, 1933
	dplcEntry	1, 1935
	dplcEntry	1, 1940
	dplcEntry	1, 1930
	dplcEntry	1, 1936
	dplcEntry	1, 1941
	dplcEntry	1, 1931
	dplcEntry	1, 1937
	dplcEntry	1, 1942
	dplcEntry	1, 1932
	dplcEntry	1, 1938
	dplcEntry	1, 1943
	dplcEntry	1, 1934
	dplcEntry	1, 1939
	dplcEntry	1, 1944
SonPLC_Warp1_End

SonPLC_Warp2:	dplcHeader
	dplcEntry	1, 763
	dplcEntry	2, 1951
	dplcEntry	1, 1956
	dplcEntry	2, 1947
	dplcEntry	1, 1953
	dplcEntry	1, 1957
	dplcEntry	1, 1945
	dplcEntry	1, 1949
	dplcEntry	1, 1954
	dplcEntry	1, 1958
	dplcEntry	1, 1946
	dplcEntry	1, 1950
	dplcEntry	1, 1955
	dplcEntry	1, 778
SonPLC_Warp2_End

SonPLC_Warp3:	dplcHeader
	dplcEntry	1, 1960
	dplcEntry	1, 1962
	dplcEntry	1, 1965
	dplcEntry	1, 1968
	dplcEntry	1, 1959
	dplcEntry	1, 1963
	dplcEntry	1, 1966
	dplcEntry	1, 1969
	dplcEntry	1, 1961
	dplcEntry	1, 1964
	dplcEntry	1, 1967
	dplcEntry	1, 1970
	dplcEntry	1, 1973
	dplcEntry	2, 1971
SonPLC_Warp3_End

SonPLC_Warp4:	dplcHeader
	dplcEntry	2, 1976
	dplcEntry	1, 1981
	dplcEntry	1, 797
	dplcEntry	1, 1974
	dplcEntry	1, 1978
	dplcEntry	1, 1982
	dplcEntry	1, 1985
	dplcEntry	1, 1975
	dplcEntry	1, 1979
	dplcEntry	1, 1983
	dplcEntry	1, 1986
	dplcEntry	1, 806
	dplcEntry	1, 1980
	dplcEntry	1, 1984
	dplcEntry	1, 1987
SonPLC_Warp4_End

SonPLC_Stop1:	dplcHeader
	dplcEntry	1, 1990
	dplcEntry	1, 1993
	dplcEntry	1, 1988
	dplcEntry	1, 1991
	dplcEntry	1, 1989
	dplcEntry	1, 1992
	dplcEntry	3, 816
	dplcEntry	1, 1994
	dplcEntry	2, 820
	dplcEntry	2, 1995
	dplcEntry	4, 824
SonPLC_Stop1_End

SonPLC_Stop2:	dplcHeader
	dplcEntry	1, 1998
	dplcEntry	1, 2002
	dplcEntry	1, 1997
	dplcEntry	1, 2000
	dplcEntry	1, 1999
	dplcEntry	1, 2001
	dplcEntry	2, 834
	dplcEntry	1, 2003
	dplcEntry	1, 837
	dplcEntry	2, 2004
	dplcEntry	5, 840
SonPLC_Stop2_End

SonPLC_Duck:	dplcHeader
	dplcEntry	1, 2007
	dplcEntry	1, 2006
	dplcEntry	1, 2010
	dplcEntry	1, 2013
	dplcEntry	1, 2008
	dplcEntry	1, 2011
	dplcEntry	1, 2009
	dplcEntry	1, 2012
	dplcEntry	1, 853
	dplcEntry	1, 2014
	dplcEntry	3, 2016
	dplcEntry	1, 2015
SonPLC_Duck_End

SonPLC_Balance1:	dplcHeader
	dplcEntry	1, 2021
	dplcEntry	2, 2019
	dplcEntry	1, 2025
	dplcEntry	2, 863
	dplcEntry	1, 2024
	dplcEntry	3, 866
	dplcEntry	1, 2023
	dplcEntry	1, 2026
	dplcEntry	1, 2028
	dplcEntry	1, 872
	dplcEntry	1, 2022
	dplcEntry	1, 874
	dplcEntry	1, 2027
	dplcEntry	5, 876
SonPLC_Balance1_End

SonPLC_Balance2:	dplcHeader
	dplcEntry	1, 2031
	dplcEntry	1, 2034
	dplcEntry	1, 883
	dplcEntry	1, 2030
	dplcEntry	1, 2033
	dplcEntry	1, 886
	dplcEntry	1, 2029
	dplcEntry	1, 2032
	dplcEntry	1, 2036
	dplcEntry	1, 890
	dplcEntry	1, 2035
	dplcEntry	1, 2037
	dplcEntry	2, 893
	dplcEntry	1, 2039
	dplcEntry	1, 896
	dplcEntry	1, 2038
	dplcEntry	3, 898
	dplcEntry	1, 113
SonPLC_Balance2_End

SonPLC_Float1:	dplcHeader
	dplcEntry	1, 2041
	dplcEntry	1, 2043
	dplcEntry	1, 2040
	dplcEntry	1, 2044
	dplcEntry	1, 2042
	dplcEntry	1, 2045
	dplcEntry	4, 907
	dplcEntry	1, 2046
	dplcEntry	1, 912
	dplcEntry	1, 2047
	dplcEntry	2, 914
SonPLC_Float1_End

SonPLC_Float2:	dplcHeader
	dplcEntry	3, 916
	dplcEntry	1, 2049
	dplcEntry	2, 920
	dplcEntry	1, 2048
	dplcEntry	1, 2050
	dplcEntry	1, 924
SonPLC_Float2_End

SonPLC_Float3:	dplcHeader
	dplcEntry	2, 925
	dplcEntry	2, 2053
	dplcEntry	1, 2051
	dplcEntry	1, 2055
	dplcEntry	1, 2052
	dplcEntry	1, 2056
	dplcEntry	2, 933
	dplcEntry	1, 2057
	dplcEntry	2, 936
SonPLC_Float3_End

SonPLC_Float4:	dplcHeader
	dplcEntry	1, 2059
	dplcEntry	1, 2061
	dplcEntry	1, 2058
	dplcEntry	1, 2062
	dplcEntry	1, 2060
	dplcEntry	1, 2063
	dplcEntry	4, 944
	dplcEntry	1, 2064
	dplcEntry	1, 949
	dplcEntry	1, 2065
	dplcEntry	2, 951
SonPLC_Float4_End

SonPLC_Spring:	dplcHeader
	dplcEntry	2, 2068
	dplcEntry	1, 2072
	dplcEntry	1, 956
	dplcEntry	1, 2066
	dplcEntry	1, 2070
	dplcEntry	2, 2073
	dplcEntry	1, 2067
	dplcEntry	1, 2071
	dplcEntry	1, 963
	dplcEntry	2, 2075
	dplcEntry	2, 966
SonPLC_Spring_End

SonPLC_Hang1:	dplcHeader
	dplcEntry	3, 968
	dplcEntry	1, 2079
	dplcEntry	2, 972
	dplcEntry	1, 2077
	dplcEntry	1, 2081
	dplcEntry	1, 976
	dplcEntry	1, 2078
	dplcEntry	1, 2082
	dplcEntry	1, 979
	dplcEntry	1, 2083
	dplcEntry	3, 981
	dplcEntry	1, 2080
	dplcEntry	1, 985
SonPLC_Hang1_End

SonPLC_Hang2:	dplcHeader
	dplcEntry	3, 986
	dplcEntry	1, 2085
	dplcEntry	1, 2088
	dplcEntry	1, 991
	dplcEntry	1, 2084
	dplcEntry	1, 2089
	dplcEntry	1, 994
	dplcEntry	1, 2086
	dplcEntry	1, 2090
	dplcEntry	1, 997
	dplcEntry	1, 2091
	dplcEntry	3, 999
	dplcEntry	1, 2087
	dplcEntry	1, 1003
SonPLC_Hang2_End

SonPLC_Leap1:	dplcHeader
	dplcEntry	1, 2092
	dplcEntry	1, 2095
	dplcEntry	1, 1006
	dplcEntry	1, 2093
	dplcEntry	1, 2096
	dplcEntry	1, 2098
	dplcEntry	1, 2094
	dplcEntry	1, 2097
	dplcEntry	1, 2099
	dplcEntry	4, 1013
	dplcEntry	1, 2100
	dplcEntry	1, 2102
	dplcEntry	1, 2101
	dplcEntry	4, 1020
SonPLC_Leap1_End

SonPLC_Leap2:	dplcHeader
	dplcEntry	1, 2103
	dplcEntry	1, 2106
	dplcEntry	1, 1026
	dplcEntry	1, 2104
	dplcEntry	1, 2107
	dplcEntry	1, 2109
	dplcEntry	1, 2105
	dplcEntry	1, 2108
	dplcEntry	1, 2110
	dplcEntry	2, 1033
	dplcEntry	2, 1015
	dplcEntry	1, 2111
	dplcEntry	1, 2113
	dplcEntry	1, 2112
	dplcEntry	4, 1020
SonPLC_Leap2_End

SonPLC_Push1:	dplcHeader
	dplcEntry	1, 2115
	dplcEntry	1, 2119
	dplcEntry	1, 1037
	dplcEntry	1, 2114
	dplcEntry	1, 2117
	dplcEntry	1, 2120
	dplcEntry	1, 2116
	dplcEntry	1, 2118
	dplcEntry	1, 2121
	dplcEntry	2, 1044
	dplcEntry	1, 2122
	dplcEntry	1, 1047
	dplcEntry	1, 2123
	dplcEntry	1, 1049
	dplcEntry	1, 2124
	dplcEntry	1, 1051
SonPLC_Push1_End

SonPLC_Push2:	dplcHeader
	dplcEntry	1, 2126
	dplcEntry	1, 2130
	dplcEntry	1, 1054
	dplcEntry	1, 2125
	dplcEntry	1, 2128
	dplcEntry	1, 2131
	dplcEntry	1, 2127
	dplcEntry	1, 2129
	dplcEntry	1, 2132
	dplcEntry	1, 2134
	dplcEntry	1, 2133
	dplcEntry	3, 1063
SonPLC_Push2_End

SonPLC_Push3:	dplcHeader
	dplcEntry	1, 2136
	dplcEntry	1, 2140
	dplcEntry	1, 1068
	dplcEntry	1, 2135
	dplcEntry	1, 2138
	dplcEntry	1, 2141
	dplcEntry	1, 2137
	dplcEntry	1, 2139
	dplcEntry	1, 2142
	dplcEntry	2, 1075
	dplcEntry	1, 2144
	dplcEntry	1, 1078
	dplcEntry	1, 2143
	dplcEntry	3, 1080
SonPLC_Push3_End

SonPLC_Push4:	dplcHeader
	dplcEntry	1, 2146
	dplcEntry	1, 2150
	dplcEntry	1, 1054
	dplcEntry	1, 2145
	dplcEntry	1, 2148
	dplcEntry	1, 2151
	dplcEntry	1, 2147
	dplcEntry	1, 2149
	dplcEntry	1, 2152
	dplcEntry	1, 2154
	dplcEntry	1, 2153
	dplcEntry	3, 1085
SonPLC_Push4_End

SonPLC_Surf:	dplcHeader
	dplcEntry	1, 2156
	dplcEntry	1, 2158
	dplcEntry	1, 2155
	dplcEntry	1, 2159
	dplcEntry	1, 2157
	dplcEntry	2, 2160
	dplcEntry	2, 1095
	dplcEntry	2, 2162
	dplcEntry	2, 1099
	dplcEntry	1, 2164
	dplcEntry	4, 1102
SonPLC_Surf_End

SonPLC_BubStand:	dplcHeader
	dplcEntry	3, 2168
	dplcEntry	1, 2166
	dplcEntry	1, 1110
	dplcEntry	1, 2171
	dplcEntry	1, 2167
	dplcEntry	1, 1113
	dplcEntry	2, 2172
	dplcEntry	3, 1116
	dplcEntry	1, 2165
SonPLC_BubStand_End

SonPLC_Death:	dplcHeader
	dplcEntry	8, $460
	dplcEntry	2, $468
	dplcEntry	$C, $46A
SonPLC_Death_End

SonPLC_Drown:	dplcHeader
	dplcEntry	3, 1142
	dplcEntry	1, 2176
	dplcEntry	1, 2174
	dplcEntry	1, 2177
	dplcEntry	1, 2175
	dplcEntry	1, 2178
	dplcEntry	4, 1150
	dplcEntry	1, 2179
	dplcEntry	1, 2181
	dplcEntry	1, 2180
	dplcEntry	1, 2182
	dplcEntry	5, 1158
SonPLC_Drown_End

SonPLC_Burnt:	dplcHeader
	dplcEntry	2, 1163
	dplcEntry	1, 2184
	dplcEntry	1, 2186
	dplcEntry	1, 2183
	dplcEntry	1, 2187
	dplcEntry	1, 2185
	dplcEntry	1, 2188
	dplcEntry	2, 1150
	dplcEntry	2, 1171
	dplcEntry	1, 2189
	dplcEntry	1, 2191
	dplcEntry	1, 2190
	dplcEntry	1, 2192
	dplcEntry	5, 1158
SonPLC_Burnt_End

SonPLC_Shrink1:	dplcHeader
	dplcEntry	1, 2194
	dplcEntry	1, 2193
	dplcEntry	2, 2195
	dplcEntry	3, 1181
	dplcEntry	1, 2197
	dplcEntry	1, 2199
	dplcEntry	1, 2201
	dplcEntry	1, 1187
	dplcEntry	1, 2198
	dplcEntry	1, 2200
	dplcEntry	1, 2202
	dplcEntry	5, 1191
SonPLC_Shrink1_End

SonPLC_Shrink2:	dplcHeader
	dplcEntry	1, 2205
	dplcEntry	2, 2203
	dplcEntry	1, 2206
	dplcEntry	2, 1200
	dplcEntry	1, 2207
	dplcEntry	1, 2209
	dplcEntry	1, 2211
	dplcEntry	1, 2208
	dplcEntry	1, 2210
	dplcEntry	1, 2212
	dplcEntry	6, 1208
SonPLC_Shrink2_End

SonPLC_Shrink3:	dplcHeader
	dplcEntry	1, 2213
	dplcEntry	1, 2216
	dplcEntry	2, 1216
	dplcEntry	1, 2214
	dplcEntry	1, 1219
	dplcEntry	1, 2218
	dplcEntry	1, 1221
	dplcEntry	1, 2215
	dplcEntry	1, 2217
	dplcEntry	2, 1224
SonPLC_Shrink3_End

SonPLC_Shrink4:	dplcHeader
	dplcEntry	1, 2219
	dplcEntry	1, 2222
	dplcEntry	1, 1228
	dplcEntry	2, 2220
	dplcEntry	1, 1231
SonPLC_Shrink4_End

SonPLC_Shrink5:	dplcHeader
	dplcEntry	2, 2223
SonPLC_Shrink5_End

SonPLC_Injury:	dplcHeader
	dplcEntry	2, 1234
	dplcEntry	1, 2231
	dplcEntry	1, 2225
	dplcEntry	1, 2227
	dplcEntry	1, 2230
	dplcEntry	1, 2226
	dplcEntry	1, 2228
	dplcEntry	2, 1242
	dplcEntry	1, 2229
	dplcEntry	7, 1245
SonPLC_Injury_End

SonPLC_GetAir:	dplcHeader
	dplcEntry	1, 2232
	dplcEntry	1, 2235
	dplcEntry	1, 2233
	dplcEntry	1, 2236
	dplcEntry	1, 2234
	dplcEntry	4, 1257
	dplcEntry	1, 2237
	dplcEntry	1, 2239
	dplcEntry	1, 1263
	dplcEntry	1, 2238
	dplcEntry	1, 2240
	dplcEntry	2, 1266
	dplcEntry	1, 2241
	dplcEntry	1, 1269
	dplcEntry	2, 109
SonPLC_GetAir_End

SonPLC_WaterSlide:	dplcHeader
	dplcEntry	1, 1270
	dplcEntry	1, 2244
	dplcEntry	1, 2249
	dplcEntry	1, 1273
	dplcEntry	1, 2242
	dplcEntry	1, 2245
	dplcEntry	1, 2248
	dplcEntry	1, 1277
	dplcEntry	1, 2243
	dplcEntry	1, 2246
	dplcEntry	3, 1280
	dplcEntry	1, 2247
	dplcEntry	5, 1284
SonPLC_WaterSlide_End

	even
