import 'seed_helpers.dart';

abstract final class SeedQuizA {
  static List<Map<String, Object?>> get items => [
        // Category 1 Personal (5)
        buildQuestionRow(
          categoryId: 1,
          slug: 'q_personal_zero_fir',
          questionEn: 'Where can a Zero FIR be filed in India?',
          questionTa: 'இந்தியாவில் ஜீரோ எஃப்ஐஆர் (Zero FIR) எங்கே பதிவு செய்யலாம்?',
          optionsEn: [
            'Only at the police station where the crime happened',
            'At any police station, regardless of where the crime happened',
            'Only at the District Collector office',
            'Only at a court',
          ],
          optionsTa: [
            'குற்றம் நடந்த இடத்தின் காவல் நிலையத்தில் மட்டுமே',
            'குற்றம் நடந்த இடத்தைப் பொருட்படுத்தாமல் எந்தக் காவல் நிலையத்திலும்',
            'மாவட்ட ஆட்சியர் அலுவலகத்தில் மட்டுமே',
            'நீதிமன்றத்தில் மட்டுமே',
          ],
          correctIndex: 1,
          explanationEn:
              'A Zero FIR can be registered at any police station. It is later transferred to the police station that has jurisdiction.',
          explanationTa:
              'ஜீரோ எஃப்ஐஆர் எந்தக் காவல் நிலையத்திலும் பதிவு செய்யலாம். பின்னர் அது அதிகார வரம்புள்ள காவல் நிலையத்திற்கு மாற்றப்படும்.',
        ),
        buildQuestionRow(
          categoryId: 1,
          slug: 'q_personal_fir_copy',
          questionEn: 'After an FIR is registered, what is the complainant entitled to receive?',
          questionTa: 'FIR பதிவு செய்யப்பட்ட பிறகு புகார்தாரர் என்ன பெற உரிமையுள்ளார்?',
          optionsEn: [
            'Nothing until the case ends',
            'A free copy of the FIR',
            'Only a verbal confirmation',
            'A copy only after paying a fee',
          ],
          optionsTa: [
            'வழக்கு முடியும் வரை எதுவும் இல்லை',
            'FIR-இன் இலவச நகல்',
            'வாய்மொழி உறுதிப்படுத்தல் மட்டும்',
            'கட்டணம் செலுத்தினால் மட்டும் நகல்',
          ],
          correctIndex: 1,
          explanationEn:
              'The complainant has the right to receive a free copy of the FIR and should note the FIR number.',
          explanationTa:
              'புகார்தாரருக்கு FIR-இன் இலவச நகல் பெற உரிமை உள்ளது; FIR எண்ணையும் குறித்து வைக்க வேண்டும்.',
        ),
        buildQuestionRow(
          categoryId: 1,
          slug: 'q_personal_arrest_24h',
          questionEn: 'After arrest, within how much time must a person generally be produced before a Magistrate (excluding travel time)?',
          questionTa: 'கைது செய்யப்பட்ட பிறகு, பயண நேரத்தைத் தவிர பொதுவாக எத்தனை மணி நேரத்திற்குள் மாஜிஸ்திரேட் முன் ஆஜர்படுத்த வேண்டும்?',
          optionsEn: ['72 hours', '48 hours', '24 hours', '7 days'],
          optionsTa: ['72 மணி நேரம்', '48 மணி நேரம்', '24 மணி நேரம்', '7 நாட்கள்'],
          correctIndex: 2,
          explanationEn:
              'Article 22 and BNSS require an arrested person to be produced before a Magistrate within 24 hours, excluding travel time.',
          explanationTa:
              'அரசியலமைப்பு பிரிவு 22 மற்றும் BNSS படி, கைது செய்யப்பட்டவரை பயண நேரத்தைத் தவிர 24 மணி நேரத்திற்குள் மாஜிஸ்திரேட் முன் ஆஜர்படுத்த வேண்டும்.',
        ),
        buildQuestionRow(
          categoryId: 1,
          slug: 'q_personal_stalking',
          questionEn: 'If someone keeps following and messaging you after you clearly asked them to stop, what is the safest lawful step?',
          questionTa: 'நீங்கள் தெளிவாக நிறுத்தச் சொன்ன பிறகும் ஒருவர் தொடர்ந்து பின்தொடர்ந்து செய்தி அனுப்பினால், பாதுகாப்பான சட்டபூர்வ நடவடிக்கை எது?',
          optionsEn: [
            'Meet them alone to settle it',
            'Delete all messages so there is no problem',
            'Save evidence and report to police/cybercrime channels',
            'Post their phone number publicly for revenge',
          ],
          optionsTa: [
            'தனியாகச் சந்தித்து பேசி முடித்துக்கொள்வது',
            'பிரச்சினை இல்லாமல் இருக்க எல்லா செய்திகளையும் நீக்குவது',
            'சான்றுகளைச் சேமித்து போலீஸ்/சைபர் புகார் வழிகளில் புகார் அளிப்பது',
            'பழிவாங்க அவர்களின் எண்ணை பொதுவில் பதிவிடுவது',
          ],
          correctIndex: 2,
          explanationEn:
              'Preserve evidence (messages, call logs, screenshots) and report through lawful channels. Do not confront the stalker alone.',
          explanationTa:
              'செய்திகள், அழைப்பு பதிவுகள், திரைக்காட்சிகள் போன்ற சான்றுகளை சேமித்து சட்டபூர்வ வழிகளில் புகார் செய்யவும். தனியாக எதிர்கொள்ள வேண்டாம்.',
        ),
        buildQuestionRow(
          categoryId: 1,
          slug: 'q_personal_legal_aid',
          questionEn: 'Which service can help eligible people get free legal aid in India?',
          questionTa: 'இந்தியாவில் தகுதியானவர்களுக்கு இலவச சட்ட உதவி பெற எந்த சேவை உதவும்?',
          optionsEn: [
            'Only private law firms',
            'District/State Legal Services Authorities (DLSA/SLSA) and NALSA',
            'Only the bank branch',
            'Only social media groups',
          ],
          optionsTa: [
            'தனியார் சட்ட நிறுவனங்கள் மட்டும்',
            'மாவட்ட/மாநில சட்ட சேவைகள் ஆணையங்கள் (DLSA/SLSA) மற்றும் NALSA',
            'வங்கி கிளை மட்டும்',
            'சமூக ஊடக குழுக்கள் மட்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'NALSA/DLSA/SLSA provide free legal aid to eligible persons. NALSA helpline 15100 can guide you.',
          explanationTa:
              'NALSA/DLSA/SLSA தகுதியானவர்களுக்கு இலவச சட்ட உதவி வழங்குகின்றன. NALSA உதவி எண் 15100 வழிகாட்டலாம்.',
        ),

        // Category 2 Women (5)
        buildQuestionRow(
          categoryId: 2,
          slug: 'q_women_dv_shared_household',
          questionEn: 'Under PWDVA, can a woman be forced out of the shared household because of domestic violence?',
          questionTa: 'PWDVA சட்டத்தின் கீழ், குடும்ப வன்முறை காரணமாக ஒரு பெண்ணை பகிரப்பட்ட வீட்டிலிருந்து வெளியேற்ற முடியுமா?',
          optionsEn: [
            'Yes, always',
            'No, she has the right to reside in the shared household and seek protection orders',
            'Only if neighbours agree',
            'Only if she has no children',
          ],
          optionsTa: [
            'ஆம், எப்போதும் முடியும்',
            'இல்லை, பகிரப்பட்ட வீட்டில் வாழும் உரிமையும் பாதுகாப்பு உத்தரவும் கோரும் உரிமை உள்ளது',
            'அயலவர்கள் ஒப்புக்கொண்டால் மட்டும்',
            'குழந்தைகள் இல்லாவிட்டால் மட்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'PWDVA provides the right to reside in the shared household and seek protection, residence, and monetary relief orders.',
          explanationTa:
              'PWDVA பகிரப்பட்ட வீட்டில் வாழும் உரிமையையும் பாதுகாப்பு/குடியிருப்பு/பண உதவி உத்தரவுகளையும் வழங்குகிறது.',
        ),
        buildQuestionRow(
          categoryId: 2,
          slug: 'q_women_posh_ic',
          questionEn: 'Which body handles a workplace sexual harassment complaint in an organisation with 10 or more employees?',
          questionTa: '10 அல்லது அதற்கு மேற்பட்ட ஊழியர்கள் உள்ள நிறுவனத்தில் பணியிட பாலியல் தொல்லை புகாரை எந்த குழு கையாளும்?',
          optionsEn: [
            'Only the police station',
            'Internal Committee (IC) under POSH Act',
            'Only the bank manager',
            'No one, it must be ignored',
          ],
          optionsTa: [
            'காவல் நிலையம் மட்டும்',
            'POSH சட்டத்தின் கீழ் உள்ளக குழு (IC)',
            'வங்கி மேலாளர் மட்டும்',
            'யாரும் இல்லை, அதை புறக்கணிக்க வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Organisations with 10+ employees must have an Internal Committee (IC) under the POSH Act to receive and inquire into complaints.',
          explanationTa:
              '10+ ஊழியர்கள் உள்ள நிறுவனங்கள் POSH சட்டத்தின் கீழ் புகார்களை பெறவும் விசாரிக்கவும் உள்ளக குழு (IC) வைத்திருக்க வேண்டும்.',
        ),
        buildQuestionRow(
          categoryId: 2,
          slug: 'q_women_dowry_demand',
          questionEn: 'Is demanding dowry before or after marriage legal in India?',
          questionTa: 'திருமணத்திற்கு முன் அல்லது பின் வரதட்சணை கேட்பது இந்தியாவில் சட்டப்பூர்வமா?',
          optionsEn: [
            'Yes, if both families agree',
            'Yes, if it is called a gift',
            'No, demanding, giving, or taking dowry is prohibited',
            'Only cash is prohibited, not gold',
          ],
          optionsTa: [
            'ஆம், இரண்டு குடும்பங்களும் ஒப்புக்கொண்டால்',
            'ஆம், அதை பரிசு என்று சொன்னால்',
            'இல்லை, வரதட்சணை கேட்பதும் கொடுப்பதும் பெறுவதும் தடை',
            'பணம் மட்டும் தடை, தங்கம் தடை இல்லை',
          ],
          correctIndex: 2,
          explanationEn:
              'The Dowry Prohibition Act prohibits giving, taking, or demanding dowry in any form connected to marriage.',
          explanationTa:
              'வரதட்சணை தடுப்பு சட்டம் திருமணத்துடன் தொடர்புடைய எந்த வடிவிலும் வரதட்சணை கேட்பது/கொடுப்பது/பெறுவது தடை செய்கிறது.',
        ),
        buildQuestionRow(
          categoryId: 2,
          slug: 'q_women_181',
          questionEn: 'Which helpline is widely used in India to connect women in distress to support services like 181 Women Helpline?',
          questionTa: 'இந்தியாவில் துன்பத்தில் உள்ள பெண்களை ஆதரவு சேவைகளுடன் இணைக்க பரவலாக பயன்படுத்தப்படும் உதவி எண் எது?',
          optionsEn: ['1930', '181', '139', '1033'],
          optionsTa: ['1930', '181', '139', '1033'],
          correctIndex: 1,
          explanationEn:
              'Women Helpline 181 connects women to police, medical, counselling, and One Stop Centre support in many states.',
          explanationTa:
              'பெண்கள் உதவி எண் 181 பல மாநிலங்களில் போலீஸ், மருத்துவம், ஆலோசனை, One Stop Centre ஆதரவுகளுடன் இணைக்கிறது.',
        ),
        buildQuestionRow(
          categoryId: 2,
          slug: 'q_women_hospital_refusal',
          questionEn: 'Can a hospital refuse emergency treatment to a sexual violence survivor because of paperwork or police arrival delay?',
          questionTa: 'பாலியல் வன்முறை பாதிக்கப்பட்டவருக்கு போலீஸ் வர தாமதம் அல்லது ஆவணங்கள் காரணமாக மருத்துவமனை அவசர சிகிச்சையை மறுக்கலாமா?',
          optionsEn: [
            'Yes, treatment starts only after FIR',
            'Yes, only private hospitals can treat',
            'No, emergency treatment and examination must not be denied',
            'Only if family pays first',
          ],
          optionsTa: [
            'ஆம், FIR பிறகே சிகிச்சை',
            'ஆம், தனியார் மருத்துவமனைகள் மட்டும் சிகிச்சை அளிக்கலாம்',
            'இல்லை, அவசர சிகிச்சை மற்றும் பரிசோதனை மறுக்கப்படக்கூடாது',
            'குடும்பம் முதலில் பணம் கட்டினால் மட்டும்',
          ],
          correctIndex: 2,
          explanationEn:
              'Hospitals must provide immediate medical care. Treatment cannot be denied due to police formalities or paperwork delays.',
          explanationTa:
              'மருத்துவமனைகள் உடனடி மருத்துவ சிகிச்சை அளிக்க வேண்டும். போலீஸ் நடைமுறை/ஆவண தாமதம் காரணமாக சிகிச்சை மறுக்கப்படக்கூடாது.',
        ),

        // Category 3 Children (5)
        buildQuestionRow(
          categoryId: 3,
          slug: 'q_child_pocso_duty',
          questionEn: 'Under POCSO, if an adult knows a child was sexually abused, what should they do?',
          questionTa: 'POCSO சட்டத்தின் கீழ், ஒரு குழந்தை பாலியல் துஷ்பிரயோகத்திற்கு ஆளானது என்று பெரியவர் அறிந்தால் என்ன செய்ய வேண்டும்?',
          optionsEn: [
            'Ignore it to avoid trouble',
            'Report it to police/authorities as required by law',
            'Post the child\'s details on social media',
            'Wait one year',
          ],
          optionsTa: [
            'சிக்கலை தவிர்க்க புறக்கணிக்க வேண்டும்',
            'சட்டப்படி போலீஸ்/அதிகாரிகளிடம் புகார் அளிக்க வேண்டும்',
            'குழந்தையின் விவரங்களை சமூக ஊடகத்தில் பதிவிட வேண்டும்',
            'ஒரு வருடம் காத்திருக்க வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'POCSO imposes a legal duty to report child sexual abuse. Do not expose the child\'s identity publicly.',
          explanationTa:
              'POCSO குழந்தை பாலியல் துஷ்பிரயோகத்தை புகார் செய்ய சட்ட கடமையை விதிக்கிறது. குழந்தையின் அடையாளத்தை பொதுவில் வெளியிட வேண்டாம்.',
        ),
        buildQuestionRow(
          categoryId: 3,
          slug: 'q_child_1098',
          questionEn: 'Which number is Childline in India for children in distress?',
          questionTa: 'இந்தியாவில் துன்பத்தில் உள்ள குழந்தைகளுக்கான சைல்ட்லைன் எண் எது?',
          optionsEn: ['1098', '14567', '1915', '1033'],
          optionsTa: ['1098', '14567', '1915', '1033'],
          correctIndex: 0,
          explanationEn:
              'Childline 1098 helps children in distress and can connect them to protection services.',
          explanationTa:
              'சைல்ட்லைன் 1098 துன்பத்தில் உள்ள குழந்தைகளுக்கு உதவி செய்து பாதுகாப்பு சேவைகளுடன் இணைக்கிறது.',
        ),
        buildQuestionRow(
          categoryId: 3,
          slug: 'q_child_missing_wait',
          questionEn: 'If a child goes missing, should parents wait 24 hours before filing a police complaint?',
          questionTa: 'ஒரு குழந்தை காணாமல் போனால், போலீஸ் புகார் செய்ய 24 மணி நேரம் காத்திருக்க வேண்டுமா?',
          optionsEn: [
            'Yes, always wait 24 hours',
            'No, report immediately',
            'Only wait if child is above 16',
            'Wait until social media search fails',
          ],
          optionsTa: [
            'ஆம், எப்போதும் 24 மணி நேரம் காத்திருக்க வேண்டும்',
            'இல்லை, உடனடியாக புகார் செய்ய வேண்டும்',
            'குழந்தை 16 வயதுக்கு மேல் இருந்தால் மட்டும் காத்திருக்க வேண்டும்',
            'சமூக ஊடக தேடல் தோல்வியடைந்த பிறகு காத்திருக்க வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'There is no legal waiting period for reporting a missing child. Report immediately to police and use 112/1098.',
          explanationTa:
              'காணாமல் போன குழந்தை புகாருக்கு சட்டப்படி காத்திருப்பு காலம் இல்லை. உடனே போலீஸ்/112/1098-ஐ தொடர்பு கொள்ளவும்.',
        ),
        buildQuestionRow(
          categoryId: 3,
          slug: 'q_child_labour_age',
          questionEn: 'In general, employment of children below 14 years in any occupation/process is prohibited in India (with narrow family-enterprise exception).',
          questionTa: 'பொதுவாக இந்தியாவில் 14 வயதுக்குட்பட்ட குழந்தைகளை எந்த தொழிலும்/பணியிலும் ஈடுபடுத்துவது தடைசெய்யப்பட்டதா (குறுகிய குடும்ப நிறுவன விதிவிலக்குடன்)?',
          optionsEn: ['True', 'False', 'Only in cities', 'Only in factories'],
          optionsTa: ['சரி', 'தவறு', 'நகரங்களில் மட்டும்', 'தொழிற்சாலைகளில் மட்டும்'],
          correctIndex: 0,
          explanationEn:
              'Child labour below 14 is prohibited except limited non-hazardous help in family enterprise outside school hours, subject to conditions.',
          explanationTa:
              '14 வயதுக்குட்பட்ட குழந்தை தொழிலாளர் தடை. பள்ளி நேரம் தவிர குடும்ப நிறுவனத்தில் ஆபத்தில்லாத சிறிய உதவி என்ற குறுகிய விதிவிலக்கு மட்டுமே உள்ளது.',
        ),
        buildQuestionRow(
          categoryId: 3,
          slug: 'q_child_online_blackmail',
          questionEn: 'If a stranger online blackmails a child for photos or money, what should the family do first?',
          questionTa: 'ஆன்லைனில் அந்நியர் ஒரு குழந்தையை புகைப்படம்/பணம் கேட்டு மிரட்டினால் குடும்பம் முதலில் என்ன செய்ய வேண்டும்?',
          optionsEn: [
            'Pay quickly so it ends',
            'Send more photos to negotiate',
            'Preserve evidence, stop contact, and report to cybercrime/police',
            'Delete everything and stay silent',
          ],
          optionsTa: [
            'விரைவாக பணம் கொடுத்து முடித்துவிட வேண்டும்',
            'பேச்சுவார்த்தைக்கு மேலும் புகைப்படங்களை அனுப்ப வேண்டும்',
            'சான்றுகளை சேமித்து, தொடர்பை நிறுத்தி, சைபர்/போலீசில் புகார் செய்ய வேண்டும்',
            'எல்லாவற்றையும் நீக்கி அமைதியாக இருக்க வேண்டும்',
          ],
          correctIndex: 2,
          explanationEn:
              'Do not pay or negotiate. Save screenshots/URLs/user IDs, block/report the account, and report on cybercrime.gov.in or 1930 if money was lost.',
          explanationTa:
              'பணம் கொடுக்கவோ பேச்சுவார்த்தை செய்யவோ வேண்டாம். திரைக்காட்சி/URL/பயனர் ID சேமித்து, கணக்கை தடித்து, cybercrime.gov.in அல்லது 1930-ல் புகார் செய்யவும்.',
        ),

        // Category 4 Seniors (5)
        buildQuestionRow(
          categoryId: 4,
          slug: 'q_senior_maintenance_act',
          questionEn: 'Which law allows eligible senior citizens/parents to claim maintenance from children in India?',
          questionTa: 'இந்தியாவில் தகுதியான முதியவர்கள்/பெற்றோர் குழந்தைகளிடமிருந்து பராமரிப்பு கோர எந்த சட்டம் உதவுகிறது?',
          optionsEn: [
            'Motor Vehicles Act',
            'Maintenance and Welfare of Parents and Senior Citizens Act, 2007',
            'Food Safety Act',
            'Patent Act',
          ],
          optionsTa: [
            'மோட்டார் வாகன சட்டம்',
            'பெற்றோர் மற்றும் முதியோர் பராமரிப்பு மற்றும் நலன் சட்டம், 2007',
            'உணவு பாதுகாப்பு சட்டம்',
            'காப்புரிமை சட்டம்',
          ],
          correctIndex: 1,
          explanationEn:
              'The Maintenance and Welfare of Parents and Senior Citizens Act, 2007 enables maintenance claims before Maintenance Tribunals.',
          explanationTa:
              '2007 முதியோர்/பெற்றோர் பராமரிப்பு மற்றும் நலன் சட்டம் Maintenance Tribunal மூலம் பராமரிப்பு கோர அனுமதிக்கிறது.',
        ),
        buildQuestionRow(
          categoryId: 4,
          slug: 'q_senior_14567',
          questionEn: 'What is Elder Line helpline number in India for senior citizen support?',
          questionTa: 'இந்தியாவில் முதியோர் ஆதரவுக்கான எல்டர் லைன் உதவி எண் எது?',
          optionsEn: ['14567', '1098', '1906', '139'],
          optionsTa: ['14567', '1098', '1906', '139'],
          correctIndex: 0,
          explanationEn:
              'Elder Line 14567 supports senior citizens with information, support, and referrals.',
          explanationTa:
              'எல்டர் லைன் 14567 முதியவர்களுக்கு தகவல், ஆதரவு மற்றும் பரிந்துரைகளை வழங்குகிறது.',
        ),
        buildQuestionRow(
          categoryId: 4,
          slug: 'q_senior_digital_arrest',
          questionEn: 'A caller claims to be police on video call and demands money to avoid "digital arrest". What should you do?',
          questionTa: 'வீடியோ அழைப்பில் போலீஸ் என்று கூறி "டிஜிட்டல் அரெஸ்ட்" தவிர்க்க பணம் கேட்கிறார்கள். என்ன செய்ய வேண்டும்?',
          optionsEn: [
            'Pay immediately to avoid trouble',
            'Share OTP and bank details',
            'Hang up, do not pay, and verify/report via 1930/police',
            'Install any app they suggest',
          ],
          optionsTa: [
            'சிக்கலை தவிர்க்க உடனே பணம் செலுத்த வேண்டும்',
            'OTP மற்றும் வங்கி விவரங்களை பகிர வேண்டும்',
            'அழைப்பை துண்டித்து பணம் கொடுக்காமல் 1930/போலீசில் சரிபார்த்து புகார் செய்ய வேண்டும்',
            'அவர்கள் சொன்ன எந்த ஆப்பையும் நிறுவ வேண்டும்',
          ],
          correctIndex: 2,
          explanationEn:
              '“Digital arrest” extortion calls are scams. Do not transfer money or share OTPs. Report to 1930/cybercrime and local police.',
          explanationTa:
              '"டிஜிட்டல் அரெஸ்ட்" என்று பணம் கேட்பது மோசடி. பணம்/OTP பகிர வேண்டாம். 1930/சைபர் போர்டல்/போலீசில் புகார் செய்யுங்கள்.',
        ),
        buildQuestionRow(
          categoryId: 4,
          slug: 'q_senior_property_transfer',
          questionEn: 'A senior citizen transferred property on condition of care, but the caregiver is neglecting them. What can be a lawful option?',
          questionTa: 'பராமரிப்பு நிபந்தனையுடன் சொத்தை மாற்றிய முதியவரை பராமரிப்பவர் புறக்கணிக்கிறார். சட்டபூர்வமான வழி என்ன?',
          optionsEn: [
            'Nothing can be done after transfer',
            'Seek legal remedy under Senior Citizens Act (including Tribunal) based on facts',
            'Use violence to take property back',
            'Post threats online',
          ],
          optionsTa: [
            'மாற்றிய பிறகு எதுவும் செய்ய முடியாது',
            'உண்மைகளின் அடிப்படையில் முதியோர் சட்டம்/Tribunal மூலம் சட்ட வழியை நாடலாம்',
            'சொத்தை மீட்க வன்முறை பயன்படுத்தலாம்',
            'ஆன்லைனில் மிரட்டல் பதிவிடலாம்',
          ],
          correctIndex: 1,
          explanationEn:
              'Depending on facts, senior citizens can seek maintenance/protection and legal remedies under the Senior Citizens Act through authorities/Tribunal.',
          explanationTa:
              'உண்மைகளைப் பொறுத்து, முதியவர்கள் பராமரிப்பு/பாதுகாப்பு மற்றும் சட்ட தீர்வுகளை முதியோர் சட்டத்தின் கீழ் அதிகாரிகள்/Tribunal மூலம் கோரலாம்.',
        ),
        buildQuestionRow(
          categoryId: 4,
          slug: 'q_senior_pension_grievance',
          questionEn: 'If a pension grievance is not resolved by the concerned office, where can a citizen register an online grievance?',
          questionTa: 'ஓய்வூதிய புகார் சம்பந்தப்பட்ட அலுவலகத்தில் தீர்க்கப்படாவிட்டால், ஆன்லைனில் எங்கே புகார் பதிவு செய்யலாம்?',
          optionsEn: [
            'CPGRAMS (pgportal.gov.in)',
            'A random WhatsApp group',
            'Unknown agent\'s personal UPI',
            'No complaint option exists',
          ],
          optionsTa: [
            'CPGRAMS (pgportal.gov.in)',
            'சீரற்ற WhatsApp குழு',
            'தெரியாத முகவரின் தனிப்பட்ட UPI',
            'புகார் வழி இல்லை',
          ],
          correctIndex: 0,
          explanationEn:
              'CPGRAMS is the government grievance portal for many public service complaints, including pension-related issues.',
          explanationTa:
              'CPGRAMS என்பது ஓய்வூதியம் உள்ளிட்ட பல பொதுச் சேவை புகார்களுக்கு அரசின் புகார் தளம்.',
        ),

        // Category 5 Workplace (5)
        buildQuestionRow(
          categoryId: 5,
          slug: 'q_work_minimum_wage',
          questionEn: 'Can an employer legally pay less than the notified minimum wage for covered employment?',
          questionTa: 'பொருந்தும் பணியில் அறிவிக்கப்பட்ட குறைந்தபட்ச ஊதியத்தை விட குறைவாக முதலாளி சட்டப்படி கொடுக்கலாமா?',
          optionsEn: [
            'Yes, if worker agrees verbally',
            'No, minimum wage rates notified by government must be paid',
            'Yes, during training always',
            'Only women can claim minimum wage',
          ],
          optionsTa: [
            'ஆம், தொழிலாளி வாய்மொழியாக ஒப்புக்கொண்டால்',
            'இல்லை, அரசு அறிவித்த குறைந்தபட்ச ஊதிய விகிதம் வழங்க வேண்டும்',
            'ஆம், பயிற்சி காலத்தில் எப்போதும்',
            'பெண்கள் மட்டும் குறைந்தபட்ச ஊதியம் கோரலாம்',
          ],
          correctIndex: 1,
          explanationEn:
              'Employers must pay at least the notified minimum wage for scheduled/covered employment. Keep payslips and records.',
          explanationTa:
              'பொருந்தும் பணிகளில் அரசு அறிவித்த குறைந்தபட்ச ஊதியத்தை குறைந்தபட்சமாக வழங்க வேண்டும். சம்பள ரசீது/பதிவுகளை வைத்திருங்கள்.',
        ),
        buildQuestionRow(
          categoryId: 5,
          slug: 'q_work_accident_medical',
          questionEn: 'What is the first priority after a serious workplace injury?',
          questionTa: 'பணியிடத்தில் கடுமையான காயம் ஏற்பட்டால் முதல் முன்னுரிமை என்ன?',
          optionsEn: [
            'Hide the injury to avoid blame',
            'Get immediate medical care and report it as workplace accident',
            'Sign a settlement before treatment',
            'Wait one week',
          ],
          optionsTa: [
            'குற்றச்சாட்டு வராமல் மறைக்க வேண்டும்',
            'உடனடி மருத்துவ சிகிச்சை பெற்று அதை பணியிட விபத்து என தெரிவிக்க வேண்டும்',
            'சிகிச்சைக்கு முன் ஒப்பந்தத்தில் கையொப்பமிட வேண்டும்',
            'ஒரு வாரம் காத்திருக்க வேண்டும்',
          ],
          correctIndex: 1,
          explanationEn:
              'Medical care comes first. Ensure accident is recorded and keep medical records for compensation/ESI claims.',
          explanationTa:
              'முதலில் மருத்துவ சிகிச்சை. விபத்தை பதிவு செய்ய வைத்து, இழப்பீடு/ESI கோரிக்கைக்கு மருத்துவ பதிவுகளை வைத்திருங்கள்.',
        ),
        buildQuestionRow(
          categoryId: 5,
          slug: 'q_work_epf_passbook',
          questionEn: 'How can an employee check EPF contributions?',
          questionTa: 'ஒரு ஊழியர் EPF பங்களிப்புகளை எப்படி சரிபார்க்கலாம்?',
          optionsEn: [
            'Only by guessing',
            'Through EPFO member passbook/portal using UAN (and official channels)',
            'By asking unknown agents for OTP',
            'It is impossible to check',
          ],
          optionsTa: [
            'யூகித்து மட்டும்',
            'UAN பயன்படுத்தி EPFO உறுப்பினர் பாஸ்புக்/போர்டல் மற்றும் அதிகாரப்பூர்வ வழிகளில்',
            'தெரியாத முகவர்களுக்கு OTP கொடுத்து',
            'சரிபார்க்க முடியாது',
          ],
          correctIndex: 1,
          explanationEn:
              'Employees can check EPF passbook using UAN on official EPFO services. Never share OTP with fake agents.',
          explanationTa:
              'ஊழியர்கள் UAN மூலம் அதிகாரப்பூர்வ EPFO சேவைகளில் EPF பாஸ்புக்கை சரிபார்க்கலாம். போலி முகவர்களுக்கு OTP கொடுக்க வேண்டாம்.',
        ),
        buildQuestionRow(
          categoryId: 5,
          slug: 'q_work_maternity_leave',
          questionEn: 'Under the Maternity Benefit Act, eligible women can get up to 26 weeks paid maternity leave for the first two surviving children (subject to conditions).',
          questionTa: 'மகப்பேறு நல சட்டத்தின் கீழ், தகுதியான பெண்களுக்கு முதல் இரண்டு உயிருள்ள குழந்தைகளுக்கு 26 வாரங்கள் ஊதிய மகப்பேறு விடுப்பு கிடைக்கலாம் (நிபந்தனைகளுக்கு உட்பட்டு).',
          optionsEn: ['True', 'False', 'Only 2 days', 'Only for government jobs'],
          optionsTa: ['சரி', 'தவறு', '2 நாட்கள் மட்டும்', 'அரசு வேலைக்கு மட்டும்'],
          correctIndex: 0,
          explanationEn:
              'Eligible women are entitled to maternity benefits including paid leave (26 weeks for first two, conditions apply).',
          explanationTa:
              'தகுதியான பெண்களுக்கு மகப்பேறு நலன்கள் மற்றும் ஊதிய விடுப்பு உரிமை உண்டு (முதல் இரண்டிற்கு 26 வாரங்கள், நிபந்தனைகள் பொருந்தும்).',
        ),
        buildQuestionRow(
          categoryId: 5,
          slug: 'q_work_wage_slip',
          questionEn: 'Why should workers keep payslips and attendance records?',
          questionTa: 'தொழிலாளர்கள் சம்பள ரசீது மற்றும் வருகைப் பதிவுகளை ஏன் வைத்திருக்க வேண்டும்?',
          optionsEn: [
            'They are useless',
            'They help prove wages, overtime, deductions, and service in disputes',
            'Only employer needs them',
            'To post on social media',
          ],
          optionsTa: [
            'அவை பயனற்றவை',
            'பண/கூடுதல் நேரம்/கழிவுகள்/சேவை தொடர்பான பிரச்சினைகளில் ஆதாரமாக உதவும்',
            'முதலாளிக்கு மட்டும் தேவை',
            'சமூக ஊடகத்தில் பதிவிட',
          ],
          correctIndex: 1,
          explanationEn:
              'Payslips, attendance, and bank credits are key evidence for wage, overtime, PF, and termination disputes.',
          explanationTa:
              'சம்பள ரசீது, வருகை, வங்கி வரவு ஆகியவை ஊதியம்/OT/PF/பணிநீக்கம் தொடர்பான சர்ச்சைகளில் முக்கிய ஆதாரம்.',
        ),
      ];
}
