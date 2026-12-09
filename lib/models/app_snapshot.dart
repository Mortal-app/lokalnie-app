import 'package:flutter/material.dart';

import '../l10n/app_locale.dart';
import '../utils/play_demo_data.dart';
import 'announcement.dart';
import 'barter_offer.dart';
import 'camp_gear.dart';
import 'caretaker_note.dart';
import 'digital_help.dart';
import 'ev_charging.dart';
import 'grill_event.dart';
import 'jasien_guide.dart';
import 'air_quality.dart';
import 'animal_patrol.dart';
import 'cargo_carpool.dart';
import 'chess_club.dart';
import 'collector_fair.dart';
import 'lego_swap.dart';
import 'local_art.dart';
import 'medicine_chest.dart';
import 'memorial_guide.dart';
import 'block_tool.dart';
import 'classic_car.dart';
import 'emergency_rental.dart';
import 'green_waste.dart';
import 'home_module_visibility.dart';
import 'mushroom_trip.dart';
import 'parking_share.dart';
import 'smile_tutor.dart';
import 'time_capsule.dart';
import 'upcycle_craft.dart';
import 'voltage_outage.dart';
import 'walk_find.dart';
import 'finance_tip.dart';
import 'fishing_club.dart';
import 'heat_alert.dart';
import 'kid_costume.dart';
import 'mall_carpool.dart';
import 'model_fair.dart';
import 'pet_pro.dart';
import 'pram_rack.dart';
import 'rtv_repair.dart';
import 'street_archive.dart';
import 'widzew_skin.dart';
import 'app_error_log.dart';
import 'park_chess.dart';
import 'plant_hotel.dart';
import 'print_3d.dart';
import 'scam_alert.dart';
import 'senior_shop.dart';
import 'smog_filter.dart';
import 'solar_share.dart';
import 'sport_kit.dart';
import 'street_art.dart';
import 'water_pressure.dart';
import 'window_view.dart';
import 'airport_ride.dart';
import 'energy_recipe.dart';
import 'ewaste_point.dart';
import 'filament_share.dart';
import 'garden_tool_care.dart';
import 'indie_cinema.dart';
import 'gas_inspection.dart';
import 'hepa_tracker.dart';
import 'holy_cross_trip.dart';
import 'industry_memory.dart';
import 'lang_book.dart';
import 'mpo_bulky.dart';
import 'pcv_window.dart';
import 'polish_fantasy.dart';
import 'preserve_jar.dart';
import 'school_gear.dart';
import 'scooter_hub.dart';
import 'table_sport.dart';
import 'widzew_film.dart';
import 'air_plant.dart';
import 'balcony_wash.dart';
import 'car_policy.dart';
import 'dart_billiard.dart';
import 'eco_cleaner.dart';
import 'forest_forage.dart';
import 'lock_care.dart';
import 'phone_charge.dart';
import 'rock_metal.dart';
import 'seasonal_skate.dart';
import 'tram_photo.dart';
import 'amateur_theater.dart';
import 'aquarium_swap.dart';
import 'carpet_vac.dart';
import 'cinema_photo.dart';
import 'electro_ambient.dart';
import 'farm_stall.dart';
import 'garden_furniture.dart';
import 'kayak_trip.dart';
import 'lunchbox.dart';
import 'puzzle_swap.dart';
import 'water_filter.dart';
import 'balcony_herb.dart';
import 'bazaar_photo.dart';
import 'beach_gear.dart';
import 'bocce_meetup.dart';
import 'car_oil.dart';
import 'disco_retro.dart';
import 'pavement_clean.dart';
import 'pram_access.dart';
import 'roller_shutter.dart';
import 'sourdough.dart';
import 'thermal_trip.dart';
import 'badminton_meetup.dart';
import 'bench_paint.dart';
import 'bike_child.dart';
import 'fruit_preserve.dart';
import 'home_safe.dart';
import 'jazz_blues.dart';
import 'pavilion_photo.dart';
import 'parking_mark.dart';
import 'bieszczady_trip.dart';
import 'fruit_vinegar.dart';
import 'video_intercom.dart';
import 'baby_carrier.dart';
import 'tennis_squash.dart';
import 'classical_opera.dart';
import 'pitcher_filter.dart';
import 'clothes_bin.dart';
import 'aqua_stock.dart';
import 'school_photo.dart';
import 'sidewalk_salt.dart';
import 'landscape_park_trip.dart';
import 'veggie_pickle.dart';
import 'radiator_thermo.dart';
import 'archery_gear.dart';
import 'yard_game.dart';
import 'polish_film.dart';
import 'safety_kit.dart';
import 'soda_co2.dart';
import 'terrarium_pet.dart';
import 'park_photo.dart';
import 'sound_alert.dart';
import 'pet_bird.dart';
import 'smoke_alarm.dart';
import 'sourdough_shop.dart';
import 'sudety_trip.dart';
import 'lost_pet.dart';
import 'stair_clean.dart';
import 'streetball.dart';
import 'wildlife_shelter.dart';
import 'power_share.dart';
import 'safety_school.dart';
import 'wild_dump.dart';
import 'av_gear.dart';
import 'cine_club.dart';
import 'compost_swap.dart';
import 'fire_safety.dart';
import 'mobile_craft.dart';
import 'prl_furniture.dart';
import 'slab_museum.dart';
import 'sport_league.dart';
import 'staircase_code.dart';
import 'trailer_share.dart';
import 'weekend_trip.dart';
import 'baby_gear.dart';
import 'console_tourney.dart';
import 'found_plate.dart';
import 'generation_bridge.dart';
import 'home_sit.dart';
import 'home_stats_config.dart';
import 'industrial_guide.dart';
import 'jar_swap.dart';
import 'micro_business.dart';
import 'pet_blood.dart';
import 'workshop_tool.dart';
import 'youth_code.dart';
import 'bike_station.dart';
import 'bike_trip.dart';
import 'block_push.dart';
import 'board_game_night.dart';
import 'bulk_waste.dart';
import 'craft_workshop.dart';
import 'crossing_report.dart';
import 'garden_note.dart';
import 'green_path.dart';
import 'night_carpool.dart';
import 'photo_club.dart';
import 'school_eco_drive.dart';
import 'vinyl_swap.dart';
import 'workwear.dart';
import 'fitness_gear.dart';
import 'handy_job.dart';
import 'retro_gaming.dart';
import 'rod_share.dart';
import 'small_appliance.dart';
import 'widzew_architecture.dart';
import 'wildlife_care.dart';
import 'winter_help.dart';
import 'led_swap.dart';
import 'open_air_show.dart';
import 'playground_report.dart';
import 'school_book.dart';
import 'student_ride.dart';
import 'tailor_offer.dart';
import 'eco_collection.dart';
import 'fauna_sighting.dart';
import 'food_share.dart';
import 'kids_creation.dart';
import 'leftover_material.dart';
import 'long_distance_ride.dart';
import 'medical_gear.dart';
import 'neighbor_quest.dart';
import 'neighbor_recipe.dart';
import 'smile_gift.dart';
import 'widzew_timeline.dart';
import 'bike_help.dart';
import 'blood_drive.dart';
import 'cost_split.dart';
import 'craft_maker.dart';
import 'craft_passage.dart';
import 'culture_event.dart';
import 'district_activity.dart';
import 'diy_workshop.dart';
import 'drone_alert.dart';
import 'energy_experience.dart';
import 'garage_listing.dart';
import 'party_gear.dart';
import 'pet_health.dart';
import 'retro_it_offer.dart';
import 'home_duty.dart';
import 'neighbor_template.dart';
import 'safety_alert.dart';
import 'tutoring_offer.dart';
import 'app_theme_preference.dart';
import 'book_offer.dart';
import 'bulk_buy.dart';
import 'carpool_ride.dart';
import 'charity_drive.dart';
import 'cooperative_notice.dart';
import 'eco_report.dart';
import 'flea_market_item.dart';
import 'food_spot.dart';
import 'infrastructure_report.dart';
import 'local_deal.dart';
import 'market_stall.dart';
import 'lost_found_item.dart';
import 'media_outage.dart';
import 'odd_job.dart';
import 'neighborhood_club.dart';
import 'neighbor_reminder.dart';
import 'neighborhood_event.dart';
import 'neighborhood_poll.dart';
import 'parent_meetup.dart';
import 'plant_swap.dart';
import 'senior_offer.dart';
import 'shared_tool.dart';
import 'staircase_fund.dart';
import 'pet_sit_offer.dart';
import 'sport_meetup.dart';
import 'parcel_locker.dart';
import 'neighbor_message.dart';
import 'neighbor_service.dart';
import 'notification_radius.dart';
import 'start_destination.dart';
import 'venue_slot.dart';
import 'walking_bus.dart';
import 'widzew_history.dart';
import 'time_bank_offer.dart';

class AppSnapshot {
  final List<Announcement> announcements;
  final String userName;
  final String defaultSubDistrict;
  final bool isDarkMode;
  final AppThemePreference themePreference;
  final int createdAnnouncementCount;
  final bool neighborhoodNotificationsEnabled;
  final List<NeighborhoodPoll> polls;
  final List<NeighborhoodEvent> events;
  final List<String> searchHistory;
  final List<NeighborMessage> messages;
  final NotificationRadius notificationRadius;
  final List<String> notificationCategories;
  final bool onboardingCompleted;
  final bool seniorMode;
  final AppLocale appLocale;
  final StartDestination startDestination;
  final List<NeighborService> services;
  final List<NeighborhoodClub> clubs;
  final List<CooperativeNotice> cooperativeNotices;
  final List<EcoReport> ecoReports;
  final List<FoodSpot> foodSpots;
  final List<LocalDeal> localDeals;
  final List<NeighborReminder> reminders;
  final List<BookOffer> bookOffers;
  final List<TimeBankOffer> timeBankOffers;
  final int timeBankHours;
  final int appUsageMs;
  final List<String> favoriteStreets;
  final List<ParcelLocker> parcelLockers;
  final List<CharityDrive> charityDrives;
  final List<CarpoolRide> carpoolRides;
  final List<InfrastructureReport> infrastructureReports;
  final List<FleaMarketItem> fleaMarketItems;
  final List<SportMeetup> sportMeetups;
  final List<PetSitOffer> petSitOffers;
  final List<SeniorOffer> seniorOffers;
  final List<PlantSwapOffer> plantSwaps;
  final List<ParentMeetup> parentMeetups;
  final List<BarterOffer> barterOffers;
  final List<CraftMaker> craftMakers;
  final List<TutoringOffer> tutoringOffers;
  final List<SafetyAlert> safetyAlerts;
  final List<HomeDuty> homeDuties;
  final List<NeighborTemplate> neighborTemplates;
  final List<OddJob> oddJobs;
  final List<LostFoundItem> lostFoundItems;
  final List<StaircaseFund> staircaseFunds;
  final List<SharedTool> sharedTools;
  final List<MediaOutage> mediaOutages;
  final List<CultureEvent> cultureEvents;
  final List<MarketStall> marketStalls;
  final List<BulkBuy> bulkBuys;
  final List<VenueSlot> venueSlots;
  final List<WalkingBusShift> walkingBusShifts;
  final List<HistoryStory> historyStories;
  final bool historyPatriotUnlocked;
  final List<EnergyExperience> energyExperiences;
  final List<RetroItOffer> retroItOffers;
  final List<CostSplit> costSplits;
  final List<BikeHelpRequest> bikeHelps;
  final List<BikeRack> bikeRacks;
  final List<DiyWorkshop> diyWorkshops;
  final List<BloodDrive> bloodDrives;
  final List<GarageListing> garageListings;
  final List<PetVaccineReminder> petVaccineReminders;
  final List<VetClinic> vetClinics;
  final List<PartyGear> partyGear;
  final List<DroneAlert> droneAlerts;
  final List<CraftPassageService> craftPassageServices;
  final List<BlockRanking> blockRankings;
  final int completedInitiatives;
  final List<EcoCollectionDrive> ecoCollections;
  final List<CaretakerNote> caretakerNotes;
  final List<LongDistanceRide> longDistanceRides;
  final List<SmileGift> smileGifts;
  final List<FoodShareOffer> foodShares;
  final List<MedicalGearItem> medicalGear;
  final List<LeftoverMaterial> leftoverMaterials;
  final List<FaunaSighting> faunaSightings;
  final List<NeighborRecipe> neighborRecipes;
  final List<KidsCreation> kidsCreations;
  final List<TimelineEra> timelineEras;
  final List<String> pinnedAnnouncementKeys;
  final List<String> blockedAnnouncementKeys;
  final List<String> blockedAuthorKeys;
  final List<EvChargingOffer> evChargingOffers;
  final List<TailorOffer> tailorOffers;
  final List<StudentRide> studentRides;
  final List<GrillEvent> grillEvents;
  final List<PortableGrill> portableGrills;
  final List<PlaygroundReport> playgroundReports;
  final List<CampGearItem> campGear;
  final List<SchoolBookListing> schoolBooks;
  final List<OpenAirShow> openAirShows;
  final List<DigitalHelpOffer> digitalHelpOffers;
  final List<LedSwapItem> ledSwaps;
  final List<JasienSpot> jasienSpots;
  final List<BikeRepairStation> bikeStations;
  final List<HandyJob> handyJobs;
  final List<WinterHelpOffer> winterHelps;
  final List<BoardGameNight> boardGameNights;
  final List<WildlifeCareReport> wildlifeCares;
  final List<FitnessGearItem> fitnessGear;
  final List<SmallAppliance> smallAppliances;
  final List<BulkWasteReport> bulkWastes;
  final List<RetroGamingEvent> retroEvents;
  final List<ArchitectureSpot> architectureSpots;
  final List<RodShare> rodShares;
  final List<BlockPushNotice> blockPushNotices;
  final String homeBlockNumber;
  final String homeStaircase;
  final List<BlockPushKind> blockPushKinds;
  final List<VinylSwapItem> vinylSwaps;
  final List<GardenNote> gardenNotes;
  final List<NightCarpoolRide> nightCarpools;
  final List<CraftWorkshopOffer> craftWorkshops;
  final List<BikeTrip> bikeTrips;
  final List<SchoolEcoDrive> schoolEcoDrives;
  final List<PhotoClubItem> photoClubItems;
  final List<CrossingReport> crossingReports;
  final List<AvGearItem> avGear;
  final List<WorkwearItem> workwearItems;
  final List<GreenPathSpot> greenPaths;
  final int neighborQuestPoints;
  final List<String> unlockedNeighborQuestIds;
  final List<MicroBusiness> microBusinesses;
  final List<HomeSitRequest> homeSits;
  final List<WorkshopTool> workshopTools;
  final List<ConsoleTourney> consoleTourneys;
  final List<PetBloodDonor> petBloodDonors;
  final List<JarSwapOffer> jarSwaps;
  final List<BabyGearItem> babyGear;
  final List<YouthCodeWorkshop> youthWorkshops;
  final List<GenerationBridgeOffer> generationBridges;
  final List<FoundPlateAlert> foundPlates;
  final List<IndustrialSpot> industrialSpots;
  final HomeStatsConfig homeStatsConfig;
  final List<FireSafetyReport> fireSafetyReports;
  final List<CompostSwap> compostSwaps;
  final List<MobileCraftPro> mobileCraftPros;
  final List<SportHubItem> sportHubItems;
  final List<AnimalPatrolReport> animalPatrols;
  final List<WeekendTrip> weekendTrips;
  final List<TrailerShare> trailerShares;
  final List<PrlFurniturePost> prlFurniture;
  final List<CineScreening> cineScreenings;
  final List<SlabMemory> slabMemories;
  final List<StaircaseCodeNote> staircaseCodes;
  final bool staircaseCodesUnlocked;
  final List<AirSensorReading> airSensors;
  final List<PowerShareOffer> powerShares;
  final List<WildDumpReport> wildDumps;
  final List<SafetyWorkshop> safetyWorkshops;
  final List<CargoCarpoolOffer> cargoCarpools;
  final List<CollectorItem> collectorItems;
  final List<LegoSwapItem> legoSwaps;
  final List<ChessChallenge> chessChallenges;
  final List<LocalArtWork> localArtWorks;
  final List<MemorialSpot> memorialSpots;
  final List<MedicineOffer> medicineOffers;
  final List<VoltageOutageReport> voltageOutages;
  final List<ParkingShareOffer> parkingShares;
  final List<BlockToolItem> blockTools;
  final List<MushroomTrip> mushroomTrips;
  final List<SmileTutorOffer> smileTutors;
  final List<UpcycleOffer> upcycleOffers;
  final List<ClassicCarMeetup> classicCarMeetups;
  final List<WalkFindReport> walkFinds;
  final List<GreenWastePickup> greenWastePickups;
  final List<TimeCapsuleEntry> timeCapsuleEntries;
  final List<EmergencyRentalItem> emergencyRentals;
  final HomeModuleVisibility homeModuleVisibility;
  final List<HeatAlert> heatAlerts;
  final List<MallCarpoolRide> mallCarpools;
  final List<PramRackNotice> pramRacks;
  final List<RtvRepairSession> rtvRepairs;
  final List<KidCostumeOffer> kidCostumes;
  final List<ModelFairItem> modelFairItems;
  final List<FishingPost> fishingPosts;
  final List<FinanceTip> financeTips;
  final List<WildlifeShelter> wildlifeShelters;
  final List<PetProReview> petProReviews;
  final List<StreetArchiveEntry> streetArchive;
  final WidzewSkin widzewSkin;
  final List<SmogFilterOffer> smogFilters;
  final List<WaterPressureReport> waterPressures;
  final List<SolarSharePost> solarPosts;
  final List<Print3dOffer> print3dOffers;
  final List<SportKitOffer> sportKits;
  final List<SeniorShopOffer> seniorShops;
  final List<ParkChessMeetup> parkChessMeetups;
  final List<ScamAlert> scamAlerts;
  final List<StreetArtSpot> streetArtSpots;
  final List<PlantHotelStay> plantHotelStays;
  final List<WindowViewPhoto> windowViews;
  final List<AppErrorLog> errorLogs;
  final bool diagnosticsUnlocked;
  final List<StairCleanSlot> stairCleans;
  final List<AirportRide> airportRides;
  final List<EnergyRecipe> energyRecipes;
  final List<GardenToolCareOffer> gardenToolCares;
  final List<LangBookOffer> langBooks;
  final List<StreetballMeetup> streetballMeetups;
  final List<IndieCinemaPost> indieCinemaPosts;
  final List<LostPetAlert> lostPets;
  final List<EwastePoint> ewastePoints;
  final List<FilamentShareOffer> filamentShares;
  final List<IndustryMemory> industryMemories;
  final List<MpoBulkySlot> bulkySlots;
  final List<HolyCrossTrip> holyCrossTrips;
  final List<PreserveJarOffer> preserveJars;
  final List<PcvWindowTip> pcvWindows;
  final List<SchoolGearOffer> schoolGear;
  final List<TableSportMeetup> tableSports;
  final List<PolishFantasyOffer> fantasyOffers;
  final List<GasInspection> gasInspections;
  final List<ScooterHub> scooterHubs;
  final List<HepaTracker> hepaTrackers;
  final List<WidzewFilmClip> filmClips;
  final List<BalconyWashSlot> balconyWashes;
  final List<ForestForageTrip> forestForageTrips;
  final List<EcoCleanRecipe> ecoCleanRecipes;
  final List<LockCareTip> lockCareTips;
  final List<SeasonalSkateOffer> seasonalSkates;
  final List<DartBilliardMeetup> dartBilliards;
  final List<RockMetalPost> rockMetalPosts;
  final List<CarPolicyReminder> carPolicies;
  final List<PhoneChargeHub> phoneChargeHubs;
  final List<AirPlantGuide> airPlants;
  final List<TramPhotoClip> tramPhotos;
  final bool localVaultPinEnabled;
  final String localVaultPin;
  final bool biometricUnlockEnabled;
  final List<CarpetVacOffer> carpetVacs;
  final List<KayakTrip> kayakTrips;
  final List<LunchboxRecipe> lunchboxes;
  final List<GardenFurnitureTip> gardenFurnitureTips;
  final List<PuzzleSwapOffer> puzzleSwaps;
  final List<AmateurTheaterMeetup> amateurTheaters;
  final List<ElectroAmbientPost> electroAmbientPosts;
  final List<WaterFilterReminder> waterFilters;
  final List<FarmStall> farmStalls;
  final List<AquariumSwapOffer> aquariumSwaps;
  final List<CinemaPhotoClip> cinemaPhotos;
  final int appCacheKb;
  final String cacheRefreshedAt;
  final List<PavementCleanSlot> pavementCleans;
  final List<ThermalTrip> thermalTrips;
  final List<SourdoughRecipe> sourdoughRecipes;
  final List<RollerShutterTip> rollerShutters;
  final List<BeachGearOffer> beachGear;
  final List<BocceMeetup> bocceMeetups;
  final List<DiscoRetroPost> discoRetroPosts;
  final List<CarOilReminder> carOilReminders;
  final List<PramAccessSpot> pramAccessSpots;
  final List<BalconyHerbOffer> balconyHerbs;
  final List<BazaarPhotoClip> bazaarPhotos;
  final double accessTextScale;
  final bool accessHighContrast;
  final bool accessReadability;
  final List<BenchPaintSlot> benchPaints;
  final List<SudetyTrip> sudetyTrips;
  final List<FruitPreserveRecipe> fruitPreserves;
  final List<HomeSafeTip> homeSafes;
  final List<BikeChildOffer> bikeChildOffers;
  final List<BadmintonMeetup> badmintonMeetups;
  final List<JazzBluesPost> jazzBluesPosts;
  final List<SmokeAlarmReminder> smokeAlarms;
  final List<SourdoughShop> sourdoughShops;
  final List<PetBirdOffer> petBirds;
  final List<PavilionPhotoClip> pavilionPhotos;
  final bool apiLastPingOk;
  final String apiSyncAt;
  final List<ParkingMarkReport> parkingMarks;
  final List<BieszczadyTrip> bieszczadyTrips;
  final List<FruitVinegarRecipe> fruitVinegars;
  final List<VideoIntercomTip> videoIntercoms;
  final List<BabyCarrierOffer> babyCarriers;
  final List<TennisSquashMeetup> tennisSquashMeetups;
  final List<ClassicalOperaPost> classicalOperaPosts;
  final List<PitcherFilterLog> pitcherFilters;
  final List<ClothesBinSpot> clothesBins;
  final List<AquaStockOffer> aquaLivestock;
  final List<SchoolPhotoClip> schoolPhotos;
  final List<String> homeTileOrder;
  final List<String> homePinnedTools;
  final List<SidewalkSaltReport> sidewalkSalts;
  final List<LandscapeParkTrip> landscapeParkTrips;
  final List<VeggiePickleRecipe> veggiePickles;
  final List<RadiatorThermoTip> radiatorThermos;
  final List<ArcheryGearOffer> archeryGear;
  final List<YardGameMeetup> yardGames;
  final List<PolishFilmPost> polishFilms;
  final List<SafetyKitLog> safetyKits;
  final List<SodaCo2Spot> sodaCo2Spots;
  final List<TerrariumOffer> terrariumPets;
  final List<ParkPhotoClip> parkPhotos;
  final SoundAlertPrefs soundAlerts;

