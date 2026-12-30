import 'seed_helpers.dart';
import 'seed_references.dart';

abstract final class SeedTopicsPersonal {
  static List<Map<String, Object?>> get items => [
        buildTopicRow(
          categoryId: 1,
          slug: 'fir_and_zero_fir',
          titleEn: 'FIR and Zero FIR: Your Right to Register a Complaint',
          titleTa: 'எஃப்ஐஆர் (FIR) மற்றும் ஜீரோ எஃப்ஐஆர்: புகார் பதிவு உரிமை',
          summaryEn:
              'For a cognizable offence (such as theft, assault, sexual assault or cheating), police must register a First Information Report (FIR) under Section 173 of the Bharatiya Nagarik Suraksha Sanhita (BNSS), 2023. A Zero FIR can be filed at ANY police station, regardless of where the crime happened, and later transferred to the jurisdictional station. The complainant is entitled to a free copy of the FIR.',
          summaryTa:
              'குற்றஞ்சாட்டக்கூடிய குற்றங்களுக்கு (திருட்டு, தாக்குதல், பாலியல் பலாத்காரம், மோசடி போன்றவை) பாரத நாகரிக் சுரக்ஷா சன்ஹிதா (BNSS), 2023 இன் பிரிவு 173 இன் கீழ் காவல்துறை முதல் தகவல் அறிக்கை (FIR) பதிவு செய்ய வேண்டும். குற்றம் நடந்த இடத்தைப் பொருட்படுத்தாமல் எந்தக் காவல் நிலையத்திலும் ஜீரோ எஃப்ஐஆர் (Zero FIR) பதிவு செய்யலாம்; பின்னர் அதிகார வரம்பு உள்ள நிலையத்திற்கு மாற்றப்படும். புகார்தாரருக்கு இலவச எஃப்ஐஆர் நகல் வழங்கப்பட வேண்டும்.',
          rightsEn: [
            'Right to have a cognizable offence recorded immediately, orally or by electronic communication, and reduced to writing.',
            'Right to file a Zero FIR at any police station even if the crime occurred elsewhere in India.',
            'Right to receive a free copy of the FIR and a complaint acknowledgement number.',
            'Women victims of sexual offences have the right to give their statement privately to a woman officer (Sec 184 BNSS) and receive free first-aid/medical care.',
          ],
          rightsTa: [
            'வாய்மொழியாகவோ மின்னணு தகவலாகவோ கொடுக்கப்படும் குற்றத் தகவலை உடனடியாக எழுத்தாக்கி பதிவு செய்யப் பெறும் உரிமை.',
            'குற்றம் வேறு மாநிலத்தில் அல்லது மாவட்டத்தில் நடந்தாலும் எந்தக் காவல் நிலையத்திலும் ஜீரோ எஃப்ஐஆர் பதிவு செய்யும் உரிமை.',
            'இலவச எஃப்ஐஆர் நகல் மற்றும் புகார் குறியீட்டு எண் பெறும் உரிமை.',
            'பாலியல் குற்ற பாதிக்கப்பட்ட பெண்கள் தனிப்பட்ட இடத்தில் பெண் அதிகாரிகளிடம் வாக்குமூலம் அளிக்கவும், இலவச மருத்துவ உதவி பெறவும் உரிமை உண்டு (பிரிவு 184 BNSS).',
          ],
          exampleEn:
              'Meena is robbed while travelling in another district. She goes to the nearest police station near her home. Even though the crime occurred outside that station\'s limits, police register a Zero FIR, give her a free copy, and forward it to the police station that has jurisdiction.',
          exampleTa:
              'மீனா வேறு மாவட்டத்தில் பயணம் செய்யும்போது அவரது பணம் கொள்ளையடிக்கப்படுகிறது. வீட்டிற்கு அருகிலுள்ள காவல் நிலையத்திற்குச் செல்கிறார். குற்றம் வேறு இடத்தில் நடந்தாலும், அந்த நிலையம் ஜீரோ எஃப்ஐஆர் பதிவு செய்து இலவச நகல் கொடுத்து, சம்பந்தப்பட்ட நிலையத்திற்கு அனுப்புகிறது.',
          actionsEn: [
            'Carry a clear written note of what happened: date, time, place, people involved, and witnesses (keep a copy for yourself).',
            'Ask the duty officer for the FIR number and a signed, stamped copy before leaving.',
            'If the officer refuses to register an FIR for a cognizable offence, send your complaint in writing to the Superintendent of Police (SP) by registered post (Sec 173(4) BNSS).',
            'If the SP also does not act, you may approach the Judicial Magistrate under Section 175(3) BNSS (with legal advice).',
          ],
          actionsTa: [
            'நடந்தவற்றின் தெளிவான எழுத்துக் குறிப்பை எடுத்துச் செல்லுங்கள்: நாள், நேரம், இடம், நபர்கள், சாட்சிகள் (ஒரு நகலைப் பாதுகாக்கவும்).',
            'வெளியேறும் முன் எஃப்ஐஆர் எண்ணையும் கையொப்பமிட்ட முத்திரையிட்ட இலவச நகலையும் கேளுங்கள்.',
            'பதிவு செய்ய மறுத்தால், காவல் கண்காணிப்பாளர் (SP)-க்கு பதிவு தபால் மூலம் எழுத்துப்பூர்வ புகார் அனுப்புங்கள் (பிரிவு 173(4) BNSS).',
            'அதன்பிறகும் நடவடிக்கை இல்லாவிட்டால், சட்ட வழக்கறிஞர் உதவியுடன் நீதிபதி முன்னிலையில் பிரிவு 175(3) BNSS இன் கீழ் மனு தாக்கல் செய்யலாம்.',
          ],
          precautionsEn: [
            'Never sign a blank paper, typed FIR you have not read, or a statement altered without your knowledge. Ask for a translation into a language you understand.',
            'Police cannot charge you any fee to register an FIR. Do not pay bribes.',
            'Do not delay reporting serious crimes unnecessarily — explain any delay honestly to the investigating officer.',
          ],
          precautionsTa: [
            'காலி காகிதத்தில் அல்லது உங்களுக்குப் புரியாத/படிக்காத அறிக்கையில் கையொப்பமிட வேண்டாம். உங்கள் மொழியில் மொழிபெயர்ப்புக் கேளுங்கள்.',
            'FIR பதிவு செய்ய பணம் செலுத்த வேண்டியதில்லை. லஞ்சம் கொடுக்க வேண்டாம்.',
            'ஜீரணத்தில் தாமதம் ஏற்பட்டால் அதன் உண்மையான காரணத்தை விசாரணை அதிகாரிக்குத் துல்லியமாகச் சொல்லுங்கள்.',
          ],
          references: [SeedRefs.indiacode, SeedRefs.mha, SeedRefs.nalsa],
          keywordsEn: 'FIR, Zero FIR, police station, complaint, cognizable, BNSS 173, refusal, copy',
          keywordsTa: 'எஃப்ஐஆர், FIR, ஜீரோ எஃப்ஐஆர், காவல் நிலையம், புகார், போலீஸ், பிரிவு 173, புகார் மறுப்பு',
          featured: true,
        ),
        buildTopicRow(
          categoryId: 1,
          slug: 'rights_during_arrest',
          titleEn: 'Your Rights During Arrest and Police Questioning',
          titleTa: 'கைது மற்றும் காவல் விசாரணையின்போது உங்கள் உரிமைகள்',
          summaryEn:
              'Article 22 of the Constitution and the BNSS guarantee basic protections to every arrested person, including women, minors and first-time offenders. You must be told why you are being arrested, you can inform someone you trust, you can consult a lawyer of your choice, and you must be produced before a Magistrate within 24 hours of arrest (excluding travel time).',
          summaryTa:
              'அரசியலமைப்புச் சட்டத்தின் பிரிவு 22 மற்றும் BNSS, கைது செய்யப்படும் ஒவ்வொரு நபருக்கும் (பெண்கள், சிறார்கள், முதல் குற்றம் செய்தவர்கள் உட்பட) அடிப்படைப் பாதுகாப்புகளை உறுதி செய்கின்றன. ஏன் கைது செய்கிறார்கள் என்ற காரணத்தைத் தெரிவிக்க வேண்டும்; நம்பகமான நபரிடம் தெரிவிக்கலாம்; வழக்கறிஞரைச் சந்திக்கலாம்; பயண நேரத்தைத் தவிர கைது முதல் 24 மணி நேரத்திற்குள் மாஜிஸ்திரேட் முன் ஆஜர்படுத்த வேண்டும்.',
          rightsEn: [
            'Right to know the grounds of arrest and of the right to bail (for bailable offences) in a language you understand.',
            'Right to have a friend, relative or well-wisher informed about your arrest and place of detention (Section 50A BNSS).',
            'Right to consult and be defended by a legal practitioner of your choice (Article 22(1)).',
            'Right to be produced before a Magistrate within 24 hours, to medical examination, and protection from torture or physical assault in custody.',
            'A person arrested for a bailable offence who cannot afford bail cannot be detained merely for inability to furnish bail (Section 478 BNSS).',
          ],
          rightsTa: [
            'உங்கள் மொழியில் கைதின் காரணத்தையும் (ஜாமீன் கிடைக்கக்கூடிய குற்றங்களில்) ஜாமீன் உரிமையையும் அறிந்து கொள்ளும் உரிமை.',
            'உங்கள் கைது மற்றும் சிறையில் வைக்கப்பட்ட இடத்தை நண்பர், உறவினர் அல்லது நலம் விரும்புபவரிடம் தெரிவிக்கும் உரிமை (பிரிவு 50A BNSS).',
            'நீங்கள் தேர்வு செய்யும் வழக்கறிஞரால் ஆலோசனையும் பாதுகாப்பும் பெறும் உரிமை (அரசியலமைப்பு பிரிவு 22(1)).',
            '24 மணி நேரத்திற்குள் மாஜிஸ்திரேட் முன் ஆஜர்படுத்தப்படும் உரிமை, மருத்துவ பரிசோதனை உரிமை, காவலில் துன்புறுத்தல் அல்லது தாக்குதலிலிருந்து பாதுகாப்பு.',
            'ஜாமீன் கொடுக்க முடியாத காரணத்தால் மட்டும், ஜாமீன் தகுதியுடைய நபரைக் காவலில் வைக்க முடியாது (பிரிவு 478 BNSS).',
          ],
          exampleEn:
              'Ramesh is arrested in a financial dispute. He calmly asks for the written grounds of arrest, asks the police to inform his brother, and requests to speak to a lawyer. When he is not produced before a Magistrate within 24 hours, his lawyer can file a habeas corpus petition before the High Court.',
          exampleTa:
              'நிதி விவகாரத்தில் ரமேஷ் கைது செய்யப்படுகிறார். அவர் அமைதியாகக் கைதின் எழுத்துப் பிரகாசனத்தைக் கேட்கிறார், தம்பிக்குத் தெரிவிக்குமாறு கேட்கிறார், வழக்கறிஞரைச் சந்திக்க விரும்புகிறார். 24 மணி நேரத்திற்குள் மாஜிஸ்திரேட்டு முன் ஆஜர்படுத்தவில்லையென்றால், உயர் நீதிமன்றத்தில் ஹேபியஸ் கார்பஸ் மனு தாக்கல் செய்யலாம்.',
          actionsEn: [
            'Stay calm. Do not resist physically or run, even if you believe the arrest is unlawful — challenge it lawfully afterwards.',
            'Memorise or write down your blood group, allergies and essential medication needs and inform the station doctor.',
            'Contact family, a lawyer, or the District Legal Services Authority (DLSA) for free legal aid if you cannot afford a lawyer.',
            'Note the time of arrest and names/designations of officers on your phone or with family.',
          ],
          actionsTa: [
            'அமைதியாக இருங்கள். உடல் ரீதியாக எதிர்க்காதீர்கள் அல்லது ஓடாதீர்கள் — தவறான கைது என்றாலும் பின்னர் சட்டப் பாதையில் போராடுங்கள்.',
            'மருந்து ஒவ்வாமை, நோய் நிலை, அவசர மருந்துகள் பற்றி சிறை மருத்துவரிடம் தெரிவிக்கவும்.',
            'வழக்கறிஞர் செலவழிக்க இயலாவிட்டால் மாவட்ட சட்ட சேவைகள் ஆணையம் (DLSA)-யில் இலவச சட்ட உதவிக்கு விண்ணப்பிக்கவும்.',
            'கைதான நேரம் மற்றும் அதிகாரிகளின் பெயர்/பதவிகளைக் குறித்து வைக்கவும்.',
          ],
          precautionsEn: [
            'Do not sign confessions or documents under pressure or threat. A confession made in police custody is generally not admissible in court (except limited parts under the Bharatiya Sakshya Adhiniyam).',
            'Do not hand over your phone password or personal belongings without noting what was taken; ask for a seizure memo (mahazar) copy.',
            'Women generally cannot be arrested after sunset and before sunrise except in exceptional circumstances with prior written permission of a Magistrate (Sec 46(4) BNSS).',
          ],
          precautionsTa: [
            'பயமுறுத்துதலின் கீழ் ஒப்புதல் வாக்குமூலத்தில் கையொப்பமிட வேண்டாம். காவல் சிறையில் எடுக்கப்படும் ஒப்புதல் வாக்குமூலம் பொதுவாக நீதிமன்றத்தில் செல்லாது.',
            'பொருட்கள் அல்லது போனை எடுத்துக் கொண்டால் வாங்கிய பொருட்களின் பட்டியல் (seizure mahazar) நகலைக் கேளுங்கள்.',
            'சூரியன் மறைந்த பிறகும் உதிக்கும் முன்பும் சிறப்பு சூழ்நிலைகளைத் தவிர (முன் அனுமதி மாஜிஸ்திரேட் எழுத்துப்பூர்வ ஒப்புதலுடன்) பெண்களைக் கைது செய்ய முடியாது (பிரிவு 46(4) BNSS).',
          ],
          references: [SeedRefs.indiacode, SeedRefs.nalsa, SeedRefs.nhrc],
          keywordsEn: 'arrest, detention, D.K. Basu, Article 22, bail, lawyer, 24 hours, custody, torture, habeas corpus',
          keywordsTa: 'கைது, காவல், சிறை, ஜாமீன், வழக்கறிஞர், 24 மணி நேரம், துன்புறுத்தல், உரிமை',
        ),
        buildTopicRow(
          categoryId: 1,
          slug: 'privacy_stalking_and_data',
          titleEn: 'Privacy, Stalking and Personal Data Protection',
          titleTa: 'தனியுரிமை, துரத்துதல் (Stalking) மற்றும் தனிப்பட்ட தரவு பாதுகாப்பு',
          summaryEn:
              'Following, contacting or monitoring a person repeatedly despite clear disinterest is stalking and is a criminal offence under Section 78 of the Bharatiya Nyaya Sanhita (BNS), 2023. Voyeurism (Secretly watching/filming private acts, Sec 77 BNS) and non-consensual intimate image sharing are punishable. India\'s Digital Personal Data Protection Act, 2023 also gives individuals rights over how organisations use their digital personal data.',
          summaryTa:
              'தெளிவாக மறுப்பு தெரிவித்த பிறகும் ஒரு நபரை மீண்டும் மீண்டும் பின்தொடர்வது, தொடர்பு கொள்வது அல்லது கண்காணிப்பது துரத்துதல் (Stalking) ஆகும்; இது பாரத நியாய சன்ஹிதா (BNS), 2023 இன் பிரிவு 78 இன் கீழ் குற்றமாகும். வாயுரிஸ்ஸம் (தனிப்பட்ட செயல்களை மறைமுகமாகக் காண்பது/பதிவு செய்வது, பிரிவு 77) மற்றும் ஒப்புதல் இல்லாமல் நெருக்கமான படங்களைப் பகிர்தல் தண்டனைக்குரியவை. தனிப்பட்ட தரவு பாதுகாப்புச் சட்டம், 2023 அமைப்புகள் உங்கள் தரவைப் பயன்படுத்துவதைக் கட்டுப்படுத்தவும் உரிமைகளை வழங்குகிறது.',
          rightsEn: [
            'Right to refuse unwanted contact, messages or following — once made clear, persistence is punishable even on a first course of conduct under Sec 78 BNS (with statutory exceptions only for lawful purpose).',
            'Right to report hidden cameras in changing rooms, washrooms or hotels and seek police seizure of devices as evidence.',
            'Right to ask organisations (Data Fiduciaries) for details of your personal data processed and to request correction, updating or erasure under the DPDP Act, 2023.',
            'Right to nominate a representative to exercise your data rights in case of death or incapacity.',
          ],
          rightsTa: [
            'பிடிக்காத அழைப்புகள், செய்திகள் அல்லது பின்தொடர்தலை மறுத்து, அறிவித்த பிறகும் தொடரும் நபர் மீது பிரிவு 78 BNS இன் கீழ் புகார் செய்யும் உரிமை.',
            'மாற்றுமறை, கழிவறை அல்லது விடுதியில் மறைக்கமராக்கள் இருப்பதைக் கண்டால் போலீஸில் புகார் செய்து சான்றுகளைப் பறிமுதல் செய்யச் செய்யும் உரிமை.',
            'நிறுவனங்கள் உங்கள் தனிப்பட்ட தரவை எப்படிப் பயன்படுத்துகின்றன என்பதை அறியவும், திருத்தம் அல்லது நீக்கம் கோரவும் உரிமை (DPDP சட்டம் 2023).',
            'தொலைபேசி/சமூக ஊடகக் கணக்குகளை அனைத்தையும் பாதுகாக்கத் தனியுரிமையைப் பெறும் உரிமை.',
          ],
          exampleEn:
              'A neighbour repeatedly waits outside Priya\'s office and messages her despite her telling him not to. Priya saves all messages with dates and phone numbers, notes the times he waited outside, informs her office security, and files a complaint with evidence at the police station.',
          exampleTa:
              'ஒரு அயல்வாசி பிரியாவின் அலுவலகத்திற்கு வெளியே தொடர்ந்து காத்திருக்கிறார், மறுத்துச் சொன்ன பிறகும் செய்தி அனுப்புகிறார். பிரியா தேதி மற்றும் எண்களுடன் அனைத்துச் செய்திகளையும் சேமித்து, நேரங்களைக் குறித்து வைத்து, அலுவலக பாதுகாப்பு ஊழியர்களிடம் தெரிவித்து, சான்றுகளுடன் போலீஸில் புகார் அளிக்கிறார்.',
          actionsEn: [
            'Tell the person clearly and once (preferably in writing) to stop contacting you — keep proof of delivery and do not argue further.',
            'Block and report on the app, tighten privacy settings, turn off location sharing to strangers, and save evidence to cloud/email backup before blocking if safe.',
            'If there is physical threat or intrusion, call 112 or 100 and file a written complaint.',
            'To exercise data rights, contact the company\'s Grievance Officer (listed on their website) and escalate to the Data Protection Board if unresolved.',
          ],
          actionsTa: [
            'தொடர்பு கொள்ள வேண்டாம் என்று தெளிவாகக் கூறுங்கள் (முடிந்தால் எழுத்தாக); ஆதாரத்தைச் சேமித்து, அதன்பிறகு விவாதத்தில் ஈடுபட வேண்டாம்.',
            'ஆப்பில் தடுத்து (Block) புகார் அளிக்கவும், தனியுரிமை அமைப்புகளைக் கடுமையாக்கவும், அயல்நபர்களிடமிருந்து இருப்பிடப் பகிர்வை முடக்கவும்.',
            'உடல் ரீதியான அச்சுறுத்தல் அல்லது குடியிருப்பில் ஊடுருவல் இருந்தால் 112 அல்லது 100 அழைத்து எழுத்துப்பூர்வ புகார் செய்யவும்.',
            'தரவு உரிமைகளுக்கு நிறுவனத்தின் Grievance Officer-ஐத் தொடர்பு கொள்ளுங்கள்; தீர்க்கப்படாவிட்டால் Data Protection Board-க்குப் புகார் அனுப்பலாம்.',
          ],
          precautionsEn: [
            'Do not delete threatening messages, call logs or emails — screenshots and exported chats preserve evidence.',
            'Do not confront a stalker alone or go to meet them to "settle" the issue.',
            'Be careful sharing OTPs, Aadhaar numbers, live location or workplace details on public social media.',
          ],
          precautionsTa: [
            'அச்சுறுத்தும் செய்திகள், அழைப்புப் பதிவுகள் அல்லது மின்னஞ்சல்களை நீக்க வேண்டாம் — திரைக்காட்சிகள் சான்றாகும்.',
            'ஒருவரைத் தானாகச் சென்று சந்திக்க வேண்டாம் அல்லது பிரச்சினையைச் "சரிசெய்ய" தனியே சந்திக்கச் செல்ல வேண்டாம்.',
            'பொது சமூக ஊடகத்தில் OTP, ஆதார் எண், நேரடி இருப்பிடம் அல்லது அலுவலக விவரங்களைப் பகிர்வதில் எச்சரிக்கையாக இருங்கள்.',
          ],
          references: [SeedRefs.indiacode, SeedRefs.mha, SeedRefs.certIn],
          keywordsEn: 'privacy, stalking, harassment, DPDP, personal data, hidden camera, voyeurism, follow, location',
          keywordsTa: 'தனியுரிமை, துரத்துதல், சீரழிவு, தரவு பாதுகாப்பு, மறைக்கமரா, அச்சுறுத்தல், இருப்பிடம்',
        ),
        buildTopicRow(
          categoryId: 1,
          slug: 'free_legal_aid_and_rights_body',
          titleEn: 'Free Legal Aid and Human Rights Complaints',
          titleTa: 'இலவச சட்ட உதவி மற்றும் மனித உரிமை புகார்கள்',
          summaryEn:
              'Article 39A of the Constitution directs the State to ensure equal justice and free legal aid so that no citizen is denied access to justice because of economic or other disability. NALSA, State Legal Services Authorities and District Legal Services Authorities (DLSAs) provide free advocates and legal assistance to eligible people. You can also complain to the National or State Human Rights Commissions about police excesses or violation of fundamental rights.',
          summaryTa:
              'அரசியலமைப்புச் சட்டத்தின் பிரிவு 39A, பொருளாதார அல்லது வேறு பிரச்சினை காரணமாக எந்தக் குடிமகனும் நீதி பெறுவதைத் தடுக்கக்கூடாது என்றும், இலவச சட்ட உதவி வழங்க வேண்டும் என்றும் அரசுக்கு உத்தரவு பிறப்பிக்கிறது. NALSA, மாநில சட்ட சேவைகள் ஆணையங்கள் மற்றும் மாவட்ட சட்ட சேவைகள் ஆணையங்கள் (DLSA) தகுதியுடையோருக்கு இலவச வழக்கறிஞர்களையும் சட்ட உதவியையும் வழங்குகின்றன. காவல் துறை மீறல்கள் அல்லது அடிப்படை உரிமை மீறல்கள் குறித்து தேசிய/மாநில மனித உரிமைகள் ஆணையத்திலும் புகார் அளிக்கலாம்.',
          rightsEn: [
            'Right to free legal services and representation for women, children, Scheduled Castes/Scheduled Tribes, persons with disabilities, victims of trafficking, disaster victims and persons below specified income limits.',
            'Right to free legal counsel before Lok Adalats (settlement forums that resolve disputes without court fees and are final and binding).',
            'Right to approach NHRC or State Human Rights Commission online or by post (generally within one year of the incident) free of charge.',
            'Right to legal literacy and advice through Legal Services Clinics in courts, law colleges and jails.',
          ],
          rightsTa: [
            'பெண்கள், குழந்தைகள், பட்டியல் சாதி/பழங்குடி மக்கள், மாற்றுத்திறனாளிகள், மீறப்பட்ட மனித கடத்தல் பாதிக்கப்பட்டவர்கள், பேரிடர் பாதிக்கப்பட்டவர்கள் மற்றும் குறிப்பிட்ட வருமான வரம்பிற்கு உட்பட்டோருக்கு இலவச சட்ட சேவை உரிமை.',
            'லோக் அதாலட்களில் இலவச சட்ட ஆலோசனை மற்றும் கோர்ட்டு கட்டணமின்றி விவாதங்களைத் தீர்ப்பதற்கான உரிமை.',
            'தேசிய அல்லது மாநில மனித உரிமைகள் ஆணையத்தில் இலவசமாக இணையத்திலோ அஞ்சல் மூலமோ புகார் அளிக்கும் உரிமை.',
            'நீதிமன்றங்கள், சட்டக் கல்லூரிகள் மற்றும் சிறைகளில் செயல்படும் Legal Services Clinics வழியாக சட்ட அறிவு மற்றும் ஆலோசனை பெறும் உரிமை.',
          ],
          exampleEn:
              'Kavita wants to contest an unlawful dismissal and file a domestic violence case, but she has lost her job and cannot afford an advocate. She visits the District Legal Services Authority (DLSA) office in the District Court complex with her income proof and case papers and is assigned a panel lawyer free of charge.',
          exampleTa:
              'கவிதா தன் கேவலமான பணிநீக்கத்தைச் சவால் செய்யவும் குடும்ப வன்கொடுமை வழக்கு தொடரவும் விரும்புகிறார், ஆனால் வேலை இழந்துள்ளார். மாவட்ட நீதிமன்ற வளாகத்தில் உள்ள மாவட்ட சட்ட சேவைகள் ஆணையம் (DLSA) அலுவலகத்திற்கு வருமானச் சான்று மற்றும் வழக்கு ஆவணங்களுடன் சென்று இலவச வழக்கறிஞரைப் பெறுகிறார்.',
          actionsEn: [
            'Visit the DLSA office in your District Court or the State Legal Services Authority website, or call NALSA toll-free helpline 15100 for guidance.',
            'Carry proof of identity, income certificate (if applicable for category-based aid) and all case-related documents.',
            'For human rights violations by public servants, file a complaint on the NHRC online portal or State Human Rights Commission portal with dates and supporting records.',
            'Attend the National Lok Adalat (held periodically) for eligible compoundable or settlement-friendly disputes.',
          ],
          actionsTa: [
            'மாவட்ட நீதிமன்றத்திலுள்ள DLSA அலுவலகத்தைச் சந்திக்கவும் அல்லது NALSA இலவச உதவி எண் 15100-ஐ அழைக்கவும்.',
            'அடையாளச் சான்று, வருமானச் சான்றிதழ் (தகுதிக்கு வழங்குவதாக இருந்தால்) மற்றும் வழக்கு சம்பந்தப்பட்ட அனைத்து ஆவணங்களையும் எடுத்துச் செல்லவும்.',
            'பொது ஊழியர்கள் செய்யும் மனித உரிமை மீறலுக்கு NHRC இணையதளத்தில் அல்லது மாநில மனித உரிமைகள் ஆணையத்தில் தேதிகள் மற்றும் ஆவணங்களுடன் புகார் பதிவு செய்யவும்.',
            'தேசிய லோக் அதாலட் நாட்களில் பொருந்தும் விவாதங்களுக்கு வழக்கறிஞர் உதவியுடன் பங்கேற்கவும்.',
          ],
          precautionsEn: [
            'Free legal aid means government-paid panel lawyers; you never have to pay the panel advocate a separate bribe or fee.',
            'Keep copies of everything you hand over to your lawyer, and ask for a status update before court dates.',
            'Lok Adalat awards cannot be appealed — understand and agree to terms willingly before signing.',
          ],
          precautionsTa: [
            'இலவச சட்ட உதவியில் அரசு ஊதியம் பெறும் பேனல் வழக்கறிஞருக்கு தனியாக லஞ்சம் அல்லது கட்டணம் செலுத்தத் தேவையில்லை.',
            'வழக்கறிஞரிடம் கொடுக்கும் ஒவ்வொரு ஆவணத்தின் நகலையும் வைத்திருங்கள்; நீதிமன்றத் தேதிகளுக்கு முன் நிலையைக் கேளுங்கள்.',
            'லோக் அதாலட் தீர்ப்புகளுக்கு மேல்முறையீடு செய்ய முடியாது — ஒப்புக்கொள்ளும் முன் விதிமுறைகளைப் புரிந்து கொள்ளுங்கள்.',
          ],
          references: [SeedRefs.nalsa, SeedRefs.nhrc, SeedRefs.indiacode],
          keywordsEn: 'free legal aid, NALSA, DLSA, lawyer, Lok Adalat, human rights, NHRC, 15100, legal advice',
          keywordsTa: 'இலவச சட்ட உதவி, நால்சா, மனித உரிமை, லோக் அதாலட், வழக்கறிஞர், நீதிமன்றம், 15100',
        ),
      ];
}
