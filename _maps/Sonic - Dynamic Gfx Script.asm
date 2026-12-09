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
	dplcEntry	1, 2251
	dplcEntry	1, 2250
	dplcEntry	2, 2252
	dplcEntry	1, 2256
	dplcEntry	1, 2254
	dplcEntry	1, 2258
	dplcEntry	1, 2255
	dplcEntry	1, 2257
	dplcEntry	3, 9
	dplcEntry	3, 2259
	dplcEntry	2, 15
SonPLC_Stand_End

SonPLC_Wait1:	dplcHeader
	dplcEntry	2, 2264
	dplcEntry	1, 2262
	dplcEntry	1, 2266
	dplcEntry	1, 2263
	dplcEntry	2, 2267
	dplcEntry	1, 2271
	dplcEntry	1, 2269
	dplcEntry	1, 2272
	dplcEntry	1, 2270
	dplcEntry	4, 2273
SonPLC_Wait1_End

SonPLC_Wait2:	dplcHeader
	dplcEntry	1, 2279
	dplcEntry	1, 2282
	dplcEntry	1, 2278
	dplcEntry	1, 2280
	dplcEntry	1, 2277
	dplcEntry	1, 2281
	dplcEntry	1, 2283
	dplcEntry	1, 2286
	dplcEntry	1, 2284
	dplcEntry	1, 2287
	dplcEntry	1, 2285
	dplcEntry	1, 2288
	dplcEntry	1, 2290
	dplcEntry	1, 2289
	dplcEntry	1, 2291
SonPLC_Wait2_End

SonPLC_Wait3:	dplcHeader
	dplcEntry	1, 2293
	dplcEntry	1, 2295
	dplcEntry	1, 2292
	dplcEntry	1, 2296
	dplcEntry	1, 2294
	dplcEntry	2, 2297
	dplcEntry	1, 2301
	dplcEntry	1, 2299
	dplcEntry	1, 2302
	dplcEntry	1, 2300
	dplcEntry	1, 2303
	dplcEntry	1, 2305
	dplcEntry	1, 2304
	dplcEntry	1, 2306
SonPLC_Wait3_End

SonPLC_LookUp:	dplcHeader
	dplcEntry	2, 2309
	dplcEntry	1, 2313
	dplcEntry	1, 2307
	dplcEntry	1, 2311
	dplcEntry	1, 2314
	dplcEntry	1, 2308
	dplcEntry	1, 2312
	dplcEntry	1, 49
	dplcEntry	1, 11
	dplcEntry	3, 2315
	dplcEntry	2, 15
SonPLC_LookUp_End

SonPLC_Walk11:	dplcHeader
	dplcEntry	1, 50
	dplcEntry	1, 2324
	dplcEntry	1, 2318
	dplcEntry	1, 2321
	dplcEntry	1, 2319
	dplcEntry	1, 2322
	dplcEntry	1, 2320
	dplcEntry	1, 2323
	dplcEntry	2, 2329
	dplcEntry	1, 2325
	dplcEntry	1, 2331
	dplcEntry	1, 2326
	dplcEntry	1, 2332
	dplcEntry	1, 2327
	dplcEntry	1, 2333
	dplcEntry	1, 2337
	dplcEntry	1, 2328
	dplcEntry	1, 2334
	dplcEntry	1, 2338
	dplcEntry	2, 2335
SonPLC_Walk11_End

SonPLC_Walk12:	dplcHeader
	dplcEntry	1, 50
	dplcEntry	1, 2345
	dplcEntry	1, 2339
	dplcEntry	1, 2342
	dplcEntry	1, 2340
	dplcEntry	1, 2343
	dplcEntry	1, 2341
	dplcEntry	1, 2344
	dplcEntry	1, 2346
	dplcEntry	1, 2350
	dplcEntry	1, 2354
	dplcEntry	1, 2347
	dplcEntry	1, 2351
	dplcEntry	1, 2355
	dplcEntry	1, 2348
	dplcEntry	1, 2352
	dplcEntry	1, 2356
	dplcEntry	1, 2349
	dplcEntry	1, 2353
	dplcEntry	1, 2357
SonPLC_Walk12_End

SonPLC_Walk13:	dplcHeader
	dplcEntry	1, 2359
	dplcEntry	1, 2361
	dplcEntry	1, 2358
	dplcEntry	1, 2362
	dplcEntry	1, 2360
	dplcEntry	2, 2363
	dplcEntry	1, 2367
	dplcEntry	1, 2370
	dplcEntry	1, 2365
	dplcEntry	1, 2368
	dplcEntry	1, 2371
	dplcEntry	1, 2366
	dplcEntry	1, 2369
	dplcEntry	1, 2372
SonPLC_Walk13_End

SonPLC_Walk14:	dplcHeader
	dplcEntry	1, 2373
	dplcEntry	1, 2376
	dplcEntry	1, 2374
	dplcEntry	1, 2377
	dplcEntry	1, 2375
	dplcEntry	1, 2378
	dplcEntry	2, 2383
	dplcEntry	1, 2379
	dplcEntry	1, 2385
	dplcEntry	1, 2380
	dplcEntry	1, 2386
	dplcEntry	1, 2381
	dplcEntry	1, 2387
	dplcEntry	1, 2391
	dplcEntry	1, 2382
	dplcEntry	1, 2388
	dplcEntry	1, 2392
	dplcEntry	2, 2389
SonPLC_Walk14_End

SonPLC_Walk15:	dplcHeader
	dplcEntry	1, 2394
	dplcEntry	1, 2396
	dplcEntry	1, 2393
	dplcEntry	1, 2397
	dplcEntry	1, 2395
	dplcEntry	1, 2398
	dplcEntry	2, 2402
	dplcEntry	1, 2407
	dplcEntry	1, 2399
	dplcEntry	1, 2404
	dplcEntry	1, 2408
	dplcEntry	1, 2400
	dplcEntry	1, 2405
	dplcEntry	1, 2409
	dplcEntry	1, 2401
	dplcEntry	1, 2406
	dplcEntry	1, 2410
