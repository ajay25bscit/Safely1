import 'seed_helpers.dart';

abstract final class SeedQuizB {
  static List<Map<String, Object?>> get items => [
        // Category 6 Cyber (5)
        buildQuestionRow(
          categoryId: 6,
          slug: 'q_cyber_1930',
          questionEn: 'If you lose money in a UPI or online financial fraud, what should you do first?',
          questionTa: 'UPI அல்லது ஆன்லைன் பண மோசடியில் பணம் இழந்தால் முதலில் என்ன செய்ய வேண்டும்?',
          optionsEn: [
            'Wait for 2 days and see',
            'Call 1930 immediately and also inform your bank',
            'Post only on social media',
            'Send more money to recover it',
          ],
          optionsTa: [
            '2 நாட்கள் காத்திருந்து பார்க்க வேண்டும்',
            'உடனே 1930 அழைத்து வங்கிக்கும் தெரிவிக்க வேண்டும்',
            'சமூக ஊடகத்தில் மட்டும் பதிவிட வேண்டும்',
            'மீட்க மேலும் பணம் அனுப்ப வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Call 1930 immediately (golden hour), inform bank, then file full complaint on cybercrime.gov.in.',
          explanationTa:
              'உடனே 1930 அழைக்கவும் (தங்க நேரம்), வங்கிக்கு தெரிவிக்கவும், பின்னர் cybercrime.gov.in-ல் முழு புகார் பதிவு செய்யவும்.',
        ),
        buildQuestionRow(
          categoryId: 6,
          slug: 'q_cyber_qr_pin',
          questionEn: 'To receive money in UPI, do you need to enter your PIN or scan a QR and enter PIN?',
          questionTa: 'UPI-ல் பணம் பெற, PIN உள்ளிட வேண்டுமா அல்லது QR ஸ்கேன் செய்து PIN உள்ளிட வேண்டுமா?',
          optionsEn: [
            'Yes, always enter PIN to receive',
            'No, entering PIN/approving collect request can debit money',
            'Only at midnight',
            'Only if sender asks',
          ],
          optionsTa: [
            'ஆம், பெற எப்போதும் PIN உள்ளிட வேண்டும்',
            'இல்லை, PIN உள்ளிடுவது/collect request அனுமதிப்பது பணத்தை கழிக்கலாம்',
            'நள்ளிரவில் மட்டும்',
            'அனுப்புநர் கேட்டால் மட்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'PIN is used to authorize sending money. Receiving money does not require entering your UPI PIN.',
          explanationTa:
              'PIN பணம் அனுப்ப அனுமதி அளிக்க பயன்படுகிறது. பணம் பெற UPI PIN உள்ளிட தேவையில்லை.',
        ),
        buildQuestionRow(
          categoryId: 6,
          slug: 'q_cyber_otp',
          questionEn: 'A caller says they are from bank support and asks for OTP. What is correct?',
          questionTa: 'வங்கி ஆதரவு என்று கூறி அழைப்பவர் OTP கேட்கிறார். சரியானது எது?',
          optionsEn: [
            'Share OTP if they know my name',
            'Never share OTP, PIN, CVV, or passwords',
            'Share OTP only on WhatsApp',
            'Share OTP but change it later',
          ],
          optionsTa: [
            'என் பெயர் தெரிந்தால் OTP பகிரலாம்',
            'OTP, PIN, CVV, கடவுச்சொல் எதையும் பகிரக்கூடாது',
            'WhatsApp-ல் மட்டும் OTP பகிரலாம்',
            'OTP பகிர்ந்து பிறகு மாற்றலாம்',
          ],
          correctIndex: 1,
          explanationEn:
              'Banks/police never ask for OTP, PIN, CVV, or passwords. Never share them.',
          explanationTa:
              'வங்கி/போலீஸ் OTP, PIN, CVV, கடவுச்சொல் கேட்க மாட்டார்கள். எப்போதும் பகிர வேண்டாம்.',
        ),
        buildQuestionRow(
          categoryId: 6,
          slug: 'q_cyber_whatsapp_code',
          questionEn: 'Someone asks you to forward a 6-digit code you received by SMS. What is safest?',
          questionTa: 'SMS-ல் வந்த 6 இலக்க குறியீட்டை forward செய்யச் சொல்கிறார்கள். பாதுகாப்பானது எது?',
          optionsEn: [
            'Forward it quickly',
            'Do not share it; it may be your account verification code',
            'Post it in a group to check',
            'Read it aloud on a call',
          ],
          optionsTa: [
            'விரைவாக forward செய்ய வேண்டும்',
            'பகிர வேண்டாம்; அது உங்கள் கணக்கு சரிபார்ப்பு குறியீடாக இருக்கலாம்',
            'குழுவில் போட்டு சரிபார்க்க வேண்டும்',
            'அழைப்பில் படித்து சொல்ல வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Verification codes are for your login only. Sharing them can let attackers take over WhatsApp/accounts.',
          explanationTa:
              'சரிபார்ப்பு குறியீடுகள் உங்கள் login-க்கு மட்டுமே. பகிர்ந்தால் கணக்கு கைப்பற்றப்படலாம்.',
        ),
        buildQuestionRow(
          categoryId: 6,
          slug: 'q_cyber_loan_app',
          questionEn: 'A loan app asks for contacts/gallery access and threatens to message your family. What should you do?',
          questionTa: 'ஒரு கடன் ஆப் contacts/gallery அணுகல் கேட்டு குடும்பத்துக்கு செய்தி அனுப்புவோம் என மிரட்டுகிறது. என்ன செய்ய வேண்டும்?',
          optionsEn: [
            'Give all permissions and pay anything',
            'Preserve evidence, stop paying blackmail, report to cybercrime/RBI/bank channels as applicable',
            'Send private photos',
            'Ignore all evidence and delete everything first',
          ],
          optionsTa: [
            'அனைத்து அனுமதிகளையும் கொடுத்து கேட்டதை செலுத்த வேண்டும்',
            'சான்றுகளை சேமித்து, மிரட்டலுக்கு பணம் கொடுக்காமல், பொருந்தும் சைபர்/RBI/வங்கி வழிகளில் புகார் செய்ய வேண்டும்',
            'தனிப்பட்ட புகைப்படங்களை அனுப்ப வேண்டும்',
            'முதலில் எல்லா சான்றுகளையும் நீக்க வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Do not give blackmail money. Save evidence, inform family, and report to cybercrime portal/police and RBI channels where applicable.',
          explanationTa:
              'மிரட்டலுக்கு பணம் கொடுக்க வேண்டாம். சான்று சேமித்து குடும்பத்துக்கு எச்சரித்து, cybercrime/police மற்றும் பொருந்தும் RBI வழிகளில் புகார் செய்யவும்.',
        ),

        // Category 7 Public (5)
        buildQuestionRow(
          categoryId: 7,
          slug: 'q_public_rail_madad',
          questionEn: 'Which official railway channel can passengers use for help/complaints like Rail Madad?',
          questionTa: 'Rail Madad போன்ற உதவி/புகார்களுக்கு பயணிகள் பயன்படுத்தும் அதிகாரப்பூர்வ ரயில்வே வழி எது?',
          optionsEn: ['139 / Rail Madad', '1915', '14567', '1906'],
          optionsTa: ['139 / Rail Madad', '1915', '14567', '1906'],
          correctIndex: 0,
          explanationEn:
              'Railway passengers can use 139 and Rail Madad for assistance and grievances.',
          explanationTa:
              'ரயில் பயணிகள் உதவி மற்றும் புகார்களுக்கு 139 மற்றும் Rail Madad-ஐ பயன்படுத்தலாம்.',
        ),
        buildQuestionRow(
          categoryId: 7,
          slug: 'q_public_section_163',
          questionEn: 'Section 163 BNSS orders are usually:',
          questionTa: 'BNSS பிரிவு 163 உத்தரவுகள் பொதுவாக:',
          optionsEn: [
            'Secret and permanent forever',
            'Written preventive orders for specific situations/areas, with legal limits',
            'Only for social media posts',
            'Issued by private companies',
          ],
          optionsTa: [
            'ரகசியமானவை மற்றும் எப்போதும் நிரந்தரம்',
            'குறிப்பிட்ட சூழல்/பகுதிக்கான எழுத்துப்பூர்வ தடுப்பு உத்தரவுகள், சட்ட வரம்புகளுடன்',
            'சமூக ஊடக பதிவுகளுக்கு மட்டும்',
            'தனியார் நிறுவனங்கள் வழங்கும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Section 163 BNSS is a preventive written order with reasons and legal time limits; it is not a permanent blanket ban.',
          explanationTa:
              'பிரிவு 163 BNSS காரணங்களுடன் கூடிய எழுத்துப்பூர்வ தடுப்பு உத்தரவு; சட்ட கால வரம்புகள் உண்டு; நிரந்தர பொதுத் தடை அல்ல.',
        ),
        buildQuestionRow(
          categoryId: 7,
          slug: 'q_public_stampede',
          questionEn: 'If caught in a dense moving crowd, what is a safer action?',
          questionTa: 'அடர்ந்த நகரும் கூட்டத்தில் சிக்கினால் பாதுகாப்பான நடவடிக்கை எது?',
          optionsEn: [
            'Bend down to pick up shoes immediately',
            'Push against the crowd flow hard',
            'Keep arms up for breathing space and move diagonally toward edge/exit',
            'Stop suddenly for a selfie',
          ],
          optionsTa: [
            'உடனே செருப்பை எடுக்க குனிய வேண்டும்',
            'கூட்ட ஓட்டத்திற்கு எதிராக பலமாக தள்ள வேண்டும்',
            'மூச்சுக்கு இடம் கிடைக்க கைகளை முன் வைத்து, விளிம்பு/வெளியேறும் வழிக்கு கோணமாக நகர வேண்டும்',
            'செல்ஃபிக்காக திடீரென நிற்க வேண்டும்',
          ],
          correctIndex: 2,
          explanationEn:
              'Protect breathing space and move diagonally toward the edge/exit. Do not bend down or move against dense flow.',
          explanationTa:
              'மூச்சிட இடம் பாதுகாத்து விளிம்பு/வெளியேறும் வழிக்கு கோணமாக நகருங்கள். குனியவோ அடர்ந்த ஓட்டத்திற்கு எதிராக செல்லவோ வேண்டாம்.',
        ),
        buildQuestionRow(
          categoryId: 7,
          slug: 'q_public_ragging_helpline',
          questionEn: 'What is the UGC anti-ragging helpline number?',
          questionTa: 'UGC ராக்கிங் எதிர்ப்பு உதவி எண் எது?',
          optionsEn: ['1800-180-5522', '1930', '1091', '155260'],
          optionsTa: ['1800-180-5522', '1930', '1091', '155260'],
          correctIndex: 0,
          explanationEn:
              'UGC anti-ragging helpline is 1800-180-5522 and complaints can also be made on antiragging.in.',
          explanationTa:
              'UGC anti-ragging உதவி எண் 1800-180-5522. antiragging.in-லும் புகார் செய்யலாம்.',
        ),
        buildQuestionRow(
          categoryId: 7,
          slug: 'q_public_unattended_bag',
          questionEn: 'You see an unattended bag in a bus stand. What should you do?',
          questionTa: 'பேருந்து நிலையத்தில் யாருமற்ற பையை பார்க்கிறீர்கள். என்ன செய்ய வேண்டும்?',
          optionsEn: [
            'Open it to check valuables',
            'Carry it home',
            'Do not touch it; move away and inform police/security',
            'Ignore and sit next to it',
          ],
          optionsTa: [
            'விலைமதிப்பு பொருட்கள் உள்ளதா என திறக்க வேண்டும்',
            'வீட்டிற்கு எடுத்துச் செல்ல வேண்டும்',
            'தொடாமல் விலகி போலீஸ்/பாதுகாப்பு ஊழியரிடம் தெரிவிக்க வேண்டும்',
            'புறக்கணித்து அதன் அருகே உட்கார வேண்டும்',
          ],
          correctIndex: 2,
          explanationEn:
              'Do not touch suspicious unattended objects. Inform authorities and keep distance.',
          explanationTa:
              'சந்தேகமான யாருமற்ற பொருட்களை தொட வேண்டாம். தூரம் விலகி அதிகாரிகளிடம் தெரிவிக்கவும்.',
        ),

        // Category 8 Consumer (5)
        buildQuestionRow(
          categoryId: 8,
          slug: 'q_consumer_1915',
          questionEn: 'Which is the National Consumer Helpline number in India?',
          questionTa: 'இந்தியாவின் தேசிய நுகர்வோர் உதவி எண் எது?',
          optionsEn: ['1915', '112', '1098', '14567'],
          optionsTa: ['1915', '112', '1098', '14567'],
          correctIndex: 0,
          explanationEn:
              'National Consumer Helpline is 1915 (and consumerhelpline.gov.in).',
          explanationTa:
              'தேசிய நுகர்வோர் உதவி எண் 1915 (மேலும் consumerhelpline.gov.in).',
        ),
        buildQuestionRow(
          categoryId: 8,
          slug: 'q_consumer_invoice',
          questionEn: 'What is the most important proof when filing a consumer complaint for a defective product?',
          questionTa: 'குறைபாடுள்ள பொருளுக்கான நுகர்வோர் புகாரில் மிக முக்கியமான ஆதாரம் எது?',
          optionsEn: [
            'Only a verbal story',
            'Invoice/bill and evidence of defect/communication',
            'A random screenshot with no details',
            'Nothing is needed',
          ],
          optionsTa: [
            'வாய்மொழி கதை மட்டும்',
            'பில்/இன்வாய்ஸ் மற்றும் குறைபாடு/தொடர்பு ஆதாரம்',
            'விவரமில்லாத சீரற்ற screenshot மட்டும்',
            'எதுவும் தேவையில்லை',
          ],
          correctIndex: 1,
          explanationEn:
              'Keep invoice, order details, photos/videos of defect, warranty, and communication records.',
          explanationTa:
              'இன்வாய்ஸ், ஆர்டர் விவரம், குறைபாடு புகைப்படம்/வீடியோ, உத்தரவாதம், தொடர்பு பதிவுகள் வைத்திருங்கள்.',
        ),
        buildQuestionRow(
          categoryId: 8,
          slug: 'q_consumer_mrp',
          questionEn: 'Can a shop legally charge above MRP (inclusive of taxes) for a packaged product?',
          questionTa: 'பொதியப்பட்ட பொருளுக்கு MRP-க்கு மேல் (வரி உட்பட) கடை சட்டப்படி வசூலிக்கலாமா?',
          optionsEn: [
            'Yes, always',
            'No, charging above MRP is not allowed',
            'Only for tourists',
            'Only online',
          ],
          optionsTa: [
            'ஆம், எப்போதும்',
            'இல்லை, MRP-க்கு மேல் வசூலிப்பது அனுமதிக்கப்படாது',
            'சுற்றுலாப் பயணிகளுக்கு மட்டும்',
            'ஆன்லைனில் மட்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Packaged goods must not be sold above MRP. Keep bill and report overcharging.',
          explanationTa:
              'பொதியப்பட்ட பொருட்களை MRP-க்கு மேல் விற்கக்கூடாது. பில் வைத்திருந்து அதிக வசூலை புகார் செய்யவும்.',
        ),
        buildQuestionRow(
          categoryId: 8,
          slug: 'q_consumer_dark_pattern',
          questionEn: 'A website adds hidden charges at the final payment page. This is closest to:',
          questionTa: 'இறுதி கட்டணப் பக்கத்தில் மறைமுக கட்டணங்கள் சேர்க்கப்படுவது எதற்கு அருகில் உள்ளது?',
          optionsEn: [
            'A fair discount',
            'A dark pattern/drip pricing practice',
            'A legal tax refund',
            'A bank KYC update',
          ],
          optionsTa: [
            'நியாயமான தள்ளுபடி',
            'Dark pattern / drip pricing நடைமுறை',
            'சட்டபூர்வ வரி திரும்பப் பெறுதல்',
            'வங்கி KYC புதுப்பிப்பு',
          ],
          correctIndex: 1,
          explanationEn:
              'Hidden last-minute charges are a deceptive dark-pattern style practice (drip pricing).',
          explanationTa:
              'கடைசி நேர மறைமுக கட்டணங்கள் ஏமாற்றும் dark pattern (drip pricing) நடைமுறையாகும்.',
        ),
        buildQuestionRow(
          categoryId: 8,
          slug: 'q_consumer_ombudsman',
          questionEn: 'For a bank service complaint unresolved after approaching the bank, where can you escalate for free?',
          questionTa: 'வங்கியில் புகார் அளித்தும் தீர்வு கிடைக்கவில்லை என்றால், இலவசமாக எங்கே escalete செய்யலாம்?',
          optionsEn: [
            'RBI Integrated Ombudsman (CMS)',
            'Random social media influencer',
            'Unknown recovery agent',
            'No option exists',
          ],
          optionsTa: [
            'RBI Integrated Ombudsman (CMS)',
            'சீரற்ற சமூக ஊடக influencer',
            'தெரியாத recovery agent',
            'வழி இல்லை',
          ],
          correctIndex: 0,
          explanationEn:
              'RBI Integrated Ombudsman (cms.rbi.org.in) handles eligible banking complaints after bank grievance step.',
          explanationTa:
              'வங்கி புகார் படிக்குப் பிறகு தகுதியான வழக்குகளை RBI Integrated Ombudsman (cms.rbi.org.in) கையாளுகிறது.',
        ),

        // Category 9 Road (5)
        buildQuestionRow(
          categoryId: 9,
          slug: 'q_road_helmet',
          questionEn: 'Why is wearing a proper helmet important for two-wheeler riders?',
          questionTa: 'இருசக்கர வாகன ஓட்டுநர்கள் சரியான ஹெல்மெட் அணிவது ஏன் முக்கியம்?',
          optionsEn: [
            'Only to avoid challan',
            'It protects the head and reduces fatal injury risk',
            'It improves fuel only',
            'It is optional on highways',
          ],
          optionsTa: [
            'அபராதத்தை தவிர்க்க மட்டும்',
            'தலையை பாதுகாத்து உயிராபத்தான காய ஆபத்தை குறைக்கிறது',
            'எரிபொருள் மட்டும் மேம்படும்',
            'நெடுஞ்சாலையில் விருப்பம்',
          ],
          correctIndex: 1,
          explanationEn:
              'Helmets reduce head injury and death risk. They are also legally required under MV rules.',
          explanationTa:
              'ஹெல்மெட் தலைக்காயம் மற்றும் உயிரிழப்பு ஆபத்தை குறைக்கிறது. MV விதிகளின் கீழ் இது சட்டப்பூர்வமாகவும் அவசியம்.',
        ),
        buildQuestionRow(
          categoryId: 9,
          slug: 'q_road_drunk_limit',
          questionEn: 'Driving after alcohol consumption above legal limit is:',
          questionTa: 'சட்ட வரம்பை மீறி மது அருந்தி வாகனம் ஓட்டுவது:',
          optionsEn: [
            'A serious offence under Motor Vehicles Act',
            'Allowed if road is empty',
            'Allowed for short distance',
            'Only a social issue, not legal',
          ],
          optionsTa: [
            'மோட்டார் வாகன சட்டத்தின் கீழ் கடுமையான குற்றம்',
            'சாலை காலியாக இருந்தால் அனுமதி',
            'குறுகிய தூரத்திற்கு அனுமதி',
            'சமூக பிரச்சினை மட்டுமே, சட்டம் இல்லை',
          ],
          correctIndex: 0,
          explanationEn:
              'Drunk driving is punishable under MV Act (Section 185) and can cause crashes and criminal liability.',
          explanationTa:
              'மது ஓட்டம் MV சட்டம் (பிரிவு 185) கீழ் தண்டிக்கப்படும்; விபத்து மற்றும் குற்றப் பொறுப்பை ஏற்படுத்தும்.',
        ),
        buildQuestionRow(
          categoryId: 9,
          slug: 'q_road_good_samaritan',
          questionEn: 'A Good Samaritan who helps an accident victim in good faith:',
          questionTa: 'நல்லெண்ணத்துடன் விபத்து பாதிக்கப்பட்டவருக்கு உதவும் நல்ல சமாரியன்:',
          optionsEn: [
            'Must be arrested automatically',
            'Is protected from unnecessary harassment/civil-criminal liability under MV Act guidelines',
            'Must pay hospital bill first',
            'Cannot call 112',
          ],
          optionsTa: [
            'தானாக கைது செய்யப்பட வேண்டும்',
            'MV சட்ட வழிகாட்டுதல்களின்படி தேவையற்ற தொல்லை/பொறுப்பிலிருந்து பாதுகாக்கப்படுகிறார்',
            'முதலில் மருத்துவமனை பில் கட்ட வேண்டும்',
            '112 அழைக்க முடியாது',
          ],
          correctIndex: 1,
          explanationEn:
              'Good Samaritans are protected and should not be forced to disclose identity or face unnecessary harassment.',
          explanationTa:
              'நல்ல சமாரியர்கள் பாதுகாக்கப்படுகிறார்கள்; அடையாளம் கட்டாயமாக வெளிப்படுத்தப்படவோ தேவையற்ற தொல்லை ஏற்படவோ கூடாது.',
        ),
        buildQuestionRow(
          categoryId: 9,
          slug: 'q_road_challan',
          questionEn: 'Where should you verify an e-challan safely?',
          questionTa: 'e-challan-ஐ பாதுகாப்பாக எங்கே சரிபார்க்க வேண்டும்?',
          optionsEn: [
            'Random SMS link from unknown number',
            'Official government portal like echallan.parivahan.gov.in',
            'Any WhatsApp forward',
            'By paying cash to stranger',
          ],
          optionsTa: [
            'தெரியாத எண்ணிலிருந்து வந்த சீரற்ற SMS link',
            'echallan.parivahan.gov.in போன்ற அதிகாரப்பூர்வ அரசு தளம்',
            'எந்த WhatsApp forward',
            'அந்நியருக்கு ரொக்கம் கொடுத்து',
          ],
          correctIndex: 1,
          explanationEn:
              'Use official government portals/apps for challan verification/payment. Avoid phishing links.',
          explanationTa:
              'அபராத சரிபார்ப்பு/கட்டணத்திற்கு அதிகாரப்பூர்வ அரசு தளம்/ஆப் பயன்படுத்துங்கள். ஃபிஷிங் link-களை தவிர்க்கவும்.',
        ),
        buildQuestionRow(
          categoryId: 9,
          slug: 'q_road_accident_claim',
          questionEn: 'After a road accident, which documents are useful for insurance/MACT claim?',
          questionTa: 'சாலை விபத்துக்குப் பிறகு காப்பீடு/MACT கோரிக்கைக்கு பயனுள்ள ஆவணங்கள் எவை?',
          optionsEn: [
            'FIR/accident report, medical records, photos, insurance and vehicle documents',
            'Only social media likes',
            'No documents needed',
            'Only verbal promise',
          ],
          optionsTa: [
            'FIR/விபத்து அறிக்கை, மருத்துவ பதிவுகள், புகைப்படங்கள், காப்பீடு மற்றும் வாகன ஆவணங்கள்',
            'சமூக ஊடக likes மட்டும்',
            'ஆவணங்கள் தேவையில்லை',
            'வாய்மொழி வாக்குறுதி மட்டும்',
          ],
          correctIndex: 0,
          explanationEn:
              'FIR/accident records, medical bills, MLC/discharge summary, photos, and policy/vehicle documents support claims.',
          explanationTa:
              'FIR/விபத்து பதிவுகள், மருத்துவ பில்கள், MLC/discharge summary, புகைப்படங்கள், பாலிசி/வாகன ஆவணங்கள் கோரிக்கைக்கு உதவும்.',
        ),

        // Category 10 Emergency (5)
        buildQuestionRow(
          categoryId: 10,
          slug: 'q_emergency_112',
          questionEn: 'What is India\'s single emergency number that connects to emergency services in many regions?',
          questionTa: 'இந்தியாவில் பல பகுதிகளில் அவசர சேவைகளுடன் இணைக்கும் ஒருங்கிணைந்த அவசர எண் எது?',
          optionsEn: ['112', '1915', '14567', '1363'],
          optionsTa: ['112', '1915', '14567', '1363'],
          correctIndex: 0,
          explanationEn:
              '112 is India\'s single emergency number (ERSS) for police/fire/ambulance support.',
          explanationTa:
              '112 இந்தியாவின் ஒருங்கிணைந்த அவசர எண் (ERSS); போலீஸ்/தீயணைப்பு/ஆம்புலன்ஸ் உதவிக்கு பயன்படும்.',
        ),
        buildQuestionRow(
          categoryId: 10,
          slug: 'q_emergency_call_info',
          questionEn: 'When calling 112, what should you say first?',
          questionTa: '112-ஐ அழைக்கும் போது முதலில் என்ன சொல்ல வேண்டும்?',
          optionsEn: [
            'Only your favourite colour',
            'What happened and exact location/landmark',
            'Hang up immediately',
            'Argue with operator',
          ],
          optionsTa: [
            'உங்கள் பிடித்த நிறம் மட்டும்',
            'என்ன நடந்தது மற்றும் சரியான இடம்/அடையாளம்',
            'உடனே அழைப்பை துண்டிக்க வேண்டும்',
            'ஆபரேட்டருடன் வாதிட வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Give what happened, where, who needs help, and whether danger is ongoing. Clear location is critical.',
          explanationTa:
              'என்ன நடந்தது, எங்கே, யாருக்கு உதவி வேண்டும், ஆபத்து தொடர்கிறதா என்பதை சொல்லுங்கள். தெளிவான இடம் மிக முக்கியம்.',
        ),
        buildQuestionRow(
          categoryId: 10,
          slug: 'q_emergency_burn',
          questionEn: 'For a minor burn, which immediate step is recommended?',
          questionTa: 'சிறிய தீக்காயத்திற்கு உடனடி பரிந்துரைக்கப்பட்ட நடவடிக்கை எது?',
          optionsEn: [
            'Apply toothpaste/oil',
            'Cool under clean running cool water for several minutes',
            'Break blisters immediately',
            'Cover tightly with dirty cloth',
          ],
          optionsTa: [
            'பற்பசை/எண்ணெய் தடவ வேண்டும்',
            'சுத்தமான ஓடும் குளிர்ந்த நீரில் சில நிமிடங்கள் குளிர்விக்க வேண்டும்',
            'கொப்புளங்களை உடனே உடைக்க வேண்டும்',
            'அழுக்கான துணியால் இறுக்கமாக மூட வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Cool burns under clean running cool water. Do not apply toothpaste/oil or break blisters.',
          explanationTa:
              'தீக்காயத்தை சுத்தமான ஓடும் குளிர்ந்த நீரில் குளிர்விக்கவும். பற்பசை/எண்ணெய் தடவவோ கொப்புளம் உடைக்கவோ வேண்டாம்.',
        ),
        buildQuestionRow(
          categoryId: 10,
          slug: 'q_emergency_gas_leak',
          questionEn: 'If you smell LPG gas leak at home, what should you avoid?',
          questionTa: 'வீட்டில் LPG எரிவாயு கசிவு வாசனை வந்தால் என்ன செய்யக் கூடாது?',
          optionsEn: [
            'Opening windows for ventilation',
            'Switching lights/fans or creating sparks',
            'Closing regulator if safe',
            'Moving people outside',
          ],
          optionsTa: [
            'காற்றோட்டத்திற்கு ஜன்னல்கள் திறப்பது',
            'விளக்கு/ஃபேன் போடுவது அல்லது தீப்பொறி உருவாக்குவது',
            'பாதுகாப்பாக இருந்தால் regulator மூடுவது',
            'மக்களை வெளியே அழைத்துச் செல்வது',
          ],
          correctIndex: 1,
          explanationEn:
              'Avoid switches/flames/sparks during gas leak. Ventilate, shut regulator if safe, evacuate, and call for help.',
          explanationTa:
              'வாயு கசிவின் போது ஸ்விட்ச்/தீ/தீப்பொறி தவிர்க்கவும். காற்றோட்டம், பாதுகாப்பாக இருந்தால் regulator மூடுதல், வெளியேற்றம், உதவி அழைப்பு செய்யவும்.',
        ),
        buildQuestionRow(
          categoryId: 10,
          slug: 'q_emergency_disaster_kit',
          questionEn: 'Which item is useful in a basic emergency go-bag?',
          questionTa: 'அடிப்படை அவசர go-bag-ல் பயனுள்ள பொருள் எது?',
          optionsEn: [
            'Water, medicines, torch, copies of important documents',
            'Only decorative items',
            'Expired tablets only',
            'Unknown chemicals',
          ],
          optionsTa: [
            'தண்ணீர், மருந்துகள், டார்ச், முக்கிய ஆவண நகல்கள்',
            'அலங்கார பொருட்கள் மட்டும்',
            'காலாவதியான மாத்திரைகள் மட்டும்',
            'அறியாத ரசாயனங்கள்',
          ],
          correctIndex: 0,
          explanationEn:
              'A go-bag should include essentials: water, food, medicines, torch/power bank, ID copies, and emergency contacts.',
          explanationTa:
              'Go-bag-ல் அத்தியாவசியங்கள் இருக்க வேண்டும்: தண்ணீர், உணவு, மருந்துகள், டார்ச்/பவர் பேங்க், அடையாள நகல்கள், அவசர தொடர்புகள்.',
        ),
      ];
}