  const AppSnapshot({
    required this.announcements,
    required this.userName,
    required this.defaultSubDistrict,
    required this.isDarkMode,
    this.themePreference = AppThemePreference.light,
    required this.createdAnnouncementCount,
    this.neighborhoodNotificationsEnabled = true,
    this.polls = const [],
    this.events = const [],
    this.searchHistory = const [],
    this.messages = const [],
    this.notificationRadius = NotificationRadius.allWidzew,
    this.notificationCategories = const [],
    this.onboardingCompleted = true,
    this.seniorMode = false,
    this.appLocale = AppLocale.pl,
    this.startDestination = StartDestination.home,
    this.services = const [],
    this.clubs = const [],
    this.cooperativeNotices = const [],
    this.ecoReports = const [],
    this.foodSpots = const [],
    this.localDeals = const [],
    this.reminders = const [],
    this.bookOffers = const [],
    this.timeBankOffers = const [],
    this.timeBankHours = 0,
    this.appUsageMs = 0,
    this.favoriteStreets = const [],
    this.parcelLockers = const [],
    this.charityDrives = const [],
    this.carpoolRides = const [],
    this.infrastructureReports = const [],
    this.fleaMarketItems = const [],
    this.sportMeetups = const [],
    this.petSitOffers = const [],
    this.seniorOffers = const [],
    this.plantSwaps = const [],
    this.parentMeetups = const [],
    this.barterOffers = const [],
    this.craftMakers = const [],
    this.tutoringOffers = const [],
    this.safetyAlerts = const [],
    this.homeDuties = const [],
    this.neighborTemplates = const [],
    this.oddJobs = const [],
    this.lostFoundItems = const [],
    this.staircaseFunds = const [],
    this.sharedTools = const [],
    this.mediaOutages = const [],
    this.cultureEvents = const [],
    this.marketStalls = const [],
    this.bulkBuys = const [],
    this.venueSlots = const [],
    this.walkingBusShifts = const [],
    this.historyStories = const [],
    this.historyPatriotUnlocked = false,
    this.energyExperiences = const [],
    this.retroItOffers = const [],
    this.costSplits = const [],
    this.bikeHelps = const [],
    this.bikeRacks = const [],
    this.diyWorkshops = const [],
    this.bloodDrives = const [],
    this.garageListings = const [],
    this.petVaccineReminders = const [],
    this.vetClinics = const [],
    this.partyGear = const [],
    this.droneAlerts = const [],
    this.craftPassageServices = const [],
    this.blockRankings = const [],
    this.completedInitiatives = 0,
    this.ecoCollections = const [],
    this.caretakerNotes = const [],
    this.longDistanceRides = const [],
    this.smileGifts = const [],
    this.foodShares = const [],
    this.medicalGear = const [],
    this.leftoverMaterials = const [],
    this.faunaSightings = const [],
    this.neighborRecipes = const [],
    this.kidsCreations = const [],
    this.timelineEras = const [],
    this.pinnedAnnouncementKeys = const [],
    this.blockedAnnouncementKeys = const [],
    this.blockedAuthorKeys = const [],
    this.evChargingOffers = const [],
    this.tailorOffers = const [],
    this.studentRides = const [],
    this.grillEvents = const [],
    this.portableGrills = const [],
    this.playgroundReports = const [],
    this.campGear = const [],
    this.schoolBooks = const [],
    this.openAirShows = const [],
    this.digitalHelpOffers = const [],
    this.ledSwaps = const [],
    this.jasienSpots = const [],
    this.bikeStations = const [],
    this.handyJobs = const [],
    this.winterHelps = const [],
    this.boardGameNights = const [],
    this.wildlifeCares = const [],
    this.fitnessGear = const [],
    this.smallAppliances = const [],
    this.bulkWastes = const [],
    this.retroEvents = const [],
    this.architectureSpots = const [],
    this.rodShares = const [],
    this.blockPushNotices = const [],
    this.homeBlockNumber = '',
    this.homeStaircase = '',
    this.blockPushKinds = const [],
    this.vinylSwaps = const [],
    this.gardenNotes = const [],
    this.nightCarpools = const [],
    this.craftWorkshops = const [],
    this.bikeTrips = const [],
    this.schoolEcoDrives = const [],
    this.photoClubItems = const [],
    this.crossingReports = const [],
    this.avGear = const [],
    this.workwearItems = const [],
    this.greenPaths = const [],
    this.neighborQuestPoints = 0,
    this.unlockedNeighborQuestIds = const [],
    this.microBusinesses = const [],
    this.homeSits = const [],
    this.workshopTools = const [],
    this.consoleTourneys = const [],
    this.petBloodDonors = const [],
    this.jarSwaps = const [],
    this.babyGear = const [],
    this.youthWorkshops = const [],
    this.generationBridges = const [],
    this.foundPlates = const [],
    this.industrialSpots = const [],
    this.homeStatsConfig = const HomeStatsConfig(),
    this.fireSafetyReports = const [],
    this.compostSwaps = const [],
    this.mobileCraftPros = const [],
    this.sportHubItems = const [],
    this.animalPatrols = const [],
    this.weekendTrips = const [],
    this.trailerShares = const [],
    this.prlFurniture = const [],
    this.cineScreenings = const [],
    this.slabMemories = const [],
    this.staircaseCodes = const [],
    this.staircaseCodesUnlocked = false,
    this.airSensors = const [],
    this.powerShares = const [],
    this.wildDumps = const [],
    this.safetyWorkshops = const [],
    this.cargoCarpools = const [],
    this.collectorItems = const [],
    this.legoSwaps = const [],
    this.chessChallenges = const [],
    this.localArtWorks = const [],
    this.memorialSpots = const [],
    this.medicineOffers = const [],
    this.voltageOutages = const [],
    this.parkingShares = const [],
    this.blockTools = const [],
    this.mushroomTrips = const [],
    this.smileTutors = const [],
    this.upcycleOffers = const [],
    this.classicCarMeetups = const [],
    this.walkFinds = const [],
    this.greenWastePickups = const [],
    this.timeCapsuleEntries = const [],
    this.emergencyRentals = const [],
    this.homeModuleVisibility = const HomeModuleVisibility(),
    this.heatAlerts = const [],
    this.mallCarpools = const [],
    this.pramRacks = const [],
    this.rtvRepairs = const [],
    this.kidCostumes = const [],
    this.modelFairItems = const [],
    this.fishingPosts = const [],
    this.financeTips = const [],
    this.wildlifeShelters = const [],
    this.petProReviews = const [],
    this.streetArchive = const [],
    this.widzewSkin = WidzewSkinX.defaultSkin,
    this.smogFilters = const [],
    this.waterPressures = const [],
    this.solarPosts = const [],
    this.print3dOffers = const [],
    this.sportKits = const [],
    this.seniorShops = const [],
    this.parkChessMeetups = const [],
    this.scamAlerts = const [],
    this.streetArtSpots = const [],
    this.plantHotelStays = const [],
    this.windowViews = const [],
    this.errorLogs = const [],
    this.diagnosticsUnlocked = false,
    this.stairCleans = const [],
    this.airportRides = const [],
    this.energyRecipes = const [],
    this.gardenToolCares = const [],
    this.langBooks = const [],
    this.streetballMeetups = const [],
    this.indieCinemaPosts = const [],
    this.lostPets = const [],
    this.ewastePoints = const [],
    this.filamentShares = const [],
    this.industryMemories = const [],
    this.bulkySlots = const [],
    this.holyCrossTrips = const [],
    this.preserveJars = const [],
    this.pcvWindows = const [],
    this.schoolGear = const [],
    this.tableSports = const [],
    this.fantasyOffers = const [],
    this.gasInspections = const [],
    this.scooterHubs = const [],
    this.hepaTrackers = const [],
    this.filmClips = const [],
    this.balconyWashes = const [],
    this.forestForageTrips = const [],
    this.ecoCleanRecipes = const [],
    this.lockCareTips = const [],
    this.seasonalSkates = const [],
    this.dartBilliards = const [],
    this.rockMetalPosts = const [],
    this.carPolicies = const [],
    this.phoneChargeHubs = const [],
    this.airPlants = const [],
    this.tramPhotos = const [],
    this.localVaultPinEnabled = false,
    this.localVaultPin = '',
    this.biometricUnlockEnabled = false,
    this.carpetVacs = const [],
    this.kayakTrips = const [],
    this.lunchboxes = const [],
    this.gardenFurnitureTips = const [],
    this.puzzleSwaps = const [],
    this.amateurTheaters = const [],
    this.electroAmbientPosts = const [],
    this.waterFilters = const [],
    this.farmStalls = const [],
    this.aquariumSwaps = const [],
    this.cinemaPhotos = const [],
    this.appCacheKb = 256,
    this.cacheRefreshedAt = '',
    this.pavementCleans = const [],
    this.thermalTrips = const [],
    this.sourdoughRecipes = const [],
    this.rollerShutters = const [],
    this.beachGear = const [],
    this.bocceMeetups = const [],
    this.discoRetroPosts = const [],
    this.carOilReminders = const [],
    this.pramAccessSpots = const [],
    this.balconyHerbs = const [],
    this.bazaarPhotos = const [],
    this.accessTextScale = 1.0,
    this.accessHighContrast = false,
    this.accessReadability = false,
    this.benchPaints = const [],
    this.sudetyTrips = const [],
    this.fruitPreserves = const [],
    this.homeSafes = const [],
    this.bikeChildOffers = const [],
    this.badmintonMeetups = const [],
    this.jazzBluesPosts = const [],
    this.smokeAlarms = const [],
    this.sourdoughShops = const [],
    this.petBirds = const [],
    this.pavilionPhotos = const [],
    this.apiLastPingOk = true,
    this.apiSyncAt = '',
    this.parkingMarks = const [],
    this.bieszczadyTrips = const [],
    this.fruitVinegars = const [],
    this.videoIntercoms = const [],
    this.babyCarriers = const [],
    this.tennisSquashMeetups = const [],
    this.classicalOperaPosts = const [],
    this.pitcherFilters = const [],
    this.clothesBins = const [],
    this.aquaLivestock = const [],
    this.schoolPhotos = const [],
    this.homeTileOrder = const [],
    this.homePinnedTools = const [],
    this.sidewalkSalts = const [],
    this.landscapeParkTrips = const [],
    this.veggiePickles = const [],
    this.radiatorThermos = const [],
    this.archeryGear = const [],
    this.yardGames = const [],
    this.polishFilms = const [],
    this.safetyKits = const [],
    this.sodaCo2Spots = const [],
    this.terrariumPets = const [],
    this.parkPhotos = const [],
    this.soundAlerts = const SoundAlertPrefs(),
  });