SonPLC_Walk15_End

SonPLC_Walk16:	dplcHeader
	dplcEntry	1, 50
	dplcEntry	1, 2417
	dplcEntry	1, 2411
	dplcEntry	1, 2414
	dplcEntry	1, 2412
	dplcEntry	1, 2415
	dplcEntry	1, 2413
	dplcEntry	1, 2416
	dplcEntry	5, 2418
	dplcEntry	1, 2425
	dplcEntry	1, 2423
	dplcEntry	1, 2426
	dplcEntry	1, 2424
	dplcEntry	1, 2427
SonPLC_Walk16_End

SonPLC_Walk21:	dplcHeader
	dplcEntry	2, 2431
	dplcEntry	1, 2428
	dplcEntry	1, 2433
	dplcEntry	1, 2429
	dplcEntry	1, 2434
	dplcEntry	1, 2430
	dplcEntry	1, 142
	dplcEntry	1, 2438
	dplcEntry	3, 144
	dplcEntry	3, 2435
	dplcEntry	1, 2439
	dplcEntry	1, 151
	dplcEntry	1, 2440
	dplcEntry	1, 153
	dplcEntry	1, 2441
	dplcEntry	2, 155
SonPLC_Walk21_End

SonPLC_Walk22:	dplcHeader
	dplcEntry	2, 2445
	dplcEntry	1, 2442
	dplcEntry	1, 2447
	dplcEntry	1, 2443
	dplcEntry	1, 2448
	dplcEntry	1, 2444
	dplcEntry	1, 158
	dplcEntry	3, 2449
	dplcEntry	1, 162
	dplcEntry	1, 2452
	dplcEntry	1, 164
	dplcEntry	1, 2453
	dplcEntry	1, 166
	dplcEntry	1, 2454
	dplcEntry	6, 168
SonPLC_Walk22_End

SonPLC_Walk23:	dplcHeader
	dplcEntry	2, 2457
	dplcEntry	1, 2455
	dplcEntry	1, 2459
	dplcEntry	1, 2456
	dplcEntry	1, 2460
	dplcEntry	2, 180
	dplcEntry	1, 2461
	dplcEntry	1, 2463
	dplcEntry	1, 2462
	dplcEntry	1, 2464
	dplcEntry	7, 186
SonPLC_Walk23_End

SonPLC_Walk24:	dplcHeader
	dplcEntry	2, 2467
	dplcEntry	1, 2465
	dplcEntry	1, 2469
	dplcEntry	1, 2466
	dplcEntry	1, 2470
	dplcEntry	4, 199
	dplcEntry	1, 2471
	dplcEntry	1, 2475
	dplcEntry	1, 2472
	dplcEntry	1, 2476
	dplcEntry	1, 2473
	dplcEntry	1, 2477
	dplcEntry	1, 2474
	dplcEntry	6, 210
SonPLC_Walk24_End

SonPLC_Walk25:	dplcHeader
	dplcEntry	2, 2480
	dplcEntry	1, 2478
	dplcEntry	1, 2482
	dplcEntry	1, 2479
	dplcEntry	1, 2483
	dplcEntry	2, 216
	dplcEntry	1, 2484
	dplcEntry	1, 2487
	dplcEntry	1, 2485
	dplcEntry	1, 2488
	dplcEntry	1, 2486
	dplcEntry	1, 2489
	dplcEntry	5, 224
SonPLC_Walk25_End

SonPLC_Walk26:	dplcHeader
	dplcEntry	2, 2493
	dplcEntry	1, 2490
	dplcEntry	1, 2495
	dplcEntry	1, 2491
	dplcEntry	1, 2496
	dplcEntry	1, 2492
	dplcEntry	1, 158
	dplcEntry	2, 2497
	dplcEntry	1, 2500
	dplcEntry	1, 2499
	dplcEntry	1, 2501
	dplcEntry	1, 233
	dplcEntry	1, 2502
	dplcEntry	5, 235
SonPLC_Walk26_End

SonPLC_Walk31:	dplcHeader
	dplcEntry	1, 2504
	dplcEntry	1, 2506
	dplcEntry	1, 2510
	dplcEntry	1, 243
	dplcEntry	1, 2503
	dplcEntry	1, 2507
	dplcEntry	1, 2511
	dplcEntry	1, 2514
	dplcEntry	1, 248
	dplcEntry	1, 2505
	dplcEntry	4, 250
	dplcEntry	2, 2508
	dplcEntry	1, 2512
	dplcEntry	1, 257
	dplcEntry	1, 2513
	dplcEntry	3, 259
SonPLC_Walk31_End

SonPLC_Walk32:	dplcHeader
	dplcEntry	1, 2516
	dplcEntry	1, 2518
	dplcEntry	1, 2522
	dplcEntry	1, 243
	dplcEntry	1, 2515
	dplcEntry	1, 2519
	dplcEntry	1, 2523
	dplcEntry	1, 2526
	dplcEntry	1, 262
	dplcEntry	1, 2517
	dplcEntry	1, 2520
	dplcEntry	1, 2524
	dplcEntry	2, 266
	dplcEntry	1, 2521
	dplcEntry	1, 2525
	dplcEntry	4, 270
SonPLC_Walk32_End

SonPLC_Walk33:	dplcHeader
	dplcEntry	1, 2528
	dplcEntry	1, 2530
	dplcEntry	1, 2534
	dplcEntry	1, 2527
	dplcEntry	1, 2531
	dplcEntry	1, 2535
	dplcEntry	1, 2529
	dplcEntry	1, 2532
	dplcEntry	1, 2536
	dplcEntry	1, 283
	dplcEntry	1, 2533
	dplcEntry	1, 2537
	dplcEntry	3, 286
