import 'seed_helpers.dart';
import 'seed_references.dart';

abstract final class SeedTopicsWorkplace {
  static List<Map<String, Object?>> get items => [
        buildTopicRow(
          categoryId: 5,
          slug: 'wages_and_working_hours',
          titleEn: 'Minimum Wages, Timely Payment and Working Hours',
          titleTa: 'குறைந்தபட்ச சம்பளம், சரியான நேரத்தில் ஊதியம் மற்றும் பணிநேரங்கள்',
          summaryEn:
              'Under the Code on Wages, 2019 (and existing state Minimum Wages rules where applicable), no worker in an employment listed/scheduled can be paid less than the notified minimum wage for their category and region. Minimum wages have two components: basic wage plus Variable Dearness Allowance (VDA) linked to inflation. Employers must pay wages on time (before the 7th, 10th or expiry of the 7th/10th day of the following month depending on establishment size as per applicable state rules), give payslips and maintain proper records.',
          summaryTa:
              'சம்பளச் சட்ட வரைபடம் (Code on Wages), 2019 மற்றும் சம்பந்தப்பட்ட மாநில குறைந்தபட்ச சம்பள விதிகளின்படி, அறிவிக்கப்பட்ட பணிகளில் தொழிலாளர்களுக்கு அவர்களது பிரிவு மற்றும் பகுதிக்கு அரசு அறிவித்த குறைந்தபட்ச சம்பளத்தைக் காட்டிலும் குறைவாக ஊதியம் கொடுக்கக் கூடாது. குறைந்தபட்ச சம்பளம் அடிப்படை ஊதியம் + விலைவாசி உயர்வு படி (VDA) கொண்டது. முதலாளிகள் அடுத்த மாதத்தின் 7ஆம் அல்லது 10ஆம் தேதிக்குள் (நிறுவன அளவு/மாநில விதிகளுக்கு ஏற்ப) சரியான நேரத்தில் ஊதியம் கொடுத்து, சம்பள ரசீது வழங்க வேண்டும்.',
          rightsEn: [
            'Right to receive at least the state-notified minimum wage (check the latest state labour department notification — rates differ by zone, skill level and industry).',
            'Right to equal wages for men and women doing the same or similar work (Equal Remuneration provisions).',
            'Right to overtime wages at twice the normal rate of wages for work beyond statutory working hours (typically 9 hours/day or 48 hours/week under applicable laws, subject to state rules).',
            'Right to itemised wage slips, attendance/leave records and protection from arbitrary illegal deductions (deductions permitted only under specific authorised grounds such as PF, tax, advance recovery).',
          ],
          rightsTa: [
            'மாநில அரசு அறிவித்த குறைந்தபட்ச சம்பளத்தைக் காட்டிலும் குறைவாக வாங்காமல் இருக்கும் உரிமை (சம்பளம் பகுதி, திறன் மட்டம் மற்றும் தொழில் வகையைப் பொறுத்து மாறும்).',
            'சமமான அல்லது ஒத்த வேலைக்கு பெண்களுக்கும் ஆண்களுக்கும் சம ஊதியம் பெறும் உரிமை.',
            'விதிக்கு அதிகமான மணி நேரத்திற்கு மேலாக வேலை செய்தால் இரட்டிப்பு ஊதியம் (overtime) பெறும் உரிமை (பொதுவாக நாளுக்கு 9 மணி அல்லது வாரத்திற்கு 48 மணிக்கு மேல், மாநில விதிகளுக்கு உட்பட்டு).',
            'விவரமான சம்பள ரசீது, வருகைப் பதிவு மற்றும் சட்ட விரோத வெட்டுதலிலிருந்து பாதுகாப்பு பெறும் உரிமை (PF, வரி போன்ற அதிகாரப்பூர்வ கழிவுகளைத் தவிர).',
          ],
          exampleEn:
              'A security guard working 12-hour shifts in a factory is paid less than the state minimum wage and gets nothing extra for overtime. He checks the current minimum wage rate on his State Labour Department website, keeps his duty rosters and bank statements, and files a complaint with the local Labour Inspector / Assistant Labour Commissioner.',
          exampleTa:
              'தொழிற்சாலையில் 12 மணி நேர ஷிப்ட்டில் வேலை செய்யும் பாதுகாப்பு காவலருக்கு குறைந்தபட்ச சம்பளத்தைக் காட்டிலும் குறைவாக ஊதியம் கொடுக்கப்படுகிறது; கூடுதல் நேரத்திற்கு வெறும் ஒன்றும் இல்லை. அவர் மாநில தொழிலாளர் துறை இணையதளத்தில் தற்போதைய சம்பள விகிதத்தைச் சரிபார்த்து, ஷிப்ட் அட்டவணை மற்றும் வங்கி அறிக்கைகளை வைத்து உள்ளூர் தொழிலாளர் ஆய்வாளர் (Labour Inspector)-இடம் புகார் அளிக்கிறார்.',
          actionsEn: [
            'Verify your state\'s latest minimum wage notification from your State Labour Department official website or office.',
            'Keep records of your attendance, overtime hours, appointment letter and bank credits/payslips every month.',
            'Submit a written representation to the management first (keep a copy), and if unresolved, approach the Labour Inspector or Conciliation Officer in your area.',
            'You can also raise labour grievances online through the Ministry of Labour & Employment grievance portal (clms.nic.in) or CPGRAMS.',
          ],
          actionsTa: [
            'உங்கள் மாநில தொழிலாளர் துறை இணையதளத்திலிருந்து சமீபத்திய குறைந்தபட்ச சம்பள அறிவிப்பைச் சரிபார்க்கவும்.',
            'வருகைப் பதிவு, கூடுதல் பணிநேரங்கள், நியமனக் கடிதம் மற்றும் வங்கிக் கணக்கில் வரும் சம்பள ஆதாரங்களைச் சேமிக்கவும்.',
            'முதலில் மேலாண்மைக்கு எழுத்துப்பூர்வ மனு அளிக்கவும் (நகலை வைத்திருக்கவும்); தீர்க்கப்படாவிட்டால் தொழிலாளர் ஆய்வாளர் அல்லது இடைத்தரக அதிகாரியை அணுகவும்.',
            'clms.nic.in அல்லது CPGRAMS இணையதளம் மூலமும் தொழிலாளர் புகார்களைப் பதிவு செய்யலாம்.',
          ],
          precautionsEn: [
            'Do not sign full-and-final settlement receipts saying "received in full" when you have received less — write "Received in part" and date/sign over a copy if pressured.',
            'Keep original appointment and experience letters in a safe place outside the workplace.',
            'Employers cannot force you to work continuously for 7 days without a weekly rest day (generally one paid weekly rest day under Factories/OSH codes and shops & establishments laws).',
          ],
          precautionsTa: [
            'முழு ஊதியமும் கிடைக்காதிருக்கும்போது "முழுத்தொகை பெறப்பட்டது" என்ற ரசீதில் கையொப்பமிட வேண்டாம் — வற்புறுத்தினால் "ஒரு பகுதி மட்டும் பெறப்பட்டது" என எழுதி நகல் வைத்துக் கொள்ளுங்கள்.',
            'அசல் நியமன மற்றும் அனுபவக் கடிதங்களை வேலையிடத்தைத் தவிர வேறு பாதுகாப்பான இடத்தில் வைத்திருங்கள்.',
            'தொடர்ச்சியாக 7 நாட்கள் விடுப்பின்றி வேலை செய்ய வற்புறுத்துவது சட்ட விரோதம் — பொதுவாக வாரத்திற்கு ஒரு சம்பளமுடைய விடுப்பு நாள் உரிமை உண்டு.',
          ],
          references: [SeedRefs.labour, SeedRefs.shramSuvidha, SeedRefs.indiacode],
          keywordsEn: 'minimum wage, salary, overtime, VDA, salary slip, deduction, working hours, labour inspector',
          keywordsTa: 'குறைந்தபட்ச சம்பளம், ஊதியம், கூடுதல் நேரம், சம்பள ரசீது, பணி நேரம், குறைத்தல், தொழிலாளர்',
        ),
        buildTopicRow(
          categoryId: 5,
          slug: 'workplace_safety_and_compensation',
          titleEn: 'Safe Working Conditions and Accident Compensation',
          titleTa: 'பாதுகாப்பான பணி சூழல் மற்றும் விபத்துக்கான இழப்பீடு',
          summaryEn:
              'Workers have the right to safe machinery, clean drinking water, hygienic washrooms, protective equipment (gloves, helmets, harnesses, masks) and fire exits. Under the Employees\' Compensation Act, 1923, if a worker suffers injury by accident arising out of and in the course of employment (or an occupational disease listed in the Act), the employer is liable to pay compensation for temporary disablement, permanent partial disablement, permanent total disablement, or death (paid to dependants). Coverage also extends to contract workers under this law.',
          summaryTa:
              'தொழிலாளர்கள் பாதுகாப்பான இயந்திரங்கள், சுத்தமான குடிநீர், சுகாதாரமான கழிவறைகள், பாதுகாப்பு உபகரணங்கள் (கையுறை, ஹெல்மெட், கயிறு, முகமூடி) மற்றும் தீயணைப்பு வெளியேற்று வழிகள் பெறும் உரிமை உடையவர்கள். ஊழியர் இழப்பீட்டுச் சட்டம் (Employees\' Compensation Act), 1923 இன்படி, வேலை செய்யும் போது அல்லது வேலை தொடர்பான காரணத்தால் விபத்து ஏற்பட்டு காயம் ஏற்பட்டால் (அல்லது சட்டத்தில் குறிப்பிட்ட தொழில்சார் நோய் ஏற்பட்டால்), தற்காலிக நோய்த்தடை, நிரந்தர பகுதி மாற்றுத்திறன், முழு மாற்றுத்திறன் அல்லது மரணம் (சார்ந்தவர்களுக்கு) ஏற்பட்டால் முதலாளி இழப்பீடு கொடுக்கக் கடமைப்பட்டவர். ஒப்பந்தப் பணியாளர்களுக்கும் இச்சட்டம் பொருந்தும்.',
          rightsEn: [
            'Right to free personal protective equipment (PPE) and safety training without deduction from wages.',
            'Right to immediate medical treatment and first-aid in case of workplace injury, and transport to hospital in serious cases.',
            'Right to compensation under Employees\' Compensation Act (Section 4: % of monthly wages for permanent disablement based on loss of earning capacity) or ESI benefits where covered by Employees\' State Insurance Act (wage limit generally Rs. 21,000/month — verify current applicability).',
            'Right to report an accident in writing and have it entered in the employer\'s Accident Register (Form A / Register of Accidents).',
            'Right to notice / appeal to the Commissioner for Workmen\'s Compensation if compensation is denied — medical certificate from a qualified medical practitioner is key evidence.',
          ],
          rightsTa: [
            'சம்பளத்திலிருந்து கழிக்காமல் இலவச பாதுகாப்பு உபகரணங்கள் (PPE) மற்றும் பாதுகாப்புப் பயிற்சி பெறும் உரிமை.',
            'வேலையில் காயமடைந்தால் உடனடி மருத்துவ சிகிச்சை, முதலுதவி மற்றும் தீவிர விபத்துகளில் மருத்துவமனைக்கு மாற்றும் உரிமை.',
            'ESIC திட்டம் பொருந்தும் நிறுவனங்களில் ESIC நலன்கள் (மருத்துவம், தற்காலிக/நிரந்தர இழப்பீடு, மரண நலன்) அல்லது ஊழியர் இழப்பீட்டுச் சட்டம் (பிரிவு 4) இன் கீழ் இழப்பீடு பெறும் உரிமை.',
            'நிறுவனத்தின் விபத்துப் பதிவேட்டில் (Register of Accidents) விபத்தைப் பதிவு செய்யுமாறு கோரும் உரிமை.',
            'இழப்பீடு மறுக்கப்பட்டால் தொழிலாளர் இழப்பீடு ஆணையரிடம் (Commissioner for Workmen\'s Compensation) மனு தாக்கல் செய்யும் உரிமை.',
          ],
          exampleEn:
              'A factory worker\'s hand gets crushed by an unguarded machine. The supervisor asks him to get treated at home and marks it as "leave". The worker informs the Labour Commissioner in writing, gets his injury recorded in the Accident Register, obtains hospital disability assessment, and claims compensation before the Commissioner for Workmen\'s Compensation with a medical certificate.',
          exampleTa:
              'தொழிற்சாலையில் பாதுகாப்பு தடுப்பு இல்லாத இயந்திரத்தில் ஒரு தொழிலாளியின் கை நொறுங்குகிறது. மேற்பார்வையாளர் வீட்டில் சிகிச்சை பெறச் சொல்லி "விடுப்பு" எனக் குறிக்கிறார். தொழிலாளி எழுத்தாகத் தொழிலாளர் ஆணையரிடம் தெரிவித்து, விபத்துப் பதிவேட்டில் காயத்தைப் பதிவு செய்யச் செய்து, மருத்துவச் சான்றுடன் இழப்பீடு ஆணையரிடம் இழப்பீடுக்கு மனு தாக்கல் செய்கிறார்.',
          actionsEn: [
            'Get emergency medical care first — go to a hospital (government or ESIC dispensary/hospital if covered) and tell the doctor clearly it was a workplace accident (this note on medical records is crucial).',
            'Inform the employer/supervisor and safety officer in writing (or WhatsApp/email) as soon as possible, noting exact date, time, machine/task and witnesses.',
            'Take photographs of the accident spot, defective equipment and injury before anything is moved (if safe).',
            'File a claim with the Commissioner for Workmen\'s Compensation through the Labour Department — you can seek free legal aid from DLSA.',
          ],
          actionsTa: [
            'முதலில் அவசர மருத்துவ சிகிச்சை பெறுங்கள் — மருத்துவரிடம் இது வேலையிட விபத்து என்று தெளிவாகச் சொல்லுங்கள் (மருத்துவப் பதிவில் இது பதிவு ஆவது முக்கியம்).',
            'தேதி, நேரம், இயந்திரம்/வேலை மற்றும் சாட்சிகளுடன் முதலாளிக்கு எழுத்தாக அல்லது WhatsApp/மின்னஞ்சல் வழியாகத் தெரிவிக்கவும்.',
            'பாதுகாப்பாக இருந்தால் விபத்து இடம், கோளாறான உபகரணம் மற்றும் காயத்தின் புகைப்படங்களை எடுத்துக் கொள்ளுங்கள்.',
            'தொழிலாளர் துறை மூலம் தொழிலாளர் இழப்பீடு ஆணையரிடம் இழப்பீட்டுக்கு மனு தாக்கல் செய்யவும் — DLSA-யிலிருந்து இலவச சட்ட உதவி பெறலாம்.',
          ],
          precautionsEn: [
            'Do not accept small cash settlement in exchange for signing a document waiving all rights to compensation — get legal advice first.',
            'Refuse to operate a machine whose safety guard is removed if it poses imminent danger, and report it in writing.',
            'Report accidents promptly — while there is a 2-year limitation period for filing a compensation claim, unexplained delay can be used to deny claims (in employment-related injuries, courts examine whether accident arose out of and in the course of employment).',
          ],
          precautionsTa: [
            'உங்கள் இழப்பீட்டு உரிமைகளை விட்டுக்கொடுக்கும் ஆவணத்தில் கையொப்பமிட்டு சிறிய பணம் பெற வேண்டாம் — முதலில் சட்ட ஆலோசனை பெறுங்கள்.',
            'உடனடி ஆபத்து விளைவிக்கும் பாதுகாப்பு தடுப்பு நீக்கப்பட்ட இயந்திரத்தை இயக்க மறுத்து எழுத்துமூலம் தெரிவிக்கவும்.',
            'இழப்பீடு மனு தாக்கல் செய்ய 2 ஆண்டு கால வரம்பு உண்டு — ஆனால் அனவசிய தாமதம் புகாரைத் தாக்கலாம், எனவே உடனே பதிவு செய்யவும்.',
          ],
          references: [SeedRefs.labour, SeedRefs.epfo, SeedRefs.indiacode],
          keywordsEn: 'accident compensation, work injury, ESIC, PPE, safety guard, Workers Compensation, disability, death compensation',
          keywordsTa: 'விபத்து இழப்பீடு, தொழிலாளர் காயம், ESIC, பாதுகாப்பு உபகரணம், மாற்றுத்திறன் இழப்பீடு, இயந்திர விபத்து',
        ),
        buildTopicRow(
          categoryId: 5,
          slug: 'epf_esic_gratuity',
          titleEn: 'Provident Fund (PF), ESIC and Gratuity Rights',
          titleTa: 'வருங்கால வைப்பு நிதி (PF), ESIC மற்றும் குடும்ப நல்லிணக்கத்தொகை (Gratuity) உரிமைகள்',
          summaryEn:
              'Eligible employees in covered establishments are entitled to statutory social security. Under EPF, both employer and employee contribute (generally 12% of wages, with part going to EPS pension for covered employees). Gratuity under the Payment of Gratuity Act, 1972 is payable after 5 years of continuous service on resignation, retirement, superannuation, or earlier in case of death or disablement (nominees/legal heirs get gratuity even if death occurs before 5 years). Always check your EPF passbook on the EPFO portal or UMANG app.',
          summaryTa:
              'தகுதியான ஊழியர்கள் சமூக பாதுகாப்புத் திட்டங்களுக்குப் பொருந்தும் நிறுவனங்களில் சட்டபூர்வ நன்மைகளைப் பெற உரிமையாளர்கள். EPF-இல் முதலாளியும் ஊழியரும் பங்களிக்கின்றனர் (பொதுவாக 12%, அதன் ஒரு பகுதி EPS ஓய்வூதியம் செல்லும்). Gratuity (விருப்பநிலை நலத்தொகை/பணிக்கால வரைவுத்தொகை) சட்டம், 1972 இன்படி, 5 ஆண்டுகள் தொடர்ச்சியான பணி செய்து ராஜினாமா செய்தால் அல்லது ஓய்வு பெற்றால் Gratuity கிடைக்கும் — இறப்பு அல்லது மாற்றுத்திறன் ஏற்பட்டால் 5 ஆண்டுகள் கூட பூர்த்தி ஆகாத போதும் நாமினேட்டு/சட்ட வாரிசுகளுக்குக் கிடைக்கும். EPFO இணையதளம் அல்லது UMANG ஆப் மூலம் உங்கள் EPF பாஸ்புக்கை எப்போதும் சரிபார்க்கவும்.',
          rightsEn: [
            'Right to have EPF contributions deposited into your individual UAN account — not just deducted from your salary on paper (your employer must deposit both shares within 15 days of month-end).',
            'Right to receive Universal Account Number (UAN) and activate it on the EPFO Member Passbook portal (passbook.epfindia.gov.in) to check contributions monthly.',
            'Right to gratuity calculation at 15 days\' wages for each completed year of service (or part thereof in excess of 6 months), subject to statutory ceiling (verify current ceiling rules — commonly Rs. 20 lakh for tax exemption under prevailing law).',
            'Right to ESIC medical, sickness, maternity and disablement benefits for covered employees earning up to notified wage ceiling (generally Rs. 21,000/month; Rs. 25,000 for persons with disabilities).',
          ],
          rightsTa: [
            'உங்கள் சம்பளத்திலிருந்து கழிக்கப்படும் PF பணமும் முதலாளியின் பங்கும் உங்கள் UAN கணக்கில் செலுத்தப்பட வேண்டும் (மாத முடிவில் இருந்து 15 நாட்களுக்குள் செலுத்த வேண்டும்) — காகிதத்தில் மட்டும் கழிக்கக் கூடாது.',
            'UAN (Universal Account Number) பெறவும், EPFO Member Passbook தளத்தில் (passbook.epfindia.gov.in) செயல்படுத்தி மாதம் மாதம் பங்களிப்பைச் சரிபார்க்கும் உரிமை.',
            'Gratuity கணக்கீடு: 5 ஆண்டுகள் தொடர்ச்சியான சேவைக்குப் பிறகு (6 மாதங்களுக்கும் மேல் உள்ள துணை ஆண்டுகள் முழு ஆண்டாகக் கருதப்படும்) ஒவ்வொரு ஆண்டுக்கும் 15 நாட்கள் ஊதியத்தின் அடிப்படையில் கணக்கிடப்படும் (சட்ட வரம்புகளுக்கு உட்பட்டு).',
            'பொருந்தும் வருமான வரம்புகளுக்குள் (பொதுவாக Rs. 21,000/மாதம்) ஊதியம் பெறும் ஊழியர்களுக்கு ESIC மருத்துவம், விடுப்பு நலன், மாற்றுத்திறன் மற்றும் மரண நலன் உரிமைகள்.',
          ],
          exampleEn:
              'An employee works 6 years and 7 months at a company and resigns. HR refuses gratuity saying gratuity is only for retirement. The employee shows service records proving continuous service, sends a legal notice to the employer, and applies to the Controlling Authority under the Payment of Gratuity Act (Assistant Labour Commissioner) for recovery of gratuity.',
          exampleTa:
              'ஒரு ஊழியர் 6 ஆண்டுகள் 7 மாதங்கள் பணியாற்றி ராஜினாமா செய்கிறார். HR, Gratuity ஓய்வுக்காக மட்டுமே என்றும் 5 ஆண்டு என்பது கடுமையானது என்றும் நிராகரிக்கிறது (அல்லது நிலுவை இருப்பதை மறுக்கிறது). ஊழியர் சேவைப் பதிவுகளைக் காட்டி, Gratuity கட்டுப்பாட்டு அதிகாரிக்கு (Assistant Labour Commissioner) மனு தாக்கல் செய்கிறார்.',
          actionsEn: [
            'Find your UAN on your salary slip or ask HR; activate UAN on the EPFO portal with Aadhaar and bank account details.',
            'Check monthly passbook entries (EPF and EPS contribution columns) and immediately report missing employer deposits to EPFO Grievance Management System (epfigms.gov.in).',
            'Submit Form F (nomination) to your employer for EPF/Gratuity nomination and keep acknowledgement.',
            'Apply for gratuity in Form I (or online/letter as permitted) to employer within 30 days of becoming payable — employer must pay within 30 days or pay simple interest on delay.',
          ],
          actionsTa: [
            'உங்கள் UAN-ஐ சம்பள ரசீதில் இருந்து அறிந்து கொள்ளுங்கள்; ஆதார் மற்றும் வங்கிக் கணக்கு விவரங்களுடன் EPFO தளத்தில் செயல்படுத்தவும்.',
            'மாதாந்திர பாஸ்புக் பதிவுகளைச் சரிபார்த்து, முதலாளி செலுத்தாத தொகையை epfigms.gov.in-ல் உடனடியாகப் புகார் அளிக்கவும்.',
            'EPF / Gratuity நாமினேஷனுக்காக உங்கள் முதலாளிக்கு விருப்பம் (Nomination) விண்ணப்பம் தாக்கல் செய்து ரசீது பெறவும்.',
            'Gratuity செலுத்தப்படத் தொடங்கிய 30 நாட்களுக்குள் முதலாளிக்கு விண்ணப்பம் அளிக்கவும் — முதலாளி 30 நாட்களுக்குள் செலுத்தாவிட்டால் தாமதத்திற்கு வட்டி செலுத்த வேண்டும்.',
          ],
          precautionsEn: [
            'Beware of fake EPFO agents calling to "update KYC or release PF" — never share OTP or pay fees to personal UPI IDs.',
            'Do not withdraw full EPF while still employed unless for permitted specific purposes (marriage, medical, housing, education) under EPFO advance rules.',
            'Keep your UAN password, Aadhaar-linked mobile number active even after changing jobs so PF transfer is seamless.',
          ],
          precautionsTa: [
            'PF கணக்கைப் புதுப்பிக்கிறோம் என்று அழைக்கும் போலி முகவர்களிடம் எச்சரிக்கையாக இருங்கள் — OTP பகிர வேண்டாம், தனிநபர் UPI-க்குப் பணம் அனுப்ப வேண்டாம்.',
            'இன்னும் பணியில் இருக்கும்போது அனுமதிக்கப்பட்ட சிறப்பு தேவைகளைத் தவிர முழு PF தொகையையும் எடுக்க வேண்டாம்.',
            'வேலை மாறும்போது UAN கடவுச்சொல் மற்றும் ஆதாருடன் இணைக்கப்பட்ட தொலைபேசி எண் செயலில் இருப்பதை உறுதி செய்யவும்.',
          ],
          references: [SeedRefs.epfo, SeedRefs.labour, SeedRefs.indiacode],
          keywordsEn: 'PF, EPF, UAN, gratuity, EPS, pension, passbook, ESIC, 12 percent, Form I, nomination, employer deduction',
          keywordsTa: 'PF, EPF, UAN, குறைந்தபட்ச நலத்தொகை, Gratuity, ஓய்வூதியம், EPS, ESIC, கழிவு',
        ),
        buildTopicRow(
          categoryId: 5,
          slug: 'maternity_and_workplace_dignity',
          titleEn: 'Maternity Benefit, Equal Opportunity and Workplace Dignity',
          titleTa: 'மகப்பேறு விடுப்பு உரிமை, சம வாய்ப்பு மற்றும் பணியிட கண்ணியம்',
          summaryEn:
              'The Maternity Benefit Act, 1961 provides paid maternity leave and protects women from dismissal on account of pregnancy or maternity. A woman employee who has worked for at least 80 days in the 12 months preceding expected delivery is entitled to 26 weeks of maternity leave for her first two surviving children (12 weeks for subsequent children, and adoptive mothers adopting a child below 3 months also get 12 weeks). Establishments with 50 or more employees must provide a crèche facility within prescribed distance.',
          summaryTa:
              'மகப்பேறு நலச் சட்டம் (Maternity Benefit Act), 1961 ஊதியத்துடன் மகப்பேறு விடுப்பு மற்றும் கர்ப்பம்/மகப்பேறு காரணமாகப் பணிநீக்கம் செய்யப்படாமல் பாதுகாப்பு வழங்குகிறது. கர்ப்பம் நிறைவு பெற வரை 12 மாதங்களில் குறைந்தபட்சம் 80 நாட்கள் பணியாற்றிய பெண் ஊழியர், முதல் இரண்டு உயிருள்ள குழந்தைகளுக்கு 26 வாரங்கள் ஊதியமுடைய மகப்பேறு விடுப்பும், அடுத்தடுத்த குழந்தைகளுக்கு 12 வாரங்களும் பெற உரிமையாளர். 3 மாதத்திற்கும் குறைவான குழந்தையை தத்தெடுக்கும் தாயுக்கும் 12 வாரங்கள் உண்டு. 50 அல்லது அதற்கு மேற்பட்ட ஊழியர்கள் உள்ள நிறுவனங்கள் குறிப்பிட்ட தூரத்திற்குள் குழந்தைக் காப்பகம் (crèche) வசதி வழங்க வேண்டும்.',
          rightsEn: [
            'Right to maternity leave (may be availed up to 8 weeks before the date of expected delivery) and full payment of average daily wages during leave.',
            'Right to work-from-home post-childbirth for a period after leave where the nature of work permits, on mutual agreement with employer (Sec 17A).',
            'Right not to be given arduous or hazardous work (strenuous standing/lifting) that endangers pregnancy for specified periods around childbirth, and two nursing breaks in a working day to feed the child until 15 months of age.',
            'Right to file a complaint if dismissed during pregnancy/maternity or denied maternity benefits — complaint can be made to the Competent Authority (Assistant Labour Commissioner / Labour Officer) who can order reinstatement and payment.',
          ],
          rightsTa: [
            'எதிர்பார்க்கப்படும் பிரசவத் தேதிக்கு முன் 8 வாரங்கள் வரை முன்கூட்டியே மகப்பேறு விடுப்பை ஆரம்பிக்கும் உரிமை மற்றும் விடுப்புக் காலத்தில் சராசரி முழு ஊதியம் பெறும் உரிமை.',
            'வேலையின் தன்மை அனுமதித்தால், முதலாளியுடன் இருபக்க ஒப்புக்கொள்ளும் மூலம் பிரசவத்திற்குப் பிறகு சில காலத்திற்கு வீட்டிலிருந்து பணி செய்யும் உரிமை (பிரிவு 17A).',
            'கர்ப்பத்திற்கு அபாயம் ஏற்படுத்தும் கடுமையான உடல் உழைப்பு வேலையிலிருந்து கால அவகாச வரம்புகளுக்கு உட்பட்டு பாதுகாப்பு மற்றும் குழந்தையைக் கற்பிக்கும் மணி நேரத்தில் இரண்டு பால் கொடுக்கும் இடைவேளைகள் (15 மாத வயது வரை) பெறும் உரிமை.',
            'கர்ப்பம்/மகப்பேறு விடுப்புக்காலத்தில் பணிநீக்கம் செய்யப்பட்டால் அல்லது மகப்பேறு நலன்கள் மறுக்கப்பட்டால் Competent Authority-க்கு (தொழிலாளர் அலுவலர்) புகார் அளிக்கும் உரிமை — மீண்டும் பணியில் சேர்க்கவும் செலுத்தவும் உத்தரவிடலாம்.',
          ],
          exampleEn:
              'A woman working in a private company for two years becomes pregnant. Her employer tells her she must resign or her salary during maternity leave will be stopped. She refuses to resign and writes to the Labour Officer under the Maternity Benefit Act with proof of service and medical certificate. The authority orders the company to allow 26 weeks paid leave.',
          exampleTa:
              'தனியார் நிறுவனத்தில் இரண்டு ஆண்டுகளாகப் பணியாற்றும் ஒரு பெண் கர்ப்பமாகிறார். முதலாளி ராஜினாமா செய்யவில்லையென்றால் விடுப்புக் காலத்தில் சம்பளம் நிறுத்தப்படும் என்கிறார். அவர் ராஜினாமா செய்ய மறுத்து, சேவைப் பதிவு மற்றும் மருத்துவச் சான்றிதழுடன் தொழிலாளர் அலுவலரிடம் புகார் அளிக்கிறார். அதிகாரி 26 வாரங்கள் ஊதியத்துடன் விடுப்பு அளிக்குமாறு உத்தரவிடுகிறார்.',
          actionsEn: [
            'Inform your employer of pregnancy in writing with medical certificate and expected delivery date, and formally apply for maternity leave dates.',
            'Keep a copy of your maternity benefit application and payslips before and after leave.',
            'Ask HR about your company\'s crèche facility or tie-up crèche policy before returning to work.',
            'If facing discrimination or termination, file a written grievance with the State Labour Department / Competent Authority under Maternity Benefit Act, and seek DLSA free legal aid.',
          ],
          actionsTa: [
            'மருத்துவச் சான்றிதழ் மற்றும் எதிர்பார்க்கப்படும் பிரசவத் தேதியுடன் எழுத்தாக முதலாளிக்குக் கர்ப்பம் பற்றி தெரிவித்து மகப்பேறு விடுப்பு விண்ணப்பம் அளிக்கவும்.',
            'மகப்பேறு விடுப்பு விண்ணப்பத்தின் நகல் மற்றும் விடுப்புக்கு முன்/பின் சம்பள ரசீதுகளைச் சேமிக்கவும்.',
            'வேலைக்குத் திரும்பும் முன் குழந்தைக் காப்பகம் (crèche) வசதி குறித்து HR-இடம் அறிந்து கொள்ளவும்.',
            'பாகுபாடு அல்லது பணிநீக்கம் எதிர்ப்பில் தொழிலாளர் துறை அதிகாரிக்கு எழுத்துப் புகார் அளித்து DLSA இலவச சட்ட உதவி பெறவும்.',
          ],
          precautionsEn: [
            'Do not accept employer pressure to use unpaid leave or voluntary resignation to bypass maternity benefit.',
            'Contract workers, piece-rate workers and apprentices (where covered) may also be protected depending on legal coverage — get legal advice rather than assuming you are excluded.',
            'Keep medical records private — share only what is required for statutory maternity benefits and doctor certification.',
          ],
          precautionsTa: [
            'மகப்பேறு நலன்களைத் தவிர்க்கும் வகையில் ஊதியமின்றி விடுப்பு எடுக்கவோ சொந்த விருப்பத்தில் ராஜினாமா செய்யவோ வற்புறுத்தினால் ஒப்புக்கொள்ள வேண்டாம்.',
            'ஒப்பந்தப் பணியாளர்கள்/அப்பாய்மெண்ட் பயிற்சியாளர்களுக்கும் சட்டப் பொருந்தக்கூடும் — விலக்கு வழங்கப்பட்டுவிட்டதாக நினைக்காமல் சட்ட ஆலோசனை பெறுங்கள்.',
            'மருத்துவப் பதிவுகளை ரகசியமாக வைத்திருங்கள் — சட்டப்பூர்வ மகப்பேறு நலன்களுக்குத் தேவையானதை மட்டும் பகிருங்கள்.',
          ],
          references: [SeedRefs.labour, SeedRefs.wcd, SeedRefs.indiacode],
          keywordsEn: 'maternity leave, 26 weeks, pregnancy, dismissal, creche, nursing break, equal pay, maternity benefit',
          keywordsTa: 'மகப்பேறு விடுப்பு, கர்ப்பம், பணிநீக்கம், குழந்தைக் காப்பகம், 26 வாரம், பணியிட கண்ணியம்',
        ),
      ];
}