  factory AppSnapshot.initial() {
    if (!PlayDemoData.enabled) {
      return AppSnapshot(
        announcements: const [],
        userName: 'Sąsiad',
        defaultSubDistrict: Announcement.subDistricts.first,
        isDarkMode: false,
        createdAnnouncementCount: 0,
      );
    }
    return AppSnapshot(
    announcements: [
        Announcement(
          title: 'Uwaga! Dziki przy ul. Leśnej / w pobliżu parku',
          category: Announcement.wildlifeCategory,
          subDistrict: 'Twoja okolica',
          time: '10 min temu',
          icon: Icons.warning_amber_rounded,
          publishedAt: DateTime(2026, 10, 13, 13, 20),
          description:
              'Dziki widziane w pobliżu bloków przy ul. Leśnej i parku. Zachowaj ostrożność, nie podchodź do zwierząt i nie dokarmiaj ich.',
          likesCount: 8,
          viewsCount: 34,
          authorName: 'Sąsiadka',
        ),
        Announcement(
          title: 'Poszukiwany hydraulik - ul. Główna',
          category: 'Fachowcy',
          subDistrict: 'Twoja okolica',
          time: '15 min temu',
          icon: Icons.build,
          publishedAt: DateTime(2026, 10, 13, 12, 30),
          description:
              'Szukam sprawdzonego hydraulika do naprawy cieknącego kranu. Proszę o kontakt z orientacyjnym terminem i ceną.',
          viewsCount: 18,
          authorName: 'Sąsiad',
        ),
        Announcement(
          title: 'Znaleziono klucze w parku osiedlowym',
          category: 'Zwierzaki / Zgubione',
          subDistrict: 'Twoja okolica',
          time: '1 godz. temu',
          icon: Icons.search,
          publishedAt: DateTime(2026, 10, 13, 11, 45),
          description:
              'Klucze znalezione przy głównej alejce parku. Właściciel może opisać brelok i odebrać je po kontakcie.',
          viewsCount: 22,
          authorName: 'Sąsiad',
        ),
        Announcement(
          title: 'Awaria oświetlenia przy ul. Szkolnej',
          category: 'Uwaga/Ostrzeżenie',
          subDistrict: 'Twoja okolica',
          time: '2 godz. temu',
          icon: Icons.warning_amber_rounded,
          publishedAt: DateTime(2026, 10, 13, 10, 30),
          description:
              'Nie działa oświetlenie uliczne w okolicy skrzyżowania. Zachowaj ostrożność po zmroku.',
          viewsCount: 15,
          authorName: 'Sąsiadka',
        ),
        Announcement(
          title: 'Oddam sprawną pralkę za darmo (odbiór na osiedlu)',
          category: 'Oddam/Kupię',
          subDistrict: 'Twoja okolica',
          time: '3 godz. temu',
          icon: Icons.card_giftcard,
          publishedAt: DateTime(2026, 10, 13, 9, 45),
          description:
              'Pralka jest sprawna, do odbioru osobistego na osiedlu. Transport we własnym zakresie.',
          viewsCount: 9,
          authorName: 'Sąsiad',
          price: '0 zł',
        ),
    ],
    userName: 'Sąsiad',
    defaultSubDistrict: Announcement.subDistricts.first,
    isDarkMode: false,
    themePreference: AppThemePreference.light,
    createdAnnouncementCount: 0,
    neighborhoodNotificationsEnabled: true,
    polls: NeighborhoodPoll.seeded(),
    events: NeighborhoodEvent.seeded(),
    searchHistory: const [],
    messages: NeighborMessage.seeded(),
    startDestination: StartDestination.home,
    services: NeighborService.seeded(),
    clubs: NeighborhoodClub.seeded(),
    cooperativeNotices: CooperativeNotice.seeded(),
    ecoReports: EcoReport.seeded(),
    foodSpots: FoodSpot.seeded(),
    localDeals: LocalDeal.seeded(),
    reminders: const [],
    bookOffers: BookOffer.seeded(),
    timeBankOffers: TimeBankOffer.seeded(),
    timeBankHours: 2,
    appUsageMs: 0,
    favoriteStreets: const [],
    parcelLockers: ParcelLocker.seeded(),
    charityDrives: CharityDrive.seeded(),
    carpoolRides: CarpoolRide.seeded(),
    infrastructureReports: InfrastructureReport.seeded(),
    fleaMarketItems: FleaMarketItem.seeded(),
    sportMeetups: SportMeetup.seeded(),
    petSitOffers: PetSitOffer.seeded(),
    seniorOffers: SeniorOffer.seeded(),
    plantSwaps: PlantSwapOffer.seeded(),
    parentMeetups: ParentMeetup.seeded(),
    barterOffers: BarterOffer.seeded(),
    craftMakers: CraftMaker.seeded(),
    tutoringOffers: TutoringOffer.seeded(),
    safetyAlerts: SafetyAlert.seeded(),
    homeDuties: HomeDuty.seeded(),
    neighborTemplates: NeighborTemplate.seeded(),
    oddJobs: OddJob.seeded(),
    lostFoundItems: LostFoundItem.seeded(),
    staircaseFunds: StaircaseFund.seeded(),
    sharedTools: SharedTool.seeded(),
    mediaOutages: MediaOutage.seeded(),
    cultureEvents: CultureEvent.seeded(),
    marketStalls: MarketStall.seeded(),
    bulkBuys: BulkBuy.seeded(),
    venueSlots: VenueSlot.seeded(),
    walkingBusShifts: WalkingBusShift.seeded(),
    historyStories: HistoryStory.seeded(),
    historyPatriotUnlocked: false,
    energyExperiences: EnergyExperience.seeded(),
    retroItOffers: RetroItOffer.seeded(),
    costSplits: CostSplit.seeded(),
    bikeHelps: BikeHelpRequest.seeded(),
    bikeRacks: BikeRack.seeded(),
    diyWorkshops: DiyWorkshop.seeded(),
    bloodDrives: BloodDrive.seeded(),
    garageListings: GarageListing.seeded(),
    petVaccineReminders: PetVaccineReminder.seeded(),
    vetClinics: VetClinic.seeded(),
    partyGear: PartyGear.seeded(),
    droneAlerts: DroneAlert.seeded(),
    craftPassageServices: CraftPassageService.seeded(),
    blockRankings: BlockRanking.seeded(),
    completedInitiatives: 12,
    ecoCollections: EcoCollectionDrive.seeded(),
    caretakerNotes: CaretakerNote.seeded(),
    longDistanceRides: LongDistanceRide.seeded(),
    smileGifts: SmileGift.seeded(),
    foodShares: FoodShareOffer.seeded(),
    medicalGear: MedicalGearItem.seeded(),
    leftoverMaterials: LeftoverMaterial.seeded(),
    faunaSightings: FaunaSighting.seeded(),
    neighborRecipes: NeighborRecipe.seeded(),
    kidsCreations: KidsCreation.seeded(),
    timelineEras: TimelineEra.seeded(),
    pinnedAnnouncementKeys: const [],
    blockedAnnouncementKeys: const [],
    blockedAuthorKeys: const [],
    evChargingOffers: EvChargingOffer.seeded(),
    tailorOffers: TailorOffer.seeded(),
    studentRides: StudentRide.seeded(),
    grillEvents: GrillEvent.seeded(),
    portableGrills: PortableGrill.seeded(),
    playgroundReports: PlaygroundReport.seeded(),
    campGear: CampGearItem.seeded(),
    schoolBooks: SchoolBookListing.seeded(),
    openAirShows: OpenAirShow.seeded(),
    digitalHelpOffers: DigitalHelpOffer.seeded(),
    ledSwaps: LedSwapItem.seeded(),
    jasienSpots: JasienSpot.seeded(),
    bikeStations: BikeRepairStation.seeded(),
    handyJobs: HandyJob.seeded(),
    winterHelps: WinterHelpOffer.seeded(),
    boardGameNights: BoardGameNight.seeded(),
    wildlifeCares: WildlifeCareReport.seeded(),
    fitnessGear: FitnessGearItem.seeded(),
    smallAppliances: SmallAppliance.seeded(),
    bulkWastes: BulkWasteReport.seeded(),
    retroEvents: RetroGamingEvent.seeded(),
    architectureSpots: ArchitectureSpot.seeded(),
    rodShares: RodShare.seeded(),
    blockPushNotices: BlockPushNotice.seeded(),
    homeBlockNumber: '',
    homeStaircase: '',
    blockPushKinds: const [],
    vinylSwaps: VinylSwapItem.seeded(),
    gardenNotes: GardenNote.seeded(),
    nightCarpools: NightCarpoolRide.seeded(),
    craftWorkshops: CraftWorkshopOffer.seeded(),
    bikeTrips: BikeTrip.seeded(),
    schoolEcoDrives: SchoolEcoDrive.seeded(),
    photoClubItems: PhotoClubItem.seeded(),
    crossingReports: CrossingReport.seeded(),
    avGear: AvGearItem.seeded(),
    workwearItems: WorkwearItem.seeded(),
    greenPaths: GreenPathSpot.seeded(),
    neighborQuestPoints: 40,
    unlockedNeighborQuestIds: const ['nq-autor'],
    microBusinesses: MicroBusiness.seeded(),
    homeSits: HomeSitRequest.seeded(),
    workshopTools: WorkshopTool.seeded(),
    consoleTourneys: ConsoleTourney.seeded(),
    petBloodDonors: PetBloodDonor.seeded(),
    jarSwaps: JarSwapOffer.seeded(),
    babyGear: BabyGearItem.seeded(),
    youthWorkshops: YouthCodeWorkshop.seeded(),
    generationBridges: GenerationBridgeOffer.seeded(),
    foundPlates: FoundPlateAlert.seeded(),
    industrialSpots: IndustrialSpot.seeded(),
    homeStatsConfig: const HomeStatsConfig(),
    fireSafetyReports: FireSafetyReport.seeded(),
    compostSwaps: CompostSwap.seeded(),
    mobileCraftPros: MobileCraftPro.seeded(),
    sportHubItems: SportHubItem.seeded(),
    animalPatrols: AnimalPatrolReport.seeded(),
    weekendTrips: WeekendTrip.seeded(),
    trailerShares: TrailerShare.seeded(),
    prlFurniture: PrlFurniturePost.seeded(),
    cineScreenings: CineScreening.seeded(),
    slabMemories: SlabMemory.seeded(),
    staircaseCodes: StaircaseCodeNote.seeded(),
    staircaseCodesUnlocked: false,
    airSensors: AirSensorReading.seeded(),
    powerShares: PowerShareOffer.seeded(),
    wildDumps: WildDumpReport.seeded(),
    safetyWorkshops: SafetyWorkshop.seeded(),
    cargoCarpools: CargoCarpoolOffer.seeded(),
    collectorItems: CollectorItem.seeded(),
    legoSwaps: LegoSwapItem.seeded(),
    chessChallenges: ChessChallenge.seeded(),
    localArtWorks: LocalArtWork.seeded(),
    memorialSpots: MemorialSpot.seeded(),
    medicineOffers: MedicineOffer.seeded(),
    voltageOutages: VoltageOutageReport.seeded(),
    parkingShares: ParkingShareOffer.seeded(),
    blockTools: BlockToolItem.seeded(),
    mushroomTrips: MushroomTrip.seeded(),
    smileTutors: SmileTutorOffer.seeded(),
    upcycleOffers: UpcycleOffer.seeded(),
    classicCarMeetups: ClassicCarMeetup.seeded(),
    walkFinds: WalkFindReport.seeded(),
    greenWastePickups: GreenWastePickup.seeded(),
    timeCapsuleEntries: TimeCapsuleEntry.seeded(),
    emergencyRentals: EmergencyRentalItem.seeded(),
    homeModuleVisibility: const HomeModuleVisibility(),
    heatAlerts: HeatAlert.seeded(),
    mallCarpools: MallCarpoolRide.seeded(),
    pramRacks: PramRackNotice.seeded(),
    rtvRepairs: RtvRepairSession.seeded(),
    kidCostumes: KidCostumeOffer.seeded(),
    modelFairItems: ModelFairItem.seeded(),
    fishingPosts: FishingPost.seeded(),
    financeTips: FinanceTip.seeded(),
    wildlifeShelters: WildlifeShelter.seeded(),
    petProReviews: PetProReview.seeded(),
    streetArchive: StreetArchiveEntry.seeded(),
    widzewSkin: WidzewSkinX.defaultSkin,
    smogFilters: SmogFilterOffer.seeded(),
    waterPressures: WaterPressureReport.seeded(),
    solarPosts: SolarSharePost.seeded(),
    print3dOffers: Print3dOffer.seeded(),
    sportKits: SportKitOffer.seeded(),
    seniorShops: SeniorShopOffer.seeded(),
    parkChessMeetups: ParkChessMeetup.seeded(),
    scamAlerts: ScamAlert.seeded(),
    streetArtSpots: StreetArtSpot.seeded(),
    plantHotelStays: PlantHotelStay.seeded(),
    windowViews: WindowViewPhoto.seeded(),
    errorLogs: AppErrorLog.seeded(),
    diagnosticsUnlocked: false,
    stairCleans: StairCleanSlot.seeded(),
    airportRides: AirportRide.seeded(),
    energyRecipes: EnergyRecipe.seeded(),
    gardenToolCares: GardenToolCareOffer.seeded(),
    langBooks: LangBookOffer.seeded(),
    streetballMeetups: StreetballMeetup.seeded(),
    indieCinemaPosts: IndieCinemaPost.seeded(),
    lostPets: LostPetAlert.seeded(),
    ewastePoints: EwastePoint.seeded(),
    filamentShares: FilamentShareOffer.seeded(),
    industryMemories: IndustryMemory.seeded(),
    bulkySlots: MpoBulkySlot.seeded(),
    holyCrossTrips: HolyCrossTrip.seeded(),
    preserveJars: PreserveJarOffer.seeded(),
    pcvWindows: PcvWindowTip.seeded(),
    schoolGear: SchoolGearOffer.seeded(),
    tableSports: TableSportMeetup.seeded(),
    fantasyOffers: PolishFantasyOffer.seeded(),
    gasInspections: GasInspection.seeded(),
    scooterHubs: ScooterHub.seeded(),
    hepaTrackers: HepaTracker.seeded(),
    filmClips: WidzewFilmClip.seeded(),
    balconyWashes: BalconyWashSlot.seeded(),
    forestForageTrips: ForestForageTrip.seeded(),
    ecoCleanRecipes: EcoCleanRecipe.seeded(),
    lockCareTips: LockCareTip.seeded(),
    seasonalSkates: SeasonalSkateOffer.seeded(),
    dartBilliards: DartBilliardMeetup.seeded(),
    rockMetalPosts: RockMetalPost.seeded(),
    carPolicies: CarPolicyReminder.seeded(),
    phoneChargeHubs: PhoneChargeHub.seeded(),
    airPlants: AirPlantGuide.seeded(),
    tramPhotos: TramPhotoClip.seeded(),
    localVaultPinEnabled: false,
    localVaultPin: '',
    biometricUnlockEnabled: false,
    carpetVacs: CarpetVacOffer.seeded(),
    kayakTrips: KayakTrip.seeded(),
    lunchboxes: LunchboxRecipe.seeded(),
    gardenFurnitureTips: GardenFurnitureTip.seeded(),
    puzzleSwaps: PuzzleSwapOffer.seeded(),
    amateurTheaters: AmateurTheaterMeetup.seeded(),
    electroAmbientPosts: ElectroAmbientPost.seeded(),
    waterFilters: WaterFilterReminder.seeded(),
    farmStalls: FarmStall.seeded(),
    aquariumSwaps: AquariumSwapOffer.seeded(),
    cinemaPhotos: CinemaPhotoClip.seeded(),
    appCacheKb: 256,
    cacheRefreshedAt: '',
    pavementCleans: PavementCleanSlot.seeded(),
    thermalTrips: ThermalTrip.seeded(),
    sourdoughRecipes: SourdoughRecipe.seeded(),
    rollerShutters: RollerShutterTip.seeded(),
    beachGear: BeachGearOffer.seeded(),
    bocceMeetups: BocceMeetup.seeded(),
    discoRetroPosts: DiscoRetroPost.seeded(),
    carOilReminders: CarOilReminder.seeded(),
    pramAccessSpots: PramAccessSpot.seeded(),
    balconyHerbs: BalconyHerbOffer.seeded(),
    bazaarPhotos: BazaarPhotoClip.seeded(),
    accessTextScale: 1.0,
    accessHighContrast: false,
    accessReadability: false,
    benchPaints: BenchPaintSlot.seeded(),
    sudetyTrips: SudetyTrip.seeded(),
    fruitPreserves: FruitPreserveRecipe.seeded(),
    homeSafes: HomeSafeTip.seeded(),
    bikeChildOffers: BikeChildOffer.seeded(),
    badmintonMeetups: BadmintonMeetup.seeded(),
    jazzBluesPosts: JazzBluesPost.seeded(),
    smokeAlarms: SmokeAlarmReminder.seeded(),
    sourdoughShops: SourdoughShop.seeded(),
    petBirds: PetBirdOffer.seeded(),
    pavilionPhotos: PavilionPhotoClip.seeded(),
    apiLastPingOk: true,
    apiSyncAt: '',
    parkingMarks: ParkingMarkReport.seeded(),
    bieszczadyTrips: BieszczadyTrip.seeded(),
    fruitVinegars: FruitVinegarRecipe.seeded(),
    videoIntercoms: VideoIntercomTip.seeded(),
    babyCarriers: BabyCarrierOffer.seeded(),
    tennisSquashMeetups: TennisSquashMeetup.seeded(),
    classicalOperaPosts: ClassicalOperaPost.seeded(),
    pitcherFilters: PitcherFilterLog.seeded(),
    clothesBins: ClothesBinSpot.seeded(),
    aquaLivestock: AquaStockOffer.seeded(),
    schoolPhotos: SchoolPhotoClip.seeded(),
    homeTileOrder: const [],
    homePinnedTools: const [],
    sidewalkSalts: SidewalkSaltReport.seeded(),
    landscapeParkTrips: LandscapeParkTrip.seeded(),
    veggiePickles: VeggiePickleRecipe.seeded(),
    radiatorThermos: RadiatorThermoTip.seeded(),
    archeryGear: ArcheryGearOffer.seeded(),
    yardGames: YardGameMeetup.seeded(),
    polishFilms: PolishFilmPost.seeded(),
    safetyKits: SafetyKitLog.seeded(),
    sodaCo2Spots: SodaCo2Spot.seeded(),
    terrariumPets: TerrariumOffer.seeded(),
    parkPhotos: ParkPhotoClip.seeded(),
    soundAlerts: const SoundAlertPrefs(),
  );
  }

