import 'seed_helpers.dart';
import 'seed_references.dart';

abstract final class SeedTopicsEmergency {
  static List<Map<String, Object?>> get items => [
        buildTopicRow(
          categoryId: 10,
          slug: 'emergency_call_112_and_first_response',
          titleEn: 'Emergency 112: How to Call and What to Say',
          titleTa: 'அவசர எண் 112: எப்படி அழைப்பது, என்ன சொல்ல வேண்டும்',
          summaryEn:
              '112 is India\'s single emergency number (ERSS) that can connect you to police, fire and ambulance services in most regions. In any life-threatening situation — crime, accident, fire, medical collapse, violence — call 112 immediately. You do not need balance for emergency calls on many mobile networks, and you should give clear location details first. If you cannot speak safely, stay on the line where possible so responders can attempt location tracing and callback procedures used by local ERSS.',
          summaryTa:
              '112 என்பது இந்தியாவின் ஒருங்கிணைந்த அவசர எண் (ERSS). பெரும்பாலான பகுதிகளில் போலீஸ், தீயணைப்பு, ஆம்புலன்ஸ் சேவைகளுடன் இணைக்கிறது. உயிருக்கு ஆபத்தான சூழல் — குற்றம், விபத்து, தீ, மருத்துவ அவசரம், வன்முறை — ஏற்பட்டால் உடனே 112-ஐ அழைக்கவும். பல மொபைல் நெட்வொர்க்குகளில் அவசர அழைப்புக்கு பேலன்ஸ் தேவையில்லை. முதலில் தெளிவான இருப்பிடத்தை சொல்லுங்கள். பாதுகாப்பாக பேச முடியாவிட்டால், முடிந்தவரை லைனில் இருங்கள்; உள்ளூர் ERSS அமைப்பு இருப்பிட கண்டறிதல்/திரும்ப அழைக்கும் நடைமுறைகளை முயற்சிக்கலாம்.',
          rightsEn: [
            'Right to access emergency assistance without discrimination based on gender, caste, religion, disability or economic status.',
            'Right to request police, ambulance or fire response through 112; state/UT systems may also support 112 India app/panic features where available.',
            'Right to be treated with dignity when reporting emergencies, including sexual violence and mental health crises (Tele-MANAS 14416 is also available for mental health support).',
            'Right to seek medical care immediately in emergencies — hospitals must not delay life-saving treatment for paperwork or payment in medico-legal cases.',
          ],
          rightsTa: [
            'பாலினம், சாதி, மதம், மாற்றுத்திறன் அல்லது பொருளாதார நிலை என்ற வேறுபாடின்றி அவசர உதவி பெறும் உரிமை.',
            '112 மூலம் போலீஸ், ஆம்புலன்ஸ் அல்லது தீயணைப்பு உதவியை கோரும் உரிமை; சில மாநிலங்களில் 112 India ஆப்/பீதி வசதிகளும் கிடைக்கலாம்.',
            'பாலியல் வன்முறை, மனநல அவசரம் உள்ளிட்ட அவசரங்களை புகார் செய்யும் போது கண்ணியத்துடன் நடத்தப்பட வேண்டிய உரிமை (மனநல ஆதரவுக்கு Tele-MANAS 14416).',
            'அவசர நிலையில் உடனடி மருத்துவ சிகிச்சை பெறும் உரிமை — medico-legal வழக்குகளில் ஆவணம்/பணம் காரணமாக உயிர்காக்கும் சிகிச்சையை தாமதப்படுத்தக் கூடாது.',
          ],
          exampleEn:
              'At night, Lakshmi hears a neighbour screaming during a domestic violence incident. She moves to a safe room, calls 112, says: "Domestic violence, woman in danger, Flat 3B, Sri Nagar Apartments, near Government School, Madurai. I can hear shouting now." She stays available for callback and gives her name only if safe.',
          exampleTa:
              'இரவில் லட்சுமி அண்டை வீட்டில் குடும்ப வன்முறை கூச்சல் கேட்கிறார். அவர் பாதுகாப்பான அறைக்கு சென்று 112-ஐ அழைத்து: "குடும்ப வன்முறை, பெண் ஆபத்தில் உள்ளார், பிளாட் 3B, ஸ்ரீ நகர் அபார்ட்மெண்ட்ஸ், அரசு பள்ளி அருகில், மதுரை. இப்போது கூச்சல் கேட்கிறது" என்று தெளிவாக கூறுகிறார். திரும்ப அழைப்புக்கு கிடைக்கிறார்; பாதுகாப்பாக இருந்தால் மட்டுமே பெயரை கூறுகிறார்.',
          actionsEn: [
            'Say WHAT happened, WHERE (full address/landmark), WHO needs help, and WHETHER danger is ongoing.',
            'Keep your phone charged and location/GPS on in emergencies if safe; share live location with responders/family when possible.',
            'If calling for someone else, do not hang up until operator has key details.',
            'Save key numbers: 112, 108/102 ambulance (local availability), 101 fire, 100 police, 1930 cyber fraud, 181 women helpline.',
          ],
          actionsTa: [
            'என்ன நடந்தது, எங்கே (முழு முகவரி/அடையாளம்), யாருக்கு உதவி வேண்டும், ஆபத்து இன்னும் தொடர்கிறதா என்பதைச் சொல்லுங்கள்.',
            'அவசரத்தில் போன் சார்ஜ் மற்றும் இருப்பிட சேவை (GPS) இயங்கும்படி வைத்திருங்கள்; பாதுகாப்பாக இருந்தால் live location பகிருங்கள்.',
            'மற்றவருக்காக அழைத்தால், ஆபரேட்டருக்கு முக்கிய விவரங்கள் கிடைக்கும் வரை அழைப்பை துண்டிக்க வேண்டாம்.',
            'முக்கிய எண்களை சேமிக்கவும்: 112, 108/102 ஆம்புலன்ஸ், 101 தீயணைப்பு, 100 போலீஸ், 1930 சைபர் மோசடி, 181 பெண்கள் உதவி.',
          ],
          precautionsEn: [
            'Do not make prank calls to emergency numbers — they delay help for real victims and can attract legal action.',
            'Do not share unverified emergency rumours that trigger panic; verify before forwarding.',
            'If you are in danger, prioritise your safety first before filming or posting.',
          ],
          precautionsTa: [
            'அவசர எண்களுக்கு விளையாட்டு அழைப்புகள் செய்ய வேண்டாம் — உண்மையான பாதிக்கப்பட்டவர்களுக்கு உதவி தாமதமாகும்; சட்ட நடவடிக்கையும் ஏற்படலாம்.',
            'சரிபார்க்காத அவசர வதந்திகளை பகிர்ந்து பீதி ஏற்படுத்த வேண்டாம்.',
            'நீங்கள் ஆபத்தில் இருந்தால், வீடியோ/பதிவு செய்வதைவிட முதலில் உங்கள் பாதுகாப்பை முன்னுரிமை செய்யுங்கள்.',
          ],
          references: [SeedRefs.erss, SeedRefs.ndma, SeedRefs.mha],
          keywordsEn: '112, ERSS, emergency call, ambulance, police, fire, location, panic, emergency number',
          keywordsTa: '112, அவசர அழைப்பு, ERSS, ஆம்புலன்ஸ், போலீஸ், தீயணைப்பு, அவசர எண்',
          featured: true,
        ),
        buildTopicRow(
          categoryId: 10,
          slug: 'first_aid_basics_and_bleeding_control',
          titleEn: 'Basic First Aid: Bleeding, Burns and Choking',
          titleTa: 'அடிப்படை முதலுதவி: இரத்தப்போக்கு, தீக்காயம் மற்றும் மூச்சுத்திணறல்',
          summaryEn:
              'First aid is immediate care given before professional medical help arrives. It can save lives in bleeding, burns, choking, fainting and fractures. The goals are simple: keep the person safe, stop life-threatening bleeding, protect airway/breathing, prevent further harm, and get medical help fast. First aid does not replace a doctor — it buys time. If you are untrained, do only safe basic steps and call 108/112.',
          summaryTa:
              'முதலுதவி என்பது மருத்துவ நிபுணர் வருவதற்கு முன் வழங்கப்படும் உடனடி உதவி. இரத்தப்போக்கு, தீக்காயம், மூச்சுத்திணறல், மயக்கம், எலும்பு முறிவு போன்ற நேரங்களில் உயிரை காக்கலாம். நோக்கங்கள்: நபரை பாதுகாப்பாக வைத்திருத்தல், உயிராபத்தான இரத்தப்போக்கை நிறுத்துதல், மூச்சுப்பாதையை பாதுகாத்தல், கூடுதல் பாதிப்பை தடுப்பது, விரைவாக மருத்துவ உதவி பெறுவது. முதலுதவி மருத்துவருக்கு மாற்றல்ல — அது நேரத்தை வாங்கும். பயிற்சி இல்லாவிட்டால் பாதுகாப்பான அடிப்படை நடவடிக்கைகள் மட்டும் செய்து 108/112 அழைக்கவும்.',
          rightsEn: [
            'Right to emergency medical care without delay in life-threatening situations.',
            'Good Samaritan protections apply when you help in good faith during emergencies (including road accidents).',
            'Right to ask ambulance staff/hospital for clear handover information and treatment records.',
            'Children and vulnerable persons should be accompanied by a trusted adult when possible during emergency transport.',
          ],
          rightsTa: [
            'உயிராபத்தான சூழலில் தாமதமில்லாமல் அவசர மருத்துவ சிகிச்சை பெறும் உரிமை.',
            'அவசரங்களில் நல்லெண்ணத்துடன் உதவும் போது Good Samaritan பாதுகாப்புகள் பொருந்தும்.',
            'ஆம்புலன்ஸ் ஊழியர்/மருத்துவமனையிடம் தெளிவான handover தகவல் மற்றும் சிகிச்சை பதிவுகளை கேட்கும் உரிமை.',
            'அவசர இடமாற்றத்தின் போது குழந்தைகள்/பலவீனமான நபர்களுடன் முடிந்தால் நம்பகமான பெரியவர் இருக்க வேண்டும்.',
          ],
          exampleEn:
              'A child spills hot water on the arm at home. The parent immediately moves the child away from heat, cools the burn under clean running cool water for 20 minutes, removes tight rings/watch near the area, covers loosely with clean cloth, and goes to hospital for blistering burn. They do not apply toothpaste, oil, or ice directly.',
          exampleTa:
              'வீட்டில் குழந்தையின் கையில் சூடான தண்ணீர் கொட்டுகிறது. பெற்றோர் உடனே குழந்தையை வெப்பத்திலிருந்து அகற்றி, சுத்தமான ஓடும் குளிர்ந்த நீரில் 20 நிமிடம் குளிர்வித்து, அருகிலுள்ள இறுக்கமான மோதிரம்/கடிகாரத்தை அகற்றி, சுத்தமான துணியால் தளர்வாக மூடி, கொப்புளம் உள்ளதால் மருத்துவமனைக்கு செல்கிறார்கள். பற்பசை, எண்ணெய், நேரடி ஐஸ் பயன்படுத்தவில்லை.',
          actionsEn: [
            'For heavy bleeding: wear gloves if available, press firmly with clean cloth, keep pressure, and elevate only if no fracture suspected.',
            'For burns: cool with running cool water, remove tight items, cover loosely; seek urgent care for large/deep/face/chemical/electrical burns.',
            'For choking adult who cannot cough/speak: encourage coughing if mild; for severe choking call emergency and give back blows/abdominal thrusts only if trained/confident as per first-aid guidance.',
            'For unconscious but breathing person: place in recovery position if no spinal injury suspected and monitor breathing until help arrives.',
          ],
          actionsTa: [
            'கடுமையான இரத்தப்போக்கு: முடிந்தால் கையுறை அணிந்து, சுத்தமான துணியால் அழுத்தமாக அழுத்துங்கள்; எலும்பு முறிவு சந்தேகம் இல்லாவிட்டால் மட்டும் உயர்த்தலாம்.',
            'தீக்காயம்: ஓடும் குளிர்ந்த நீரில் குளிர்விக்கவும், இறுக்கமான பொருட்களை அகற்றவும், தளர்வாக மூடவும்; பெரிய/ஆழமான/முகம்/ரசாயன/மின்சார தீக்காயம் என்றால் உடனடி மருத்துவம்.',
            'மூச்சுத்திணறல்: லேசாக இருந்தால் இருமச் சொல்லுங்கள்; கடுமையாக பேச/இரும முடியாவிட்டால் அவசர எண்ணை அழைத்து, பயிற்சி இருந்தால் மட்டுமே back blows/abdominal thrusts செய்யுங்கள்.',
            'மயக்கத்தில் ஆனால் மூச்சு இருக்கிறவர்: முதுகெலும்பு காயம் சந்தேகம் இல்லை என்றால் recovery position-ல் வைத்து மூச்சை கண்காணிக்கவும்.',
          ],
          precautionsEn: [
            'Do not apply toothpaste, oil, butter, turmeric, or raw egg on burns.',
            'Do not remove objects deeply embedded in a wound; apply pressure around it and seek hospital care.',
            'Do not give food/drink to unconscious, semi-conscious, or severe burn/shock victims.',
            'Wash hands before/after first aid when possible to reduce infection risk.',
          ],
          precautionsTa: [
            'தீக்காயத்தில் பற்பசை, எண்ணெய், வெண்ணெய், மஞ்சள், முட்டை போன்றவற்றை தடவ வேண்டாம்.',
            'காயத்தில் ஆழமாக சிக்கிய பொருளை இழுக்க வேண்டாம்; சுற்றி அழுத்தம் கொடுத்து மருத்துவமனைக்கு செல்லுங்கள்.',
            'மயக்கம், அரை மயக்கம், கடும் தீக்காயம்/ஷாக் உள்ளவருக்கு உணவு/தண்ணீர் கொடுக்க வேண்டாம்.',
            'முடிந்தால் முதலுதவிக்கு முன்/பின் கைகளை கழுவி தொற்று ஆபத்தை குறைக்கவும்.',
          ],
          references: [SeedRefs.ndma, SeedRefs.erss, SeedRefs.mha],
          keywordsEn: 'first aid, bleeding, burn, choking, recovery position, 108, emergency care, wound',
          keywordsTa: 'முதலுதவி, இரத்தப்போக்கு, தீக்காயம், மூச்சுத்திணறல், recovery position, 108, அவசரம்',
        ),
        buildTopicRow(
          categoryId: 10,
          slug: 'fire_gas_and_electrical_emergency',
          titleEn: 'Fire, LPG Gas Leak and Electrical Emergency Safety',
          titleTa: 'தீ, LPG எரிவாயு கசிவு மற்றும் மின்சார அவசர பாதுகாப்பு',
          summaryEn:
              'Home and workplace emergencies often escalate because people panic or use the wrong response. For LPG leaks, avoid sparks and ventilate. For electrical fires, never use water on live equipment. For clothing fire, Stop-Drop-Roll. For building fires, crawl low under smoke and use stairs, not lifts. Early warning, safe exit, and quick calls to 101/112 save lives.',
          summaryTa:
              'வீடு மற்றும் பணியிட அவசரங்களில் பீதி அல்லது தவறான நடவடிக்கை காரணமாக ஆபத்து பெரிதாகலாம். LPG கசிவில் தீப்பொறி தவிர்த்து காற்றோட்டம் கொடுக்கவும். மின்சார தீயில் உயிருள்ள மின்சாதனத்தில் தண்ணீர் ஊற்ற வேண்டாம். உடை தீப்பிடித்தால் Stop-Drop-Roll. கட்டிட தீயில் புகைக்கு கீழே குனிந்து நகர்ந்து, லிப்ட் பயன்படுத்தாமல் படிக்கட்டுகளை பயன்படுத்தவும். முன் எச்சரிக்கை, பாதுகாப்பான வெளியேற்றம், 101/112 அழைப்பு உயிர்களை காக்கும்.',
          rightsEn: [
            'Right to call fire services (101/112) and seek emergency rescue.',
            'Right to workplace fire safety measures where applicable: exits, extinguishers, alarms, and drills under local fire/safety norms.',
            'Right to refuse unsafe electrical work without proper isolation/protective equipment in workplaces.',
            'Consumers can report unsafe LPG cylinder/practice to gas distributor and oil company grievance channels.',
          ],
          rightsTa: [
            'தீயணைப்பு சேவை (101/112) மற்றும் அவசர மீட்பு பெறும் உரிமை.',
            'பணியிடங்களில் பொருந்தும் தீ பாதுகாப்பு நடவடிக்கைகள் பெறும் உரிமை: வெளியேறும் வழிகள், extinguishers, அலாரம், பயிற்சிகள்.',
            'பணியிடத்தில் சரியான isolation/பாதுகாப்பு உபகரணம் இல்லாமல் ஆபத்தான மின் வேலை செய்ய மறுக்கும் உரிமை.',
            'பாதுகாப்பற்ற LPG சிலிண்டர்/நடைமுறையை gas distributor மற்றும் oil company புகார் வழிகளில் தெரிவிக்கலாம்.',
          ],
          exampleEn:
              'At home, Priya smells strong LPG gas in the kitchen. She does not switch on the light or fan. She opens windows and doors, turns off the cylinder regulator if safe, moves family outside, and calls the gas emergency number/distributor from outside. Only after ventilation and inspection does she use appliances again.',
          exampleTa:
              'வீட்டில் பிரியா சமையலறையில் LPG வாயு வாசனையை உணர்கிறார். அவர் விளக்கு/ஃபேன் போடவில்லை. ஜன்னல் கதவுகளை திறந்து, பாதுகாப்பாக இருந்தால் சிலிண்டர் regulator-ஐ மூடி, குடும்பத்தை வெளியே அழைத்து, வெளியில் இருந்து gas emergency number/distributor-க்கு அழைக்கிறார். காற்றோட்டம் மற்றும் சரிபார்ப்புக்கு பிறகே மின் சாதனங்களை பயன்படுத்துகிறார்.',
          actionsEn: [
            'LPG leak: no flames/switches/mobile near leak, ventilate, close regulator if safe, evacuate, call emergency/distributor.',
            'Electrical fire: switch off main power if safe, use Class C/ABC extinguisher or dry sand; never use water on live electrical fire.',
            'Clothing fire: STOP, DROP, ROLL; cover with thick cotton blanket if available.',
            'Building fire: stay low under smoke, feel doors with back of hand before opening, use stairs, go to assembly point.',
          ],
          actionsTa: [
            'LPG கசிவு: தீ/ஸ்விட்ச்/மொபைல் பயன்படுத்த வேண்டாம், காற்றோட்டம் கொடுக்கவும், பாதுகாப்பாக இருந்தால் regulator மூடவும், வெளியேறவும், அவசர எண்/distributor-ஐ அழைக்கவும்.',
            'மின்சார தீ: பாதுகாப்பாக இருந்தால் main power off செய்யவும், Class C/ABC extinguisher அல்லது உலர் மணல் பயன்படுத்தவும்; உயிருள்ள மின் தீயில் தண்ணீர் ஊற்ற வேண்டாம்.',
            'உடை தீ: STOP, DROP, ROLL; கிடைத்தால் தடிமனான பருத்தி போர்வையால் மூடவும்.',
            'கட்டிட தீ: புகைக்கு கீழே நகரவும், கதவை திறக்கும் முன் கை பின்புறத்தால் சூடு பார்க்கவும், படிக்கட்டுகளை பயன்படுத்தவும், assembly point-க்கு செல்லவும்.',
          ],
          precautionsEn: [
            'Do not use lift during fire.',
            'Do not re-enter a burning/smoke-filled building for valuables.',
            'Keep LPG hose/regulator in good condition and check expiry/replacement schedule.',
            'Do not overload electrical sockets or use damaged wires.',
          ],
          precautionsTa: [
            'தீ நேரத்தில் லிப்ட் பயன்படுத்த வேண்டாம்.',
            'பொருட்களுக்காக தீ/புகை உள்ள கட்டிடத்துக்குள் மீண்டும் செல்ல வேண்டாம்.',
            'LPG hose/regulator நிலையை சரிபார்த்து, காலாவதி/மாற்று அட்டவணையை பின்பற்றவும்.',
            'மின் சாக்கெட்டுகளை அதிகமாக overload செய்ய வேண்டாம்; சேதமான வயர்களை பயன்படுத்த வேண்டாம்.',
          ],
          references: [SeedRefs.ndma, SeedRefs.mha, SeedRefs.erss],
          keywordsEn: 'fire safety, LPG leak, gas leak, electrical fire, Stop Drop Roll, extinguisher, 101, smoke',
          keywordsTa: 'தீ பாதுகாப்பு, LPG கசிவு, எரிவாயு கசிவு, மின்சார தீ, Stop Drop Roll, தீயணைப்பான், 101',
        ),
        buildTopicRow(
          categoryId: 10,
          slug: 'disaster_kit_and_family_emergency_plan',
          titleEn: 'Disaster Readiness: Emergency Kit and Family Plan',
          titleTa: 'பேரிடர் தயார்நிலை: அவசர கிட் மற்றும் குடும்ப திட்டம்',
          summaryEn:
              'Floods, cyclones, heatwaves, earthquakes and urban fires can disrupt power, transport and communication. A simple family emergency plan reduces panic: know local risks, keep an emergency kit, store copies of documents, decide a meeting point, and practice how to contact each other. NDMA and State Disaster Management Authorities issue local alerts and do\'s/don\'ts — follow official warnings, not rumours.',
          summaryTa:
              'வெள்ளம், புயல், வெப்ப அலை, நிலநடுக்கம், நகர தீ போன்ற பேரிடர்கள் மின்சாரம், போக்குவரத்து, தொடர்பை பாதிக்கலாம். எளிய குடும்ப அவசர திட்டம் பீதியை குறைக்கும்: உள்ளூர் ஆபத்துகளை அறிந்து கொள்ளுங்கள், அவசர கிட் வைத்திருங்கள், ஆவண நகல்களை பாதுகாக்குங்கள், சந்திப்பு இடம் முடிவு செய்யுங்கள், தொடர்பு கொள்ளும் வழியை பயிற்சி செய்யுங்கள். NDMA மற்றும் மாநில பேரிடர் மேலாண்மை ஆணையங்கள் வழங்கும் அதிகாரப்பூர்வ எச்சரிக்கைகளை பின்பற்றுங்கள்; வதந்திகளை நம்ப வேண்டாம்.',
          rightsEn: [
            'Right to receive disaster warnings and public safety information from authorised government channels.',
            'Right to seek rescue/relief through emergency services and district disaster control rooms during declared emergencies.',
            'Right to access shelters/relief camps and basic services as announced by authorities during disasters.',
            'Right to special care considerations for children, elderly, pregnant women, and persons with disabilities in relief planning.',
          ],
          rightsTa: [
            'அங்கீகரிக்கப்பட்ட அரசு வழிகளில் பேரிடர் எச்சரிக்கை மற்றும் பொது பாதுகாப்பு தகவல் பெறும் உரிமை.',
            'அறிவிக்கப்பட்ட அவசரநிலைகளில் அவசர சேவைகள் மற்றும் மாவட்ட பேரிடர் கட்டுப்பாட்டு அறை மூலம் மீட்பு/நிவாரணம் கோரும் உரிமை.',
            'பேரிடர் நேரத்தில் அதிகாரிகள் அறிவிக்கும் தங்குமிடம்/நிவாரண முகாம்கள் மற்றும் அடிப்படை சேவைகளை பெறும் உரிமை.',
            'நிவாரண திட்டமிடலில் குழந்தைகள், முதியவர்கள், கர்ப்பிணிகள், மாற்றுத்திறனாளிகளுக்கு சிறப்பு கவனம் பெறும் உரிமை.',
          ],
          exampleEn:
              'Before monsoon, a family in a flood-prone area packs an emergency kit: water bottles, dry food, torch, batteries, power bank, first-aid items, medicines, copies of Aadhaar/insurance, whistle, and cash in small notes. They save district control room numbers and agree that if phones fail, everyone will meet at the nearby school relief point.',
          exampleTa:
              'மழைக்காலத்திற்கு முன் வெள்ள அபாயமுள்ள பகுதியில் ஒரு குடும்பம் அவசர கிட் தயார் செய்கிறது: தண்ணீர், உலர் உணவு, டார்ச், பேட்டரி, பவர் பேங்க், முதலுதவி பொருட்கள், மருந்துகள், ஆதார்/காப்பீடு நகல்கள், விசில், சிறு நோட்டுகள் பணம். மாவட்ட கட்டுப்பாட்டு அறை எண்களை சேமித்து, போன் வேலை செய்யவில்லை என்றால் அருகிலுள்ள பள்ளி நிவாரண இடத்தில் சந்திக்க ஒப்புக்கொள்கிறார்கள்.',
          actionsEn: [
            'Prepare a go-bag: water, food, medicines, torch, radio/power bank, charger, hygiene items, copies of IDs, emergency cash.',
            'Keep a family contact card for children/elderly with names, phone numbers, address, blood group/allergies if known.',
            'Store digital copies of important documents in a secure cloud folder and offline copy in waterproof pouch.',
            'Follow official alerts (IMD/NDMA/state disaster authority), know evacuation routes, and keep vehicle fuel/phone charged when warnings are issued.',
          ],
          actionsTa: [
            'Go-bag தயார் செய்யுங்கள்: தண்ணீர், உணவு, மருந்துகள், டார்ச், ரேடியோ/பவர் பேங்க், சார்ஜர், சுகாதார பொருட்கள், அடையாள ஆவண நகல்கள், அவசர பணம்.',
            'குழந்தைகள்/முதியவர்களுக்கு குடும்ப தொடர்பு அட்டை வைத்திருங்கள்: பெயர்கள், எண்கள், முகவரி, இரத்த வகை/ஒவ்வாமை (தெரிந்தால்).',
            'முக்கிய ஆவணங்களின் digital நகலை பாதுகாப்பான cloud-ல் மற்றும் offline நகலை நீர்ப்புகா பையில் வைத்திருங்கள்.',
            'IMD/NDMA/மாநில பேரிடர் ஆணையத்தின் அதிகாரப்பூர்வ எச்சரிக்கைகளை பின்பற்றுங்கள்; வெளியேற்ற வழிகளை அறிந்து கொள்ளுங்கள்; எச்சரிக்கை வந்தால் போன்/வாகன எரிபொருள் தயாராக வைத்திருங்கள்.',
          ],
          precautionsEn: [
            'Do not spread or act on WhatsApp rumours during disasters; verify with official district/NDMA channels.',
            'Do not walk or drive through floodwater — depth and open drains are hard to judge.',
            'Do not touch fallen electric wires or wet electrical equipment after floods/storms.',
            'Keep emergency kit checked every 3–6 months for expired medicines, dead batteries, and outdated contacts.',
          ],
          precautionsTa: [
            'பேரிடர் நேரத்தில் WhatsApp வதந்திகளை பரப்பவோ பின்பற்றவோ வேண்டாம்; மாவட்ட/NDMA அதிகாரப்பூர்வ தகவல்களை சரிபார்க்கவும்.',
            'வெள்ள நீரில் நடக்கவோ வாகனம் ஓட்டவோ வேண்டாம் — ஆழம் மற்றும் திறந்த கழிவு கால்வாய்களை கணிக்க முடியாது.',
            'வெள்ளம்/புயலுக்குப் பிறகு விழுந்த மின் கம்பிகள் அல்லது ஈரமான மின் சாதனங்களை தொட வேண்டாம்.',
            'அவசர கிட்-ஐ 3–6 மாதங்களுக்கு ஒருமுறை சரிபார்த்து காலாவதியான மருந்துகள், காலியான பேட்டரி, பழைய தொடர்புகளை மாற்றவும்.',
          ],
          references: [SeedRefs.ndma, SeedRefs.erss, SeedRefs.mha],
          keywordsEn: 'disaster kit, emergency plan, flood, cyclone, earthquake, evacuation, NDMA, family preparedness',
          keywordsTa: 'பேரிடர் தயார்நிலை, அவசர கிட், வெள்ளம், புயல், நிலநடுக்கம், வெளியேற்றம், NDMA, குடும்ப திட்டம்',
        ),
      ];
}