SonPLC_Walk33_End

SonPLC_Walk34:	dplcHeader
	dplcEntry	1, 2539
	dplcEntry	1, 2542
	dplcEntry	1, 2546
	dplcEntry	1, 2538
	dplcEntry	1, 2543
	dplcEntry	1, 2547
	dplcEntry	1, 289
	dplcEntry	1, 2541
	dplcEntry	1, 291
	dplcEntry	1, 2540
	dplcEntry	2, 293
	dplcEntry	1, 2545
	dplcEntry	1, 2544
	dplcEntry	1, 2548
	dplcEntry	1, 298
	dplcEntry	1, 2549
	dplcEntry	3, 300
SonPLC_Walk34_End

SonPLC_Walk35:	dplcHeader
	dplcEntry	1, 2551
	dplcEntry	1, 2553
	dplcEntry	1, 2557
	dplcEntry	1, 2550
	dplcEntry	1, 2554
	dplcEntry	1, 2558
	dplcEntry	1, 2552
	dplcEntry	1, 2555
	dplcEntry	1, 2559
	dplcEntry	2, 306
	dplcEntry	1, 2556
	dplcEntry	1, 2560
	dplcEntry	5, 310
SonPLC_Walk35_End

SonPLC_Walk36:	dplcHeader
	dplcEntry	1, 2562
	dplcEntry	1, 2564
	dplcEntry	1, 2569
	dplcEntry	1, 243
	dplcEntry	1, 2561
	dplcEntry	1, 2565
	dplcEntry	1, 2570
	dplcEntry	1, 2573
	dplcEntry	1, 262
	dplcEntry	1, 2563
	dplcEntry	1, 2566
	dplcEntry	1, 2571
	dplcEntry	1, 318
	dplcEntry	1, 2567
	dplcEntry	1, 2572
	dplcEntry	1, 321
	dplcEntry	1, 2568
	dplcEntry	1, 323
SonPLC_Walk36_End

SonPLC_Walk41:	dplcHeader
	dplcEntry	1, 2577
	dplcEntry	1, 2581
	dplcEntry	1, 2585
	dplcEntry	1, 2579
	dplcEntry	1, 2582
	dplcEntry	1, 2586
	dplcEntry	2, 330
	dplcEntry	1, 2576
	dplcEntry	1, 333
	dplcEntry	1, 2574
	dplcEntry	1, 2580
	dplcEntry	1, 2583
	dplcEntry	1, 2575
	dplcEntry	1, 2578
	dplcEntry	1, 2584
	dplcEntry	3, 340
	dplcEntry	1, 2587
	dplcEntry	1, 344
SonPLC_Walk41_End

SonPLC_Walk42:	dplcHeader
	dplcEntry	1, 2590
	dplcEntry	1, 2594
	dplcEntry	1, 2598
	dplcEntry	1, 2593
	dplcEntry	1, 2595
	dplcEntry	1, 2599
	dplcEntry	5, 345
	dplcEntry	1, 2588
	dplcEntry	2, 351
	dplcEntry	1, 2591
	dplcEntry	1, 2596
	dplcEntry	1, 2589
	dplcEntry	1, 2592
	dplcEntry	1, 2597
	dplcEntry	3, 358
	dplcEntry	1, 2600
SonPLC_Walk42_End

SonPLC_Walk43:	dplcHeader
	dplcEntry	1, 2601
	dplcEntry	1, 2605
	dplcEntry	1, 2609
	dplcEntry	1, 2603
	dplcEntry	1, 2606
	dplcEntry	1, 2610
	dplcEntry	4, 367
	dplcEntry	1, 2604
	dplcEntry	2, 372
	dplcEntry	1, 2602
	dplcEntry	3, 375
	dplcEntry	2, 2607
SonPLC_Walk43_End

SonPLC_Walk44:	dplcHeader
	dplcEntry	1, 2614
	dplcEntry	1, 2618
	dplcEntry	1, 2622
	dplcEntry	1, 2616
	dplcEntry	1, 2619
	dplcEntry	1, 2623
	dplcEntry	1, 386
	dplcEntry	1, 2611
	dplcEntry	3, 388
	dplcEntry	1, 2612
	dplcEntry	1, 2617
	dplcEntry	1, 2613
	dplcEntry	1, 2615
	dplcEntry	4, 395
	dplcEntry	2, 2620
	dplcEntry	1, 401
SonPLC_Walk44_End

SonPLC_Walk45:	dplcHeader
	dplcEntry	1, 2626
	dplcEntry	1, 2630
	dplcEntry	1, 2634
	dplcEntry	1, 2628
	dplcEntry	1, 2631
	dplcEntry	1, 2635
	dplcEntry	3, 402
	dplcEntry	1, 2625
	dplcEntry	1, 2629
	dplcEntry	1, 407
	dplcEntry	1, 2624
	dplcEntry	1, 2627
	dplcEntry	3, 410
	dplcEntry	2, 2632
SonPLC_Walk45_End

SonPLC_Walk46:	dplcHeader
	dplcEntry	1, 2638
	dplcEntry	1, 2642
	dplcEntry	1, 2646
	dplcEntry	1, 2640
	dplcEntry	1, 2643
	dplcEntry	1, 2647
	dplcEntry	2, 415
	dplcEntry	1, 2641
	dplcEntry	1, 418
	dplcEntry	1, 2636
	dplcEntry	1, 2639
	dplcEntry	3, 421
	dplcEntry	1, 2637
	dplcEntry	1, 351
	dplcEntry	2, 2644
	dplcEntry	1, 2648
SonPLC_Walk46_End

