import 'seed_helpers.dart';
import 'seed_references.dart';

abstract final class SeedTopicsRoad {
  static List<Map<String, Object?>> get items => [
        buildTopicRow(
          categoryId: 9,
          slug: 'helmet_seatbelt_and_driving_licence',
          titleEn: 'Helmet, Seat Belt and Driving Licence Basics',
          titleTa: 'ஹெல்மெட், சீட் பெல்ட் மற்றும் ஓட்டுநர் உரிம அடிப்படைகள்',
          summaryEn:
              'Under the Motor Vehicles Act, 1988 (as amended 2019), wearing a BIS-certified helmet is mandatory for two-wheeler riders and pillion riders (subject to state rule exemptions notified by government in limited cases), and wearing seat belts is mandatory for front-seat occupants and for rear-seat passengers (Rule 125 as applicable). Driving a motor vehicle on public roads without a valid driving licence, insurance and registration is illegal. These are not just traffic rules — they are the biggest life-saving measures against head injury and ejection in crashes.',
          summaryTa:
              'மோட்டார் வாகனச் சட்டம், 1988 (2019 திருத்தம்) இன்படி, இருசக்கர வாகன ஓட்டுநரும் பின்இருக்கை பயணியும் BIS சான்று பெற்ற ஹெல்மெட் அணிவது கட்டாயம் (சில மாநில விதிவிலக்குகளுக்கு உட்பட்டு); முன் இருக்கை மற்றும் பின் இருக்கை பயணிகளுக்கும் சீட் பெல்ட் கட்டாயம். செல்லுபடியாகும் ஓட்டுநர் உரிமம், காப்பீடு மற்றும் பதிவு சான்றிதழ் இல்லாமல் பொது சாலையில் வாகனம் ஓட்டுவது சட்டவிரோதம். இவை வெறும் போக்குவரத்து விதிகள் அல்ல — விபத்தில் தலைக்காயம் மற்றும் வாகனத்திலிருந்து வீசப்படுவதைத் தடுக்கும் மிக முக்கிய உயிர்காக்கும் நடவடிக்கைகள்.',
          rightsEn: [
            'Right to carry only valid, original (or DigiLocker/mParivahan-accepted electronic) documents — driving licence, registration certificate, insurance and PUC certificate when required.',
            'Right to receive a challan/receipt for every traffic fine (e-challan or paper challan) and to verify or pay it only on official government portals such as echallan.parivahan.gov.in (never on random links sent by SMS).',
            'Right to contest an unjust challan before the designated traffic court/authority as specified in the challan, instead of paying immediately under pressure.',
            'Right to apply for learner\'s licence, permanent driving licence and renewal online through parivahan.gov.in / sarathi.parivahan.gov.in as per state RTO procedures.',
          ],
          rightsTa: [
            'செல்லுபடியாகும் அசல் ஆவணங்கள் (அல்லது DigiLocker/mParivahan-ல் ஏற்றுக்கொள்ளப்படும் மின் நகல்கள்) — ஓட்டுநர் உரிமம், பதிவு சான்றிதழ் (RC), காப்பீடு மற்றும் தேவையானபோது PUC சான்றிதழ் வைத்திருக்கும் உரிமை/கடமை.',
            'ஒவ்வொரு போக்குவரத்து அபராதத்திற்கும் ரசீது (e-challan/காகித ரசீது) பெறும் உரிமை; அபராதத்தை echallan.parivahan.gov.in போன்ற அதிகாரப்பூர்வ அரசுத் தளங்களில் மட்டும் சரிபார்த்து செலுத்தவும் — SMS-ல் வரும் சீரற்ற இணைப்புகளைப் பயன்படுத்த வேண்டாம்.',
            'நியாயமற்ற அபராதத்தை உடனே அழுத்தத்தில் கட்டாமல், அபராத ரசீதில் குறிப்பிட்டுள்ள போக்குவரத்து நீதிமன்றம்/அதிகாரியின் முன் எதிர்த்து வாதிடும் உரிமை.',
            'parivahan.gov.in / sarathi.parivahan.gov.in வழியாக மாநில RTO நடைமுறைகளின்படி கற்றல் உரிமம், நிரந்தர ஓட்டுநர் உரிமம் மற்றும் புதுப்பிப்புக்கு விண்ணப்பிக்கும் உரிமை.',
          ],
          exampleEn:
              'Arun is stopped by traffic police for not wearing a helmet. The officer asks for his licence and issues an e-challan on the handheld device. Arun asks for the challan receipt, verifies the offence details on echallan.parivahan.gov.in, and pays it through the official portal. He does not pay cash to an unknown person without a challan.',
          exampleTa:
              'அருண் ஹெல்மெட் அணியாமல் வாகனம் ஓட்டியதற்காக போக்குவரத்து போலீஸால் நிறுத்தப்படுகிறார். அதிகாரி உரிமத்தைக் கேட்டு e-challan வழங்குகிறார். அருண் ரசீதைப் பெற்று, echallan.parivahan.gov.in-ல் விவரங்களைச் சரிபார்த்து அதிகாரப்பூர்வ தளத்தில் கட்டணம் செலுத்துகிறார்; ரசீது இல்லாமல் யாருக்கும் பணம் கொடுக்கவில்லை.',
          actionsEn: [
            'Wear a properly strapped ISI/BIS-marked helmet (full-face helmets protect better than half-helmets). Fasten the chin strap every ride, even short trips.',
            'Keep vehicle documents in DigiLocker or mParivahan and also carry one physical ID when convenient.',
            'Never drive after consuming alcohol or drugs, or when extremely fatigued/sleepy.',
            'For minors: never allow underage children to drive — the guardian/owner can face penalties and vehicle registration can be affected under Section 199A MV Act.',
          ],
          actionsTa: [
            'BIS/ISI குறியீடு உள்ள ஹெல்மெட்டைச் சரியாகக் கழுத்துப் பட்டையுடன் கட்டி அணியுங்கள் — குறுகிய பயணங்களிலும் கட்டாயம்.',
            'வாகன ஆவணங்களை DigiLocker அல்லது mParivahan-ல் வைத்திருங்கள்; வசதியாக இருந்தால் ஒரு அசல் அடையாள அட்டையும் எடுத்துச் செல்லுங்கள்.',
            'மது அருந்திய பிறகு, போதை மருந்து எடுத்த பிறகு அல்லது மிகுந்த தூக்கமின்மையில் வாகனம் ஓட்ட வேண்டாம்.',
            'சிறார்கள் வாகனம் ஓட்ட அனுமதிக்க வேண்டாம் — பெற்றோர்/வாகன உரிமையாளருக்கு பிரிவு 199A MV Act இன் கீழ் அபராதம் மற்றும் பிற நடவடிக்கைகள் ஏற்படலாம்.',
          ],
          precautionsEn: [
            'Do not buy cheap non-BIS helmets; they often crack on impact and fail to protect the head.',
            'Do not use mobile phones while riding/driving — even hands-free distraction increases crash risk.',
            'Check tyre pressure, brakes and lights regularly; a mechanical failure at speed can be fatal.',
          ],
          precautionsTa: [
            'மலிவான BIS அல்லாத ஹெல்மெட்களை வாங்க வேண்டாம் — விபத்தில் அவை உடைந்து தலைக்குப் பாதுகாப்பு தராது.',
            'வாகனம் ஓட்டும்போது கைபேசியைப் பயன்படுத்த வேண்டாம் — கவனச்சிதறல் விபத்து ஆபத்தை அதிகரிக்கும்.',
            'டயர் காற்றழுத்தம், பிரேக் மற்றும் விளக்குகளை அடிக்கடி சரிபார்க்கவும்.',
          ],
          references: [SeedRefs.morth, SeedRefs.parivahan, SeedRefs.indiacode],
          keywordsEn: 'helmet, seat belt, driving licence, challan, mParivahan, DigiLocker, RC, PUC, traffic fine',
          keywordsTa: 'ஹெல்மெட், சீட் பெல்ட், ஓட்டுநர் உரிமம், அபராதம், mParivahan, RC, டிராஃபிக்',
        ),
        buildTopicRow(
          categoryId: 9,
          slug: 'drunk_driving_and_speed_limits',
          titleEn: 'Drunk Driving, Speeding and Dangerous Driving Offences',
          titleTa: 'மது அருந்தி வாகனம் ஓட்டுதல், அதிக வேகம் மற்றும் ஆபத்தான ஓட்டுதல் குற்றங்கள்',
          summaryEn:
              'Driving under the influence of alcohol or drugs is a serious offence under Section 185 of the Motor Vehicles Act. The prescribed legal limit for blood alcohol concentration is 30 mg of alcohol per 100 ml of blood (0.03% BAC) — exceeding this can lead to fine, imprisonment and licence disqualification as per law. Overspeeding, red-light jumping, dangerous driving and racing on public roads can cause criminal liability under MV Act and, in fatal cases, under BNS provisions (e.g., causing death by rash/negligent act).',
          summaryTa:
              'மது அல்லது போதை மருந்து உட்கொண்டு வாகனம் ஓட்டுவது மோட்டார் வாகனச் சட்டத்தின் பிரிவு 185 இன் கீழ் கடுமையான குற்றம். இரத்தத்தில் அனுமதிக்கப்பட்ட மதுச் சர்க்கரை (Alcohol) அளவு 100 மில்லி இரத்தத்தில் 30 மி.கி (0.03% BAC) — இதை மீறினால் அபராதம், சிறை மற்றும் ஓட்டுநர் உரிமம் ரத்து/இடைநீக்கம் ஏற்படலாம். அதிவேகம், சிக்னல் மீறல், ஆபத்தான ஓட்டுதல் மற்றும் பொது சாலைகளில் பந்தயம் ஆகியவை MV Act மற்றும் உயிரிழப்பு ஏற்பட்டால் BNS குற்றப் பிரிவுகளின் கீழ் வழக்குக்குக் காரணமாகும்.',
          rightsEn: [
            'Right to be tested for alcohol using a breath analyser by authorised officers; refusal or obstruction can lead to legal consequences under MV Act procedures.',
            'Right to see and receive a copy of challan mentioning the exact section, readings (where recorded) and officer details.',
            'Right to be produced before a magistrate/court as required by law for offences that are not compoundable on the spot.',
            'Passengers also have a duty: do not abet drunk driving by letting an intoxicated person drive your vehicle.',
          ],
          rightsTa: [
            'அங்கீகரிக்கப்பட்ட அதிகாரியால் சுவாசப் பகுப்பாய்வி (breath analyser) மூலம் மதுச் சோதனை செய்யப்படுவதற்கான சட்ட நடைமுறையை எதிர்கொள்ள வேண்டிய நிலை; மறுப்பது அல்லது தடுப்பது சட்ட விளைவுகளை ஏற்படுத்தலாம்.',
            'குற்றப் பிரிவு, அளவீடுகள் (பதிவு செய்யப்பட்டால்) மற்றும் அதிகாரி விவரங்கள் உள்ள அபராத ரசீது நகலைப் பெறும் உரிமை.',
            'நேரடியாக அபராதம் செலுத்தி முடிக்க முடியாத (non-compoundable) குற்றங்களில் சட்டப்படி நீதிமன்றத்தில் ஆஜர்படுத்தப்பட வேண்டிய உரிமை/நடைமுறை.',
            'பயணிகளுக்கும் கடமை உண்டு: மது அருந்திய நபர் உங்கள் வாகனத்தை ஓட்ட அனுமதித்து ஊக்குவிக்க வேண்டாம்.',
          ],
          exampleEn:
              'After a wedding party, Kiran realises he has consumed alcohol and his judgement is slow. Instead of driving home, he books a cab and leaves his bike at the venue with the owner\'s permission. His friend who insists "I can drive, I had only two drinks" is stopped by police and fails the breath test — leading to challan and court process.',
          exampleTa:
              'திருமண விழாவுக்குப் பிறகு கிரண் தான் மதுவை அருந்தியிருப்பதை உணருகிறார். வீட்டிற்கு வாகனம் ஓட்டாமல், கேப் புக் செய்து வாகனத்தை நிகழ்ச்சி இடத்திலேயே பாதுகாப்பாக நிறுத்தி வைக்கிறார். "நான் இரண்டு பெக் தான் குடித்தேன், ஓட்ட முடியும்" என்று சொல்லி ஓட்டிய அவரது நண்பர் சோதனையில் சிக்கி அபராதம் மற்றும் நீதிமன்ற நடைமுறையை எதிர்கொள்கிறார்.',
          actionsEn: [
            'Plan a designated sober driver, cab, or public transport before any event where alcohol is served.',
            'Follow posted speed limits and reduce speed near schools, hospitals, markets, residential lanes and curves.',
            'Maintain safe following distance (2-second rule in dry conditions; more in rain/fog).',
            'If you witness dangerous drunk driving, move to safety and report to police (100/112) with vehicle number and location — do not chase the vehicle.',
          ],
          actionsTa: [
            'மது பரிமாறப்படும் நிகழ்ச்சிகளுக்கு முன்பே கேப், பொது போக்குவரத்து அல்லது மது அருந்தாத ஓட்டுநரை ஏற்பாடு செய்யுங்கள்.',
            'குறிப்பிடப்பட்ட வேக வரம்பைப் பின்பற்றுங்கள்; பள்ளிகள், மருத்துவமனைகள், சந்தைகள், குடியிருப்பு சாலைகள் மற்றும் வளைவுகளில் வேகத்தைக் குறைக்கவும்.',
            'முன்னால் செல்லும் வாகனத்திலிருந்து பாதுகாப்பான இடைவெளியை வைத்திருங்கள் (உலர் சாலையில் 2-வினாடி விதி; மழை/மூடுபனியில் அதிகம்).',
            'ஆபத்தான வகையில் மது அருந்தி ஓட்டுவதைப் பார்த்தால் பாதுகாப்பாக இருந்து வாகன எண், இடத்துடன் 100/112-ல் புகார் செய்யுங்கள் — வாகனத்தைத் துரத்த வேண்டாம்.',
          ],
          precautionsEn: [
            'Do not assume "a little alcohol is fine" — body weight, food, medication and fatigue affect impairment.',
            'Never let friends pressure you into racing, stunts or overspeeding for social media videos.',
            'Commercial vehicle drivers and riders carrying hazardous goods have stricter duties — check applicable rules.',
          ],
          precautionsTa: [
            '"கொஞ்சம் மது பரவாயில்லை" என்று நினைக்க வேண்டாம் — உடல் எடை, உணவு, மருந்துகள் மற்றும் சோர்வு ஆகியவை மதுவின் தாக்கத்தை மாற்றும்.',
            'சமூக ஊடக வீடியோக்காக பந்தயம், ஸ்டண்ட் அல்லது அதிவேக ஓட்டத்திற்கு நண்பர்கள் அழுத்தம் கொடுத்தால் மறுக்கவும்.',
            'வணிக வாகன ஓட்டுநர்கள் மற்றும் ஆபத்தான பொருட்கள் ஏற்றிச் செல்லும் ஓட்டுநர்களுக்கு கடுமையான விதிகள் உள்ளன.',
          ],
          references: [SeedRefs.morth, SeedRefs.parivahan, SeedRefs.indiacode],
          keywordsEn: 'drunk driving, BAC, breath analyser, Section 185, speeding, dangerous driving, rash driving, red light',
          keywordsTa: 'மது ஓட்டம், அதிவேகம், பிரிவு 185, சுவாச சோதனை, அபாய ஓட்டுதல், சிக்னல் மீறல்',
        ),
        buildTopicRow(
          categoryId: 9,
          slug: 'good_samaritan_and_accident_help',
          titleEn: 'Good Samaritan Law: Helping Accident Victims Without Fear',
          titleTa: 'நல்ல சமாரியன் சட்டம்: பயமின்றி விபத்து பாதிக்கப்பட்டவர்களுக்கு உதவுதல்',
          summaryEn:
              'A Good Samaritan is a person who, in good faith and without expectation of payment or reward, gives emergency medical or non-medical assistance or transports a road accident victim to a hospital. Under Section 134A of the Motor Vehicles Act and Supreme Court guidelines (SaveLIFE Foundation case), Good Samaritans are protected from civil or criminal liability and from unnecessary harassment. Hospitals must provide immediate emergency treatment to accident victims (no payment demand before stabilisation) and police cannot compel a Good Samaritan to disclose identity or attend court unless they voluntarily choose to be a witness.',
          summaryTa:
              'நல்ல சமாரியன் (Good Samaritan) என்பவர் பணம் அல்லது வெகுமதி எதிர்பாராமல், நல்லெண்ணத்துடன் சாலை விபத்து பாதிக்கப்பட்டவருக்கு அவசர மருத்துவம்/உதவி அளிப்பவர் அல்லது மருத்துவமனைக்கு அழைத்துச் செல்பவர். மோட்டார் வாகனச் சட்டம் பிரிவு 134A மற்றும் உச்ச நீதிமன்ற வழிகாட்டுதல்களின் (SaveLIFE Foundation வழக்கு) கீழ், நல்ல சமாரியர்கள் சிவில்/குற்றவியல் பொறுப்பிலிருந்தும் தேவையற்ற தொல்லையிலிருந்தும் பாதுகாக்கப்படுகிறார்கள். மருத்துவமனைகள் விபத்து பாதிக்கப்பட்டவர்களுக்கு உடனடி அவசர சிகிச்சை அளிக்க வேண்டும்; போலீஸ் நல்ல சமாரியனை அடையாளம் சொல்ல கட்டாயப்படுத்தவோ, அவர் விருப்பமின்றி நீதிமன்றத்திற்கு வரச் சொல்லவோ முடியாது.',
          rightsEn: [
            'Right of a Good Samaritan to remain anonymous and not be compelled to reveal name, identity, address or contact details.',
            'Right not to be detained at hospital for payment or paperwork before victim is stabilised; treatment is first priority.',
            'Right to be examined only once by police if you voluntarily become an eyewitness, and at a time/place convenient to you (including video conferencing where permitted).',
            'Right to receive an acknowledgement/certificate from hospital/police (as per state procedure) recognising your Good Samaritan act, if you request it.',
          ],
          rightsTa: [
            'நல்ல சமாரியன் தனது பெயர், அடையாளம், முகவரி அல்லது தொடர்பு விவரங்களை வெளிப்படுத்த கட்டாயப்படுத்தப்படாமல் இருக்கும் உரிமை.',
            'பாதிக்கப்பட்டவர் நிலைமை உறுதிப்படும் முன் பணம் அல்லது ஆவணங்களுக்காக மருத்துவமனையில் தடுத்து வைக்கப்படாமல் இருக்கும் உரிமை; சிகிச்சையே முதல் முன்னுரிமை.',
            'நீங்கள் விருப்பப்பட்டு சாட்சியானால் மட்டுமே போலீஸ் விசாரணை — அதுவும் ஒருமுறை, உங்களுக்கு வசதியான நேரம்/இடத்தில் (அனுமதிக்கப்பட்டால் வீடியோ கான்பரன்ஸ் மூலம்) நடைபெறும்.',
            'நீங்கள் கேட்டால், உங்கள் உதவியை அங்கீகரிக்கும் சான்றிதழ்/ரசீது மருத்துவமனை/போலீஸிடமிருந்து பெறும் உரிமை (மாநில நடைமுறைக்கு உட்பட்டு).',
          ],
          exampleEn:
              'Meera sees a motorcyclist injured on the road after a collision. She calls 112, notes the location, and with two bystanders carefully moves the injured person only as needed to prevent further danger (like traffic). She takes him to the nearest hospital, tells staff "road accident victim", gives only the location/time if asked, and leaves after confirming admission. She is not forced to pay deposit before treatment.',
          exampleTa:
              'மீரா சாலையில் விபத்தில் காயமடைந்த இருசக்கர வாகன ஓட்டுநரைப் பார்க்கிறார். அவர் 112-ஐ அழைத்து, இடத்தைக் கூறி, மேலும் ஆபத்து இல்லாமல் இருக்க தேவையான அளவு மட்டும் மற்றவர்களுடன் உதவி செய்து அருகிலுள்ள மருத்துவமனைக்கு அழைத்துச் செல்கிறார். "சாலை விபத்து பாதிக்கப்பட்டவர்" என்று ஊழியர்களிடம் சொல்லி, இடம்/நேரம் மட்டும் கூறி சிகிச்சை தொடங்கிய பின் செல்கிறார். சிகிச்சைக்கு முன் பணம் கட்ட கட்டாயப்படுத்தப்படவில்லை.',
          actionsEn: [
            'Call 112/108 immediately and give clear location landmarks, number of injured persons and visible injuries.',
            'Do not move a person with suspected neck/spine injury unless there is immediate danger (fire, traffic). Support the head/neck if movement is unavoidable.',
            'Ask hospital to start emergency care under Good Samaritan and MV Act obligations; if refused, note hospital name and report to 108/health authorities.',
            'If you choose to be a witness, give your statement voluntarily and keep a copy/reference.',
          ],
          actionsTa: [
            'உடனே 112/108 அழைத்து தெளிவான இடம், காயமடைந்தவர்களின் எண்ணிக்கை மற்றும் காணப்படும் காயங்களைத் தெரிவிக்கவும்.',
            'கழுத்து/முதுகெலும்பு காயம் சந்தேகிக்கப்பட்டால், தீ/போக்குவரத்து போன்ற உடனடி ஆபத்து இல்லாவிட்டால் நகர்த்த வேண்டாம். தவிர்க்க முடியாமல் நகர்த்தினால் தலையையும் கழுத்தையும் ஆதரிக்கவும்.',
            'மருத்துவமனையிடம் Good Samaritan/MV Act கடமைகளின்படி அவசர சிகிச்சையைத் தொடங்கச் சொல்லுங்கள்; மறுத்தால் மருத்துவமனை பெயரைப் பதிவு செய்து 108/சுகாதார அதிகாரிகளிடம் தெரிவிக்கவும்.',
            'நீங்கள் சாட்சியாக விரும்பினால் மட்டுமே வாக்குமூலம் கொடுத்து அதன் நகல்/குறிப்பை வைத்திருங்கள்.',
          ],
          precautionsEn: [
            'Do not crowd around the victim or take photos/videos of injuries for social media — it delays help and violates dignity.',
            'Do not give water/food to an unconscious or severely bleeding victim; it can worsen choking or surgery risks.',
            'For your own safety, park safely with hazard lights before helping and avoid standing in active traffic lanes.',
          ],
          precautionsTa: [
            'பாதிக்கப்பட்டவரைச் சுற்றி கூட்டம் சேர வேண்டாம்; காயங்களின் புகைப்படம்/வீடியோ எடுத்து சமூக ஊடகத்தில் போட வேண்டாம் — இது உதவியைத் தாமதப்படுத்தும் மற்றும் மனித கண்ணியத்தை மீறும்.',
            'மயக்க நிலையில் அல்லது கடுமையாக இரத்தம் இழக்கும் நபருக்கு தண்ணீர்/உணவு கொடுக்க வேண்டாம் — இது மூச்சுத் திணறல் அல்லது அறுவை சிகிச்சை ஆபத்தை அதிகரிக்கலாம்.',
            'உதவி செய்யும் முன் உங்கள் வாகனத்தை பாதுகாப்பாக நிறுத்தி ஹசார்டு விளக்குகளை இயக்குங்கள்; செயல்படும் போக்குவரத்து பாதையில் நிற்க வேண்டாம்.',
          ],
          references: [SeedRefs.morth, SeedRefs.ndma, SeedRefs.indiacode],
          keywordsEn: 'Good Samaritan, accident help, 108, 112, Section 134A, hospital refusal, road accident victim, witness',
          keywordsTa: 'நல்ல சமாரியன், விபத்து உதவி, 108, 112, பிரிவு 134A, மருத்துவமனை மறுப்பு, சாலை விபத்து',
        ),
        buildTopicRow(
          categoryId: 9,
          slug: 'hit_and_run_and_motor_claims',
          titleEn: 'Hit-and-Run, Motor Insurance and Accident Compensation Claims',
          titleTa: 'ஹிட் அண்ட் ரன், மோட்டார் காப்பீடு மற்றும் விபத்து இழப்பீடு கோரிக்கைகள்',
          summaryEn:
              'After a road accident, the Motor Vehicles Act provides routes for compensation: through insurance claims before Motor Accident Claims Tribunal (MACT), and special compensation schemes for hit-and-run cases where the offending vehicle/driver is not identified. Third-party motor insurance is mandatory for vehicles used on public roads. In hit-and-run death cases, compensation is provided under the government\'s hit-and-run compensation scheme (amounts and process are notified by MoRTH; verify current notified amounts). Timely FIR, medical records, and accident information report are critical.',
          summaryTa:
              'சாலை விபத்துக்குப் பிறகு மோட்டார் வாகனச் சட்டம் இழப்பீட்டுக்கான வழிகளை வழங்குகிறது: மோட்டார் விபத்து கோரிக்கை தீர்ப்பாயம் (MACT) மூலம் காப்பீட்டு கோரிக்கை, மற்றும் குற்ற வாகனம்/ஓட்டுநர் அடையாளம் தெரியாத hit-and-run வழக்குகளுக்கான சிறப்பு இழப்பீட்டுத் திட்டம். பொது சாலையில் பயன்படுத்தப்படும் வாகனங்களுக்கு மூன்றாம் தரப்பு (third-party) மோட்டார் காப்பீடு கட்டாயம். Hit-and-run மரண வழக்குகளில் அரசு அறிவித்த திட்டத்தின் கீழ் இழப்பீடு வழங்கப்படுகிறது (தொகை மற்றும் நடைமுறைகள் MoRTH அறிவிப்புகளின்படி; தற்போதைய தொகையைச் சரிபார்க்கவும்). உடனடி FIR, மருத்துவப் பதிவுகள் மற்றும் விபத்து தகவல் அறிக்கை மிக முக்கியம்.',
          rightsEn: [
            'Right to file an FIR and obtain accident information report from police — needed for MACT and insurance claims.',
            'Right to claim compensation before MACT (no court fee in many MACT filings; procedures are victim-friendly) for death, permanent disability, injury, and property damage as applicable.',
            'Right to hit-and-run compensation through district-level process when vehicle/driver is untraced (application with FIR, post-mortem/death certificate or injury certificate, identity proof).',
            'Right to third-party claim even if your own vehicle had no comprehensive insurance; owner/insurer liability depends on facts and policy.',
          ],
          rightsTa: [
            'FIR பதிவு செய்து போலீஸிடமிருந்து விபத்து தகவல் அறிக்கை பெறும் உரிமை — இது MACT மற்றும் காப்பீட்டு கோரிக்கைகளுக்கு அவசியம்.',
            'மரணம், நிரந்தர மாற்றுத்திறன், காயம், சொத்து சேதம் ஆகியவற்றுக்காக MACT-ல் இழப்பீடு கோரும் உரிமை (பல MACT வழக்குகளில் நீதிமன்றக் கட்டணம் இல்லை; நடைமுறைகள் பாதிக்கப்பட்டவருக்கு சாதகமானவை).',
            'வாகனம்/ஓட்டுநர் கண்டுபிடிக்கப்படாத hit-and-run வழக்குகளில் மாவட்ட அளவிலான நடைமுறையின் மூலம் இழப்பீடு பெறும் உரிமை (FIR, மரணச் சான்று/காயச் சான்று, அடையாளச் சான்று தேவை).',
            'உங்கள் வாகனத்தில் comprehensive காப்பீடு இல்லாவிட்டாலும் மூன்றாம் தரப்பு கோரிக்கை செய்யும் உரிமை; பொறுப்பு உண்மைகள் மற்றும் பாலிசியைப் பொறுத்தது.',
          ],
          exampleEn:
              'A pedestrian is hit by an unknown speeding car at night and the driver flees. Bystanders call 112 and note only partial number plate digits. Police register hit-and-run FIR and issue accident report. The family applies for hit-and-run compensation with FIR, post-mortem report and identity/bank documents, and also consults DLSA about MACT options if vehicle is later traced.',
          exampleTa:
              'இரவில் தெரியாத வேகமான கார் ஒரு பாதசாரியை இடித்து விட்டு ஓட்டுநர் தப்பிச் செல்கிறார். அருகிலிருந்தவர்கள் 112 அழைத்து, நினைவில் இருந்த பகுதி பதிவு எண்ணை தெரிவிக்கின்றனர். போலீஸ் hit-and-run FIR பதிவு செய்து விபத்து அறிக்கை வழங்குகிறது. குடும்பம் FIR, post-mortem அறிக்கை, அடையாளம்/வங்கி ஆவணங்களுடன் hit-and-run இழப்பீட்டுக்கு விண்ணப்பிக்கிறது; பின்னர் வாகனம் கண்டுபிடிக்கப்பட்டால் MACT வழிகளுக்கும் DLSA ஆலோசனை பெறுகிறது.',
          actionsEn: [
            'Collect evidence safely: vehicle number, photos of scene, CCTV locations, witness names/phone numbers, and dashcam footage if available.',
            'Get medico-legal case (MLC) record and discharge summary from hospital; keep all bills and receipts.',
            'Inform your insurer promptly (within policy timeline) and submit claim form, FIR copy, RC, DL, policy and repair estimate/photos as required.',
            'For MACT claim, consult DLSA or an advocate; include medical disability certificate if there is permanent impairment.',
          ],
          actionsTa: [
            'பாதுகாப்பாக சான்றுகளைச் சேகரிக்கவும்: வாகன எண், விபத்து இட புகைப்படங்கள், அருகிலுள்ள CCTV இடங்கள், சாட்சி பெயர்கள்/எண்கள், dashcam வீடியோ இருந்தால் அதை வைத்திருங்கள்.',
            'மருத்துவமனையிலிருந்து MLC பதிவு, discharge summary, அனைத்து பில்கள் மற்றும் ரசீதுகளைப் பெறுங்கள்.',
            'பாலிசி காலவரம்புக்குள் காப்பீட்டு நிறுவனத்திடம் தெரிவித்து, கோரிக்கை படிவம், FIR நகல், RC, DL, பாலிசி, பழுது மதிப்பீடு/புகைப்படங்கள் ஆகியவற்றை சமர்ப்பிக்கவும்.',
            'MACT கோரிக்கைக்கு DLSA அல்லது வழக்கறிஞர் ஆலோசனை பெறுங்கள்; நிரந்தர குறைபாடு இருந்தால் மருத்துவ மாற்றுத்திறன் சான்றிதழை இணைக்கவும்.',
          ],
          precautionsEn: [
            'Do not settle a serious injury/death claim informally without understanding long-term medical costs and legal rights.',
            'Do not sign blank claim forms or give original documents without acknowledgement/copy.',
            'Check your motor policy expiry and third-party coverage before every renewal; driving uninsured creates legal and financial risk.',
          ],
          precautionsTa: [
            'நீண்டகால மருத்துவச் செலவுகள் மற்றும் சட்ட உரிமைகளைப் புரிந்து கொள்ளாமல் தீவிர காயம்/மரண கோரிக்கையை அவசரமாக informal settlement செய்ய வேண்டாம்.',
            'காலி கோரிக்கை படிவங்களில் கையொப்பமிட வேண்டாம்; அசல் ஆவணங்களை ரசீது/நகல் இல்லாமல் கொடுக்க வேண்டாம்.',
            'ஒவ்வொரு புதுப்பிப்புக்கு முன் மோட்டார் பாலிசி காலாவதி மற்றும் third-party காப்பீட்டைச் சரிபார்க்கவும்; காப்பீடு இல்லாமல் ஓட்டுவது சட்ட மற்றும் பொருளாதார ஆபத்து.',
          ],
          references: [SeedRefs.morth, SeedRefs.parivahan, SeedRefs.indiacode],
          keywordsEn: 'hit and run, MACT, motor insurance, third party, accident claim, FIR, compensation, road accident',
          keywordsTa: 'ஹிட் அண்ட் ரன், MACT, மோட்டார் காப்பீடு, விபத்து இழப்பீடு, FIR, மூன்றாம் தரப்பு காப்பீடு',
        ),
      ];
}