  AppSnapshot copyWith({
    List<Announcement>? announcements,
    String? userName,
    String? defaultSubDistrict,
    bool? isDarkMode,
    AppThemePreference? themePreference,
    int? createdAnnouncementCount,
    bool? neighborhoodNotificationsEnabled,
    List<NeighborhoodPoll>? polls,
    List<NeighborhoodEvent>? events,
    List<String>? searchHistory,
    List<NeighborMessage>? messages,
    NotificationRadius? notificationRadius,
    List<String>? notificationCategories,
    bool? onboardingCompleted,
    bool? seniorMode,
    AppLocale? appLocale,
    StartDestination? startDestination,
    List<NeighborService>? services,
    List<NeighborhoodClub>? clubs,
    List<CooperativeNotice>? cooperativeNotices,
    List<EcoReport>? ecoReports,
    List<FoodSpot>? foodSpots,
    List<LocalDeal>? localDeals,
    List<NeighborReminder>? reminders,
    List<BookOffer>? bookOffers,
    List<TimeBankOffer>? timeBankOffers,
    int? timeBankHours,
    int? appUsageMs,
    List<String>? favoriteStreets,
    List<ParcelLocker>? parcelLockers,
    List<CharityDrive>? charityDrives,
    List<CarpoolRide>? carpoolRides,
    List<InfrastructureReport>? infrastructureReports,
    List<FleaMarketItem>? fleaMarketItems,
    List<SportMeetup>? sportMeetups,
    List<PetSitOffer>? petSitOffers,
    List<SeniorOffer>? seniorOffers,
    List<PlantSwapOffer>? plantSwaps,
    List<ParentMeetup>? parentMeetups,
    List<BarterOffer>? barterOffers,
    List<CraftMaker>? craftMakers,
    List<TutoringOffer>? tutoringOffers,
    List<SafetyAlert>? safetyAlerts,
    List<HomeDuty>? homeDuties,
    List<NeighborTemplate>? neighborTemplates,
    List<OddJob>? oddJobs,
    List<LostFoundItem>? lostFoundItems,
    List<StaircaseFund>? staircaseFunds,
    List<SharedTool>? sharedTools,
    List<MediaOutage>? mediaOutages,
    List<CultureEvent>? cultureEvents,
    List<MarketStall>? marketStalls,
    List<BulkBuy>? bulkBuys,
    List<VenueSlot>? venueSlots,
    List<WalkingBusShift>? walkingBusShifts,
    List<HistoryStory>? historyStories,
    bool? historyPatriotUnlocked,
    List<EnergyExperience>? energyExperiences,
    List<RetroItOffer>? retroItOffers,
    List<CostSplit>? costSplits,
    List<BikeHelpRequest>? bikeHelps,
    List<BikeRack>? bikeRacks,
    List<DiyWorkshop>? diyWorkshops,
    List<BloodDrive>? bloodDrives,
    List<GarageListing>? garageListings,
    List<PetVaccineReminder>? petVaccineReminders,
    List<VetClinic>? vetClinics,
    List<PartyGear>? partyGear,
    List<DroneAlert>? droneAlerts,
    List<CraftPassageService>? craftPassageServices,
    List<BlockRanking>? blockRankings,
    int? completedInitiatives,
    List<EcoCollectionDrive>? ecoCollections,
    List<CaretakerNote>? caretakerNotes,
    List<LongDistanceRide>? longDistanceRides,
    List<SmileGift>? smileGifts,
    List<FoodShareOffer>? foodShares,
    List<MedicalGearItem>? medicalGear,
    List<LeftoverMaterial>? leftoverMaterials,
    List<FaunaSighting>? faunaSightings,
    List<NeighborRecipe>? neighborRecipes,
    List<KidsCreation>? kidsCreations,
    List<TimelineEra>? timelineEras,
    List<String>? pinnedAnnouncementKeys,
    List<String>? blockedAnnouncementKeys,
    List<String>? blockedAuthorKeys,
    List<EvChargingOffer>? evChargingOffers,
    List<TailorOffer>? tailorOffers,
    List<StudentRide>? studentRides,
    List<GrillEvent>? grillEvents,
    List<PortableGrill>? portableGrills,
    List<PlaygroundReport>? playgroundReports,
    List<CampGearItem>? campGear,
    List<SchoolBookListing>? schoolBooks,
    List<OpenAirShow>? openAirShows,
    List<DigitalHelpOffer>? digitalHelpOffers,
    List<LedSwapItem>? ledSwaps,
    List<JasienSpot>? jasienSpots,
    List<BikeRepairStation>? bikeStations,
    List<HandyJob>? handyJobs,
    List<WinterHelpOffer>? winterHelps,
    List<BoardGameNight>? boardGameNights,
    List<WildlifeCareReport>? wildlifeCares,
    List<FitnessGearItem>? fitnessGear,
    List<SmallAppliance>? smallAppliances,
    List<BulkWasteReport>? bulkWastes,
    List<RetroGamingEvent>? retroEvents,
    List<ArchitectureSpot>? architectureSpots,
    List<RodShare>? rodShares,
    List<BlockPushNotice>? blockPushNotices,
    String? homeBlockNumber,
    String? homeStaircase,
    List<BlockPushKind>? blockPushKinds,
    List<VinylSwapItem>? vinylSwaps,
    List<GardenNote>? gardenNotes,
    List<NightCarpoolRide>? nightCarpools,
    List<CraftWorkshopOffer>? craftWorkshops,
    List<BikeTrip>? bikeTrips,
    List<SchoolEcoDrive>? schoolEcoDrives,
    List<PhotoClubItem>? photoClubItems,
    List<CrossingReport>? crossingReports,
    List<AvGearItem>? avGear,
    List<WorkwearItem>? workwearItems,
    List<GreenPathSpot>? greenPaths,
    int? neighborQuestPoints,
    List<String>? unlockedNeighborQuestIds,
    List<MicroBusiness>? microBusinesses,
    List<HomeSitRequest>? homeSits,
    List<WorkshopTool>? workshopTools,
    List<ConsoleTourney>? consoleTourneys,
    List<PetBloodDonor>? petBloodDonors,
    List<JarSwapOffer>? jarSwaps,
    List<BabyGearItem>? babyGear,
    List<YouthCodeWorkshop>? youthWorkshops,
    List<GenerationBridgeOffer>? generationBridges,
    List<FoundPlateAlert>? foundPlates,
    List<IndustrialSpot>? industrialSpots,
    HomeStatsConfig? homeStatsConfig,
    List<FireSafetyReport>? fireSafetyReports,
    List<CompostSwap>? compostSwaps,
    List<MobileCraftPro>? mobileCraftPros,
    List<SportHubItem>? sportHubItems,
    List<AnimalPatrolReport>? animalPatrols,
    List<WeekendTrip>? weekendTrips,
    List<TrailerShare>? trailerShares,
    List<PrlFurniturePost>? prlFurniture,
    List<CineScreening>? cineScreenings,
    List<SlabMemory>? slabMemories,
    List<StaircaseCodeNote>? staircaseCodes,
    bool? staircaseCodesUnlocked,
    List<AirSensorReading>? airSensors,
    List<PowerShareOffer>? powerShares,
    List<WildDumpReport>? wildDumps,
    List<SafetyWorkshop>? safetyWorkshops,
    List<CargoCarpoolOffer>? cargoCarpools,
    List<CollectorItem>? collectorItems,
    List<LegoSwapItem>? legoSwaps,
    List<ChessChallenge>? chessChallenges,
    List<LocalArtWork>? localArtWorks,
    List<MemorialSpot>? memorialSpots,
    List<MedicineOffer>? medicineOffers,
    List<VoltageOutageReport>? voltageOutages,
    List<ParkingShareOffer>? parkingShares,
    List<BlockToolItem>? blockTools,
    List<MushroomTrip>? mushroomTrips,
    List<SmileTutorOffer>? smileTutors,
    List<UpcycleOffer>? upcycleOffers,
    List<ClassicCarMeetup>? classicCarMeetups,
    List<WalkFindReport>? walkFinds,
    List<GreenWastePickup>? greenWastePickups,
    List<TimeCapsuleEntry>? timeCapsuleEntries,
    List<EmergencyRentalItem>? emergencyRentals,
    HomeModuleVisibility? homeModuleVisibility,
    List<HeatAlert>? heatAlerts,
    List<MallCarpoolRide>? mallCarpools,
    List<PramRackNotice>? pramRacks,
    List<RtvRepairSession>? rtvRepairs,
    List<KidCostumeOffer>? kidCostumes,
    List<ModelFairItem>? modelFairItems,
    List<FishingPost>? fishingPosts,
    List<FinanceTip>? financeTips,
    List<WildlifeShelter>? wildlifeShelters,
    List<PetProReview>? petProReviews,
    List<StreetArchiveEntry>? streetArchive,
    WidzewSkin? widzewSkin,
    List<SmogFilterOffer>? smogFilters,
    List<WaterPressureReport>? waterPressures,
    List<SolarSharePost>? solarPosts,
    List<Print3dOffer>? print3dOffers,
    List<SportKitOffer>? sportKits,
    List<SeniorShopOffer>? seniorShops,
    List<ParkChessMeetup>? parkChessMeetups,
    List<ScamAlert>? scamAlerts,
    List<StreetArtSpot>? streetArtSpots,
    List<PlantHotelStay>? plantHotelStays,
    List<WindowViewPhoto>? windowViews,
    List<AppErrorLog>? errorLogs,
    bool? diagnosticsUnlocked,
    List<StairCleanSlot>? stairCleans,
    List<AirportRide>? airportRides,
    List<EnergyRecipe>? energyRecipes,
    List<GardenToolCareOffer>? gardenToolCares,
    List<LangBookOffer>? langBooks,
    List<StreetballMeetup>? streetballMeetups,
    List<IndieCinemaPost>? indieCinemaPosts,
    List<LostPetAlert>? lostPets,
    List<EwastePoint>? ewastePoints,
    List<FilamentShareOffer>? filamentShares,
    List<IndustryMemory>? industryMemories,
    List<MpoBulkySlot>? bulkySlots,
    List<HolyCrossTrip>? holyCrossTrips,
    List<PreserveJarOffer>? preserveJars,
    List<PcvWindowTip>? pcvWindows,
    List<SchoolGearOffer>? schoolGear,
    List<TableSportMeetup>? tableSports,
    List<PolishFantasyOffer>? fantasyOffers,
    List<GasInspection>? gasInspections,
    List<ScooterHub>? scooterHubs,
    List<HepaTracker>? hepaTrackers,
    List<WidzewFilmClip>? filmClips,
    List<BalconyWashSlot>? balconyWashes,
    List<ForestForageTrip>? forestForageTrips,
    List<EcoCleanRecipe>? ecoCleanRecipes,
    List<LockCareTip>? lockCareTips,
    List<SeasonalSkateOffer>? seasonalSkates,
    List<DartBilliardMeetup>? dartBilliards,
    List<RockMetalPost>? rockMetalPosts,
    List<CarPolicyReminder>? carPolicies,
    List<PhoneChargeHub>? phoneChargeHubs,
    List<AirPlantGuide>? airPlants,
    List<TramPhotoClip>? tramPhotos,
    bool? localVaultPinEnabled,
    String? localVaultPin,
    bool? biometricUnlockEnabled,
    List<CarpetVacOffer>? carpetVacs,
    List<KayakTrip>? kayakTrips,
    List<LunchboxRecipe>? lunchboxes,
    List<GardenFurnitureTip>? gardenFurnitureTips,
    List<PuzzleSwapOffer>? puzzleSwaps,
    List<AmateurTheaterMeetup>? amateurTheaters,
    List<ElectroAmbientPost>? electroAmbientPosts,
    List<WaterFilterReminder>? waterFilters,
    List<FarmStall>? farmStalls,
    List<AquariumSwapOffer>? aquariumSwaps,
    List<CinemaPhotoClip>? cinemaPhotos,
    int? appCacheKb,
    String? cacheRefreshedAt,
    List<PavementCleanSlot>? pavementCleans,
    List<ThermalTrip>? thermalTrips,
    List<SourdoughRecipe>? sourdoughRecipes,
    List<RollerShutterTip>? rollerShutters,
    List<BeachGearOffer>? beachGear,
    List<BocceMeetup>? bocceMeetups,
    List<DiscoRetroPost>? discoRetroPosts,
    List<CarOilReminder>? carOilReminders,
    List<PramAccessSpot>? pramAccessSpots,
    List<BalconyHerbOffer>? balconyHerbs,
    List<BazaarPhotoClip>? bazaarPhotos,
    double? accessTextScale,
    bool? accessHighContrast,
    bool? accessReadability,
    List<BenchPaintSlot>? benchPaints,
    List<SudetyTrip>? sudetyTrips,
    List<FruitPreserveRecipe>? fruitPreserves,
    List<HomeSafeTip>? homeSafes,
    List<BikeChildOffer>? bikeChildOffers,
    List<BadmintonMeetup>? badmintonMeetups,
    List<JazzBluesPost>? jazzBluesPosts,
    List<SmokeAlarmReminder>? smokeAlarms,
    List<SourdoughShop>? sourdoughShops,
    List<PetBirdOffer>? petBirds,
    List<PavilionPhotoClip>? pavilionPhotos,
    bool? apiLastPingOk,
    String? apiSyncAt,
    List<ParkingMarkReport>? parkingMarks,
    List<BieszczadyTrip>? bieszczadyTrips,
    List<FruitVinegarRecipe>? fruitVinegars,
    List<VideoIntercomTip>? videoIntercoms,
    List<BabyCarrierOffer>? babyCarriers,
    List<TennisSquashMeetup>? tennisSquashMeetups,
    List<ClassicalOperaPost>? classicalOperaPosts,
    List<PitcherFilterLog>? pitcherFilters,
    List<ClothesBinSpot>? clothesBins,
    List<AquaStockOffer>? aquaLivestock,
    List<SchoolPhotoClip>? schoolPhotos,
    List<String>? homeTileOrder,
    List<String>? homePinnedTools,
    List<SidewalkSaltReport>? sidewalkSalts,
    List<LandscapeParkTrip>? landscapeParkTrips,
    List<VeggiePickleRecipe>? veggiePickles,
    List<RadiatorThermoTip>? radiatorThermos,
    List<ArcheryGearOffer>? archeryGear,
    List<YardGameMeetup>? yardGames,
    List<PolishFilmPost>? polishFilms,
    List<SafetyKitLog>? safetyKits,
    List<SodaCo2Spot>? sodaCo2Spots,
    List<TerrariumOffer>? terrariumPets,
    List<ParkPhotoClip>? parkPhotos,
    SoundAlertPrefs? soundAlerts,
  }) {
    return AppSnapshot(
      announcements: announcements ?? this.announcements,
      userName: userName ?? this.userName,
      defaultSubDistrict: defaultSubDistrict ?? this.defaultSubDistrict,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      themePreference: themePreference ?? this.themePreference,
      createdAnnouncementCount:
          createdAnnouncementCount ?? this.createdAnnouncementCount,
      neighborhoodNotificationsEnabled:
          neighborhoodNotificationsEnabled ??
          this.neighborhoodNotificationsEnabled,
      polls: polls ?? this.polls,
      events: events ?? this.events,
      searchHistory: searchHistory ?? this.searchHistory,
      messages: messages ?? this.messages,
      notificationRadius: notificationRadius ?? this.notificationRadius,
      notificationCategories:
          notificationCategories ?? this.notificationCategories,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      seniorMode: seniorMode ?? this.seniorMode,
      appLocale: appLocale ?? this.appLocale,
      startDestination: startDestination ?? this.startDestination,
      services: services ?? this.services,
      clubs: clubs ?? this.clubs,
      cooperativeNotices: cooperativeNotices ?? this.cooperativeNotices,
      ecoReports: ecoReports ?? this.ecoReports,
      foodSpots: foodSpots ?? this.foodSpots,
      localDeals: localDeals ?? this.localDeals,
      reminders: reminders ?? this.reminders,
      bookOffers: bookOffers ?? this.bookOffers,
      timeBankOffers: timeBankOffers ?? this.timeBankOffers,
      timeBankHours: timeBankHours ?? this.timeBankHours,
      appUsageMs: appUsageMs ?? this.appUsageMs,
      favoriteStreets: favoriteStreets ?? this.favoriteStreets,
      parcelLockers: parcelLockers ?? this.parcelLockers,
      charityDrives: charityDrives ?? this.charityDrives,
      carpoolRides: carpoolRides ?? this.carpoolRides,
      infrastructureReports:
          infrastructureReports ?? this.infrastructureReports,
      fleaMarketItems: fleaMarketItems ?? this.fleaMarketItems,
      sportMeetups: sportMeetups ?? this.sportMeetups,
      petSitOffers: petSitOffers ?? this.petSitOffers,
      seniorOffers: seniorOffers ?? this.seniorOffers,
      plantSwaps: plantSwaps ?? this.plantSwaps,
      parentMeetups: parentMeetups ?? this.parentMeetups,
      barterOffers: barterOffers ?? this.barterOffers,
      craftMakers: craftMakers ?? this.craftMakers,
      tutoringOffers: tutoringOffers ?? this.tutoringOffers,
      safetyAlerts: safetyAlerts ?? this.safetyAlerts,
      homeDuties: homeDuties ?? this.homeDuties,
      neighborTemplates: neighborTemplates ?? this.neighborTemplates,
      oddJobs: oddJobs ?? this.oddJobs,
      lostFoundItems: lostFoundItems ?? this.lostFoundItems,
      staircaseFunds: staircaseFunds ?? this.staircaseFunds,
      sharedTools: sharedTools ?? this.sharedTools,
      mediaOutages: mediaOutages ?? this.mediaOutages,
      cultureEvents: cultureEvents ?? this.cultureEvents,
      marketStalls: marketStalls ?? this.marketStalls,
      bulkBuys: bulkBuys ?? this.bulkBuys,
      venueSlots: venueSlots ?? this.venueSlots,
      walkingBusShifts: walkingBusShifts ?? this.walkingBusShifts,
      historyStories: historyStories ?? this.historyStories,
      historyPatriotUnlocked:
          historyPatriotUnlocked ?? this.historyPatriotUnlocked,
      energyExperiences: energyExperiences ?? this.energyExperiences,
      retroItOffers: retroItOffers ?? this.retroItOffers,
      costSplits: costSplits ?? this.costSplits,
      bikeHelps: bikeHelps ?? this.bikeHelps,
      bikeRacks: bikeRacks ?? this.bikeRacks,
      diyWorkshops: diyWorkshops ?? this.diyWorkshops,
      bloodDrives: bloodDrives ?? this.bloodDrives,
      garageListings: garageListings ?? this.garageListings,
      petVaccineReminders: petVaccineReminders ?? this.petVaccineReminders,
      vetClinics: vetClinics ?? this.vetClinics,
      partyGear: partyGear ?? this.partyGear,
      droneAlerts: droneAlerts ?? this.droneAlerts,
      craftPassageServices: craftPassageServices ?? this.craftPassageServices,
      blockRankings: blockRankings ?? this.blockRankings,
      completedInitiatives: completedInitiatives ?? this.completedInitiatives,
      ecoCollections: ecoCollections ?? this.ecoCollections,
      caretakerNotes: caretakerNotes ?? this.caretakerNotes,
      longDistanceRides: longDistanceRides ?? this.longDistanceRides,
      smileGifts: smileGifts ?? this.smileGifts,
      foodShares: foodShares ?? this.foodShares,
      medicalGear: medicalGear ?? this.medicalGear,
      leftoverMaterials: leftoverMaterials ?? this.leftoverMaterials,
      faunaSightings: faunaSightings ?? this.faunaSightings,
      neighborRecipes: neighborRecipes ?? this.neighborRecipes,
      kidsCreations: kidsCreations ?? this.kidsCreations,
      timelineEras: timelineEras ?? this.timelineEras,
      pinnedAnnouncementKeys:
          pinnedAnnouncementKeys ?? this.pinnedAnnouncementKeys,
      blockedAnnouncementKeys:
          blockedAnnouncementKeys ?? this.blockedAnnouncementKeys,
      blockedAuthorKeys: blockedAuthorKeys ?? this.blockedAuthorKeys,
      evChargingOffers: evChargingOffers ?? this.evChargingOffers,
      tailorOffers: tailorOffers ?? this.tailorOffers,
      studentRides: studentRides ?? this.studentRides,
      grillEvents: grillEvents ?? this.grillEvents,
      portableGrills: portableGrills ?? this.portableGrills,
      playgroundReports: playgroundReports ?? this.playgroundReports,
      campGear: campGear ?? this.campGear,
      schoolBooks: schoolBooks ?? this.schoolBooks,
      openAirShows: openAirShows ?? this.openAirShows,
      digitalHelpOffers: digitalHelpOffers ?? this.digitalHelpOffers,
      ledSwaps: ledSwaps ?? this.ledSwaps,
      jasienSpots: jasienSpots ?? this.jasienSpots,
      bikeStations: bikeStations ?? this.bikeStations,
      handyJobs: handyJobs ?? this.handyJobs,
      winterHelps: winterHelps ?? this.winterHelps,
      boardGameNights: boardGameNights ?? this.boardGameNights,
      wildlifeCares: wildlifeCares ?? this.wildlifeCares,
      fitnessGear: fitnessGear ?? this.fitnessGear,
      smallAppliances: smallAppliances ?? this.smallAppliances,
      bulkWastes: bulkWastes ?? this.bulkWastes,
      retroEvents: retroEvents ?? this.retroEvents,
      architectureSpots: architectureSpots ?? this.architectureSpots,
      rodShares: rodShares ?? this.rodShares,
      blockPushNotices: blockPushNotices ?? this.blockPushNotices,
      homeBlockNumber: homeBlockNumber ?? this.homeBlockNumber,
      homeStaircase: homeStaircase ?? this.homeStaircase,
      blockPushKinds: blockPushKinds ?? this.blockPushKinds,
      vinylSwaps: vinylSwaps ?? this.vinylSwaps,
      gardenNotes: gardenNotes ?? this.gardenNotes,
      nightCarpools: nightCarpools ?? this.nightCarpools,
      craftWorkshops: craftWorkshops ?? this.craftWorkshops,
      bikeTrips: bikeTrips ?? this.bikeTrips,
      schoolEcoDrives: schoolEcoDrives ?? this.schoolEcoDrives,
      photoClubItems: photoClubItems ?? this.photoClubItems,
      crossingReports: crossingReports ?? this.crossingReports,
      avGear: avGear ?? this.avGear,
      workwearItems: workwearItems ?? this.workwearItems,
      greenPaths: greenPaths ?? this.greenPaths,
      neighborQuestPoints: neighborQuestPoints ?? this.neighborQuestPoints,
      unlockedNeighborQuestIds:
          unlockedNeighborQuestIds ?? this.unlockedNeighborQuestIds,
      microBusinesses: microBusinesses ?? this.microBusinesses,
      homeSits: homeSits ?? this.homeSits,
      workshopTools: workshopTools ?? this.workshopTools,
      consoleTourneys: consoleTourneys ?? this.consoleTourneys,
      petBloodDonors: petBloodDonors ?? this.petBloodDonors,
      jarSwaps: jarSwaps ?? this.jarSwaps,
      babyGear: babyGear ?? this.babyGear,
      youthWorkshops: youthWorkshops ?? this.youthWorkshops,
      generationBridges: generationBridges ?? this.generationBridges,
      foundPlates: foundPlates ?? this.foundPlates,
      industrialSpots: industrialSpots ?? this.industrialSpots,
      homeStatsConfig: homeStatsConfig ?? this.homeStatsConfig,
      fireSafetyReports: fireSafetyReports ?? this.fireSafetyReports,
      compostSwaps: compostSwaps ?? this.compostSwaps,
      mobileCraftPros: mobileCraftPros ?? this.mobileCraftPros,
      sportHubItems: sportHubItems ?? this.sportHubItems,
      animalPatrols: animalPatrols ?? this.animalPatrols,
      weekendTrips: weekendTrips ?? this.weekendTrips,
      trailerShares: trailerShares ?? this.trailerShares,
      prlFurniture: prlFurniture ?? this.prlFurniture,
      cineScreenings: cineScreenings ?? this.cineScreenings,
      slabMemories: slabMemories ?? this.slabMemories,
      staircaseCodes: staircaseCodes ?? this.staircaseCodes,
      staircaseCodesUnlocked:
          staircaseCodesUnlocked ?? this.staircaseCodesUnlocked,
      airSensors: airSensors ?? this.airSensors,
      powerShares: powerShares ?? this.powerShares,
      wildDumps: wildDumps ?? this.wildDumps,
      safetyWorkshops: safetyWorkshops ?? this.safetyWorkshops,
      cargoCarpools: cargoCarpools ?? this.cargoCarpools,
      collectorItems: collectorItems ?? this.collectorItems,
      legoSwaps: legoSwaps ?? this.legoSwaps,
      chessChallenges: chessChallenges ?? this.chessChallenges,
      localArtWorks: localArtWorks ?? this.localArtWorks,
      memorialSpots: memorialSpots ?? this.memorialSpots,
      medicineOffers: medicineOffers ?? this.medicineOffers,
      voltageOutages: voltageOutages ?? this.voltageOutages,
      parkingShares: parkingShares ?? this.parkingShares,
      blockTools: blockTools ?? this.blockTools,
      mushroomTrips: mushroomTrips ?? this.mushroomTrips,
      smileTutors: smileTutors ?? this.smileTutors,
      upcycleOffers: upcycleOffers ?? this.upcycleOffers,
      classicCarMeetups: classicCarMeetups ?? this.classicCarMeetups,
      walkFinds: walkFinds ?? this.walkFinds,
      greenWastePickups: greenWastePickups ?? this.greenWastePickups,
      timeCapsuleEntries: timeCapsuleEntries ?? this.timeCapsuleEntries,
      emergencyRentals: emergencyRentals ?? this.emergencyRentals,
      homeModuleVisibility:
          homeModuleVisibility ?? this.homeModuleVisibility,
      heatAlerts: heatAlerts ?? this.heatAlerts,
      mallCarpools: mallCarpools ?? this.mallCarpools,
      pramRacks: pramRacks ?? this.pramRacks,
      rtvRepairs: rtvRepairs ?? this.rtvRepairs,
      kidCostumes: kidCostumes ?? this.kidCostumes,
      modelFairItems: modelFairItems ?? this.modelFairItems,
      fishingPosts: fishingPosts ?? this.fishingPosts,
      financeTips: financeTips ?? this.financeTips,
      wildlifeShelters: wildlifeShelters ?? this.wildlifeShelters,
      petProReviews: petProReviews ?? this.petProReviews,
      streetArchive: streetArchive ?? this.streetArchive,
      widzewSkin: widzewSkin ?? this.widzewSkin,
      smogFilters: smogFilters ?? this.smogFilters,
      waterPressures: waterPressures ?? this.waterPressures,
      solarPosts: solarPosts ?? this.solarPosts,
      print3dOffers: print3dOffers ?? this.print3dOffers,
      sportKits: sportKits ?? this.sportKits,
      seniorShops: seniorShops ?? this.seniorShops,
      parkChessMeetups: parkChessMeetups ?? this.parkChessMeetups,
      scamAlerts: scamAlerts ?? this.scamAlerts,
      streetArtSpots: streetArtSpots ?? this.streetArtSpots,
      plantHotelStays: plantHotelStays ?? this.plantHotelStays,
      windowViews: windowViews ?? this.windowViews,
      errorLogs: errorLogs ?? this.errorLogs,
      diagnosticsUnlocked: diagnosticsUnlocked ?? this.diagnosticsUnlocked,
      stairCleans: stairCleans ?? this.stairCleans,
      airportRides: airportRides ?? this.airportRides,
      energyRecipes: energyRecipes ?? this.energyRecipes,
      gardenToolCares: gardenToolCares ?? this.gardenToolCares,
      langBooks: langBooks ?? this.langBooks,
      streetballMeetups: streetballMeetups ?? this.streetballMeetups,
      indieCinemaPosts: indieCinemaPosts ?? this.indieCinemaPosts,
      lostPets: lostPets ?? this.lostPets,
      ewastePoints: ewastePoints ?? this.ewastePoints,
      filamentShares: filamentShares ?? this.filamentShares,
      industryMemories: industryMemories ?? this.industryMemories,
      bulkySlots: bulkySlots ?? this.bulkySlots,
      holyCrossTrips: holyCrossTrips ?? this.holyCrossTrips,
      preserveJars: preserveJars ?? this.preserveJars,
      pcvWindows: pcvWindows ?? this.pcvWindows,
      schoolGear: schoolGear ?? this.schoolGear,
      tableSports: tableSports ?? this.tableSports,
      fantasyOffers: fantasyOffers ?? this.fantasyOffers,
      gasInspections: gasInspections ?? this.gasInspections,
      scooterHubs: scooterHubs ?? this.scooterHubs,
      hepaTrackers: hepaTrackers ?? this.hepaTrackers,
      filmClips: filmClips ?? this.filmClips,
      balconyWashes: balconyWashes ?? this.balconyWashes,
      forestForageTrips: forestForageTrips ?? this.forestForageTrips,
      ecoCleanRecipes: ecoCleanRecipes ?? this.ecoCleanRecipes,
      lockCareTips: lockCareTips ?? this.lockCareTips,
      seasonalSkates: seasonalSkates ?? this.seasonalSkates,
      dartBilliards: dartBilliards ?? this.dartBilliards,
      rockMetalPosts: rockMetalPosts ?? this.rockMetalPosts,
      carPolicies: carPolicies ?? this.carPolicies,
      phoneChargeHubs: phoneChargeHubs ?? this.phoneChargeHubs,
      airPlants: airPlants ?? this.airPlants,
      tramPhotos: tramPhotos ?? this.tramPhotos,
      localVaultPinEnabled: localVaultPinEnabled ?? this.localVaultPinEnabled,
      localVaultPin: localVaultPin ?? this.localVaultPin,
      biometricUnlockEnabled:
          biometricUnlockEnabled ?? this.biometricUnlockEnabled,
      carpetVacs: carpetVacs ?? this.carpetVacs,
      kayakTrips: kayakTrips ?? this.kayakTrips,
      lunchboxes: lunchboxes ?? this.lunchboxes,
      gardenFurnitureTips: gardenFurnitureTips ?? this.gardenFurnitureTips,
      puzzleSwaps: puzzleSwaps ?? this.puzzleSwaps,
      amateurTheaters: amateurTheaters ?? this.amateurTheaters,
      electroAmbientPosts: electroAmbientPosts ?? this.electroAmbientPosts,
      waterFilters: waterFilters ?? this.waterFilters,
      farmStalls: farmStalls ?? this.farmStalls,
      aquariumSwaps: aquariumSwaps ?? this.aquariumSwaps,
      cinemaPhotos: cinemaPhotos ?? this.cinemaPhotos,
      appCacheKb: appCacheKb ?? this.appCacheKb,
      cacheRefreshedAt: cacheRefreshedAt ?? this.cacheRefreshedAt,
      pavementCleans: pavementCleans ?? this.pavementCleans,
      thermalTrips: thermalTrips ?? this.thermalTrips,
      sourdoughRecipes: sourdoughRecipes ?? this.sourdoughRecipes,
      rollerShutters: rollerShutters ?? this.rollerShutters,
      beachGear: beachGear ?? this.beachGear,
      bocceMeetups: bocceMeetups ?? this.bocceMeetups,
      discoRetroPosts: discoRetroPosts ?? this.discoRetroPosts,
      carOilReminders: carOilReminders ?? this.carOilReminders,
      pramAccessSpots: pramAccessSpots ?? this.pramAccessSpots,
      balconyHerbs: balconyHerbs ?? this.balconyHerbs,
      bazaarPhotos: bazaarPhotos ?? this.bazaarPhotos,
      accessTextScale: accessTextScale ?? this.accessTextScale,
      accessHighContrast: accessHighContrast ?? this.accessHighContrast,
      accessReadability: accessReadability ?? this.accessReadability,
      benchPaints: benchPaints ?? this.benchPaints,
      sudetyTrips: sudetyTrips ?? this.sudetyTrips,
      fruitPreserves: fruitPreserves ?? this.fruitPreserves,
      homeSafes: homeSafes ?? this.homeSafes,
      bikeChildOffers: bikeChildOffers ?? this.bikeChildOffers,
      badmintonMeetups: badmintonMeetups ?? this.badmintonMeetups,
      jazzBluesPosts: jazzBluesPosts ?? this.jazzBluesPosts,
      smokeAlarms: smokeAlarms ?? this.smokeAlarms,
      sourdoughShops: sourdoughShops ?? this.sourdoughShops,
      petBirds: petBirds ?? this.petBirds,
      pavilionPhotos: pavilionPhotos ?? this.pavilionPhotos,
      apiLastPingOk: apiLastPingOk ?? this.apiLastPingOk,
      apiSyncAt: apiSyncAt ?? this.apiSyncAt,
      parkingMarks: parkingMarks ?? this.parkingMarks,
      bieszczadyTrips: bieszczadyTrips ?? this.bieszczadyTrips,
      fruitVinegars: fruitVinegars ?? this.fruitVinegars,
      videoIntercoms: videoIntercoms ?? this.videoIntercoms,
      babyCarriers: babyCarriers ?? this.babyCarriers,
      tennisSquashMeetups: tennisSquashMeetups ?? this.tennisSquashMeetups,
      classicalOperaPosts: classicalOperaPosts ?? this.classicalOperaPosts,
      pitcherFilters: pitcherFilters ?? this.pitcherFilters,
      clothesBins: clothesBins ?? this.clothesBins,
      aquaLivestock: aquaLivestock ?? this.aquaLivestock,
      schoolPhotos: schoolPhotos ?? this.schoolPhotos,
      homeTileOrder: homeTileOrder ?? this.homeTileOrder,
      homePinnedTools: homePinnedTools ?? this.homePinnedTools,
      sidewalkSalts: sidewalkSalts ?? this.sidewalkSalts,
      landscapeParkTrips: landscapeParkTrips ?? this.landscapeParkTrips,
      veggiePickles: veggiePickles ?? this.veggiePickles,
      radiatorThermos: radiatorThermos ?? this.radiatorThermos,
      archeryGear: archeryGear ?? this.archeryGear,
      yardGames: yardGames ?? this.yardGames,
      polishFilms: polishFilms ?? this.polishFilms,
      safetyKits: safetyKits ?? this.safetyKits,
      sodaCo2Spots: sodaCo2Spots ?? this.sodaCo2Spots,
      terrariumPets: terrariumPets ?? this.terrariumPets,
      parkPhotos: parkPhotos ?? this.parkPhotos,
      soundAlerts: soundAlerts ?? this.soundAlerts,
    );
  }