SonPLC_Run11:	dplcHeader
	dplcEntry	1, 2649
	dplcEntry	1, 2652
	dplcEntry	1, 2650
	dplcEntry	1, 2653
	dplcEntry	1, 2651
	dplcEntry	1, 2654
	dplcEntry	2, 2658
	dplcEntry	1, 434
	dplcEntry	1, 2655
	dplcEntry	1, 2660
	dplcEntry	1, 437
	dplcEntry	1, 2656
	dplcEntry	1, 2661
	dplcEntry	1, 440
	dplcEntry	1, 2657
	dplcEntry	2, 442
SonPLC_Run11_End

SonPLC_Run12:	dplcHeader
	dplcEntry	1, 2663
	dplcEntry	1, 2665
	dplcEntry	1, 2662
	dplcEntry	1, 2666
	dplcEntry	1, 2664
	dplcEntry	1, 2667
	dplcEntry	3, 444
	dplcEntry	1, 2668
	dplcEntry	1, 2671
	dplcEntry	1, 449
	dplcEntry	1, 2669
	dplcEntry	1, 2672
	dplcEntry	1, 452
	dplcEntry	1, 2670
	dplcEntry	2, 454
SonPLC_Run12_End

SonPLC_Run13:	dplcHeader
	dplcEntry	1, 2673
	dplcEntry	1, 2676
	dplcEntry	1, 2674
	dplcEntry	1, 2677
	dplcEntry	1, 2675
	dplcEntry	1, 2678
	dplcEntry	1, 2682
	dplcEntry	2, 457
	dplcEntry	1, 2679
	dplcEntry	1, 2683
	dplcEntry	1, 461
	dplcEntry	1, 2680
	dplcEntry	1, 2684
	dplcEntry	1, 464
	dplcEntry	1, 2681
	dplcEntry	2, 466
SonPLC_Run13_End

SonPLC_Run14:	dplcHeader
	dplcEntry	1, 2686
	dplcEntry	1, 2688
	dplcEntry	1, 2685
	dplcEntry	1, 2689
	dplcEntry	1, 2687
	dplcEntry	1, 2690
	dplcEntry	3, 468
	dplcEntry	1, 2691
	dplcEntry	1, 2694
	dplcEntry	1, 473
	dplcEntry	1, 2692
	dplcEntry	1, 2695
	dplcEntry	1, 476
	dplcEntry	1, 2693
	dplcEntry	2, 478
SonPLC_Run14_End

SonPLC_Run21:	dplcHeader
	dplcEntry	1, 480
	dplcEntry	1, 2698
	dplcEntry	1, 2696
	dplcEntry	1, 2699
	dplcEntry	1, 2697
	dplcEntry	1, 2700
	dplcEntry	2, 486
	dplcEntry	1, 2701
	dplcEntry	1, 2704
	dplcEntry	1, 490
	dplcEntry	1, 2702
	dplcEntry	1, 2705
	dplcEntry	1, 2707
	dplcEntry	1, 494
	dplcEntry	1, 2706
	dplcEntry	4, 496
	dplcEntry	1, 2703
SonPLC_Run21_End

SonPLC_Run22:	dplcHeader
	dplcEntry	2, 2710
	dplcEntry	1, 2708
	dplcEntry	1, 2712
	dplcEntry	1, 2709
	dplcEntry	1, 2713
	dplcEntry	2, 507
	dplcEntry	1, 2714
	dplcEntry	2, 510
	dplcEntry	2, 2715
	dplcEntry	2, 514
	dplcEntry	1, 2717
	dplcEntry	4, 517
SonPLC_Run22_End

SonPLC_Run23:	dplcHeader
	dplcEntry	1, 480
	dplcEntry	1, 2720
	dplcEntry	1, 2718
	dplcEntry	1, 2721
	dplcEntry	1, 2719
	dplcEntry	1, 2722
	dplcEntry	2, 521
	dplcEntry	1, 2723
	dplcEntry	1, 2726
	dplcEntry	1, 525
	dplcEntry	1, 2724
	dplcEntry	1, 2728
	dplcEntry	2, 528
	dplcEntry	1, 2727
	dplcEntry	4, 531
	dplcEntry	1, 2725
SonPLC_Run23_End

SonPLC_Run24:	dplcHeader
	dplcEntry	2, 2731
	dplcEntry	1, 2729
	dplcEntry	1, 2733
	dplcEntry	1, 2730
	dplcEntry	1, 2734
	dplcEntry	2, 507
	dplcEntry	1, 2735
	dplcEntry	2, 536
	dplcEntry	2, 2736
	dplcEntry	2, 540
	dplcEntry	2, 2738
	dplcEntry	3, 544
SonPLC_Run24_End

SonPLC_Run31:	dplcHeader
	dplcEntry	1, 2741
	dplcEntry	1, 2743
	dplcEntry	1, 2747
	dplcEntry	1, 2740
	dplcEntry	1, 2744
	dplcEntry	1, 2748
	dplcEntry	1, 2742
	dplcEntry	1, 2745
	dplcEntry	2, 2750
	dplcEntry	1, 557
	dplcEntry	1, 2746
	dplcEntry	1, 2749
	dplcEntry	1, 2752
	dplcEntry	4, 561
SonPLC_Run31_End

SonPLC_Run32:	dplcHeader
	dplcEntry	1, 2754
	dplcEntry	1, 2756
	dplcEntry	1, 2760
	dplcEntry	1, 2753
	dplcEntry	1, 2757
	dplcEntry	1, 2761
	dplcEntry	1, 2755
	dplcEntry	1, 2758
	dplcEntry	1, 2763
	dplcEntry	2, 568
	dplcEntry	1, 2759
	dplcEntry	1, 2762
	dplcEntry	5, 572
SonPLC_Run32_End

