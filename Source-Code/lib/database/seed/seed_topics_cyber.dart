import 'seed_helpers.dart';
import 'seed_references.dart';

abstract final class SeedTopicsCyber {
  static List<Map<String, Object?>> get items => [
        buildTopicRow(
          categoryId: 6,
          slug: 'upi_fraud_and_golden_hour',
          titleEn: 'UPI Fraud and the "Golden Hour": Call 1930 Immediately',
          titleTa: 'UPI மோசடி மற்றும் "தங்க நேரம்": உடனே 1930-ஐ அழைக்கவும்',
          summaryEn:
              'If you lose money through UPI, net banking, debit card or credit card fraud, time is critical. India\'s Citizen Financial Cyber Fraud Reporting and Management System (CFCFRMS) is accessible by calling 1930 — a 24x7 helpline that alerts the bank/merchant/payment gateway and tries to freeze the fraudulent amount before the fraudster withdraws it (the "golden hour" is the first hour after the fraud). After calling 1930, you will get a reference number and must also file the formal complaint on cybercrime.gov.in and inform your bank in writing within 24 hours.',
          summaryTa:
              'UPI, நெட் பேங்கிங், டெபிட் கார்டு அல்லது கிரெடிட் கார்டு மூலம் பணம் போனால் நேரம் மிக முக்கியம். இந்தியாவின் Citizen Financial Cyber Fraud Reporting and Management System-ஐ 1930 என்ற 24x7 இலவச உதவி எண் வழியாக அணுகலாம் — இது வங்கி/கட்டண வலையமைப்புகளை உடனே எச்சரித்து மோசடிப் பணத்தை முடக்க முயற்சிக்கும் ("தங்க நேரம்" என்பது மோசடிக்குப் பிறகான முதல் ஒரு மணி நேரம்). 1930-ஐ அழைத்து குறியீட்டு எண் (acknowledgement ID) பெற்ற பிறகு cybercrime.gov.in-லும் 24 மணி நேரத்திற்குள் புகார் தாக்கல் செய்ய வேண்டும் மற்றும் வங்கிக்கு எழுத்தாகத் தெரிவிக்க வேண்டும்.',
          rightsEn: [
            'Right to lodge a financial cyber fraud complaint via 1930 without going to a police station first.',
            'Right under RBI Customer Protection Policy to zero or limited liability in unauthorised electronic banking transactions — zero liability if the loss is caused by a third party and reported to the bank within 3 working days and you have no negligence; limited liability (up to transaction value or capped amounts depending on when reported within 4–7 working days) if you are partly negligent.',
            'Right to reverse credit (shadow reversal) in a disputed transaction as per RBI guidelines (typically within 10 working days of reporting for qualifying unauthorised transactions — banks credit the disputed amount on a suspense basis subject to policy terms).',
            'Right to escalate unresolved banking fraud complaints to the RBI Ombudsman (cms.rbi.org.in) after 30 days.',
          ],
          rightsTa: [
            'முதலில் காவல் நிலையத்திற்குச் செல்லாமல் 1930 மூலம் பண மோசடி புகார் செய்யும் உரிமை.',
            'RBI வாடிக்கையாளர் பாதுகாப்புக் கொள்கை இன் கீழ் அங்கீகாரமில்லாத மின் வங்கிப் பரிவர்த்தனைகளில் பூஜ்ஜிய அல்லது வரையறுக்கப்பட்ட பொறுப்பு உரிமை — உங்கள் தவறில்லாத, மூன்று வேலை நாட்களுக்குள் புகார் செய்த வழக்குகளில் பூஜ்ஜிய பொறுப்பு; உங்கள் அலட்சியமும் இருந்தால் 4–7 வேலை நாட்கள் என்ற நிலையைப் பொறுத்து வரையறுக்கப்பட்ட பொறுப்பு (RBI விதிமுறைகளுக்கு உட்பட்டு).',
            'விதிமுறைகளின்படி சமரசம் பெறும்வரை சந்தேகத்திற்குரிய தொகையை இடைக்காலமாக வரவு வைக்கும் (provisional credit) உரிமை — உங்கள் வங்கியின் பாதுகாப்புக் கொள்கையைப் பார்க்கவும்.',
            '30 நாட்களுக்குள் புகார் தீர்க்கப்படாவிட்டால் RBI Ombudsman (cms.rbi.org.in)-இல் இலவசமாகப் புகார் அளிக்கும் உரிமை.',
          ],
          exampleEn:
              'Vikram gets a call pretending to be a bank executive and unknowingly approves a UPI collect request of Rs. 45,000, thinking he is receiving a KYC refund. Within 15 minutes he realises the debit and calls 1930, obtaining an acknowledgment number. He immediately calls his bank to block the account and files details on cybercrime.gov.in.',
          exampleTa:
              'விக்ரம் வங்கி ஊழியர் போல் அழைக்கும் நபரின் வோசல் விரும்பி தவறுதலாக Rs. 45,000 இன் UPI collect கோரிக்கையை அனுமதிக்கிறார் — பணம் வருகிறது என நினைத்து. 15 நிமிடங்களில் பணம் போனது தெரிந்து உடனே 1930-ஐ அழைத்துக் குறியீட்டு எண் பெறுகிறார். உடனே வங்கியை அழைத்துக் கணக்கைத் தடுத்து cybercrime.gov.in-லும் புகார் அளிக்கிறார்.',
          actionsEn: [
            'Call 1930 FIRST (do not spend 30 minutes searching for the cyber police station address).',
            'Call your bank\'s official customer care number to freeze the account/card/UPI and reset credentials.',
            'Collect exact details: transaction IDs / UTR numbers, date & time, fraudster\'s phone number/UPI ID, bank account details, chat screenshots.',
            'Within 24 hours submit the full complaint with documents on cybercrime.gov.in and keep a printed/signed copy with the acknowledgement number.',
          ],
          actionsTa: [
            'முதலில் 1930-ஐ அழைக்கவும் (சைபர் போலீஸ் நிலைய முகவரி தேடிக் கொண்டு 30 நிமிடங்கள் வீணாக்க வேண்டாம்).',
            'வங்கியின் அதிகாரப்பூர்வ கவுன்சிலர் எண்ணில் அழைத்து கணக்கு/கார்டு/UPI-ஐத் தடுக்கவும்.',
            'தேவையான விவரங்களைச் சேகரிக்கவும்: பரிவர்த்தனை ஐடி (UTR), தேதி & நேரம், மோசடி நபரின் எண்/UPI ஐடி, திரைக்காட்சிகள்.',
            '24 மணி நேரத்திற்குள் cybercrime.gov.in-ல் ஆவணங்களுடன் முழு புகாரைப் பதிவு செய்து ரசீதைச் சேமிக்கவும்.',
          ],
          precautionsEn: [
            'Entering your PIN or scanning a QR code ALWAYS debits money from your account — it never credits money into your account.',
            'Do not share your screen during a call with unknown people ("customer support" asking to install screen share apps is a common scam).',
            'Beware of "recovery agents" on social media promising to recover your lost money for an advance fee — most are secondary scammers.',
          ],
          precautionsTa: [
            'PIN உள்ளிடுவது அல்லது QR கோடு ஸ்கேன் செய்வது எப்போதும் உங்கள் கணக்கிலிருந்து பணத்தைக் கழிக்கும் — பணத்தைச் சேர்க்காது.',
            'அயல்நபர்களுடன் அழைப்பில் திரைப் பகிர்வு ஆப் நிறுவி திரையைப் பகிர வேண்டாம் — இது பொதுவான மோசடி முறை.',
            'சமூக ஊடகங்களில் "உங்கள் பணத்தைத் திருப்பித் தருகிறோம்" என்று முன்பணம் கேட்கும் போலி மீட்பு முகவர்களிடமிருந்து எச்சரிக்கையாக இருங்கள்.',
          ],
          references: [SeedRefs.cybercrime, SeedRefs.rbi, SeedRefs.certIn],
          keywordsEn: '1930, UPI fraud, cybercrime.gov.in, golden hour, refund fraud, collect request, RBI zero liability, bank freeze',
          keywordsTa: '1930, UPI மோசடி, இணையப் புகார், தங்க நேரம், பணம் போனது, கணக்கு தடுத்தல், RBI பொறுப்பு',
          featured: true,
        ),
        buildTopicRow(
          categoryId: 6,
          slug: 'phishing_and_task_job_scams',
          titleEn: 'Phishing Links, Fake Job Offers and Task-Based Scams',
          titleTa: 'ஃபிஷிங் இணைப்புகள், போலி வேலை வாக்குறுதிகள் மற்றும் டாஸ்க் மோசடிகள்',
          summaryEn:
              'Phishing uses fake emails, SMS or WhatsApp messages pretending to be banks, electricity boards, toll plazas or courier companies, urging you to click a shortened link and enter login credentials or card details. A fast-growing fraud in India is the "part-time job / task" scam: victims are added to Telegram or WhatsApp groups and paid small amounts for liking videos or reviews, then pressured to deposit large sums for "prepaid tasks" or "merchant packages" and threatened with account blocks when they ask for withdrawal.',
          summaryTa:
              'ஃபிஷிங் என்பது வங்கி, மின்சார வாரியம், டோல் பிளாசா அல்லது கூரியர் நிறுவனம் போல் நடித்து போலி மின்னஞ்சல், SMS அல்லது WhatsApp செய்திகளை அனுப்பி, குறுக்கிய இணைப்புகளில் சென்று உள்நுழைவுப் பெயர், கடவுச்சொல் அல்லது கார்டு விவரங்களை உள்ளிடச் செய்வதாகும். இந்தியாவில் வேகமாகப் பரவும் மோசடி "பாதுகாப்பில்லாத பகுதிநேர வேலை / டாஸ்க்" மோசடி: பாதிக்கப்பட்டவர்கள் Telegram/WhatsApp குழுக்களில் சேர்க்கப்பட்டு வீடியோவை Like செய்யச் சிறிய பணம் கொடுக்கப்படும்; பிறகு "ப்ரீபெய்ட் டாஸ்க்" அல்லது "மெர்ச்சண்ட் பேக்கேஜ்" பெயரில் பெரும் தொகை செலுத்தச் செய்து, பணம் வாங்கக் கேட்டால் கணக்கு தடுக்கப்படும் என்று மிரட்டுவார்கள்.',
          rightsEn: [
            'Right to report phishing websites and fraudulent calls/SMS to Chakshu on Sanchar Saathi portal (sancharsaathi.gov.in) and to cybercrime.gov.in.',
            'Right to lodge a complaint for cheating under BNS Section 318 (cheating) and cheating by personation under Section 319 (and Section 66D of IT Act) at your local police station or cybercrime portal.',
            'Right to request blocking of phishing URLs through CERT-In and telecom carriers — report suspicious telecom numbers via the Chakshu facility.',
            'Right to verify employer legitimacy: no genuine company asks job candidates to deposit money into personal bank/UPI accounts to get a job or release salary.',
          ],
          rightsTa: [
            'போலி இணையதளங்கள், மோசடி அழைப்புகள்/SMS-ஐ Sanchar Saathi தளத்தில் உள்ள Chakshu வசதி மூலமும் (sancharsaathi.gov.in) cybercrime.gov.in-லும் புகார் செய்யும் உரிமை.',
            'ஏமாற்றுதலுக்காக BNS பிரிவு 318 (மோசடி) மற்றும் பிரிவு 319 (போலி அடையாளத்தில் மோசடி) மற்றும் IT Act பிரிவு 66D இன் கீழ் புகார் அளிக்கும் உரிமை.',
            'சந்தேகத்திற்குரிய தொலைத்தொடர்பு எண்களை Chakshu வழியாகவும், போலி இணையதளங்களை CERT-In வழியாகவும் தடுக்கக் கோரும் உரிமை.',
            'வேலையைச் சரிபார்க்கும் உரிமை: நம்பகமான நிறுவனங்கள் வேலை வாங்குவதற்காக அல்லது ஊதியம் பெறுவதற்காக தனிநபர் கணக்கில் பணம் டெபாசிட் செய்யுமாறு கேட்க மாட்டார்கள்.',
          ],
          exampleEn:
              'Ravi searches for a part-time job online and gets added to a Telegram group. He earns Rs. 150 for rating products. Next, a "receptionist" asks him to deposit Rs. 10,000 to unlock a 5x commission. When he deposits and asks to withdraw, they demand another Rs. 50,000 "tax deposit". He stops paying, saves all transaction IDs, and reports to 1930 and cybercrime.gov.in.',
          exampleTa:
              'ரவி ஆன்லைனில் பகுதிநேர வேலை தேடி ஒரு Telegram குழுவில் சேர்கிறார். தயாரிப்புகளுக்கு மதிப்பெண் கொடுக்க ரூ. 150 கிடைக்கிறது. பிறகு "receptionist" 5 மடங்கு கமிஷன் பெற ரூ. 10,000 டெபாசிட் செய்யச் சொல்கிறார். பணம் செலுத்தி எடுக்கச் சொன்னால் மேலும் ரூ. 50,000 "வரித் தொகை" கேட்கின்றனர். அவர் பணம் கொடுப்பதை நிறுத்தி, அனைத்து பரிவர்த்தனை ஐடிகளையும் சேமித்து 1930 மற்றும் cybercrime.gov.in-ல் புகார் அளிக்கிறார்.',
          actionsEn: [
            'Never click shortened links (like bit.ly) in unsolicited SMS/WhatsApp — open official apps or type the official website address manually.',
            'If you entered passwords or card details on a suspicious site, immediately change passwords for email/banking and call your bank to block cards.',
            'Report suspicious SMS/calls via Sanchar Saathi Chakshu within 7 days of receiving a fraudulent communication (or sooner).',
            'Verify job offers on the official company career page and domain (e.g., company.com, not company-jobs-career123.blogspot.com) and verify sender email domains letter by letter.',
          ],
          actionsTa: [
            'தேவையில்லாத SMS/WhatsApp-ல் வரும் குறுக்கிய இணைப்புகளைக் கிளிக் செய்ய வேண்டாம் — அதிகாரப்பூர்வ ஆப்ஸ்களைத் திறக்கவும் அல்லது முகவரியை நேரடியாக தட்டச்சு செய்யவும்.',
            'சந்தேகத்திற்குரிய தளத்தில் கடவுச்சொல் அல்லது கார்டு விவரங்கள் உள்ளிட்டிருந்தால் உடனே மின்னஞ்சல்/வங்கிக் கடவுச்சொல்களை மாற்றி வங்கியை அழைத்துக் கார்டுகளைத் தடுக்கவும்.',
            'மோசடி SMS/அழைப்புகளைப் பெற்ற 7 நாட்களுக்குள் Sanchar Saathi Chakshu வழியாகப் புகார் அளிக்கவும்.',
            'நிறுவனத்தின் அதிகாரப்பூர்வ Career பக்கத்தில் வேலை வாக்குறுதியைச் சரிபார்க்கவும்; மின்னஞ்சல் முகவரியில் (@ ஆக்கப்பட்டப்பகுதியை) எழுத்து எழுத்தாகச் சரிபார்க்கவும்.',
          ],
          precautionsEn: [
            'Electricity disconnection scammers threaten "power cut tonight at 9:30 PM" to make you panic — call your electricity board\'s official number on your bill before doing anything.',
            'Legitimate KYC verification never happens via a link in SMS or APK file sent over WhatsApp. Installing an unknown APK file can give fraudsters full control of your SMS and screen.',
            'Never share debit card CVV, PIN or OTP with anyone claiming to be a bank or police officer.',
          ],
          precautionsTa: [
            '"இன்றிரவு 9:30 மணிக்கு மின்சாரம் துண்டிக்கப்படும்" என்று பீதி பரப்பும் மின்சார மோசடியாளர்களைப் பார்க்காதீர்கள் — உங்கள் பில்லில் உள்ள அதிகாரப்பூர்வ எண்ணில் வாரியத்தைத் தொடர்பு கொள்ளுங்கள்.',
            'உண்மையான KYC ஒருபோதும் SMS இணைப்பு அல்லது WhatsApp-ல் அனுப்பப்படும் APK கோப்பு மூலம் நடப்பதில்லை. தெரியாத APK நிறுவினால் உங்கள் SMS மற்றும் திரையை மோசடியாளர்கள் கட்டுப்படுத்தலாம்.',
            'கார்டு CVV, PIN அல்லது OTP என்பவற்றை வங்கி அல்லது போலீஸ் அதிகாரி என்று கூறுபவர்களிடம் ஒருபோதும் பகிர வேண்டாம்.',
          ],
          references: [SeedRefs.certIn, SeedRefs.cybercrime, SeedRefs.rbi],
          keywordsEn: 'phishing, fake job, Telegram scam, APK fraud, electricity scam, Sanchar Saathi, Chakshu, smishing, fraud link',
          keywordsTa: 'ஃபிஷிங், போலி வேலை, Telegram மோசடி, APK மோசடி, மின்சார மோசடி, Chakshu, தவறான இணைப்பு',
        ),
        buildTopicRow(
          categoryId: 6,
          slug: 'whatsapp_hacking_and_sim_swap',
          titleEn: 'WhatsApp Takeover, SIM Swap and Securing Your Accounts',
          titleTa: 'WhatsApp கணக்குத் திருட்டு, SIM மாற்றுதல் (SIM Swap) மற்றும் கணக்குப் பாதுகாப்பு',
          summaryEn:
              'Account takeover happens when a fraudster tricks you into sharing your WhatsApp 6-digit SMS registration code or email OTP, or convinces your mobile operator to issue a new SIM in your name ("SIM swap"). Suddenly, your messages, OTPs and two-factor codes go to the fraudster, who can then impersonate you to family and friends and ask them to send emergency money. A sudden "No Service / Emergency Calls Only" on your phone when others have signal is a red flag of SIM swap.',
          summaryTa:
              'மோசடியாளர் உங்கள் WhatsApp 6 இலக்க ரெஜிஸ்ட்ரேஷன் கோடு அல்லது மின்னஞ்சல் OTP-ஐப் பகிரச் செய்வது அல்லது உங்கள் பெயரில் மொபைல் வழங்குநரிடமிருந்து புதிய SIM வாங்குவது ("SIM Swap" மோசடி) ஆகியவற்றால் கணக்குத் திருட்டு நடக்கிறது. பிறகு உங்களின் அனைத்துச் செய்திகளும் OTP-களும் மோசடியாளரின் கைகளுக்கு செல்கின்றன; அவர் உங்கள் பெயரில் உறவினர்களிடம் பணம் கேட்கலாம். மற்றவர்களிடம் நெட்வொர்க் இருக்கும்போது உங்கள் தொலைபேசியில் திடீரென "நெட்வொர்க் இல்லை / Emergency Calls Only" வருவது SIM Swap ஆபத்தின் அறிகுறியாக இருக்கலாம்.',
          rightsEn: [
            'Right to report SIM swap fraud and telecom impersonation to your telecom service provider (Jio, Airtel, Vi, BSNL) through official care channels and on Sanchar Saathi (TAFCOP portal) to check how many mobile connections are issued in your name.',
            'Right to report identity theft under Section 66C of the IT Act and cheating by personation under Section 66D of the IT Act and BNS Section 319.',
            'Right to block your SIM instantly and get a replacement SIM with verified physical identity at an authorised store after due verification.',
            'Right to inform your contacts and bank when your account is compromised and request help securing connected UPI/banking apps.',
          ],
          rightsTa: [
            'உங்கள் தொலைத்தொடர்பு சேவை வழங்குநரின் அதிகாரப்பூர்வ சேவை மையத்தில் SIM Swap மோசடியைப் புகார் செய்து அதை தடுக்கும் உரிமை, மற்றும் உங்கள் பெயரில் எத்தனை மொபைல் இணைப்புகள் உள்ளன என்பதை TAFCOP (Sanchar Saathi) தளத்தில் சரிபார்க்கும் உரிமை.',
            'IT சட்டம் பிரிவு 66C (அடையாளத் திருட்டு) மற்றும் பிரிவு 66D / BNS பிரிவு 319 (போலி அடையாளத்தில் ஏமாற்றுதல்) இன் கீழ் புகார் அளிக்கும் உரிமை.',
            'உடனடியாக SIM-ஐ தடுக்கும் உரிமை மற்றும் அதிகாரப்பூர்வ கடையில் சரிபார்ப்புக்குப் பிறகு புதிய SIM பெறும் உரிமை.',
            'உங்கள் கணக்கு பற்றி உறவினர்களிடமும் வங்கியிலும் தெரிவித்து உதவி கோரும் உரிமை.',
          ],
          exampleEn:
              'A scammer messages Divya saying "I accidentally sent my WhatsApp 6-digit code to your number by mistake, please send it back". Divya forwards the code without realising it is HER OWN WhatsApp verification code. Her WhatsApp immediately logs out. She promptly re-registers her number using SMS verification and turns on Two-Step Verification PIN.',
          exampleTa:
              'ஒரு மோசடியாளர் திவ்யாவுக்கு செய்தி அனுப்புகிறார்: "என் WhatsApp கோடு தவறாக உங்கள் எண்ணுக்கு போய்விட்டது, திரும்ப அனுப்புங்கள்". அது திவ்யாவின் சொந்த WhatsApp சரிபார்ப்புக் கோடு என்று தெரியாமல் அவர் அனுப்புகிறார். உடனே அவரது WhatsApp வெளியேறுகிறது. அவர் உடனே தன் எண்ணில் மீண்டும் SMS மூலம் பதிவு செய்து Two-Step Verification PIN எண்ணை அமைக்கிறார்.',
          actionsEn: [
            'Turn on WhatsApp Two-Step Verification (Settings > Account > Two-step verification) and add a recovery email address.',
            'If WhatsApp is hijacked, immediately re-register your phone number on your own SIM with the SMS code — this logs out the attacker\'s device.',
            'Check for linked devices under WhatsApp Settings > Linked Devices and log out any unknown computer or browser session.',
            'Turn on telecom SIM protection / Aadhaar SIM verification, never leave SIM service without a PIN/password at the service store, and enable biometric lock on email and banking apps.',
          ],
          actionsTa: [
            'WhatsApp-ல் Two-Step Verification (Settings > Account > Two-step verification) இயக்கி மீட்பு மின்னஞ்சல் முகவரியைச் சேர்க்கவும்.',
            'WhatsApp கணக்கு கைப்பற்றப்பட்டால் உடனடியாக உங்கள் சொந்த SIM-இல் SMS கோடு மூலம் எண்ணை மீண்டும் பதிவு செய்யவும் — இது மோசடியாளரின் சாதனத்திலிருந்து கணக்கை வெளியேற்றும்.',
            'WhatsApp Settings > Linked Devices பகுதியைச் சரிபார்த்து தெரியாத கணினி அல்லது browser அமர்வுகளை வெளியேற்றவும்.',
            'உங்கள் பெயரில் உள்ள இணைப்புகளை Sanchar Saathi TAFCOP (tafcop.sancharsaathi.gov.in) தளத்தில் சரிபார்க்கவும்.',
          ],
          precautionsEn: [
            'A 6-digit code sent to your SMS from WhatsApp or an email is ONLY for your login on that device — NEVER share it with anyone, even if they claim to be a friend or WhatsApp support.',
            'If friends ask for money urgently over chat, verify by calling them on their phone number or a video call directly before transferring.',
            'Keep WhatsApp and phone operating system updated to the latest version.',
          ],
          precautionsTa: [
            'உங்கள் SMS-க்கு வந்த 6 இலக்கக் கோடு உங்கள் சாதனத்தில் உள்நுழைவதற்கு மட்டுமே — நண்பர் அல்லது சப்போர்ட் என்று சொன்னாலும் யாரிடமும் பகிர வேண்டாம்.',
            'செய்தியில் நண்பர் அவசரமாகப் பணம் கேட்டால் பணம் அனுப்பும் முன் தொலைபேசி அழைப்பு அல்லது நேரடி வீடியோ கால் மூலம் அவர்களை நேரில் உறுதி செய்யவும்.',
            'WhatsApp மற்றும் தொலைபேசி செயலி அமைப்பை (OS) அப்டேட் செய்து புதுப்பித்து வைக்கவும்.',
          ],
          references: [SeedRefs.certIn, SeedRefs.cybercrime, SeedRefs.indiacode],
          keywordsEn: 'WhatsApp hacked, SIM swap, OTP fraud, two factor, 2FA, TAFCOP, 66C, 66D, impersonation, no network',
          keywordsTa: 'WhatsApp திருட்டு, SIM மாற்றுதல், OTP மோசடி, இரு-படி அங்கீகாரம், 66C, போலி அடையாளம்',
        ),
        buildTopicRow(
          categoryId: 6,
          slug: 'impersonation_loan_apps_and_cyber_evidence',
          titleEn: 'Fake Loan Apps, Online Extortion and Preserving Cyber Evidence',
          titleTa: 'போலி கடன் ஆப்ஸ்கள், இணைய நகைசுழிப்பு மற்றும் சைபர் சான்றுகளைச் சேமித்தல்',
          summaryEn:
              'Illegal instant personal loan apps (often advertised on social media with "10-minute loan, no documents") charge huge hidden processing fees, disburse only a fraction of what is promised, demand repayments in 7 days, and harass borrowers by accessing their phone contacts and photos to threaten family members. Under RBI Digital Lending Guidelines, loans regulated by RBI must be disbursed directly from a regulated entity\'s bank account to the borrower\'s bank account, and personal sensitive data (contacts, call logs, camera, microphone) cannot be accessed by digital lending apps except one-time explicit consent for needed verification in limited circumstances.',
          summaryTa:
              'சட்டமியல்லாத உடனடி கடன் ஆப்ஸ் ("10 நிமிடத்தில் கடன், ஆவணம் இல்லை" என்று சமூக ஊடகங்களில் விளம்பரம் செய்யும்) மிக அதிக மறைமுகக் கட்டணங்கள் வசூலித்து, கூறிய தொகையை விடக் குறைவாக வழங்கி, 7 நாட்களில் திருப்பிச் செலுத்துமாறு கூறி, கடனாளியின் தொலைபேசி தொடர்புகள் மற்றும் புகைப்படங்களை அணுகி உறவினர்களை மிரட்டுகின்றன. RBI டிஜிட்டல் கடனளிப்பு வழிகாட்டுதல்களின்படி, கடன் வழங்கும் அமைப்பின் வங்கிக் கணக்கிலிருந்து நேரடியாக கடனாளியின் வங்கிக் கணக்கிற்கு பணம் செல்ல வேண்டும்; கடன் ஆப்ஸ்கள் நாம அனுமதி அளித்தாலும் குற்றச் செயல்களுக்கு தொலைபேசி ஸ்மித்துகள், புகைப்படங்களை துஷ்பிரயோகம் செய்ய முடியாது.',
          rightsEn: [
            'Right to report criminal intimidation, extortion and morphing on cybercrime.gov.in and local police — harassment by recovery agents using abusive calls/messages is punishable.',
            'Right to data privacy: lending apps cannot access your entire contact list, gallery, call logs or WhatsApp folders, and cannot contact people in your contact list who are not co-borrowers/guarantors for recovery harassment.',
            'Right to grievance redressal from RBI-Regulated Entities (banks/NBFCs): contact the regulated lender\'s Grievance Redressal Officer first, and if unresolved in 30 days, escalate to RBI Integrated Ombudsman (cms.rbi.org.in).',
            'Right to know the Annual Percentage Rate (APR), Key Fact Statement (KFS) and complete repayment schedule before accepting a digital loan — no disbursement without a clear KFS.',
          ],
          rightsTa: [
            'cybercrime.gov.in-லும் உள்ளூர் போலீஸிலும் மிரட்டல், சூறையாடுதல் மற்றும் பட மாற்றுதலுக்கு புகார் அளிக்கும் உரிமை — அசிங்கமான வாசகங்கள் மூலம் கடன் வசூலிப்பது குற்றமாகும்.',
            'தரவு தனியுரிமை உரிமை: கடன் ஆப்ஸ் உங்கள் முழு தொடர்புக் குறியீட்டுப் பட்டியல் (contact list), கேலரி அல்லது அழைப்புப் பதிவுகளை அணுகக்கூடாது; கடனுக்கு ஜாமீன் கொடுக்காத உங்கள் தொடர்புகளிடம் துன்புறுத்தும் அழைப்புகளைச் செய்யக் கூடாது.',
            'RBI கட்டுப்பாட்டில் இருக்கும் கடன் நிறுவனங்களின் (வங்கி/NBFC) புகார் அதிகாரிக்கு முதலில் புகார் செய்து, 30 நாட்களுக்குள் தீர்க்கப்படாவிட்டால் RBI Ombudsman (cms.rbi.org.in)-இல் புகார் அளிக்கும் உரிமை.',
            'டிஜிட்டல் கடன் வாங்கும் முன் Key Fact Statement (KFS) மூலம் மொத்த வட்டி விகிதம் (APR) மற்றும் திருப்பிச் செலுத்தும் அட்டவணையை அறியும் உரிமை.',
          ],
          exampleEn:
              'Sita borrows Rs. 5,000 from an unregulated loan app promising to repay Rs. 8,000 in 7 days. Even after repaying, the app operators morph her photo and message her college friends demanding Rs. 15,000 more. She stops responding to blackmail, files a police complaint and a cybercrime portal report with screenshots, and lodges a complaint with the Regulated Entity / RBI Ombudsman if a licensed lender is involved.',
          exampleTa:
              'சீதா ஒரு கட்டுப்பாட்டில் இல்லாத கடன் ஆப்ஸிலிருந்து ரூ. 5,000 கடன் வாங்கி ரூ. 8,000 திருப்பிக் கொடுக்கிறார். அதன் பிறகும் கடன் ஆப்ஸ் நபர்கள் அவரது புகைப்படத்தை மாற்றி பள்ளி நண்பர்களுக்கு அனுப்பி மேலும் ரூ. 15,000 கோருகின்றனர். அவர் அச்சுறுத்தலுக்கு சரிந்து கொள்ளாமல் போலீஸ் மற்றும் இணையப் புகார் தளத்தில் திரைக்காட்சிகளுடன் புகார் அளிக்கிறார்.',
          actionsEn: [
            'Delete the loan app only AFTER exporting necessary evidence (loan agreement, KFS, payment receipts, bank statements showing the actual disbursement amount).',
            'Block abusive numbers and report them on Sanchar Saathi Chakshu; inform family and close contacts that scammers may send morphed photos/blackmail and instruct them not to pay.',
            'Do not send any intimate photos or additional hush money — paying blackmailers never stops the demands.',
            'Report unregulated apps to cybercrime.gov.in and RBI (via RBI Sachet portal for unauthorised deposit taking — sachet.rbi.org.in — where applicable) and app store.',
          ],
          actionsTa: [
            'கடன் ஆப்ஸை நீக்குவதற்கு முன் தேவையான சான்றுகளை (கடன் ஒப்பந்தம், கட்டண ரசீதுகள், நிஜமாக வந்த தொகையைக் காட்டும் வங்கி அறிக்கை) சேமிக்கவும்.',
            'அச்சுறுத்தும் எண்களைத் தடுத்து Sanchar Saathi Chakshu-ல் புகார் செய்யவும்; மோசடியாளர்கள் மாற்றிய படங்களை அனுப்பலாம் என்று உறவினர்களிடம் முன்கூட்டியே எச்சரித்து பணம் கொடுக்க வேண்டாம் என்று கூறவும்.',
            'தனிப்பட்ட புகைப்படங்களையோ மேலும் அமைதித் தொகையோ அனுப்ப வேண்டாம் — கொடுத்தாலும் கோரிக்கை நிற்காது.',
            'புகார்களை cybercrime.gov.in-லும், தகுதியாக இருந்தால் RBI Sachet தளத்திலும் (sachet.rbi.org.in) பதிவு செய்யவும்.',
          ],
          precautionsEn: [
            'Only download financial apps from official Google Play Store / Apple App Store links listed on RBI-regulated banks/NBFCs\' own official websites (apps can also be sideloaded via links — avoid sideloading APKs).',
            'Never grant "Accessibility Service", "Display over other apps", "Read SMS" or "Read Contacts" permissions to non-banking loan apps.',
            'Take screenshots that include phone numbers, payment details and timestamps; save them to an external drive/email so they are not lost if your phone is seized or formatted.',
          ],
          precautionsTa: [
            'விளம்பர இணைப்புகள் மூலம் கடன் ஆப்ஸ்களை நிறுவ வேண்டாம் — நம்பகமான வங்கி/NBFC இணையதளத்தில் உள்ள அதிகாரப்பூர்வ Play Store இணைப்பை மட்டும் பயன்படுத்துங்கள்.',
            'கடன் ஆப்ஸ்களுக்கு "Accessibility Service", "மற்ற ஆப்ஸ் மீது காட்சி", "SMS வாசிக்க" அல்லது "தொடர்புகளை வாசிக்க" போன்ற அனுமதிகளை வழங்க வேண்டாம்.',
            'திரைக்காட்சிகளில் தொலைபேசி எண்கள், பணம் அனுப்பிய விவரங்கள் மற்றும் தேதி/நேரம் தெரியுமாறு எடுத்து, வெளியே தனி இடத்தில் (மின்னஞ்சல்/வெளிப்புறச் சேமிப்பு) சேமிக்கவும்.',
          ],
          references: [SeedRefs.cybercrime, SeedRefs.rbi, SeedRefs.certIn],
          keywordsEn: 'loan app harassment, KFS, RBI digital lending, blackmail, extortion, morphed photos, Sachet, evidence',
          keywordsTa: 'கடன் ஆப் தொல்லை, KFS, கடன் மோசடி, மிரட்டல், மாற்றிய படம், சான்றுகள், RBI',
        ),
      ];
}
