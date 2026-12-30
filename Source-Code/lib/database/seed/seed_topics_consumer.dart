import 'seed_helpers.dart';
import 'seed_references.dart';

abstract final class SeedTopicsConsumer {
  static List<Map<String, Object?>> get items => [
        buildTopicRow(
          categoryId: 8,
          slug: 'consumer_rights_and_complaints',
          titleEn: 'Consumer Rights and How to File a Consumer Complaint',
          titleTa: 'நுகர்வோர் உரிமைகள் மற்றும் நுகர்வோர் புகார் பதிவு செய்வது எப்படி',
          summaryEn:
              'The Consumer Protection Act, 2019 gives consumers six core rights: protection against hazardous goods/services, right to be informed, right to choose, right to be heard, right to seek redressal, and right to consumer education. It covers offline purchases AND online e-commerce, direct-to-home and tele-shopping. You can file a complaint before a District, State or National Consumer Commission depending on the value of the consideration/goods/services paid (or as per current pecuniary jurisdiction rules), and you do NOT need a lawyer. Complaints can also be filed online on eDaakhil (edaakhil.nic.in), and pre-complaint mediation/grievance is available on the National Consumer Helpline (consumerhelpline.gov.in, call 1915).',
          summaryTa:
              'நுகர்வோர் பாதுகாப்புச் சட்டம், 2019 ஆறு அடிப்படை நுகர்வோர் உரிமைகளை வழங்குகிறது: ஆபத்தான பொருட்கள்/சேவைகளிலிருந்து பாதுகாப்பு, தகவல் அறியும் உரிமை, தேர்வு உரிமை, கேட்கப்படும் உரிமை, தீர்வு கோரும் உரிமை, நுகர்வோர் கல்வி உரிமை. இது கடை வாங்குதல், ஆன்லைன் ஷாப்பிங், டெலி-ஷாப்பிங் அனைத்தையும் உள்ளடக்கும். நீங்கள் நுகர்வோர் நீதிமன்றங்களில் (District, State, National Consumer Commissions) வழக்கறிஞர் இல்லாமல் சுயமாக மனு தாக்கல் செய்யலாம் — இணையத்தில் eDaakhil (edaakhil.nic.in) வழியாகவும் செய்யலாம். வழக்குத் தாக்கலுக்கு முன் தீர்வு கோர தேசிய நுகர்வோர் உதவி எண் 1915 மற்றும் consumerhelpline.gov.in உதவுகின்றன.',
          rightsEn: [
            'Right to safety against goods and services hazardous to life and property (e.g., faulty electrical appliances, unsafe food, defective vehicles).',
            'Right to be informed about quality, quantity, potency, purity, standard and price (including MRP, maximum retail price — selling above MRP inclusive of taxes is an offence).',
            'Right to seek redressal against unfair trade practices (false advertisements, misleading claims, hidden charges) and restrictive trade practices.',
            'Right to file a complaint in the consumer commission within the local limits of the opposite party OR where you reside/work (jurisdiction favourable to consumer, Sec 34(2)(d) of Consumer Protection Act 2019).',
            'Right to file a complaint free or for a nominal court fee (in certain cases without fees), in your own language, without hiring an advocate (Sec 36/37 & Consumer Protection (Consumer Disputes Redressal Commissions) Rules).',
          ],
          rightsTa: [
            'உயிர் மற்றும் சொத்துக்கு ஆபத்தான பொருட்கள் மற்றும் சேவைகளிலிருந்து பாதுகாக்கப்படும் உரிமை (குறைபாடான மின்சாரக் கருவிகள், மோசமான உணவு, குறைபாடுள்ள வாகனங்கள்).',
            'MRP (அதிகபட்ச சில்லரை விலை) உட்பட தரம், அளவு, சுத்தம் மற்றும் விலை பற்றி அறிந்து கொள்ளும் உரிமை — வரி உட்பட MRP-க்கு மேல் விற்பது குற்றமாகும்.',
            'தவறான விளம்பரங்கள், ஏமாற்றும் கோரிக்கைகள், மறைமுகக் கட்டணங்கள் போன்ற நியாயமற்ற வர்த்தகப் பழக்கங்களுக்கு எதிராகத் தீர்வு கோரும் உரிமை.',
            'உங்கள் வசிப்பிடம் அல்லது எதிர் தரப்பு நிறுவனம் இருக்கும் இடத்தில் நுகர்வோர் நீதிமன்றத்தில் மனு தாக்கல் செய்யும் உரிமை (பிரிவு 34(2)(d)).',
            'வழக்கறிஞர் இல்லாமல் உங்களாகவே உங்கள் மொழியில் மனு தாக்கல் செய்யும் உரிமை — கட்டணம் இல்லாமலோ குறைந்த கட்டணத்துடனோ.',
          ],
          exampleEn:
              'Sundar orders a refrigerator online for Rs. 28,000. Within three days it stops cooling, and the seller refuses to replace or refund it saying he must deal directly with the manufacturer, who keeps delaying. Sundar keeps the tax invoice and photos of the defect, lodges a pre-complaint on consumerhelpline.gov.in, and when unresolved, files a consumer complaint via eDaakhil against both the seller and the manufacturer.',
          exampleTa:
              'சுந்தர் ஆன்லைனில் ரூ. 28,000-க்கு ஒரு குளிர்சாதனப் பெட்டி வாங்குகிறார். மூன்று நாட்களில் குளிர்விக்காமல் செய்கிறது; விற்பனையாளர் உற்பத்தியாளரிடம் செல்லுங்கள் என்கிறார், உற்பத்தியாளர் தாமதப்படுத்துகிறார். சுந்தர் வரி ரசீதையும் குறைபாட்டின் புகைப்படங்களையும் சேமித்து, consumerhelpline.gov.in-ல் புகார் அளிக்கிறார்; தீர்க்கப்படவில்லையென்றால் eDaakhil மூலம் விற்பனையாளர் மற்றும் உற்பத்தியாளர் இருவருக்கும் எதிராக மனு தாக்கல் செய்கிறார்.',
          actionsEn: [
            'First email/write to the company\'s Grievance Officer clearly stating the defect, order number, date and relief expected (refund/replacement/compensation), giving 7–15 days to respond.',
            'Call National Consumer Helpline 1915 or register on consumerhelpline.gov.in to get assistance in coordinating with the company through NCH (free service).',
            'If unresolved, file on edaakhil.nic.in (e-filing of consumer cases) or approach the District Consumer Disputes Redressal Commission in person.',
            'Keep original bills, warranty cards, service job sheets, correspondence emails and photos/videos of the product defect. Generally the limitation period for a consumer complaint is 2 years from the date the cause of action arises (extendable by commission for sufficient cause).',
          ],
          actionsTa: [
            'முதலில் நிறுவனத்தின் Grievance Officer-க்கு ஆணையில் போர்டர் எண், தேதி, குறைபாடு மற்றும் எதிர்பார்க்கும் தீர்வு (பணம் திரும்ப அல்லது பொருள் மாற்றம்) தெளிவாக மின்னஞ்சல் அனுப்பவும்.',
            'தேசிய நுகர்வோர் உதவி எண் 1915-ஐ அழைக்கவும் அல்லது consumerhelpline.gov.in-ல் பதிவு செய்யவும் — இது இலவச சேவை.',
            'தீர்க்கப்படாவிட்டால் edaakhil.nic.in-ல் ஆன்லைனில் வழக்குத் தாக்கல் செய்யவும் அல்லது மாவட்ட நுகர்வோர் நீதிமன்றத்தைச் சந்திக்கவும்.',
            'அசல் பில்லுகள், உத்தரவாத அட்டைகள், சர்வீஸ் ரசீதுகள் மற்றும் புகைப்படங்களைச் சேமிக்கவும். வழக்குத் தாக்கல் கால வரம்பு பொதுவாக பிரச்சினை ஏற்பட்ட நாளிலிருந்து 2 ஆண்டுகள் (போதிய காரணங்களுக்காக நீதிமன்றம் நீட்டிக்கலாம்).',
          ],
          precautionsEn: [
            'Always insist on a GST bill/invoice — a handwritten slip without date or seller name can make proving purchase harder.',
            'Check the MRP label, manufacturing/expiry date and net quantity on packaged goods before buying; report overcharging on MRP to Legal Metrology department / consumer helpline.',
            'If a company offers settlement outside consumer court, make sure you get the payment/refund first or terms in clear writing — withdrawing a complaint without receiving relief leaves you without remedy.',
          ],
          precautionsTa: [
            'எப்போதும் GST பில்லைக் கேளுங்கள் — தேதி அல்லது விற்பனையாளர் பெயர் இல்லாத கையெழுத்துச் சீட்டு வாங்குதலை நிரூபிக்க முடியாமல் போகலாம்.',
            'பொதிந்த பொருட்களில் MRP பெயர்க்குறி, உற்பத்தி/காலாவதி தேதி மற்றும் நிகர அளவைச் சரிபார்க்கவும்; MRP-க்கு அதிகம் கேட்டால் நுகர்வோர் உதவி எண்ணில் புகார் செய்யவும்.',
            'நிறுவனம் வெளியே சமாதானம் செய்யத் தருவதாகச் சொன்னால் பணம் திரும்பக் கிடைத்த பிறகோ அல்லது தெளிவான எழுத்துப் பதிவுக்குப் பிறகோ மனுவைத் திரும்பப் பெறவும்.',
          ],
          references: [SeedRefs.consumerHelpline, SeedRefs.consumerAffairs, SeedRefs.indiacode],
          keywordsEn: 'consumer rights, 1915, consumer complaint, eDaakhil, MRP, refund, replacement, warranty, defective product',
          keywordsTa: 'நுகர்வோர் உரிமை, 1915, நுகர்வோர் புகார், eDaakhil, MRP, பணம் திரும்ப, குறைபாடு, பில்லு',
          featured: true,
        ),
        buildTopicRow(
          categoryId: 8,
          slug: 'ecommerce_dark_patterns_and_refunds',
          titleEn: 'Online Shopping, Fake Reviews and Dark Patterns',
          titleTa: 'ஆன்லைன் ஷாப்பிங், போலி விமர்சனங்கள் மற்றும் மனோவியல் ஏமாற்று வடிவமைப்புகள்',
          summaryEn:
              'Online shopping platforms must follow the Consumer Protection (E-Commerce) Rules, 2020. Sellers and marketplaces cannot refuse returns/refunds in a manner inconsistent with their published policy or mislead consumers through "dark patterns" — deceptive interface designs like fake countdown timers ("Only 2 left!" resetting endlessly), drip pricing (hidden charges added at checkout), forced add-ons ("free" items billed later), and confirm-shaming ("No, I don\'t care about my family"). The Central Consumer Protection Authority (CCPA) issued Guidelines for Prevention and Regulation of Dark Patterns, 2023.',
          summaryTa:
              'ஆன்லைன் வர்த்தகத் தளங்கள் நுகர்வோர் பாதுகாப்பு (மின்-வணிகம்) விதிமுறைகள், 2020-ஐப் பின்பற்ற வேண்டும். சேவை விற்பனையாளர்கள் தங்கள் வெளியிட்ட கொள்கைக்கு மாறாகத் திரும்பப் பெறுவதை மறுக்கக் கூடாது; "Dark Patterns" (சுவாரஸ்யமற்ற அல்லது மனோவியல் வஞ்சக வடிவமைப்புகள்) — எடுத்துக்காட்டாக தொடர்ந்து புதுப்பிக்கப்படும் போலி கவுண்ட்டவுன் நேரமானி ("இன்னும் 2 மட்டுமே!"), மறைந்து கடைசியில் சேர்க்கப்படும் கட்டணங்கள் (drip pricing), திட்டமிட்டு திரும்பச் செல்ல வேண்டாம் என அவமானப்படுத்தும் பொத்தான்கள், நீங்கள் வேண்டாமென அழுத்தினால் கட்டாயமாகச் சேரும் பொருட்கள் — போன்றவைகளுக்கு CCPA வழிகாட்டுதல்கள், 2023 உள்ளன.',
          rightsEn: [
            'Right to clear disclosure of total price before payment — every mandatory fee, handling charge and delivery charge must be shown clearly.',
            'Right to easy cancellation and return/refund in accordance with the platform\'s published policy, with no unfair cancellation fees.',
            'Right to know seller identity, physical address, customer care contact and ratings on e-commerce marketplaces (E-Commerce Rules require seller details and grievance officer contact).',
            'Right to raise a grievance with the platform\'s Grievance Officer first — they must acknowledge within 48 hours and redress within one month under E-Commerce Rules.',
          ],
          rightsTa: [
            'கட்டணம் செலுத்தும் முன் மொத்த விலையை அறிந்து கொள்ளும் உரிமை — எல்லா கட்டாயக் கட்டணங்கள், கையாளுதல் கட்டணம் மற்றும் டெலிவரி கட்டணங்களும் தெளிவாகக் காட்டப்பட வேண்டும்.',
            'தளத்தின் வெளியிட்ட கொள்கைப்படி நியாயமான முறையில் ஆர்டரை ரத்து செய்யவும் பொருளைத் திருப்பித் தரவும் உரிமை.',
            'விற்பனையாளரின் பெயர், முகவரி, தொலைபேசி எண் மற்றும் நுகர்வோர் புகார் அதிகாரி (Grievance Officer) விவரங்களை அறியும் உரிமை.',
            'நிறுவனத்தின் Grievance Officer-க்கு முதலில் புகார் அளிக்கும் உரிமை — 48 மணி நேரத்திற்குள் ஏற்றுக்கொண்டதாக அறிவித்து ஒரு மாதத்திற்குள் தீர்க்க வேண்டும் (E-Commerce Rules).',
          ],
          exampleEn:
              'Ananya orders shoes priced at Rs. 799. At checkout, she is auto-subscribed to a Rs. 199 monthly "VIP membership" she never ticked, and a pre-ticked "priority packing" adds Rs. 50. She notices the extra Rs. 249 before paying, removes the add-ons, and reports the dark pattern on the National Consumer Helpline / CCPA portal.',
          exampleTa:
              'அனன்யா ரூ. 799 விலையிலான காலணிகளை வாங்குகிறார். கட்டணம் செலுத்தும் பக்கத்தில் அவர் மார்க் செய்யாத Rs. 199 மாதாந்திர "VIP membership" தானாகச் சேர்க்கப்பட்டிருப்பதைக் கவனிக்கிறார்; மேலும் Rs. 50 "priority packing" கட்டணமும் கூடுதலாகச் சேர்க்கப்பட்டுள்ளது. பணம் கட்டும் முன் கூடுதல் கட்டணங்களை நீக்கி, தேசிய நுகர்வோர் உதவி தளத்தில் புகார் அளிக்கிறார்.',
          actionsEn: [
            'Take screenshots of the product price, discount claims, delivery date promise and the full order summary page before clicking Pay.',
            'Record a continuous unboxing video (showing courier label, seal and contents) for high-value items — this is powerful evidence for "empty box" or damaged item disputes.',
            'If the item delivered is wrong/damaged, raise a return request immediately and keep all courier pickup acknowledgements.',
            'Use secure payment gateways and avoid direct bank transfers to individual seller accounts on social media pages that have no verified website or GST invoice.',
          ],
          actionsTa: [
            'பணம் செலுத்தும் முன் தயாரிப்பின் விலை, தள்ளுபடி வாக்குறுதிகள் மற்றும் மொத்த கட்டண விவரங்களின் திரைக்காட்சிகளை எடுத்து வைக்கவும்.',
            'விலை அதிகமான பொருட்களுக்கு கூரியர் முத்திரை மற்றும் உள்ளடக்கத்தைக் காட்டும் தொடர்ச்சியான பாக்ஸ் திறக்கும் வீடியோ எடுக்கவும் — "காலி பெட்டி வந்தது" விவாதங்களில் இது பலமான சான்று.',
            'தவறான அல்லது உடைந்த பொருள் வந்தால் உடனே return request பதிவு செய்து, pickup ரசீதுகளை வைத்திருக்கவும்.',
            'சமூக ஊடகப் பக்கங்களில் தனிநபர் கணக்கிற்கு நேரடியாக பணம் அனுப்ப வேண்டாம் — அங்கீகரிக்கப்பட்ட இணையதளம் அல்லது GST பில்லு இல்லாத விற்பனையாளர்களிடம் எச்சரிக்கையாக இருங்கள்.',
          ],
          precautionsEn: [
            'Beware of influencer/celebrity endorsement scams: CCPA can penalise misleading advertisements and endorsers can face penalties up to Rs. 10 lakh (first offence) to Rs. 50 lakh (subsequent offence) under CCPA guidelines.',
            'Do not trust star ratings alone — read critical text reviews and look for "Verified Purchase" tags and consistent photo uploads.',
            'Never share OTP received for cancelling/refunding an order — refund OTP scams trick you into cancelling your own order or approving a debit.',
          ],
          precautionsTa: [
            'ஏமாற்றும் விளம்பரங்களுக்கு CCPA தண்டனை விதிக்கலாம் — போலி வாக்குறுதி விளம்பரங்களில் பிரபலங்களும் தணிக்கைக்கு உட்படலாம்.',
            'நட்சத்திர மதிப்பெண்களை மட்டும் நம்ப வேண்டாம் — வாடிக்கையாளர்களின் நேர்மையான எழுத்து விமர்சனங்கள் மற்றும் "Verified Purchase" பதிவுகளைப் படிக்கவும்.',
            'ஆர்டர் ரத்து அல்லது பணம் திரும்பக் கிடைக்க OTP என்று வந்த குறியீட்டை யாரிடமும் பகிர வேண்டாம் — உங்கள் ஆர்டரைத் தாங்களே ரத்து செய்யும் மோசடி இது.',
          ],
          references: [SeedRefs.consumerHelpline, SeedRefs.consumerAffairs, SeedRefs.indiacode],
          keywordsEn: 'dark patterns, online shopping, return refund, fake reviews, e-commerce rules, CCPA, drip pricing, unboxing',
          keywordsTa: 'ஆன்லைன் ஷாப்பிங், ரிட்டன் பாலிசி, போலி விமர்சனங்கள், Dark Patterns, CCPA, கட்டண மோசடி',
        ),
        buildTopicRow(
          categoryId: 8,
          slug: 'food_safety_and_pharmacy_rights',
          titleEn: 'Food Safety, Adulteration and Medicine Purchase Rights',
          titleTa: 'உணவுப் பாதுகாப்பு, கலப்படம் மற்றும் மருந்து வாங்கும் உரிமைகள்',
          summaryEn:
              'The Food Safety and Standards Act, 2006 (FSSAI) regulates food businesses and prohibits sale of substandard, misbranded or unsafe food. Every packaged food label must show FSSAI licence number, nutritional information, vegetarian/non-vegetarian symbol, allergen declaration, batch number and best-before/use-by date. Medicines sold in India are regulated under the Drugs and Cosmetics Act, 1940 and Drugs Rules — pharmacies must be run under a licensed pharmacist for prescription medicines, and you have the right to inspect the drug label, batch number and expiry date before buying.',
          summaryTa:
              'உணவுப் பாதுகாப்பு மற்றும் தரங்கள் சட்டம், 2006 (FSSAI) உணவு வணிகங்களைக் கட்டுப்படுத்தி குறைந்த தரமான அல்லது கலப்படமான உணவு விற்பனையைத் தடை செய்கிறது. பொதிந்த உணவு பெயர்க்குறியில் FSSAI உரிமம் எண், ஊட்டச்சத்து விவரங்கள், சைவம்/அசைவம் சின்னம், நுண்ணு�யிரிகள்/ஒவ்வாமை அறிவிப்பு, காலாவதி தேதி ஆகியவை இருக்க வேண்டும். இந்தியாவில் மருந்துகள் மருந்துகள் மற்றும் ஒப்பனைகள் சட்டம் (Drugs and Cosmetics Act), 1940 இன் கீழ் கட்டுப்படுத்தப்படுகின்றன — மருத்துவர் பரிந்துரை மருந்துகள் உரிமம் பெற்ற மருந்தாளுனரின் மேற்பார்வையில் விற்கப்பட வேண்டும்; வாங்கும் முன் மருந்தின் காலாவதி தேதி, தொகுதி எண் (Batch No.) மற்றும் தயாரிப்பு விவரங்களைச் சரிபார்க்கும் உரிமை உங்களுக்கு உண்டு.',
          rightsEn: [
            'Right to safe food — you can report unhygienic food, foreign objects in food, adulteration, expired food or fake FSSAI licences via the Food Safety Connect portal/app (foodconnect.fssai.gov.in) or by calling FSSAI helpline 1800-11-2100.',
            'Right to receive packaged food with clear statutory declarations — no deceptive "pure", "organic", or "sugar-free" claims without compliance with FSS (Advertising & Claims) Regulations.',
            'Right to demand a bill/receipt for medicines purchased, check batch number and expiry date, and return expired/counterfeit drugs for reporting rather than consuming them.',
            'Right to report substandard or spurious drugs to the State Drugs Control Department (Drug Inspector) or Central Drugs Standard Control Organisation (CDSCO).',
          ],
          rightsTa: [
            'பாதுகாப்பான உணவு பெறும் உரிமை — மோசமான சுகாதாரம், உணவில் வெளிப்பொருள் சேர்தல், கலப்படம், காலாவதியான உணவு அல்லது போலி FSSAI உரிமை எண் போன்றவைகளை Food Safety Connect தளத்தில் (foodconnect.fssai.gov.in) அல்லது 1800-11-2100 எண்ணில் புகார் செய்யலாம்.',
            'தெளிவான அரசு அறிவிப்புகளுடன் பொதிந்த உணவு பெறும் உரிமை — "சுத்தமானது", "சர்க்கரை இல்லாதது" போன்ற விளம்பரக் கோரிக்கைகள் விதிகளுக்கு உட்பட்டு இருக்க வேண்டும்.',
            'மருந்துகளுக்கு ரசீது கோரும், தொகுதி எண் மற்றும் காலாவதி தேதி சரிபார்க்கும், காலாவதியான மருந்துகளைச் சாப்பிடாமல் புகார் அளிக்கும் உரிமை.',
            'குறைந்த தரம் அல்லது போலி மருந்துகளை மாநில மருந்துக் கட்டுப்பாட்டுத் துறையின் மருந்து ஆய்வாளரிடம் (Drug Inspector) அல்லது CDSCO-வில் புகார் செய்யும் உரிமை.',
          ],
          exampleEn:
              'A family orders food from a restaurant and finds a cockroach in the biryani. They immediately photograph and video the sealed food box with the bill and the foreign object inside without eating further, report the issue to the restaurant for refund, and file a complaint with photos and restaurant name/address on foodconnect.fssai.gov.in (and NCH 1915 for compensation).',
          exampleTa:
              'ஒரு குடும்பம் ரெஸ்டாரண்டிலிருந்து பிரியாணி ஆர்டர் செய்கிறது; அதில் ஒரு கரப்பான் பூச்சி கிடைக்கிறது. தான் சாப்பிட்டுவிட்டோம் என்ற நிலையைக் குழப்பாமல், பில்லுடன் அந்த பொருட் பெட்டியின் புகைப்படங்கள் மற்றும் வீடியோவை எடுத்து, ரெஸ்டாரண்டிடம் பணம் திரும்பக் கோர்வதுடன் foodconnect.fssai.gov.in-ல் (மற்றும் நஷ்டஈடுக்காக NCH 1915-ல்) புகார் அளிக்கிறது.',
          actionsEn: [
            'Use the FSSAI Food Safety Connect app/portal to file complaints with geo-tagged photos; you can track the status via complaint number.',
            'When ordering food online via apps, use the platform\'s "Order Issue" complaint window promptly and also contact the food safety department if there is physical contamination.',
            'Store medicines in a cool, dry place away from sunlight as instructed on the strip; never use loose tablets sold without strips/blisters unless dispensed legally with proper labelling by a pharmacist.',
            'Check the QR code / barcode or scratch-and-verify codes on certain anti-malarial and high-risk drug packs introduced under CDSCO verification schemes where present.',
          ],
          actionsTa: [
            'Food Safety Connect ஆப்/தளத்தில் புகைப்படங்களுடன் புகார் அளித்து, வழங்கப்படும் புகார் எண் மூலம் நிலையைச் சரிபார்க்கவும்.',
            'ஆன்லைன் ஆப்புகள் மூலம் உணவு ஆர்டர் செய்தால், ஆப்பின் "Order Issue" சேவையின் மூலம் உடனே புகார் அளிக்கவும்; உடல் ரீதியான கலப்படம் இருந்தால் உணவுப் பாதுகாப்புத் துறையிலும் தெரிவிக்கவும்.',
            'மருந்துகளை அறிவுறுத்தப்பட்டவாறு குளிர்ந்த, உலர்ந்த இடத்தில் வைக்கவும்; காலாவதியான மாத்திரைகளைக் குடித்தும் நீக்கவும் (Flush) செய்யாமல் பாதுகாப்பாக மருந்தகம்/துறைகளுக்குக் கொடுக்கவும்.',
            'மருந்துச் சுருக்குப்பைகளில் உள்ள QR குறியீடுகள் அல்லது ஸ்க்ராச் கோடுகளைக் கொண்டு உண்மையான மருந்து என்பதைச் சரிபார்க்கலாம் (உள்ள இடங்களில்).',
          ],
          precautionsEn: [
            'Never buy prescription medicines online from unlicensed websites without a valid prescription — spurious drugs can cause fatal reactions.',
            'Restaurant bills often add "service charge" — under Consumer Protection (Prevention of Unfair Trade Practices / Guidelines against levying service charge) 2022 guidelines, hotels/restaurants cannot levy a service charge automatically by default or collect it without informing the consumer; consumers can request its removal from the bill and complain to NCH if refused.',
            'Check weights on loose groceries — ensure the weighing scale shows zero before weighing and is stamped by Legal Metrology.',
          ],
          precautionsTa: [
            'சரிபார்க்கப்படாத இணையதளங்களிலிருந்து மருத்துவர் சீட்டு இல்லாமல் மருந்துகளை ஆன்லைனில் வாங்க வேண்டாம் — போலி மருந்துகள் உயிருக்கு ஆபத்து விளைவிக்கலாம்.',
            'ஹோட்டல்/ரெஸ்டாரண்டுகள் பில்லில் "Service Charge" சேர்க்கும் முறை பற்றி: நுகர்வோர் விதிமுறைகளின் 2022 வழிகாட்டுதல்களின்படி கட்டாயமாக Service Charge வசூலிக்கக் கூடாது; நுகர்வோர் அதைக் கழிக்குமாறு கேட்கலாம், மறுக்கப்பட்டால் NCH-ல் புகார் அளிக்கலாம்.',
            'தரை அளவுகளில் பொருட்கள் வாங்கும்போது அளவுகோல்/தராசு நிலை சொட்டு 0-ஐக் காட்டுகிறதா என்பதையும் Legal Metrology முத்திரை உள்ளதா என்பதையும் பார்க்கவும்.',
          ],
          references: [SeedRefs.consumerHelpline, SeedRefs.consumerAffairs, SeedRefs.indiacode],
          keywordsEn: 'food safety, FSSAI, adulteration, Food Safety Connect, expiry, service charge, fake medicine, drug inspector',
          keywordsTa: 'உணவுப் பாதுகாப்பு, FSSAI, கலப்படம், காலாவதி, Service Charge, போலி மருந்து, மருந்து ஆய்வாளர்',
        ),
        buildTopicRow(
          categoryId: 8,
          slug: 'banking_insurance_and_grievance_redressal',
          titleEn: 'Banking and Insurance Ombudsman: Free Remedy Without a Lawyer',
          titleTa: 'வங்கி மற்றும் காப்பீட்டு ஆம்புச்சுமன் (Ombudsman): வழக்கறிஞர் இல்லாமல் இலவசத் தீர்வு',
          summaryEn:
              'If you have a complaint against a bank (like unauthorised ATM withdrawal, cheque bounce due to bank error, delay in pension credit, unfair charges, failure to close a loan account) or an insurance company (claim rejection/delay, repudiation of health/life/motor claim, mis-selling of policies), you can approach the Banking Ombudsman or Insurance Ombudsman after first complaining to the bank/insurer and not getting a response within 30 days (or receiving an unsatisfactory response). These Ombudsman schemes are FREE, quasi-judicial, and simple — you do not need a lawyer. Banking Ombudsman works under the Reserve Bank Integrated Ombudsman Scheme (cms.rbi.org.in).',
          summaryTa:
              'வங்கியில் ஏற்பட்ட புகார்களுக்கு (அங்கீகாரமில்லாத ATM பணம் எடுத்தல், வங்கியின் தவறால் காசோலை திருப்பித் தருதல், ஓய்வூதிய வருவதில் தாமதம், அநியாயக் கட்டணங்கள், கடன் மூடுவதில் தயக்கம்) அல்லது காப்பீட்டு நிறுவனங்களின் புகார்களுக்கு (காப்பீட்டுத் தொகை மறுப்பு/தாமதம், காப்பீடு மோசடி விற்பனை), முதலில் வங்கி/காப்பீட்டு நிறுவனத்திடம் புகார் செய்து 30 நாட்களுக்குள் பதில் வராவிட்டால் அல்லது பதில் திருப்தியற்றதாக இருந்தால் Banking Ombudsman (cms.rbi.org.in) அல்லது Insurance Ombudsman (cioins.co.in) நிறுவனத்தில் இலவசமாகப் புகார் அளிக்கலாம். இவை குறை-நீதிமன்ற வழக்கமானவை; வழக்கறிஞர் தேவையில்லை.',
          rightsEn: [
            'Right to free and speedy resolution by the Banking Ombudsman for deficiency in banking services — you can file online on RBI CMS portal, by post, or in person at the nearest RBI Ombudsman office.',
            'Right to compensation for mental agony and harassment up to limits prescribed under the Integrated Ombudsman Scheme (e.g., up to Rs. 3 lakh in certain loss-related cases and additional compensation for mental agony as per scheme provisions — verify current limit on RBI website).',
            'Right to Insurance Ombudsman resolution (insuranceombudsmanofindia / cioins.co.in) for complaints relating to claims up to Rs. 50 lakh (value of claim) including non-receipt of claim documents, premium disputes and repudiation.',
            'Right to approach consumer commissions in addition to Ombudsman remedies — you are not permanently barred from consumer court by filing with an Ombudsman except after an award is accepted and implemented (law specifics apply — consult DLSA).',
          ],
          rightsTa: [
            'Banking Ombudsman மூலம் இலவசமாகவும் விரைவாகவும் வங்கிப் புகார்களுக்குத் தீர்வு பெறும் உரிமை — RBI CMS தளம் (cms.rbi.org.in), அஞ்சல் அல்லது நேரில் புகார் அளிக்கலாம்.',
            'மன வேதனை மற்றும் தொல்லைக்கு நிதி இழப்பீடு பெறும் உரிமை (திட்ட விதிகளில் குறிப்பிடப்பட்ட வரம்புகளுக்கு உட்பட்டு — நடப்பு வரம்புகளை RBI தளத்தில் சரிபார்க்கவும்).',
            'காப்பீட்டு கோரிக்கை மதிப்பு Rs. 50 லட்சம் வரையிலான புகார்களுக்கு Insurance Ombudsman முன் விண்ணப்பிக்கும் உரிமை (cioins.co.in).',
            'Ombudsman மூலம் புகார் அளிப்பது உங்கள் நுகர்வோர் நீதிமன்ற உரிமைகளை முழுமையாக எடுத்துக் கொள்ளாது — ஆனால் Ombudsman தீர்ப்பு ஏற்றுக்கொண்டு அமல்படுத்தப்பட்ட பிறகு மீண்டும் வழக்கு தொடர்பதில் சட்ட வரம்புகள் உள்ளன; DLSA ஆலோசனை பெறவும்.',
          ],
          exampleEn:
              'An insurance policyholder pays regular health premiums for 5 years. When he is hospitalised, the insurer rejects his claim citing "non-disclosure of diabetes" for a pre-policy screening that was never disclosed to him in writing, and closes the file. He submits a written appeal to the insurer\'s Grievance Officer, and after 30 days without a proper reply, files a free complaint with the Insurance Ombudsman at cioins.co.in.',
          exampleTa:
              'ஒரு காப்பீட்டு வாங்குபவர் 5 ஆண்டுகளாக மருத்துவக் காப்பீட்டுக் கட்டணம் செலுத்துகிறார். மருத்துவமனையில் சேரும் போது காப்பீட்டு நிறுவனம், "மனிட்டி பற்றி முன்கூட்டியே சொல்லவில்லை" என்ற காரணத்தால் (அதைப் பற்றி விவரம் எழுத்தாகக் கேட்கப்படவில்லை) கோரிக்கையை நிராகரிக்கிறது. அவர் நிறுவனத்தின் Grievance Officer-க்கு எழுத்து மூலம் முறையீடு செய்து, 30 நாட்களில் தகுந்த பதில் வராததால் cioins.co.in-ல் இலவசமாக Insurance Ombudsman-இடம் புகார் பதிவு செய்கிறார்.',
          actionsEn: [
            'Step 1: Lodge a written complaint with your bank branch manager / bank nodal officer or insurer\'s Grievance Officer and note the date and reference number.',
            'Step 2: If no reply within 30 days or reply unsatisfactory, go to cms.rbi.org.in (for banks, NBFCs, payment system operators) or cioins.co.in / toll-free 1800-209-5955 (for insurance) and upload your complaint, rejection letter and supporting documents.',
            'Keep all policy documents, proposal forms, claim intimations, medical bills, hospital discharge summaries and surveyor reports.',
            'You can represent yourself in Ombudsman hearings (held online/phone too) — be concise, factual and chronological.',
          ],
          actionsTa: [
            'படி 1: வங்கியின் கிளை மேலாளர் / Nodal Officer அல்லது காப்பீட்டு நிறுவனத்தின் Grievance Officer-க்கு எழுத்துப் புகார் கொடுத்து தேதி மற்றும் குறியீட்டு எண்ணைச் சேமிக்கவும்.',
            'படி 2: 30 நாட்களுக்குள் பதில் இல்லையென்றால் அல்லது பதில் போதுமானதாக இல்லாவிட்டால், வங்கிகளுக்கு cms.rbi.org.in மற்றும் காப்பீட்டுக்கு cioins.co.in (இலவச எண் 1800-209-5955) தளங்களில் விண்ணப்பத்தையும் ஆவணங்களையும் பதிவேற்றவும்.',
            'பாலிசி ஆவணங்கள், விண்ணப்பப் படிவங்கள், கோரிக்கைப் பதிவு ரசீது, மருத்துவச் செலவு பில்லுகள் மற்றும் மருத்துவமனை discharge summary நகல்களை வைத்திருங்கள்.',
            'Ombudsman விசாரணையில் (ஆன்லைன்/தொலைபேசியிலும் நடக்கும்) நீங்களே பேசலாம் — தேதி வாரியாகச் சுருக்கமாக உண்மைகளைச் சொல்லுங்கள்.',
          ],
          precautionsEn: [
            'Beware of fake "Ombudsman agents" on WhatsApp or Google search results who ask you to pay "settlement processing fees" or share bank OTP — official Ombudsman services are 100% free and never ask for deposits to your account.',
            'Always verify URLs: RBI Ombudsman is on rbi.org.in (cms.rbi.org.in); Insurance Ombudsman official site is cioins.co.in (Council of Insurance Ombudsmen).',
            'Never conceal pre-existing medical conditions on proposal forms to get lower premiums — non-disclosure is the single biggest cause of insurance claim rejection.',
          ],
          precautionsTa: [
            'WhatsApp அல்லது கூகுள் தேடலில் தெரியும் போலி "Ombudsman முகவர்கள்" கேட்கும் "பரிவர்த்தனை கட்டணம்" அல்லது OTP-ஐக் கொடுக்க வேண்டாம் — அதிகாரப்பூர்வ Ombudsman சேவைகள் 100% இலவசம்.',
            'இணையதள முகவரியைச் சரிபார்க்கவும்: RBI Ombudsman முகவரி cms.rbi.org.in; Insurance Ombudsman அதிகாரப்பூர்வ முகவரி cioins.co.in.',
            'குறைந்த பிரீமியம் பெறுவதற்காக பாலிசி விண்ணப்பத்தில் உங்கள் முன்பு இருந்த நோய்களை மறைக்க வேண்டாம் — இதுவே காப்பீட்டு கோரிக்கை மறுப்பதற்கான முக்கியக் காரணம்.',
          ],
          references: [SeedRefs.rbi, SeedRefs.consumerHelpline, SeedRefs.consumerAffairs],
          keywordsEn: 'banking ombudsman, insurance ombudsman, cioins, cms.rbi.org.in, claim rejected, insurance claim, bank grievance',
          keywordsTa: 'வங்கி ஆம்புச்சுமன், காப்பீட்டு ஆம்புச்சுமன், Ombudsman, காப்பீட்டு கோரிக்கை மறுப்பு, வங்கி புகார்',
        ),
      ];
}