SonPLC_Run33:	dplcHeader
	dplcEntry	1, 2765
	dplcEntry	1, 2767
	dplcEntry	1, 2771
	dplcEntry	1, 2764
	dplcEntry	1, 2768
	dplcEntry	1, 2772
	dplcEntry	1, 2766
	dplcEntry	1, 2769
	dplcEntry	2, 2774
	dplcEntry	1, 581
	dplcEntry	1, 2770
	dplcEntry	1, 2773
	dplcEntry	5, 584
SonPLC_Run33_End

SonPLC_Run34:	dplcHeader
	dplcEntry	1, 2777
	dplcEntry	1, 2779
	dplcEntry	1, 2783
	dplcEntry	1, 2776
	dplcEntry	1, 2780
	dplcEntry	1, 2784
	dplcEntry	1, 2778
	dplcEntry	1, 2781
	dplcEntry	1, 2786
	dplcEntry	2, 592
	dplcEntry	1, 2782
	dplcEntry	1, 2785
	dplcEntry	5, 596
SonPLC_Run34_End

SonPLC_Run41:	dplcHeader
	dplcEntry	1, 2788
	dplcEntry	1, 2793
	dplcEntry	1, 603
	dplcEntry	1, 2790
	dplcEntry	1, 2794
	dplcEntry	1, 2797
	dplcEntry	4, 607
	dplcEntry	1, 2792
	dplcEntry	1, 2795
	dplcEntry	1, 613
	dplcEntry	1, 2787
	dplcEntry	1, 2789
	dplcEntry	1, 2796
	dplcEntry	2, 617
	dplcEntry	1, 2791
	dplcEntry	1, 620
	dplcEntry	1, 2798
SonPLC_Run41_End

SonPLC_Run42:	dplcHeader
	dplcEntry	1, 622
	dplcEntry	1, 2800
	dplcEntry	1, 2804
	dplcEntry	1, 2807
	dplcEntry	1, 626
	dplcEntry	1, 2802
	dplcEntry	1, 2805
	dplcEntry	1, 2808
	dplcEntry	2, 630
	dplcEntry	1, 2803
	dplcEntry	1, 2806
	dplcEntry	1, 634
	dplcEntry	1, 2799
	dplcEntry	1, 2801
	dplcEntry	5, 637
SonPLC_Run42_End

SonPLC_Run43:	dplcHeader
	dplcEntry	1, 2810
	dplcEntry	1, 2814
	dplcEntry	1, 603
	dplcEntry	1, 2812
	dplcEntry	1, 2815
	dplcEntry	1, 2818
	dplcEntry	4, 642
	dplcEntry	1, 2813
	dplcEntry	1, 2816
	dplcEntry	1, 648
	dplcEntry	1, 2809
	dplcEntry	1, 2811
	dplcEntry	1, 2817
	dplcEntry	4, 652
	dplcEntry	1, 2819
SonPLC_Run43_End

SonPLC_Run44:	dplcHeader
	dplcEntry	1, 622
	dplcEntry	1, 2822
	dplcEntry	1, 2826
	dplcEntry	1, 2829
	dplcEntry	1, 626
	dplcEntry	1, 2824
	dplcEntry	1, 2827
	dplcEntry	1, 2830
	dplcEntry	2, 656
	dplcEntry	1, 2825
	dplcEntry	1, 2828
	dplcEntry	1, 660
	dplcEntry	1, 2820
	dplcEntry	1, 2823
	dplcEntry	2, 663
	dplcEntry	1, 2821
	dplcEntry	2, 666
SonPLC_Run44_End

SonPLC_Roll1:	dplcHeader
	dplcEntry	1, 2833
	dplcEntry	1, 2835
	dplcEntry	1, 2839
	dplcEntry	1, 671
	dplcEntry	1, 2831
	dplcEntry	1, 2836
	dplcEntry	1, 2840
	dplcEntry	1, 2842
	dplcEntry	1, 2832
	dplcEntry	1, 2837
	dplcEntry	1, 2841
	dplcEntry	1, 2843
	dplcEntry	1, 2834
	dplcEntry	1, 2838
	dplcEntry	2, 682
SonPLC_Roll1_End

SonPLC_Roll2:	dplcHeader
	dplcEntry	1, 2847
	dplcEntry	2, 2851
	dplcEntry	1, 687
	dplcEntry	1, 2844
	dplcEntry	1, 2848
	dplcEntry	1, 2853
	dplcEntry	1, 691
	dplcEntry	1, 2845
	dplcEntry	1, 2849
	dplcEntry	1, 2854
	dplcEntry	1, 2856
	dplcEntry	1, 2846
	dplcEntry	1, 2850
	dplcEntry	1, 2855
	dplcEntry	1, 2857
SonPLC_Roll2_End

SonPLC_Roll3:	dplcHeader
	dplcEntry	2, 700
	dplcEntry	1, 2867
	dplcEntry	1, 703
	dplcEntry	1, 2859
	dplcEntry	1, 2861
	dplcEntry	1, 2864
	dplcEntry	1, 2868
	dplcEntry	1, 2858
	dplcEntry	1, 2862
	dplcEntry	1, 2865
	dplcEntry	1, 2869
	dplcEntry	1, 2860
	dplcEntry	1, 2863
	dplcEntry	1, 2866
	dplcEntry	1, 2870
SonPLC_Roll3_End

SonPLC_Roll4:	dplcHeader
	dplcEntry	2, 2872
	dplcEntry	1, 2877
	dplcEntry	1, 719
	dplcEntry	1, 2871
	dplcEntry	1, 2874
	dplcEntry	1, 2878
	dplcEntry	2, 723
	dplcEntry	1, 2875
	dplcEntry	1, 2879
	dplcEntry	2, 727
	dplcEntry	1, 2876
	dplcEntry	1, 2880
	dplcEntry	1, 731
SonPLC_Roll4_End