  Map<String, Object?> toJson() => {
    'announcements': announcements.map((item) => item.toJson()).toList(),
    'userName': userName,
    'defaultSubDistrict': defaultSubDistrict,
    'isDarkMode': isDarkMode,
    'themePreference': themePreference.storageName,
    'createdAnnouncementCount': createdAnnouncementCount,
    'neighborhoodNotificationsEnabled': neighborhoodNotificationsEnabled,
    'polls': polls.map((poll) => poll.toJson()).toList(),
    'events': events.map((event) => event.toJson()).toList(),
    'searchHistory': searchHistory,
    'messages': messages.map((item) => item.toJson()).toList(),
    'notificationRadius': notificationRadius.storageName,
    'notificationCategories': notificationCategories,
    'onboardingCompleted': onboardingCompleted,
    'seniorMode': seniorMode,
    'appLocale': appLocale.storageName,
    'startDestination': startDestination.storageName,
    'services': services.map((item) => item.toJson()).toList(),
    'clubs': clubs.map((item) => item.toJson()).toList(),
    'cooperativeNotices':
        cooperativeNotices.map((item) => item.toJson()).toList(),
    'ecoReports': ecoReports.map((item) => item.toJson()).toList(),
    'foodSpots': foodSpots.map((item) => item.toJson()).toList(),
    'localDeals': localDeals.map((item) => item.toJson()).toList(),
    'reminders': reminders.map((item) => item.toJson()).toList(),
    'bookOffers': bookOffers.map((item) => item.toJson()).toList(),
    'timeBankOffers': timeBankOffers.map((item) => item.toJson()).toList(),
    'timeBankHours': timeBankHours,
    'appUsageMs': appUsageMs,
    'favoriteStreets': favoriteStreets,
    'parcelLockers': parcelLockers.map((item) => item.toJson()).toList(),
    'charityDrives': charityDrives.map((item) => item.toJson()).toList(),
    'carpoolRides': carpoolRides.map((item) => item.toJson()).toList(),
    'infrastructureReports':
        infrastructureReports.map((item) => item.toJson()).toList(),
    'fleaMarketItems': fleaMarketItems.map((item) => item.toJson()).toList(),
    'sportMeetups': sportMeetups.map((item) => item.toJson()).toList(),
    'petSitOffers': petSitOffers.map((item) => item.toJson()).toList(),
    'seniorOffers': seniorOffers.map((item) => item.toJson()).toList(),
    'plantSwaps': plantSwaps.map((item) => item.toJson()).toList(),
    'parentMeetups': parentMeetups.map((item) => item.toJson()).toList(),
    'barterOffers': barterOffers.map((item) => item.toJson()).toList(),
    'craftMakers': craftMakers.map((item) => item.toJson()).toList(),
    'tutoringOffers': tutoringOffers.map((item) => item.toJson()).toList(),
    'safetyAlerts': safetyAlerts.map((item) => item.toJson()).toList(),
    'homeDuties': homeDuties.map((item) => item.toJson()).toList(),
    'neighborTemplates':
        neighborTemplates.map((item) => item.toJson()).toList(),
    'oddJobs': oddJobs.map((item) => item.toJson()).toList(),
    'lostFoundItems': lostFoundItems.map((item) => item.toJson()).toList(),
    'staircaseFunds': staircaseFunds.map((item) => item.toJson()).toList(),
    'sharedTools': sharedTools.map((item) => item.toJson()).toList(),
    'mediaOutages': mediaOutages.map((item) => item.toJson()).toList(),
    'cultureEvents': cultureEvents.map((item) => item.toJson()).toList(),
    'marketStalls': marketStalls.map((item) => item.toJson()).toList(),
    'bulkBuys': bulkBuys.map((item) => item.toJson()).toList(),
    'venueSlots': venueSlots.map((item) => item.toJson()).toList(),
    'walkingBusShifts': walkingBusShifts.map((item) => item.toJson()).toList(),
    'historyStories': historyStories.map((item) => item.toJson()).toList(),
    'historyPatriotUnlocked': historyPatriotUnlocked,
    'energyExperiences':
        energyExperiences.map((item) => item.toJson()).toList(),
    'retroItOffers': retroItOffers.map((item) => item.toJson()).toList(),
    'costSplits': costSplits.map((item) => item.toJson()).toList(),
    'bikeHelps': bikeHelps.map((item) => item.toJson()).toList(),
    'bikeRacks': bikeRacks.map((item) => item.toJson()).toList(),
    'diyWorkshops': diyWorkshops.map((item) => item.toJson()).toList(),
    'bloodDrives': bloodDrives.map((item) => item.toJson()).toList(),
    'garageListings': garageListings.map((item) => item.toJson()).toList(),
    'petVaccineReminders':
        petVaccineReminders.map((item) => item.toJson()).toList(),
    'vetClinics': vetClinics.map((item) => item.toJson()).toList(),
    'partyGear': partyGear.map((item) => item.toJson()).toList(),
    'droneAlerts': droneAlerts.map((item) => item.toJson()).toList(),
    'craftPassageServices':
        craftPassageServices.map((item) => item.toJson()).toList(),
    'blockRankings': blockRankings.map((item) => item.toJson()).toList(),
    'completedInitiatives': completedInitiatives,
    'ecoCollections': ecoCollections.map((item) => item.toJson()).toList(),
    'caretakerNotes': caretakerNotes.map((item) => item.toJson()).toList(),
    'longDistanceRides':
        longDistanceRides.map((item) => item.toJson()).toList(),
    'smileGifts': smileGifts.map((item) => item.toJson()).toList(),
    'foodShares': foodShares.map((item) => item.toJson()).toList(),
    'medicalGear': medicalGear.map((item) => item.toJson()).toList(),
    'leftoverMaterials':
        leftoverMaterials.map((item) => item.toJson()).toList(),
    'faunaSightings': faunaSightings.map((item) => item.toJson()).toList(),
    'neighborRecipes': neighborRecipes.map((item) => item.toJson()).toList(),
    'kidsCreations': kidsCreations.map((item) => item.toJson()).toList(),
    'timelineEras': timelineEras.map((item) => item.toJson()).toList(),
    'pinnedAnnouncementKeys': pinnedAnnouncementKeys,
    'blockedAnnouncementKeys': blockedAnnouncementKeys,
    'blockedAuthorKeys': blockedAuthorKeys,
    'evChargingOffers': evChargingOffers.map((item) => item.toJson()).toList(),
    'tailorOffers': tailorOffers.map((item) => item.toJson()).toList(),
    'studentRides': studentRides.map((item) => item.toJson()).toList(),
    'grillEvents': grillEvents.map((item) => item.toJson()).toList(),
    'portableGrills': portableGrills.map((item) => item.toJson()).toList(),
    'playgroundReports':
        playgroundReports.map((item) => item.toJson()).toList(),
    'campGear': campGear.map((item) => item.toJson()).toList(),
    'schoolBooks': schoolBooks.map((item) => item.toJson()).toList(),
    'openAirShows': openAirShows.map((item) => item.toJson()).toList(),
    'digitalHelpOffers':
        digitalHelpOffers.map((item) => item.toJson()).toList(),
    'ledSwaps': ledSwaps.map((item) => item.toJson()).toList(),
    'jasienSpots': jasienSpots.map((item) => item.toJson()).toList(),
    'bikeStations': bikeStations.map((item) => item.toJson()).toList(),
    'handyJobs': handyJobs.map((item) => item.toJson()).toList(),
    'winterHelps': winterHelps.map((item) => item.toJson()).toList(),
    'boardGameNights': boardGameNights.map((item) => item.toJson()).toList(),
    'wildlifeCares': wildlifeCares.map((item) => item.toJson()).toList(),
    'fitnessGear': fitnessGear.map((item) => item.toJson()).toList(),
    'smallAppliances': smallAppliances.map((item) => item.toJson()).toList(),
    'bulkWastes': bulkWastes.map((item) => item.toJson()).toList(),
    'retroEvents': retroEvents.map((item) => item.toJson()).toList(),
    'architectureSpots':
        architectureSpots.map((item) => item.toJson()).toList(),
    'rodShares': rodShares.map((item) => item.toJson()).toList(),
    'blockPushNotices':
        blockPushNotices.map((item) => item.toJson()).toList(),
    'homeBlockNumber': homeBlockNumber,
    'homeStaircase': homeStaircase,
    'blockPushKinds': blockPushKinds.map((item) => item.name).toList(),
    'vinylSwaps': vinylSwaps.map((item) => item.toJson()).toList(),
    'gardenNotes': gardenNotes.map((item) => item.toJson()).toList(),
    'nightCarpools': nightCarpools.map((item) => item.toJson()).toList(),
    'craftWorkshops': craftWorkshops.map((item) => item.toJson()).toList(),
    'bikeTrips': bikeTrips.map((item) => item.toJson()).toList(),
    'schoolEcoDrives': schoolEcoDrives.map((item) => item.toJson()).toList(),
    'photoClubItems': photoClubItems.map((item) => item.toJson()).toList(),
    'crossingReports':
        crossingReports.map((item) => item.toJson()).toList(),
    'avGear': avGear.map((item) => item.toJson()).toList(),
    'workwearItems': workwearItems.map((item) => item.toJson()).toList(),
    'greenPaths': greenPaths.map((item) => item.toJson()).toList(),
    'neighborQuestPoints': neighborQuestPoints,
    'unlockedNeighborQuestIds': unlockedNeighborQuestIds,
    'microBusinesses': microBusinesses.map((item) => item.toJson()).toList(),
    'homeSits': homeSits.map((item) => item.toJson()).toList(),
    'workshopTools': workshopTools.map((item) => item.toJson()).toList(),
    'consoleTourneys': consoleTourneys.map((item) => item.toJson()).toList(),
    'petBloodDonors': petBloodDonors.map((item) => item.toJson()).toList(),
    'jarSwaps': jarSwaps.map((item) => item.toJson()).toList(),
    'babyGear': babyGear.map((item) => item.toJson()).toList(),
    'youthWorkshops': youthWorkshops.map((item) => item.toJson()).toList(),
    'generationBridges':
        generationBridges.map((item) => item.toJson()).toList(),
    'foundPlates': foundPlates.map((item) => item.toJson()).toList(),
    'industrialSpots': industrialSpots.map((item) => item.toJson()).toList(),
    'homeStatsConfig': homeStatsConfig.toJson(),
    'fireSafetyReports':
        fireSafetyReports.map((item) => item.toJson()).toList(),
    'compostSwaps': compostSwaps.map((item) => item.toJson()).toList(),
    'mobileCraftPros': mobileCraftPros.map((item) => item.toJson()).toList(),
    'sportHubItems': sportHubItems.map((item) => item.toJson()).toList(),
    'animalPatrols': animalPatrols.map((item) => item.toJson()).toList(),
    'weekendTrips': weekendTrips.map((item) => item.toJson()).toList(),
    'trailerShares': trailerShares.map((item) => item.toJson()).toList(),
    'prlFurniture': prlFurniture.map((item) => item.toJson()).toList(),
    'cineScreenings': cineScreenings.map((item) => item.toJson()).toList(),
    'slabMemories': slabMemories.map((item) => item.toJson()).toList(),
    'staircaseCodes': staircaseCodes.map((item) => item.toJson()).toList(),
    'staircaseCodesUnlocked': staircaseCodesUnlocked,
    'airSensors': airSensors.map((item) => item.toJson()).toList(),
    'powerShares': powerShares.map((item) => item.toJson()).toList(),
    'wildDumps': wildDumps.map((item) => item.toJson()).toList(),
    'safetyWorkshops': safetyWorkshops.map((item) => item.toJson()).toList(),
    'cargoCarpools': cargoCarpools.map((item) => item.toJson()).toList(),
    'collectorItems': collectorItems.map((item) => item.toJson()).toList(),
    'legoSwaps': legoSwaps.map((item) => item.toJson()).toList(),
    'chessChallenges': chessChallenges.map((item) => item.toJson()).toList(),
    'localArtWorks': localArtWorks.map((item) => item.toJson()).toList(),
    'memorialSpots': memorialSpots.map((item) => item.toJson()).toList(),
    'medicineOffers': medicineOffers.map((item) => item.toJson()).toList(),
    'voltageOutages': voltageOutages.map((item) => item.toJson()).toList(),
    'parkingShares': parkingShares.map((item) => item.toJson()).toList(),
    'blockTools': blockTools.map((item) => item.toJson()).toList(),
    'mushroomTrips': mushroomTrips.map((item) => item.toJson()).toList(),
    'smileTutors': smileTutors.map((item) => item.toJson()).toList(),
    'upcycleOffers': upcycleOffers.map((item) => item.toJson()).toList(),
    'classicCarMeetups':
        classicCarMeetups.map((item) => item.toJson()).toList(),
    'walkFinds': walkFinds.map((item) => item.toJson()).toList(),
    'greenWastePickups':
        greenWastePickups.map((item) => item.toJson()).toList(),
    'timeCapsuleEntries':
        timeCapsuleEntries.map((item) => item.toJson()).toList(),
    'emergencyRentals':
        emergencyRentals.map((item) => item.toJson()).toList(),
    'homeModuleVisibility': homeModuleVisibility.toJson(),
    'heatAlerts': heatAlerts.map((item) => item.toJson()).toList(),
    'mallCarpools': mallCarpools.map((item) => item.toJson()).toList(),
    'pramRacks': pramRacks.map((item) => item.toJson()).toList(),
    'rtvRepairs': rtvRepairs.map((item) => item.toJson()).toList(),
    'kidCostumes': kidCostumes.map((item) => item.toJson()).toList(),
    'modelFairItems': modelFairItems.map((item) => item.toJson()).toList(),
    'fishingPosts': fishingPosts.map((item) => item.toJson()).toList(),
    'financeTips': financeTips.map((item) => item.toJson()).toList(),
    'wildlifeShelters':
        wildlifeShelters.map((item) => item.toJson()).toList(),
    'petProReviews': petProReviews.map((item) => item.toJson()).toList(),
    'streetArchive': streetArchive.map((item) => item.toJson()).toList(),
    'widzewSkin': widzewSkin.name,
    'smogFilters': smogFilters.map((item) => item.toJson()).toList(),
    'waterPressures': waterPressures.map((item) => item.toJson()).toList(),
    'solarPosts': solarPosts.map((item) => item.toJson()).toList(),
    'print3dOffers': print3dOffers.map((item) => item.toJson()).toList(),
    'sportKits': sportKits.map((item) => item.toJson()).toList(),
    'seniorShops': seniorShops.map((item) => item.toJson()).toList(),
    'parkChessMeetups':
        parkChessMeetups.map((item) => item.toJson()).toList(),
    'scamAlerts': scamAlerts.map((item) => item.toJson()).toList(),
    'streetArtSpots': streetArtSpots.map((item) => item.toJson()).toList(),
    'plantHotelStays': plantHotelStays.map((item) => item.toJson()).toList(),
    'windowViews': windowViews.map((item) => item.toJson()).toList(),
    'errorLogs': errorLogs.map((item) => item.toJson()).toList(),
    'diagnosticsUnlocked': diagnosticsUnlocked,
    'stairCleans': stairCleans.map((item) => item.toJson()).toList(),
    'airportRides': airportRides.map((item) => item.toJson()).toList(),
    'energyRecipes': energyRecipes.map((item) => item.toJson()).toList(),
    'gardenToolCares': gardenToolCares.map((item) => item.toJson()).toList(),
    'langBooks': langBooks.map((item) => item.toJson()).toList(),
    'streetballMeetups':
        streetballMeetups.map((item) => item.toJson()).toList(),
    'indieCinemaPosts':
        indieCinemaPosts.map((item) => item.toJson()).toList(),
    'lostPets': lostPets.map((item) => item.toJson()).toList(),
    'ewastePoints': ewastePoints.map((item) => item.toJson()).toList(),
    'filamentShares': filamentShares.map((item) => item.toJson()).toList(),
    'industryMemories':
        industryMemories.map((item) => item.toJson()).toList(),
    'bulkySlots': bulkySlots.map((item) => item.toJson()).toList(),
    'holyCrossTrips': holyCrossTrips.map((item) => item.toJson()).toList(),
    'preserveJars': preserveJars.map((item) => item.toJson()).toList(),
    'pcvWindows': pcvWindows.map((item) => item.toJson()).toList(),
    'schoolGear': schoolGear.map((item) => item.toJson()).toList(),
    'tableSports': tableSports.map((item) => item.toJson()).toList(),
    'fantasyOffers': fantasyOffers.map((item) => item.toJson()).toList(),
    'gasInspections': gasInspections.map((item) => item.toJson()).toList(),
    'scooterHubs': scooterHubs.map((item) => item.toJson()).toList(),
    'hepaTrackers': hepaTrackers.map((item) => item.toJson()).toList(),
    'filmClips': filmClips.map((item) => item.toJson()).toList(),
    'balconyWashes': balconyWashes.map((item) => item.toJson()).toList(),
    'forestForageTrips':
        forestForageTrips.map((item) => item.toJson()).toList(),
    'ecoCleanRecipes': ecoCleanRecipes.map((item) => item.toJson()).toList(),
    'lockCareTips': lockCareTips.map((item) => item.toJson()).toList(),
    'seasonalSkates': seasonalSkates.map((item) => item.toJson()).toList(),
    'dartBilliards': dartBilliards.map((item) => item.toJson()).toList(),
    'rockMetalPosts': rockMetalPosts.map((item) => item.toJson()).toList(),
    'carPolicies': carPolicies.map((item) => item.toJson()).toList(),
    'phoneChargeHubs': phoneChargeHubs.map((item) => item.toJson()).toList(),
    'airPlants': airPlants.map((item) => item.toJson()).toList(),
    'tramPhotos': tramPhotos.map((item) => item.toJson()).toList(),
    'localVaultPinEnabled': localVaultPinEnabled,
    'localVaultPin': localVaultPin,
    'biometricUnlockEnabled': biometricUnlockEnabled,
    'carpetVacs': carpetVacs.map((item) => item.toJson()).toList(),
    'kayakTrips': kayakTrips.map((item) => item.toJson()).toList(),
    'lunchboxes': lunchboxes.map((item) => item.toJson()).toList(),
    'gardenFurnitureTips':
        gardenFurnitureTips.map((item) => item.toJson()).toList(),
    'puzzleSwaps': puzzleSwaps.map((item) => item.toJson()).toList(),
    'amateurTheaters': amateurTheaters.map((item) => item.toJson()).toList(),
    'electroAmbientPosts':
        electroAmbientPosts.map((item) => item.toJson()).toList(),
    'waterFilters': waterFilters.map((item) => item.toJson()).toList(),
    'farmStalls': farmStalls.map((item) => item.toJson()).toList(),
    'aquariumSwaps': aquariumSwaps.map((item) => item.toJson()).toList(),
    'cinemaPhotos': cinemaPhotos.map((item) => item.toJson()).toList(),
    'appCacheKb': appCacheKb,
    'cacheRefreshedAt': cacheRefreshedAt,
    'pavementCleans': pavementCleans.map((item) => item.toJson()).toList(),
    'thermalTrips': thermalTrips.map((item) => item.toJson()).toList(),
    'sourdoughRecipes':
        sourdoughRecipes.map((item) => item.toJson()).toList(),
    'rollerShutters': rollerShutters.map((item) => item.toJson()).toList(),
    'beachGear': beachGear.map((item) => item.toJson()).toList(),
    'bocceMeetups': bocceMeetups.map((item) => item.toJson()).toList(),
    'discoRetroPosts': discoRetroPosts.map((item) => item.toJson()).toList(),
    'carOilReminders': carOilReminders.map((item) => item.toJson()).toList(),
    'pramAccessSpots': pramAccessSpots.map((item) => item.toJson()).toList(),
    'balconyHerbs': balconyHerbs.map((item) => item.toJson()).toList(),
    'bazaarPhotos': bazaarPhotos.map((item) => item.toJson()).toList(),
    'accessTextScale': accessTextScale,
    'accessHighContrast': accessHighContrast,
    'accessReadability': accessReadability,
    'benchPaints': benchPaints.map((item) => item.toJson()).toList(),
    'sudetyTrips': sudetyTrips.map((item) => item.toJson()).toList(),
    'fruitPreserves': fruitPreserves.map((item) => item.toJson()).toList(),
    'homeSafes': homeSafes.map((item) => item.toJson()).toList(),
    'bikeChildOffers': bikeChildOffers.map((item) => item.toJson()).toList(),
    'badmintonMeetups':
        badmintonMeetups.map((item) => item.toJson()).toList(),
    'jazzBluesPosts': jazzBluesPosts.map((item) => item.toJson()).toList(),
    'smokeAlarms': smokeAlarms.map((item) => item.toJson()).toList(),
    'sourdoughShops': sourdoughShops.map((item) => item.toJson()).toList(),
    'petBirds': petBirds.map((item) => item.toJson()).toList(),
    'pavilionPhotos': pavilionPhotos.map((item) => item.toJson()).toList(),
    'apiLastPingOk': apiLastPingOk,
    'apiSyncAt': apiSyncAt,
    'parkingMarks': parkingMarks.map((item) => item.toJson()).toList(),
    'bieszczadyTrips': bieszczadyTrips.map((item) => item.toJson()).toList(),
    'fruitVinegars': fruitVinegars.map((item) => item.toJson()).toList(),
    'videoIntercoms': videoIntercoms.map((item) => item.toJson()).toList(),
    'babyCarriers': babyCarriers.map((item) => item.toJson()).toList(),
    'tennisSquashMeetups':
        tennisSquashMeetups.map((item) => item.toJson()).toList(),
    'classicalOperaPosts':
        classicalOperaPosts.map((item) => item.toJson()).toList(),
    'pitcherFilters': pitcherFilters.map((item) => item.toJson()).toList(),
    'clothesBins': clothesBins.map((item) => item.toJson()).toList(),
    'aquaLivestock': aquaLivestock.map((item) => item.toJson()).toList(),
    'schoolPhotos': schoolPhotos.map((item) => item.toJson()).toList(),
    'homeTileOrder': homeTileOrder,
    'homePinnedTools': homePinnedTools,
    'sidewalkSalts': sidewalkSalts.map((item) => item.toJson()).toList(),
    'landscapeParkTrips':
        landscapeParkTrips.map((item) => item.toJson()).toList(),
    'veggiePickles': veggiePickles.map((item) => item.toJson()).toList(),
    'radiatorThermos': radiatorThermos.map((item) => item.toJson()).toList(),
    'archeryGear': archeryGear.map((item) => item.toJson()).toList(),
    'yardGames': yardGames.map((item) => item.toJson()).toList(),
    'polishFilms': polishFilms.map((item) => item.toJson()).toList(),
    'safetyKits': safetyKits.map((item) => item.toJson()).toList(),
    'sodaCo2Spots': sodaCo2Spots.map((item) => item.toJson()).toList(),
    'terrariumPets': terrariumPets.map((item) => item.toJson()).toList(),
    'parkPhotos': parkPhotos.map((item) => item.toJson()).toList(),
    'soundAlerts': soundAlerts.toJson(),
  };