SonPLC_Roll5:	dplcHeader
	dplcEntry	1, 2883
	dplcEntry	1, 2885
	dplcEntry	1, 2889
	dplcEntry	1, 2893
	dplcEntry	1, 2881
	dplcEntry	1, 2886
	dplcEntry	1, 2890
	dplcEntry	1, 2894
	dplcEntry	1, 2882
	dplcEntry	1, 2887
	dplcEntry	1, 2891
	dplcEntry	1, 2895
	dplcEntry	1, 2884
	dplcEntry	1, 2888
	dplcEntry	1, 2892
	dplcEntry	1, 2896
SonPLC_Roll5_End

SonPLC_Warp1:	dplcHeader
	dplcEntry	1, 2900
	dplcEntry	1, 2902
	dplcEntry	1, 2907
	dplcEntry	1, 2897
	dplcEntry	1, 2903
	dplcEntry	1, 2908
	dplcEntry	1, 2898
	dplcEntry	1, 2904
	dplcEntry	1, 2909
	dplcEntry	1, 2899
	dplcEntry	1, 2905
	dplcEntry	1, 2910
	dplcEntry	1, 2901
	dplcEntry	1, 2906
	dplcEntry	1, 2911
SonPLC_Warp1_End

SonPLC_Warp2:	dplcHeader
	dplcEntry	1, 763
	dplcEntry	2, 2918
	dplcEntry	1, 2923
	dplcEntry	2, 2914
	dplcEntry	1, 2920
	dplcEntry	1, 2924
	dplcEntry	1, 2912
	dplcEntry	1, 2916
	dplcEntry	1, 2921
	dplcEntry	1, 2925
	dplcEntry	1, 2913
	dplcEntry	1, 2917
	dplcEntry	1, 2922
	dplcEntry	1, 778
SonPLC_Warp2_End

SonPLC_Warp3:	dplcHeader
	dplcEntry	1, 2927
	dplcEntry	1, 2929
	dplcEntry	1, 2932
	dplcEntry	1, 2935
	dplcEntry	1, 2926
	dplcEntry	1, 2930
	dplcEntry	1, 2933
	dplcEntry	1, 2936
	dplcEntry	1, 2928
	dplcEntry	1, 2931
	dplcEntry	1, 2934
	dplcEntry	1, 2937
	dplcEntry	1, 2940
	dplcEntry	2, 2938
SonPLC_Warp3_End

SonPLC_Warp4:	dplcHeader
	dplcEntry	2, 2943
	dplcEntry	1, 2948
	dplcEntry	1, 797
	dplcEntry	1, 2941
	dplcEntry	1, 2945
	dplcEntry	1, 2949
	dplcEntry	1, 2952
	dplcEntry	1, 2942
	dplcEntry	1, 2946
	dplcEntry	1, 2950
	dplcEntry	1, 2953
	dplcEntry	1, 806
	dplcEntry	1, 2947
	dplcEntry	1, 2951
	dplcEntry	1, 2954
SonPLC_Warp4_End

SonPLC_Stop1:	dplcHeader
	dplcEntry	1, 2957
	dplcEntry	1, 2960
	dplcEntry	1, 2955
	dplcEntry	1, 2958
	dplcEntry	1, 2956
	dplcEntry	1, 2959
	dplcEntry	3, 816
	dplcEntry	1, 2961
	dplcEntry	2, 820
	dplcEntry	2, 2962
	dplcEntry	4, 824
SonPLC_Stop1_End

SonPLC_Stop2:	dplcHeader
	dplcEntry	1, 2965
	dplcEntry	1, 2969
	dplcEntry	1, 2964
	dplcEntry	1, 2967
	dplcEntry	1, 2966
	dplcEntry	1, 2968
	dplcEntry	2, 834
	dplcEntry	1, 2970
	dplcEntry	1, 837
	dplcEntry	2, 2971
	dplcEntry	5, 840
SonPLC_Stop2_End

SonPLC_Duck:	dplcHeader
	dplcEntry	1, 2974
	dplcEntry	1, 2973
	dplcEntry	1, 2977
	dplcEntry	1, 2980
	dplcEntry	1, 2975
	dplcEntry	1, 2978
	dplcEntry	1, 2976
	dplcEntry	1, 2979
	dplcEntry	1, 853
	dplcEntry	1, 2981
	dplcEntry	3, 2983
	dplcEntry	1, 2982
SonPLC_Duck_End

SonPLC_Balance1:	dplcHeader
	dplcEntry	1, 2988
	dplcEntry	2, 2986
	dplcEntry	1, 2992
	dplcEntry	2, 863
	dplcEntry	1, 2991
	dplcEntry	3, 866
	dplcEntry	1, 2990
	dplcEntry	1, 2993
	dplcEntry	1, 2995
	dplcEntry	1, 872
	dplcEntry	1, 2989
	dplcEntry	1, 874
	dplcEntry	1, 2994
	dplcEntry	5, 876
SonPLC_Balance1_End

SonPLC_Balance2:	dplcHeader
	dplcEntry	1, 2998
	dplcEntry	1, 3001
	dplcEntry	1, 883
	dplcEntry	1, 2997
	dplcEntry	1, 3000
	dplcEntry	1, 886
	dplcEntry	1, 2996
	dplcEntry	1, 2999
	dplcEntry	1, 3003
	dplcEntry	1, 890
	dplcEntry	1, 3002
	dplcEntry	1, 3004
	dplcEntry	2, 893
	dplcEntry	1, 3006
	dplcEntry	1, 896
	dplcEntry	1, 3005
	dplcEntry	3, 898
	dplcEntry	1, 113
SonPLC_Balance2_End

SonPLC_Float1:	dplcHeader
	dplcEntry	1, 3008
	dplcEntry	1, 3010
	dplcEntry	1, 3007
	dplcEntry	1, 3011
	dplcEntry	1, 3009
	dplcEntry	1, 3012
	dplcEntry	4, 907
	dplcEntry	1, 3013
	dplcEntry	1, 912
	dplcEntry	1, 3014
	dplcEntry	2, 914
SonPLC_Float1_End

SonPLC_Float2:	dplcHeader
	dplcEntry	3, 916
	dplcEntry	1, 3016
	dplcEntry	2, 920
	dplcEntry	1, 3015
	dplcEntry	1, 3017
	dplcEntry	1, 924
SonPLC_Float2_End

SonPLC_Float3:	dplcHeader
	dplcEntry	2, 925
	dplcEntry	2, 3020
	dplcEntry	1, 3018
	dplcEntry	1, 3022
	dplcEntry	1, 3019
	dplcEntry	1, 3023
	dplcEntry	2, 933
	dplcEntry	1, 3024
	dplcEntry	2, 936
SonPLC_Float3_End

SonPLC_Float4:	dplcHeader
	dplcEntry	1, 3026
	dplcEntry	1, 3028
	dplcEntry	1, 3025
	dplcEntry	1, 3029
	dplcEntry	1, 3027
	dplcEntry	1, 3030
	dplcEntry	4, 944
	dplcEntry	1, 3031
	dplcEntry	1, 949
	dplcEntry	1, 3032
	dplcEntry	2, 951
SonPLC_Float4_End

SonPLC_Spring:	dplcHeader
	dplcEntry	2, 3035
	dplcEntry	1, 3039
	dplcEntry	1, 956
	dplcEntry	1, 3033
	dplcEntry	1, 3037
	dplcEntry	2, 3040
	dplcEntry	1, 3034
	dplcEntry	1, 3038
	dplcEntry	1, 963
	dplcEntry	2, 3042
	dplcEntry	2, 966
SonPLC_Spring_End

SonPLC_Hang1:	dplcHeader
	dplcEntry	3, 968
	dplcEntry	1, 3046
	dplcEntry	2, 972
	dplcEntry	1, 3044
	dplcEntry	1, 3048
	dplcEntry	1, 976
	dplcEntry	1, 3045
	dplcEntry	1, 3049
	dplcEntry	1, 979
	dplcEntry	1, 3050
	dplcEntry	3, 981
	dplcEntry	1, 3047
	dplcEntry	1, 985
SonPLC_Hang1_End

SonPLC_Hang2:	dplcHeader
	dplcEntry	3, 986
	dplcEntry	1, 3052
	dplcEntry	1, 3055
	dplcEntry	1, 991
	dplcEntry	1, 3051
	dplcEntry	1, 3056
	dplcEntry	1, 994
	dplcEntry	1, 3053
	dplcEntry	1, 3057
	dplcEntry	1, 997
	dplcEntry	1, 3058
	dplcEntry	3, 999
	dplcEntry	1, 3054
	dplcEntry	1, 1003
SonPLC_Hang2_End

SonPLC_Leap1:	dplcHeader
	dplcEntry	1, 3059
	dplcEntry	1, 3062
	dplcEntry	1, 1006
	dplcEntry	1, 3060
	dplcEntry	1, 3063
	dplcEntry	1, 3065
	dplcEntry	1, 3061
	dplcEntry	1, 3064
	dplcEntry	1, 3066
	dplcEntry	4, 1013
	dplcEntry	1, 3067
	dplcEntry	1, 3069
	dplcEntry	1, 3068
	dplcEntry	4, 1020
SonPLC_Leap1_End

SonPLC_Leap2:	dplcHeader
	dplcEntry	1, 3070
	dplcEntry	1, 3073
	dplcEntry	1, 1026
	dplcEntry	1, 3071
	dplcEntry	1, 3074
	dplcEntry	1, 3076
	dplcEntry	1, 3072
	dplcEntry	1, 3075
	dplcEntry	1, 3077
	dplcEntry	2, 1033
	dplcEntry	2, 1015
	dplcEntry	1, 3078
	dplcEntry	1, 3080
	dplcEntry	1, 3079
	dplcEntry	4, 1020
SonPLC_Leap2_End

SonPLC_Push1:	dplcHeader
	dplcEntry	1, 3082
	dplcEntry	1, 3086
	dplcEntry	1, 1037
	dplcEntry	1, 3081
	dplcEntry	1, 3084
	dplcEntry	1, 3087
	dplcEntry	1, 3083
	dplcEntry	1, 3085
	dplcEntry	1, 3088
	dplcEntry	2, 1044
	dplcEntry	1, 3089
	dplcEntry	1, 1047
	dplcEntry	1, 3090
	dplcEntry	1, 1049
	dplcEntry	1, 3091
	dplcEntry	1, 1051
SonPLC_Push1_End

SonPLC_Push2:	dplcHeader
	dplcEntry	1, 3093
	dplcEntry	1, 3097
	dplcEntry	1, 1054
	dplcEntry	1, 3092
	dplcEntry	1, 3095
	dplcEntry	1, 3098
	dplcEntry	1, 3094
	dplcEntry	1, 3096
	dplcEntry	1, 3099
	dplcEntry	1, 3101
	dplcEntry	1, 3100
	dplcEntry	3, 1063
SonPLC_Push2_End

SonPLC_Push3:	dplcHeader
	dplcEntry	1, 3103
	dplcEntry	1, 3107
	dplcEntry	1, 1068
	dplcEntry	1, 3102
	dplcEntry	1, 3105
	dplcEntry	1, 3108
	dplcEntry	1, 3104
	dplcEntry	1, 3106
	dplcEntry	1, 3109
	dplcEntry	2, 1075
	dplcEntry	1, 3111
	dplcEntry	1, 1078
	dplcEntry	1, 3110
	dplcEntry	3, 1080
SonPLC_Push3_End