  factory AppSnapshot.fromJson(Map<String, dynamic> json) {
    final defaults = AppSnapshot.initial();
    final rawAnnouncements = json['announcements'] as List<dynamic>?;
    return AppSnapshot(
      announcements: [
        for (final item in rawAnnouncements == null
            ? defaults.announcements
            : rawAnnouncements
                .map(
                  (entry) => Announcement.fromJson(
                    Map<String, dynamic>.from(entry as Map),
                  ),
                )
                .toList())
          if (PlayDemoData.enabled ||
              !PlayDemoData.announcementTitles.contains(item.title))
            item,
      ],
      userName: json['userName'] as String? ?? defaults.userName,
      defaultSubDistrict:
          json['defaultSubDistrict'] as String? ?? defaults.defaultSubDistrict,
      isDarkMode: json['isDarkMode'] as bool? ?? defaults.isDarkMode,
      themePreference: AppThemePreferenceX.fromStorage(
        json['themePreference'] as String?,
        isDarkMode: json['isDarkMode'] as bool? ?? defaults.isDarkMode,
      ),
      createdAnnouncementCount: json['createdAnnouncementCount'] as int? ?? 0,
      neighborhoodNotificationsEnabled:
          json['neighborhoodNotificationsEnabled'] as bool? ?? true,
      polls: (json['polls'] as List<dynamic>?)
              ?.map(
                (item) => NeighborhoodPoll.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborhoodPoll.seeded()),
      events: (json['events'] as List<dynamic>?)
              ?.map(
                (item) => NeighborhoodEvent.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborhoodEvent.seeded()),
      searchHistory: (json['searchHistory'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      messages: (json['messages'] as List<dynamic>?)
              ?.map(
                (item) => NeighborMessage.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborMessage.seeded()),
      notificationRadius: NotificationRadiusX.fromStorage(
        json['notificationRadius'] as String?,
      ),
      notificationCategories: (json['notificationCategories'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      onboardingCompleted: json['onboardingCompleted'] as bool? ?? true,
      seniorMode: json['seniorMode'] as bool? ?? false,
      appLocale: AppLocaleX.fromStorage(json['appLocale'] as String?),
      startDestination: StartDestinationX.fromStorage(
        json['startDestination'] as String?,
      ),
      services: (json['services'] as List<dynamic>?)
              ?.map(
                (item) => NeighborService.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborService.seeded()),
      clubs: (json['clubs'] as List<dynamic>?)
              ?.map(
                (item) => NeighborhoodClub.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborhoodClub.seeded()),
      cooperativeNotices: (json['cooperativeNotices'] as List<dynamic>?)
              ?.map(
                (item) => CooperativeNotice.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CooperativeNotice.seeded()),
      ecoReports: (json['ecoReports'] as List<dynamic>?)
              ?.map(
                (item) => EcoReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EcoReport.seeded()),
      foodSpots: (json['foodSpots'] as List<dynamic>?)
              ?.map(
                (item) =>
                    FoodSpot.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(FoodSpot.seeded()),
      localDeals: (json['localDeals'] as List<dynamic>?)
              ?.map(
                (item) =>
                    LocalDeal.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(LocalDeal.seeded()),
      reminders: (json['reminders'] as List<dynamic>?)
              ?.map(
                (item) => NeighborReminder.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          const [],
      bookOffers: (json['bookOffers'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BookOffer.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BookOffer.seeded()),
      timeBankOffers: (json['timeBankOffers'] as List<dynamic>?)
              ?.map(
                (item) => TimeBankOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TimeBankOffer.seeded()),
      timeBankHours: json['timeBankHours'] as int? ?? 0,
      appUsageMs: json['appUsageMs'] as int? ?? 0,
      favoriteStreets: (json['favoriteStreets'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      parcelLockers: (json['parcelLockers'] as List<dynamic>?)
              ?.map(
                (item) => ParcelLocker.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ParcelLocker.seeded()),
      charityDrives: (json['charityDrives'] as List<dynamic>?)
              ?.map(
                (item) => CharityDrive.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CharityDrive.seeded()),
      carpoolRides: (json['carpoolRides'] as List<dynamic>?)
              ?.map(
                (item) => CarpoolRide.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CarpoolRide.seeded()),
      infrastructureReports: (json['infrastructureReports'] as List<dynamic>?)
              ?.map(
                (item) => InfrastructureReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(InfrastructureReport.seeded()),
      fleaMarketItems: (json['fleaMarketItems'] as List<dynamic>?)
              ?.map(
                (item) => FleaMarketItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FleaMarketItem.seeded()),
      sportMeetups: (json['sportMeetups'] as List<dynamic>?)
              ?.map(
                (item) => SportMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SportMeetup.seeded()),
      petSitOffers: (json['petSitOffers'] as List<dynamic>?)
              ?.map(
                (item) => PetSitOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PetSitOffer.seeded()),
      seniorOffers: (json['seniorOffers'] as List<dynamic>?)
              ?.map(
                (item) => SeniorOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SeniorOffer.seeded()),
      plantSwaps: (json['plantSwaps'] as List<dynamic>?)
              ?.map(
                (item) => PlantSwapOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PlantSwapOffer.seeded()),
      parentMeetups: (json['parentMeetups'] as List<dynamic>?)
              ?.map(
                (item) => ParentMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ParentMeetup.seeded()),
      barterOffers: (json['barterOffers'] as List<dynamic>?)
              ?.map(
                (item) => BarterOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BarterOffer.seeded()),
      craftMakers: (json['craftMakers'] as List<dynamic>?)
              ?.map(
                (item) => CraftMaker.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CraftMaker.seeded()),
      tutoringOffers: (json['tutoringOffers'] as List<dynamic>?)
              ?.map(
                (item) => TutoringOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TutoringOffer.seeded()),
      safetyAlerts: (json['safetyAlerts'] as List<dynamic>?)
              ?.map(
                (item) => SafetyAlert.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SafetyAlert.seeded()),
      homeDuties: (json['homeDuties'] as List<dynamic>?)
              ?.map(
                (item) =>
                    HomeDuty.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(HomeDuty.seeded()),
      neighborTemplates: (json['neighborTemplates'] as List<dynamic>?)
              ?.map(
                (item) => NeighborTemplate.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborTemplate.seeded()),
      oddJobs: (json['oddJobs'] as List<dynamic>?)
              ?.map(
                (item) =>
                    OddJob.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(OddJob.seeded()),
      lostFoundItems: (json['lostFoundItems'] as List<dynamic>?)
              ?.map(
                (item) => LostFoundItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(LostFoundItem.seeded()),
      staircaseFunds: (json['staircaseFunds'] as List<dynamic>?)
              ?.map(
                (item) => StaircaseFund.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StaircaseFund.seeded()),
      sharedTools: (json['sharedTools'] as List<dynamic>?)
              ?.map(
                (item) => SharedTool.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SharedTool.seeded()),
      mediaOutages: (json['mediaOutages'] as List<dynamic>?)
              ?.map(
                (item) => MediaOutage.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MediaOutage.seeded()),
      cultureEvents: (json['cultureEvents'] as List<dynamic>?)
              ?.map(
                (item) => CultureEvent.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CultureEvent.seeded()),
      marketStalls: (json['marketStalls'] as List<dynamic>?)
              ?.map(
                (item) => MarketStall.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MarketStall.seeded()),
      bulkBuys: (json['bulkBuys'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BulkBuy.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BulkBuy.seeded()),
      venueSlots: (json['venueSlots'] as List<dynamic>?)
              ?.map(
                (item) =>
                    VenueSlot.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(VenueSlot.seeded()),
      walkingBusShifts: (json['walkingBusShifts'] as List<dynamic>?)
              ?.map(
                (item) => WalkingBusShift.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WalkingBusShift.seeded()),
      historyStories: (json['historyStories'] as List<dynamic>?)
              ?.map(
                (item) => HistoryStory.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(HistoryStory.seeded()),
      historyPatriotUnlocked: json['historyPatriotUnlocked'] as bool? ?? false,
      energyExperiences: (json['energyExperiences'] as List<dynamic>?)
              ?.map(
                (item) => EnergyExperience.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EnergyExperience.seeded()),
      retroItOffers: (json['retroItOffers'] as List<dynamic>?)
              ?.map(
                (item) => RetroItOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(RetroItOffer.seeded()),
      costSplits: (json['costSplits'] as List<dynamic>?)
              ?.map(
                (item) =>
                    CostSplit.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(CostSplit.seeded()),
      bikeHelps: (json['bikeHelps'] as List<dynamic>?)
              ?.map(
                (item) => BikeHelpRequest.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BikeHelpRequest.seeded()),
      bikeRacks: (json['bikeRacks'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BikeRack.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BikeRack.seeded()),
      diyWorkshops: (json['diyWorkshops'] as List<dynamic>?)
              ?.map(
                (item) => DiyWorkshop.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(DiyWorkshop.seeded()),
      bloodDrives: (json['bloodDrives'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BloodDrive.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BloodDrive.seeded()),
      garageListings: (json['garageListings'] as List<dynamic>?)
              ?.map(
                (item) => GarageListing.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GarageListing.seeded()),
      petVaccineReminders: (json['petVaccineReminders'] as List<dynamic>?)
              ?.map(
                (item) => PetVaccineReminder.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PetVaccineReminder.seeded()),
      vetClinics: (json['vetClinics'] as List<dynamic>?)
              ?.map(
                (item) =>
                    VetClinic.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(VetClinic.seeded()),
      partyGear: (json['partyGear'] as List<dynamic>?)
              ?.map(
                (item) =>
                    PartyGear.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(PartyGear.seeded()),
      droneAlerts: (json['droneAlerts'] as List<dynamic>?)
              ?.map(
                (item) =>
                    DroneAlert.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(DroneAlert.seeded()),
      craftPassageServices: (json['craftPassageServices'] as List<dynamic>?)
              ?.map(
                (item) => CraftPassageService.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CraftPassageService.seeded()),
      blockRankings: (json['blockRankings'] as List<dynamic>?)
              ?.map(
                (item) => BlockRanking.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BlockRanking.seeded()),
      completedInitiatives: json['completedInitiatives'] as int? ??
          defaults.completedInitiatives,
      ecoCollections: (json['ecoCollections'] as List<dynamic>?)
              ?.map(
                (item) => EcoCollectionDrive.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EcoCollectionDrive.seeded()),
      caretakerNotes: (json['caretakerNotes'] as List<dynamic>?)
              ?.map(
                (item) => CaretakerNote.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CaretakerNote.seeded()),
      longDistanceRides: (json['longDistanceRides'] as List<dynamic>?)
              ?.map(
                (item) => LongDistanceRide.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(LongDistanceRide.seeded()),
      smileGifts: (json['smileGifts'] as List<dynamic>?)
              ?.map(
                (item) =>
                    SmileGift.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(SmileGift.seeded()),
      foodShares: (json['foodShares'] as List<dynamic>?)
              ?.map(
                (item) => FoodShareOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FoodShareOffer.seeded()),
      medicalGear: (json['medicalGear'] as List<dynamic>?)
              ?.map(
                (item) => MedicalGearItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MedicalGearItem.seeded()),
      leftoverMaterials: (json['leftoverMaterials'] as List<dynamic>?)
              ?.map(
                (item) => LeftoverMaterial.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(LeftoverMaterial.seeded()),
      faunaSightings: (json['faunaSightings'] as List<dynamic>?)
              ?.map(
                (item) => FaunaSighting.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FaunaSighting.seeded()),
      neighborRecipes: (json['neighborRecipes'] as List<dynamic>?)
              ?.map(
                (item) => NeighborRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NeighborRecipe.seeded()),
      kidsCreations: (json['kidsCreations'] as List<dynamic>?)
              ?.map(
                (item) => KidsCreation.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(KidsCreation.seeded()),
      timelineEras: (json['timelineEras'] as List<dynamic>?)
              ?.map(
                (item) => TimelineEra.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TimelineEra.seeded()),
      pinnedAnnouncementKeys:
          (json['pinnedAnnouncementKeys'] as List<dynamic>?)
              ?.map((item) => item as String)
              .toList() ??
          const [],
      blockedAnnouncementKeys:
          (json['blockedAnnouncementKeys'] as List<dynamic>?)
              ?.map((item) => item as String)
              .toList() ??
          const [],
      blockedAuthorKeys:
          (json['blockedAuthorKeys'] as List<dynamic>?)
              ?.map((item) => item as String)
              .toList() ??
          const [],
      evChargingOffers: (json['evChargingOffers'] as List<dynamic>?)
              ?.map(
                (item) => EvChargingOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EvChargingOffer.seeded()),
      tailorOffers: (json['tailorOffers'] as List<dynamic>?)
              ?.map(
                (item) => TailorOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TailorOffer.seeded()),
      studentRides: (json['studentRides'] as List<dynamic>?)
              ?.map(
                (item) => StudentRide.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StudentRide.seeded()),
      grillEvents: (json['grillEvents'] as List<dynamic>?)
              ?.map(
                (item) =>
                    GrillEvent.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(GrillEvent.seeded()),
      portableGrills: (json['portableGrills'] as List<dynamic>?)
              ?.map(
                (item) => PortableGrill.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PortableGrill.seeded()),
      playgroundReports: (json['playgroundReports'] as List<dynamic>?)
              ?.map(
                (item) => PlaygroundReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PlaygroundReport.seeded()),
      campGear: (json['campGear'] as List<dynamic>?)
              ?.map(
                (item) => CampGearItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CampGearItem.seeded()),
      schoolBooks: (json['schoolBooks'] as List<dynamic>?)
              ?.map(
                (item) => SchoolBookListing.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SchoolBookListing.seeded()),
      openAirShows: (json['openAirShows'] as List<dynamic>?)
              ?.map(
                (item) => OpenAirShow.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(OpenAirShow.seeded()),
      digitalHelpOffers: (json['digitalHelpOffers'] as List<dynamic>?)
              ?.map(
                (item) => DigitalHelpOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(DigitalHelpOffer.seeded()),
      ledSwaps: (json['ledSwaps'] as List<dynamic>?)
              ?.map(
                (item) =>
                    LedSwapItem.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(LedSwapItem.seeded()),
      jasienSpots: (json['jasienSpots'] as List<dynamic>?)
              ?.map(
                (item) =>
                    JasienSpot.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(JasienSpot.seeded()),
      bikeStations: (json['bikeStations'] as List<dynamic>?)
              ?.map(
                (item) => BikeRepairStation.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BikeRepairStation.seeded()),
      handyJobs: (json['handyJobs'] as List<dynamic>?)
              ?.map(
                (item) =>
                    HandyJob.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(HandyJob.seeded()),
      winterHelps: (json['winterHelps'] as List<dynamic>?)
              ?.map(
                (item) => WinterHelpOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WinterHelpOffer.seeded()),
      boardGameNights: (json['boardGameNights'] as List<dynamic>?)
              ?.map(
                (item) => BoardGameNight.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BoardGameNight.seeded()),
      wildlifeCares: (json['wildlifeCares'] as List<dynamic>?)
              ?.map(
                (item) => WildlifeCareReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WildlifeCareReport.seeded()),
      fitnessGear: (json['fitnessGear'] as List<dynamic>?)
              ?.map(
                (item) => FitnessGearItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FitnessGearItem.seeded()),
      smallAppliances: (json['smallAppliances'] as List<dynamic>?)
              ?.map(
                (item) => SmallAppliance.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SmallAppliance.seeded()),
      bulkWastes: (json['bulkWastes'] as List<dynamic>?)
              ?.map(
                (item) => BulkWasteReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BulkWasteReport.seeded()),
      retroEvents: (json['retroEvents'] as List<dynamic>?)
              ?.map(
                (item) => RetroGamingEvent.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(RetroGamingEvent.seeded()),
      architectureSpots: (json['architectureSpots'] as List<dynamic>?)
              ?.map(
                (item) => ArchitectureSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ArchitectureSpot.seeded()),
      rodShares: (json['rodShares'] as List<dynamic>?)
              ?.map(
                (item) =>
                    RodShare.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(RodShare.seeded()),
      blockPushNotices: (json['blockPushNotices'] as List<dynamic>?)
              ?.map(
                (item) => BlockPushNotice.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BlockPushNotice.seeded()),
      homeBlockNumber: json['homeBlockNumber'] as String? ?? '',
      homeStaircase: json['homeStaircase'] as String? ?? '',
      blockPushKinds: (json['blockPushKinds'] as List<dynamic>?)
              ?.map(
                (item) => BlockPushKind.values.firstWhere(
                  (kind) => kind.name == item,
                  orElse: () => BlockPushKind.other,
                ),
              )
              .toList() ??
          const [],
      vinylSwaps: (json['vinylSwaps'] as List<dynamic>?)
              ?.map(
                (item) => VinylSwapItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(VinylSwapItem.seeded()),
      gardenNotes: (json['gardenNotes'] as List<dynamic>?)
              ?.map(
                (item) =>
                    GardenNote.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(GardenNote.seeded()),
      nightCarpools: (json['nightCarpools'] as List<dynamic>?)
              ?.map(
                (item) => NightCarpoolRide.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(NightCarpoolRide.seeded()),
      craftWorkshops: (json['craftWorkshops'] as List<dynamic>?)
              ?.map(
                (item) => CraftWorkshopOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CraftWorkshopOffer.seeded()),
      bikeTrips: (json['bikeTrips'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BikeTrip.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BikeTrip.seeded()),
      schoolEcoDrives: (json['schoolEcoDrives'] as List<dynamic>?)
              ?.map(
                (item) => SchoolEcoDrive.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SchoolEcoDrive.seeded()),
      photoClubItems: (json['photoClubItems'] as List<dynamic>?)
              ?.map(
                (item) => PhotoClubItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PhotoClubItem.seeded()),
      crossingReports: (json['crossingReports'] as List<dynamic>?)
              ?.map(
                (item) => CrossingReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CrossingReport.seeded()),
      avGear: (json['avGear'] as List<dynamic>?)
              ?.map(
                (item) =>
                    AvGearItem.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(AvGearItem.seeded()),
      workwearItems: (json['workwearItems'] as List<dynamic>?)
              ?.map(
                (item) => WorkwearItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WorkwearItem.seeded()),
      greenPaths: (json['greenPaths'] as List<dynamic>?)
              ?.map(
                (item) => GreenPathSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GreenPathSpot.seeded()),
      neighborQuestPoints: json['neighborQuestPoints'] as int? ??
          defaults.neighborQuestPoints,
      unlockedNeighborQuestIds:
          (json['unlockedNeighborQuestIds'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .where(NeighborQuestBadge.isCatalogId)
              .toList() ??
          const ['nq-autor'],
      microBusinesses: (json['microBusinesses'] as List<dynamic>?)
              ?.map(
                (item) => MicroBusiness.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MicroBusiness.seeded()),
      homeSits: (json['homeSits'] as List<dynamic>?)
              ?.map(
                (item) => HomeSitRequest.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(HomeSitRequest.seeded()),
      workshopTools: (json['workshopTools'] as List<dynamic>?)
              ?.map(
                (item) => WorkshopTool.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WorkshopTool.seeded()),
      consoleTourneys: (json['consoleTourneys'] as List<dynamic>?)
              ?.map(
                (item) => ConsoleTourney.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ConsoleTourney.seeded()),
      petBloodDonors: (json['petBloodDonors'] as List<dynamic>?)
              ?.map(
                (item) => PetBloodDonor.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PetBloodDonor.seeded()),
      jarSwaps: (json['jarSwaps'] as List<dynamic>?)
              ?.map(
                (item) =>
                    JarSwapOffer.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(JarSwapOffer.seeded()),
      babyGear: (json['babyGear'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BabyGearItem.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BabyGearItem.seeded()),
      youthWorkshops: (json['youthWorkshops'] as List<dynamic>?)
              ?.map(
                (item) => YouthCodeWorkshop.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(YouthCodeWorkshop.seeded()),
      generationBridges: (json['generationBridges'] as List<dynamic>?)
              ?.map(
                (item) => GenerationBridgeOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GenerationBridgeOffer.seeded()),
      foundPlates: (json['foundPlates'] as List<dynamic>?)
              ?.map(
                (item) => FoundPlateAlert.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FoundPlateAlert.seeded()),
      industrialSpots: (json['industrialSpots'] as List<dynamic>?)
              ?.map(
                (item) => IndustrialSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(IndustrialSpot.seeded()),
      homeStatsConfig: json['homeStatsConfig'] is Map
          ? HomeStatsConfig.fromJson(
              Map<String, dynamic>.from(json['homeStatsConfig'] as Map),
            )
          : const HomeStatsConfig(),
      fireSafetyReports: (json['fireSafetyReports'] as List<dynamic>?)
              ?.map(
                (item) => FireSafetyReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FireSafetyReport.seeded()),
      compostSwaps: (json['compostSwaps'] as List<dynamic>?)
              ?.map(
                (item) =>
                    CompostSwap.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(CompostSwap.seeded()),
      mobileCraftPros: (json['mobileCraftPros'] as List<dynamic>?)
              ?.map(
                (item) => MobileCraftPro.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MobileCraftPro.seeded()),
      sportHubItems: (json['sportHubItems'] as List<dynamic>?)
              ?.map(
                (item) => SportHubItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SportHubItem.seeded()),
      animalPatrols: (json['animalPatrols'] as List<dynamic>?)
              ?.map(
                (item) => AnimalPatrolReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(AnimalPatrolReport.seeded()),
      weekendTrips: (json['weekendTrips'] as List<dynamic>?)
              ?.map(
                (item) => WeekendTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WeekendTrip.seeded()),
      trailerShares: (json['trailerShares'] as List<dynamic>?)
              ?.map(
                (item) => TrailerShare.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TrailerShare.seeded()),
      prlFurniture: (json['prlFurniture'] as List<dynamic>?)
              ?.map(
                (item) => PrlFurniturePost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PrlFurniturePost.seeded()),
      cineScreenings: (json['cineScreenings'] as List<dynamic>?)
              ?.map(
                (item) => CineScreening.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CineScreening.seeded()),
      slabMemories: (json['slabMemories'] as List<dynamic>?)
              ?.map(
                (item) =>
                    SlabMemory.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(SlabMemory.seeded()),
      staircaseCodes: (json['staircaseCodes'] as List<dynamic>?)
              ?.map(
                (item) => StaircaseCodeNote.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StaircaseCodeNote.seeded()),
      staircaseCodesUnlocked: json['staircaseCodesUnlocked'] as bool? ?? false,
      airSensors: (json['airSensors'] as List<dynamic>?)
              ?.map(
                (item) => AirSensorReading.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(AirSensorReading.seeded()),
      powerShares: (json['powerShares'] as List<dynamic>?)
              ?.map(
                (item) => PowerShareOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PowerShareOffer.seeded()),
      wildDumps: (json['wildDumps'] as List<dynamic>?)
              ?.map(
                (item) => WildDumpReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WildDumpReport.seeded()),
      safetyWorkshops: (json['safetyWorkshops'] as List<dynamic>?)
              ?.map(
                (item) => SafetyWorkshop.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SafetyWorkshop.seeded()),
      cargoCarpools: (json['cargoCarpools'] as List<dynamic>?)
              ?.map(
                (item) => CargoCarpoolOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CargoCarpoolOffer.seeded()),
      collectorItems: (json['collectorItems'] as List<dynamic>?)
              ?.map(
                (item) => CollectorItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CollectorItem.seeded()),
      legoSwaps: (json['legoSwaps'] as List<dynamic>?)
              ?.map(
                (item) =>
                    LegoSwapItem.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(LegoSwapItem.seeded()),
      chessChallenges: (json['chessChallenges'] as List<dynamic>?)
              ?.map(
                (item) => ChessChallenge.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ChessChallenge.seeded()),
      localArtWorks: (json['localArtWorks'] as List<dynamic>?)
              ?.map(
                (item) =>
                    LocalArtWork.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(LocalArtWork.seeded()),
      memorialSpots: (json['memorialSpots'] as List<dynamic>?)
              ?.map(
                (item) => MemorialSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MemorialSpot.seeded()),
      medicineOffers: (json['medicineOffers'] as List<dynamic>?)
              ?.map(
                (item) => MedicineOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MedicineOffer.seeded()),
      voltageOutages: (json['voltageOutages'] as List<dynamic>?)
              ?.map(
                (item) => VoltageOutageReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(VoltageOutageReport.seeded()),
      parkingShares: (json['parkingShares'] as List<dynamic>?)
              ?.map(
                (item) => ParkingShareOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ParkingShareOffer.seeded()),
      blockTools: (json['blockTools'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BlockToolItem.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(BlockToolItem.seeded()),
      mushroomTrips: (json['mushroomTrips'] as List<dynamic>?)
              ?.map(
                (item) =>
                    MushroomTrip.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(MushroomTrip.seeded()),
      smileTutors: (json['smileTutors'] as List<dynamic>?)
              ?.map(
                (item) => SmileTutorOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SmileTutorOffer.seeded()),
      upcycleOffers: (json['upcycleOffers'] as List<dynamic>?)
              ?.map(
                (item) =>
                    UpcycleOffer.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(UpcycleOffer.seeded()),
      classicCarMeetups: (json['classicCarMeetups'] as List<dynamic>?)
              ?.map(
                (item) => ClassicCarMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ClassicCarMeetup.seeded()),
      walkFinds: (json['walkFinds'] as List<dynamic>?)
              ?.map(
                (item) =>
                    WalkFindReport.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(WalkFindReport.seeded()),
      greenWastePickups: (json['greenWastePickups'] as List<dynamic>?)
              ?.map(
                (item) => GreenWastePickup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GreenWastePickup.seeded()),
      timeCapsuleEntries: (json['timeCapsuleEntries'] as List<dynamic>?)
              ?.map(
                (item) => TimeCapsuleEntry.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TimeCapsuleEntry.seeded()),
      emergencyRentals: (json['emergencyRentals'] as List<dynamic>?)
              ?.map(
                (item) => EmergencyRentalItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EmergencyRentalItem.seeded()),
      homeModuleVisibility: json['homeModuleVisibility'] is Map
          ? HomeModuleVisibility.fromJson(
              Map<String, dynamic>.from(json['homeModuleVisibility'] as Map),
            )
          : const HomeModuleVisibility(),
      heatAlerts: (json['heatAlerts'] as List<dynamic>?)
              ?.map(
                (item) =>
                    HeatAlert.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(HeatAlert.seeded()),
      mallCarpools: (json['mallCarpools'] as List<dynamic>?)
              ?.map(
                (item) => MallCarpoolRide.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MallCarpoolRide.seeded()),
      pramRacks: (json['pramRacks'] as List<dynamic>?)
              ?.map(
                (item) => PramRackNotice.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PramRackNotice.seeded()),
      rtvRepairs: (json['rtvRepairs'] as List<dynamic>?)
              ?.map(
                (item) => RtvRepairSession.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(RtvRepairSession.seeded()),
      kidCostumes: (json['kidCostumes'] as List<dynamic>?)
              ?.map(
                (item) => KidCostumeOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(KidCostumeOffer.seeded()),
      modelFairItems: (json['modelFairItems'] as List<dynamic>?)
              ?.map(
                (item) => ModelFairItem.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ModelFairItem.seeded()),
      fishingPosts: (json['fishingPosts'] as List<dynamic>?)
              ?.map(
                (item) =>
                    FishingPost.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(FishingPost.seeded()),
      financeTips: (json['financeTips'] as List<dynamic>?)
              ?.map(
                (item) =>
                    FinanceTip.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(FinanceTip.seeded()),
      wildlifeShelters: (json['wildlifeShelters'] as List<dynamic>?)
              ?.map(
                (item) => WildlifeShelter.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WildlifeShelter.seeded()),
      petProReviews: (json['petProReviews'] as List<dynamic>?)
              ?.map(
                (item) =>
                    PetProReview.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(PetProReview.seeded()),
      streetArchive: (json['streetArchive'] as List<dynamic>?)
              ?.map(
                (item) => StreetArchiveEntry.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StreetArchiveEntry.seeded()),
      widzewSkin: WidzewSkinX.fromStorage(json['widzewSkin'] as String?),
      smogFilters: (json['smogFilters'] as List<dynamic>?)
              ?.map(
                (item) => SmogFilterOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SmogFilterOffer.seeded()),
      waterPressures: (json['waterPressures'] as List<dynamic>?)
              ?.map(
                (item) => WaterPressureReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WaterPressureReport.seeded()),
      solarPosts: (json['solarPosts'] as List<dynamic>?)
              ?.map(
                (item) => SolarSharePost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SolarSharePost.seeded()),
      print3dOffers: (json['print3dOffers'] as List<dynamic>?)
              ?.map(
                (item) =>
                    Print3dOffer.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(Print3dOffer.seeded()),
      sportKits: (json['sportKits'] as List<dynamic>?)
              ?.map(
                (item) =>
                    SportKitOffer.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(SportKitOffer.seeded()),
      seniorShops: (json['seniorShops'] as List<dynamic>?)
              ?.map(
                (item) => SeniorShopOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SeniorShopOffer.seeded()),
      parkChessMeetups: (json['parkChessMeetups'] as List<dynamic>?)
              ?.map(
                (item) => ParkChessMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ParkChessMeetup.seeded()),
      scamAlerts: (json['scamAlerts'] as List<dynamic>?)
              ?.map(
                (item) =>
                    ScamAlert.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(ScamAlert.seeded()),
      streetArtSpots: (json['streetArtSpots'] as List<dynamic>?)
              ?.map(
                (item) => StreetArtSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StreetArtSpot.seeded()),
      plantHotelStays: (json['plantHotelStays'] as List<dynamic>?)
              ?.map(
                (item) => PlantHotelStay.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PlantHotelStay.seeded()),
      windowViews: (json['windowViews'] as List<dynamic>?)
              ?.map(
                (item) => WindowViewPhoto.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WindowViewPhoto.seeded()),
      errorLogs: (json['errorLogs'] as List<dynamic>?)
              ?.map(
                (item) =>
                    AppErrorLog.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(AppErrorLog.seeded()),
      diagnosticsUnlocked: json['diagnosticsUnlocked'] as bool? ?? false,
      stairCleans: (json['stairCleans'] as List<dynamic>?)
              ?.map(
                (item) => StairCleanSlot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StairCleanSlot.seeded()),
      airportRides: (json['airportRides'] as List<dynamic>?)
              ?.map(
                (item) =>
                    AirportRide.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(AirportRide.seeded()),
      energyRecipes: (json['energyRecipes'] as List<dynamic>?)
              ?.map(
                (item) => EnergyRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EnergyRecipe.seeded()),
      gardenToolCares: (json['gardenToolCares'] as List<dynamic>?)
              ?.map(
                (item) => GardenToolCareOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GardenToolCareOffer.seeded()),
      langBooks: (json['langBooks'] as List<dynamic>?)
              ?.map(
                (item) =>
                    LangBookOffer.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(LangBookOffer.seeded()),
      streetballMeetups: (json['streetballMeetups'] as List<dynamic>?)
              ?.map(
                (item) => StreetballMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(StreetballMeetup.seeded()),
      indieCinemaPosts: (json['indieCinemaPosts'] as List<dynamic>?)
              ?.map(
                (item) => IndieCinemaPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(IndieCinemaPost.seeded()),
      lostPets: (json['lostPets'] as List<dynamic>?)
              ?.map(
                (item) =>
                    LostPetAlert.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(LostPetAlert.seeded()),
      ewastePoints: (json['ewastePoints'] as List<dynamic>?)
              ?.map(
                (item) =>
                    EwastePoint.fromJson(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          PlayDemoData.orEmpty(EwastePoint.seeded()),
      filamentShares: (json['filamentShares'] as List<dynamic>?)
              ?.map(
                (item) => FilamentShareOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FilamentShareOffer.seeded()),
      industryMemories: (json['industryMemories'] as List<dynamic>?)
              ?.map(
                (item) => IndustryMemory.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(IndustryMemory.seeded()),
      bulkySlots: (json['bulkySlots'] as List<dynamic>?)
              ?.map(
                (item) => MpoBulkySlot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(MpoBulkySlot.seeded()),
      holyCrossTrips: (json['holyCrossTrips'] as List<dynamic>?)
              ?.map(
                (item) => HolyCrossTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(HolyCrossTrip.seeded()),
      preserveJars: (json['preserveJars'] as List<dynamic>?)
              ?.map(
                (item) => PreserveJarOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PreserveJarOffer.seeded()),
      pcvWindows: (json['pcvWindows'] as List<dynamic>?)
              ?.map(
                (item) => PcvWindowTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PcvWindowTip.seeded()),
      schoolGear: (json['schoolGear'] as List<dynamic>?)
              ?.map(
                (item) => SchoolGearOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SchoolGearOffer.seeded()),
      tableSports: (json['tableSports'] as List<dynamic>?)
              ?.map(
                (item) => TableSportMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TableSportMeetup.seeded()),
      fantasyOffers: (json['fantasyOffers'] as List<dynamic>?)
              ?.map(
                (item) => PolishFantasyOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PolishFantasyOffer.seeded()),
      gasInspections: (json['gasInspections'] as List<dynamic>?)
              ?.map(
                (item) => GasInspection.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GasInspection.seeded()),
      scooterHubs: (json['scooterHubs'] as List<dynamic>?)
              ?.map(
                (item) => ScooterHub.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ScooterHub.seeded()),
      hepaTrackers: (json['hepaTrackers'] as List<dynamic>?)
              ?.map(
                (item) => HepaTracker.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(HepaTracker.seeded()),
      filmClips: (json['filmClips'] as List<dynamic>?)
              ?.map(
                (item) => WidzewFilmClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WidzewFilmClip.seeded()),
      balconyWashes: (json['balconyWashes'] as List<dynamic>?)
              ?.map(
                (item) => BalconyWashSlot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BalconyWashSlot.seeded()),
      forestForageTrips: (json['forestForageTrips'] as List<dynamic>?)
              ?.map(
                (item) => ForestForageTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ForestForageTrip.seeded()),
      ecoCleanRecipes: (json['ecoCleanRecipes'] as List<dynamic>?)
              ?.map(
                (item) => EcoCleanRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(EcoCleanRecipe.seeded()),
      lockCareTips: (json['lockCareTips'] as List<dynamic>?)
              ?.map(
                (item) => LockCareTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(LockCareTip.seeded()),
      seasonalSkates: (json['seasonalSkates'] as List<dynamic>?)
              ?.map(
                (item) => SeasonalSkateOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SeasonalSkateOffer.seeded()),
      dartBilliards: (json['dartBilliards'] as List<dynamic>?)
              ?.map(
                (item) => DartBilliardMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(DartBilliardMeetup.seeded()),
      rockMetalPosts: (json['rockMetalPosts'] as List<dynamic>?)
              ?.map(
                (item) => RockMetalPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(RockMetalPost.seeded()),
      carPolicies: (json['carPolicies'] as List<dynamic>?)
              ?.map(
                (item) => CarPolicyReminder.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CarPolicyReminder.seeded()),
      phoneChargeHubs: (json['phoneChargeHubs'] as List<dynamic>?)
              ?.map(
                (item) => PhoneChargeHub.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PhoneChargeHub.seeded()),
      airPlants: (json['airPlants'] as List<dynamic>?)
              ?.map(
                (item) => AirPlantGuide.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(AirPlantGuide.seeded()),
      tramPhotos: (json['tramPhotos'] as List<dynamic>?)
              ?.map(
                (item) => TramPhotoClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TramPhotoClip.seeded()),
      localVaultPinEnabled: json['localVaultPinEnabled'] as bool? ?? false,
      localVaultPin: json['localVaultPin'] as String? ?? '',
      biometricUnlockEnabled: json['biometricUnlockEnabled'] as bool? ?? false,
      carpetVacs: (json['carpetVacs'] as List<dynamic>?)
              ?.map(
                (item) => CarpetVacOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CarpetVacOffer.seeded()),
      kayakTrips: (json['kayakTrips'] as List<dynamic>?)
              ?.map(
                (item) => KayakTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(KayakTrip.seeded()),
      lunchboxes: (json['lunchboxes'] as List<dynamic>?)
              ?.map(
                (item) => LunchboxRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(LunchboxRecipe.seeded()),
      gardenFurnitureTips: (json['gardenFurnitureTips'] as List<dynamic>?)
              ?.map(
                (item) => GardenFurnitureTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(GardenFurnitureTip.seeded()),
      puzzleSwaps: (json['puzzleSwaps'] as List<dynamic>?)
              ?.map(
                (item) => PuzzleSwapOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PuzzleSwapOffer.seeded()),
      amateurTheaters: (json['amateurTheaters'] as List<dynamic>?)
              ?.map(
                (item) => AmateurTheaterMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(AmateurTheaterMeetup.seeded()),
      electroAmbientPosts: (json['electroAmbientPosts'] as List<dynamic>?)
              ?.map(
                (item) => ElectroAmbientPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ElectroAmbientPost.seeded()),
      waterFilters: (json['waterFilters'] as List<dynamic>?)
              ?.map(
                (item) => WaterFilterReminder.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(WaterFilterReminder.seeded()),
      farmStalls: (json['farmStalls'] as List<dynamic>?)
              ?.map(
                (item) => FarmStall.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FarmStall.seeded()),
      aquariumSwaps: (json['aquariumSwaps'] as List<dynamic>?)
              ?.map(
                (item) => AquariumSwapOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(AquariumSwapOffer.seeded()),
      cinemaPhotos: (json['cinemaPhotos'] as List<dynamic>?)
              ?.map(
                (item) => CinemaPhotoClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CinemaPhotoClip.seeded()),
      appCacheKb: json['appCacheKb'] as int? ?? 256,
      cacheRefreshedAt: json['cacheRefreshedAt'] as String? ?? '',
      pavementCleans: (json['pavementCleans'] as List<dynamic>?)
              ?.map(
                (item) => PavementCleanSlot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PavementCleanSlot.seeded()),
      thermalTrips: (json['thermalTrips'] as List<dynamic>?)
              ?.map(
                (item) => ThermalTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ThermalTrip.seeded()),
      sourdoughRecipes: (json['sourdoughRecipes'] as List<dynamic>?)
              ?.map(
                (item) => SourdoughRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SourdoughRecipe.seeded()),
      rollerShutters: (json['rollerShutters'] as List<dynamic>?)
              ?.map(
                (item) => RollerShutterTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(RollerShutterTip.seeded()),
      beachGear: (json['beachGear'] as List<dynamic>?)
              ?.map(
                (item) => BeachGearOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BeachGearOffer.seeded()),
      bocceMeetups: (json['bocceMeetups'] as List<dynamic>?)
              ?.map(
                (item) => BocceMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BocceMeetup.seeded()),
      discoRetroPosts: (json['discoRetroPosts'] as List<dynamic>?)
              ?.map(
                (item) => DiscoRetroPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(DiscoRetroPost.seeded()),
      carOilReminders: (json['carOilReminders'] as List<dynamic>?)
              ?.map(
                (item) => CarOilReminder.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(CarOilReminder.seeded()),
      pramAccessSpots: (json['pramAccessSpots'] as List<dynamic>?)
              ?.map(
                (item) => PramAccessSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PramAccessSpot.seeded()),
      balconyHerbs: (json['balconyHerbs'] as List<dynamic>?)
              ?.map(
                (item) => BalconyHerbOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BalconyHerbOffer.seeded()),
      bazaarPhotos: (json['bazaarPhotos'] as List<dynamic>?)
              ?.map(
                (item) => BazaarPhotoClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BazaarPhotoClip.seeded()),
      accessTextScale: (json['accessTextScale'] as num?)?.toDouble() ?? 1.0,
      accessHighContrast: json['accessHighContrast'] as bool? ?? false,
      accessReadability: json['accessReadability'] as bool? ?? false,
      benchPaints: (json['benchPaints'] as List<dynamic>?)
              ?.map(
                (item) => BenchPaintSlot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BenchPaintSlot.seeded()),
      sudetyTrips: (json['sudetyTrips'] as List<dynamic>?)
              ?.map(
                (item) => SudetyTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SudetyTrip.seeded()),
      fruitPreserves: (json['fruitPreserves'] as List<dynamic>?)
              ?.map(
                (item) => FruitPreserveRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FruitPreserveRecipe.seeded()),
      homeSafes: (json['homeSafes'] as List<dynamic>?)
              ?.map(
                (item) => HomeSafeTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(HomeSafeTip.seeded()),
      bikeChildOffers: (json['bikeChildOffers'] as List<dynamic>?)
              ?.map(
                (item) => BikeChildOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BikeChildOffer.seeded()),
      badmintonMeetups: (json['badmintonMeetups'] as List<dynamic>?)
              ?.map(
                (item) => BadmintonMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BadmintonMeetup.seeded()),
      jazzBluesPosts: (json['jazzBluesPosts'] as List<dynamic>?)
              ?.map(
                (item) => JazzBluesPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(JazzBluesPost.seeded()),
      smokeAlarms: (json['smokeAlarms'] as List<dynamic>?)
              ?.map(
                (item) => SmokeAlarmReminder.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SmokeAlarmReminder.seeded()),
      sourdoughShops: (json['sourdoughShops'] as List<dynamic>?)
              ?.map(
                (item) => SourdoughShop.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SourdoughShop.seeded()),
      petBirds: (json['petBirds'] as List<dynamic>?)
              ?.map(
                (item) => PetBirdOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PetBirdOffer.seeded()),
      pavilionPhotos: (json['pavilionPhotos'] as List<dynamic>?)
              ?.map(
                (item) => PavilionPhotoClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PavilionPhotoClip.seeded()),
      apiLastPingOk: json['apiLastPingOk'] as bool? ?? true,
      apiSyncAt: json['apiSyncAt'] as String? ?? '',
      parkingMarks: (json['parkingMarks'] as List<dynamic>?)
              ?.map(
                (item) => ParkingMarkReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ParkingMarkReport.seeded()),
      bieszczadyTrips: (json['bieszczadyTrips'] as List<dynamic>?)
              ?.map(
                (item) => BieszczadyTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BieszczadyTrip.seeded()),
      fruitVinegars: (json['fruitVinegars'] as List<dynamic>?)
              ?.map(
                (item) => FruitVinegarRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(FruitVinegarRecipe.seeded()),
      videoIntercoms: (json['videoIntercoms'] as List<dynamic>?)
              ?.map(
                (item) => VideoIntercomTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(VideoIntercomTip.seeded()),
      babyCarriers: (json['babyCarriers'] as List<dynamic>?)
              ?.map(
                (item) => BabyCarrierOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(BabyCarrierOffer.seeded()),
      tennisSquashMeetups: (json['tennisSquashMeetups'] as List<dynamic>?)
              ?.map(
                (item) => TennisSquashMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TennisSquashMeetup.seeded()),
      classicalOperaPosts: (json['classicalOperaPosts'] as List<dynamic>?)
              ?.map(
                (item) => ClassicalOperaPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ClassicalOperaPost.seeded()),
      pitcherFilters: (json['pitcherFilters'] as List<dynamic>?)
              ?.map(
                (item) => PitcherFilterLog.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PitcherFilterLog.seeded()),
      clothesBins: (json['clothesBins'] as List<dynamic>?)
              ?.map(
                (item) => ClothesBinSpot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ClothesBinSpot.seeded()),
      aquaLivestock: (json['aquaLivestock'] as List<dynamic>?)
              ?.map(
                (item) => AquaStockOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(AquaStockOffer.seeded()),
      schoolPhotos: (json['schoolPhotos'] as List<dynamic>?)
              ?.map(
                (item) => SchoolPhotoClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SchoolPhotoClip.seeded()),
      homeTileOrder: (json['homeTileOrder'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      homePinnedTools: (json['homePinnedTools'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      sidewalkSalts: (json['sidewalkSalts'] as List<dynamic>?)
              ?.map(
                (item) => SidewalkSaltReport.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SidewalkSaltReport.seeded()),
      landscapeParkTrips: (json['landscapeParkTrips'] as List<dynamic>?)
              ?.map(
                (item) => LandscapeParkTrip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(LandscapeParkTrip.seeded()),
      veggiePickles: (json['veggiePickles'] as List<dynamic>?)
              ?.map(
                (item) => VeggiePickleRecipe.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(VeggiePickleRecipe.seeded()),
      radiatorThermos: (json['radiatorThermos'] as List<dynamic>?)
              ?.map(
                (item) => RadiatorThermoTip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(RadiatorThermoTip.seeded()),
      archeryGear: (json['archeryGear'] as List<dynamic>?)
              ?.map(
                (item) => ArcheryGearOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ArcheryGearOffer.seeded()),
      yardGames: (json['yardGames'] as List<dynamic>?)
              ?.map(
                (item) => YardGameMeetup.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(YardGameMeetup.seeded()),
      polishFilms: (json['polishFilms'] as List<dynamic>?)
              ?.map(
                (item) => PolishFilmPost.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(PolishFilmPost.seeded()),
      safetyKits: (json['safetyKits'] as List<dynamic>?)
              ?.map(
                (item) => SafetyKitLog.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SafetyKitLog.seeded()),
      sodaCo2Spots: (json['sodaCo2Spots'] as List<dynamic>?)
              ?.map(
                (item) => SodaCo2Spot.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(SodaCo2Spot.seeded()),
      terrariumPets: (json['terrariumPets'] as List<dynamic>?)
              ?.map(
                (item) => TerrariumOffer.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(TerrariumOffer.seeded()),
      parkPhotos: (json['parkPhotos'] as List<dynamic>?)
              ?.map(
                (item) => ParkPhotoClip.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList() ??
          PlayDemoData.orEmpty(ParkPhotoClip.seeded()),
      soundAlerts: json['soundAlerts'] is Map
          ? SoundAlertPrefs.fromJson(
              Map<String, dynamic>.from(json['soundAlerts'] as Map),
            )
          : const SoundAlertPrefs(),
    );
  }
}