SonPLC_Push4:	dplcHeader
	dplcEntry	1, 3113
	dplcEntry	1, 3117
	dplcEntry	1, 1054
	dplcEntry	1, 3112
	dplcEntry	1, 3115
	dplcEntry	1, 3118
	dplcEntry	1, 3114
	dplcEntry	1, 3116
	dplcEntry	1, 3119
	dplcEntry	1, 3121
	dplcEntry	1, 3120
	dplcEntry	3, 1085
SonPLC_Push4_End

SonPLC_Surf:	dplcHeader
	dplcEntry	1, 3123
	dplcEntry	1, 3125
	dplcEntry	1, 3122
	dplcEntry	1, 3126
	dplcEntry	1, 3124
	dplcEntry	2, 3127
	dplcEntry	2, 1095
	dplcEntry	2, 3129
	dplcEntry	2, 1099
	dplcEntry	1, 3131
	dplcEntry	4, 1102
SonPLC_Surf_End

SonPLC_BubStand:	dplcHeader
	dplcEntry	3, 3135
	dplcEntry	1, 3133
	dplcEntry	1, 1110
	dplcEntry	1, 3138
	dplcEntry	1, 3134
	dplcEntry	1, 1113
	dplcEntry	2, 3139
	dplcEntry	3, 1116
	dplcEntry	1, 3132
SonPLC_BubStand_End

SonPLC_Death:	dplcHeader
	dplcEntry	8, $460
	dplcEntry	2, $468
	dplcEntry	$C, $46A
SonPLC_Death_End

SonPLC_Drown:	dplcHeader
	dplcEntry	3, 1142
	dplcEntry	1, 3143
	dplcEntry	1, 3141
	dplcEntry	1, 3144
	dplcEntry	1, 3142
	dplcEntry	1, 3145
	dplcEntry	4, 1150
	dplcEntry	1, 3146
	dplcEntry	1, 3148
	dplcEntry	1, 3147
	dplcEntry	1, 3149
	dplcEntry	5, 1158
SonPLC_Drown_End

SonPLC_Burnt:	dplcHeader
	dplcEntry	2, 1163
	dplcEntry	1, 3151
	dplcEntry	1, 3153
	dplcEntry	1, 3150
	dplcEntry	1, 3154
	dplcEntry	1, 3152
	dplcEntry	1, 3155
	dplcEntry	2, 1150
	dplcEntry	2, 1171
	dplcEntry	1, 3156
	dplcEntry	1, 3158
	dplcEntry	1, 3157
	dplcEntry	1, 3159
	dplcEntry	5, 1158
SonPLC_Burnt_End

SonPLC_Shrink1:	dplcHeader
	dplcEntry	1, 3161
	dplcEntry	1, 3160
	dplcEntry	2, 3162
	dplcEntry	3, 1181
	dplcEntry	1, 3164
	dplcEntry	1, 3166
	dplcEntry	1, 3168
	dplcEntry	1, 1187
	dplcEntry	1, 3165
	dplcEntry	1, 3167
	dplcEntry	1, 3169
	dplcEntry	5, 1191
SonPLC_Shrink1_End

SonPLC_Shrink2:	dplcHeader
	dplcEntry	1, 3172
	dplcEntry	2, 3170
	dplcEntry	1, 3173
	dplcEntry	2, 1200
	dplcEntry	1, 3174
	dplcEntry	1, 3176
	dplcEntry	1, 3178
	dplcEntry	1, 3175
	dplcEntry	1, 3177
	dplcEntry	1, 3179
	dplcEntry	6, 1208
SonPLC_Shrink2_End

SonPLC_Shrink3:	dplcHeader
	dplcEntry	1, 3180
	dplcEntry	1, 3183
	dplcEntry	2, 1216
	dplcEntry	1, 3181
	dplcEntry	1, 1219
	dplcEntry	1, 3185
	dplcEntry	1, 1221
	dplcEntry	1, 3182
	dplcEntry	1, 3184
	dplcEntry	2, 1224
SonPLC_Shrink3_End

SonPLC_Shrink4:	dplcHeader
	dplcEntry	1, 3186
	dplcEntry	1, 3189
	dplcEntry	1, 1228
	dplcEntry	2, 3187
	dplcEntry	1, 1231
SonPLC_Shrink4_End

SonPLC_Shrink5:	dplcHeader
	dplcEntry	2, 3190
SonPLC_Shrink5_End

SonPLC_Injury:	dplcHeader
	dplcEntry	2, 1234
	dplcEntry	1, 3198
	dplcEntry	1, 3192
	dplcEntry	1, 3194
	dplcEntry	1, 3197
	dplcEntry	1, 3193
	dplcEntry	1, 3195
	dplcEntry	2, 1242
	dplcEntry	1, 3196
	dplcEntry	7, 1245
SonPLC_Injury_End

SonPLC_GetAir:	dplcHeader
	dplcEntry	1, 3199
	dplcEntry	1, 3202
	dplcEntry	1, 3200
	dplcEntry	1, 3203
	dplcEntry	1, 3201
	dplcEntry	4, 1257
	dplcEntry	1, 3204
	dplcEntry	1, 3206
	dplcEntry	1, 1263
	dplcEntry	1, 3205
	dplcEntry	1, 3207
	dplcEntry	2, 1266
	dplcEntry	1, 3208
	dplcEntry	1, 1269
	dplcEntry	2, 109
SonPLC_GetAir_End

SonPLC_WaterSlide:	dplcHeader
	dplcEntry	1, 1270
	dplcEntry	1, 3211
	dplcEntry	1, 3216
	dplcEntry	1, 1273
	dplcEntry	1, 3209
	dplcEntry	1, 3212
	dplcEntry	1, 3215
	dplcEntry	1, 1277
	dplcEntry	1, 3210
	dplcEntry	1, 3213
	dplcEntry	3, 1280
	dplcEntry	1, 3214
	dplcEntry	5, 1284
SonPLC_WaterSlide_End

	even
