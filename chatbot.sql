-- ============================================================
--  MAHARASHTRA FIRE SAFETY CHATBOT - COMPLETE DATABASE
--  Tables + 76 Q&A pairs with enhanced keywords
-- ============================================================

USE fire_safety_bot;

-- FAQ table
CREATE TABLE IF NOT EXISTS faq (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(50),
    question TEXT,
    answer TEXT,
    keywords TEXT
) ENGINE=InnoDB;

-- Chat history
CREATE TABLE IF NOT EXISTS chat_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    phone VARCHAR(20),
    question TEXT,
    answer TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Intents
CREATE TABLE IF NOT EXISTS intents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    keyword VARCHAR(100),
    category VARCHAR(50)
) ENGINE=InnoDB;

-- User sessions
CREATE TABLE IF NOT EXISTS user_sessions (
    phone VARCHAR(20) PRIMARY KEY,
    state VARCHAR(20) DEFAULT 'main_menu',
    category VARCHAR(50) NULL,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Related questions
CREATE TABLE IF NOT EXISTS related_questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT,
    related_question_id INT,
    FOREIGN KEY (question_id) REFERENCES faq(id) ON DELETE CASCADE,
    FOREIGN KEY (related_question_id) REFERENCES faq(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
--  Q&A PAIRS WITH ENHANCED KEYWORDS
-- ============================================================

-- CATEGORY: Amendment (5 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('Amendment','What is this amendment?','The Maharashtra Fire Prevention and Life Safety Measures (Amendment) Rules, 2025 were notified on 12th June 2025. They amend the 2009 Rules to introduce Automated Continuous Monitoring Systems (ACMS), Fire & Life Safety Auditors, updated forms, and revised fee structures.','amendment, gazette, 2025, what, june 2025, notification, about amendment'),
('Amendment','Why was this amendment introduced?','To modernise fire safety compliance, mandate IoT-based real-time monitoring, create a cadre of licensed Fire & Life Safety Auditors, and strengthen the enforcement framework under the Maharashtra Fire Prevention and Life Safety Measures Act, 2006.','why amendment, purpose, need, reason, why introduced'),
('Amendment','When did the amendment come into effect?','The notification was published in the Maharashtra Government Gazette on 12th June 2025. Phase-I of ACMS (owner/installer alerts) is effective immediately; Phase-II (fire service alerts) will follow later.','effective date, start, enforce, when, came into effect, from when'),
('Amendment','Which law was amended?','The amendment modifies the Maharashtra Fire Prevention and Life Safety Measures Rules, 2009, which were framed under the Maharashtra Fire Prevention and Life Safety Measures Act, 2006 (Mah. III of 2007).','original law, 2006 act, 2009 rules, which law, what law'),
('Amendment','Who issued this Gazette notification?','The notification was issued by the Urban Development Department, Government of Maharashtra, under the signature of Deputy Secretary Priyanka Kulkarni-Chhapwale.','issuing authority, government, urban development, who issued, who published');

-- CATEGORY: New Rules (11 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('New Rules','What are the major changes in the 2025 amendment?','Key changes include: mandatory ACMS (IoT monitoring), introduction of Form A-1 and B-1 certificates, creation of a Licensed Fire & Life Safety Auditor role, revised eligibility for Licensed Agencies, two-year license validity, court fee stamp of Rs 20 on applications, and substitution of Fire Services with Fire and Emergency Services throughout the rules.','major changes, summary, key points, changes, newly added rules, new rules, latest rules, 2025 changes, what are the changes'),
('New Rules','What has changed in the definition of Director?','Rule 3 now substitutes Director, Maharashtra Fire Services with Director, Maharashtra Fire and Emergency Services. This change is reflected across all rules and forms.','director, fire services, emergency services, definition, changed director'),
('New Rules','What is new regarding the Nominated Officer?','For A+, A and B class Municipal Corporations, the nominated officer is now explicitly a fire officer. The repetitive phrase the nominated officer shall be has been removed from sub-clauses (b) to (d) for simplicity.','nominated officer, corporation, fire officer, new, new rules'),
('New Rules','What is the new Rule 3A about?','Rule 3A introduces an Automated Continuous Monitoring System (ACMS) based on IoT for fire fighting systems. The technical requirements are specified in the new Appendix.','rule 3A, ACMS, automated monitoring, new rule, new rules'),
('New Rules','How have the National Building Code and Indian Standard Code been incorporated?','Rule 4 now explicitly requires that fire prevention and life safety measures be in accordance with the National Building Code (NBC) and Indian Standard Codes, in addition to the Act.','NBC, Indian standard, code, rule 4, national building code, new rules'),
('New Rules','What new certificates are required under Rule 4?','Two new certificates have been added: Form A-1 (compliance of ACMS at the time of installation) and Form B-1 (half-yearly maintenance certificate confirming ACMS is in good repair). Both must be issued by a Licensed Agency.','form A-1, form B-1, new certificates, certificates, new rules, required'),
('New Rules','How has the experience requirement for Licensed Agencies changed?','Rule 12 now requires at least a Degree or Diploma in specific engineering fields, and three years of experience. Old reference years (2005, 2008) have been deleted.','licensed agency, experience, qualification, rule 12, new rules'),
('New Rules','What is the new licence validity period?','Rule 14 extends the validity of a Licensed Agency licence from one year to two years.','license validity, two years, validity, new rules, how long'),
('New Rules','How are Fire and Emergency Services Fees now assessed?','Rule 19 has been substituted. The Authority or Director issues a notice in Form-Q for assessment of fees, and additional fees for extensions are based only on the new built-up area.','fees, assessment, fire service fee, rule 19, fire and emergency services fees, new rules'),
('New Rules','What changes have been made to appeal rules?','Under Rule 30, an appeal must now be filed in Form-U. The fees have been increased to Rs 20 (from Rs 10) and Rs 1000 (from Rs 500) for the appeal memorandum and enclosures, respectively.','appeal, form U, fees, rule 30, new rules'),
('New Rules','What are the new Rules 31 to 37?','These rules create the framework for Licensed Fire and Life Safety Auditors: eligibility (Rule 32), duties (Rule 33), application (Rule 34), licence (Rule 35), renewal (Rule 36), and suspension/cancellation notice (Rule 37).','fire and life safety auditor, rules 31-37, new rules, auditor');

-- CATEGORY: Compliance (9 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('Compliance','What compliances are now mandatory for building owners?','Owners must install ACMS (if applicable), obtain Form A-1 for initial compliance and Form B-1 twice a year (January and July) from a Licensed Agency, and submit these to the Chief Fire Officer or Director in person, by post, or online.','mandatory, compliance, owner, form A-1, form B-1, mandatory compliance, what is required, must do, required'),
('Compliance','Who must install Automated Continuous Monitoring System (ACMS)?','Any building or part thereof that is required to provide fire fighting systems under the Act must have ACMS installed as per the Appendix.','ACMS installation, who must install, mandatory, compliance, required'),
('Compliance','How often must a building be inspected for ACMS compliance?','A Licensed Agency must issue Form B-1 twice a year (January and July) certifying that fire fighting systems are in good repair and efficient condition.','inspection frequency, half yearly, january, july, how often, compliance, required'),
('Compliance','Who can issue Form A-1 and Form B-1 certificates?','Only a Licensed Agency (registered under Section 9 of the Act) can issue these certificates. The signatory must possess the qualifications specified in Rule 12.','licensed agency, who issues, certificate, form A-1, form B-1, compliance'),
('Compliance','What documents must be submitted along with Form A-1 or B-1?','The certificates themselves, signed by the licensed agency, must be submitted. No additional documents are mandated, but the agency must maintain inspection records (photos, videos, reports) as per SOPs.','documents, submission, A-1, B-1, required, compliance, what documents'),
('Compliance','How should certificates be submitted to the fire department?','They can be submitted in person, sent by registered post, through a courier agency, or online.','submission method, post, courier, online, submit, compliance, how to submit'),
('Compliance','What happens if rules are violated?','The Act provides for penalties including fines, suspension or revocation of approvals, and potential prosecution. Specific penalties for non-compliance with ACMS will be enforced under Section 45 and other relevant provisions.','penalty, violation, punishment, consequences, compliance, what happens'),
('Compliance','What are the penalties for non-compliance?','The amendment itself does not revise penalties, but the principal Act empowers authorities to levy fines, seal premises, or initiate legal action. The strict enforcement is expected with the new monitoring framework.','fine, penalty, non-compliance, punishment, compliance'),
('Compliance','Can the Fire Department seal a building for non-compliance?','Yes, under the principal Act, the Director or Chief Fire Officer can take action including sealing premises if fire safety measures are inadequate or not maintained.','seal building, action, fire officer, non-compliance, compliance');

-- CATEGORY: ACMS & IoT (14 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('ACMS','What is ACMS?','ACMS stands for Automated Continuous Monitoring System. It is an IoT-based system that continuously monitors the health and operational status of active and passive fire fighting systems in a building.','ACMS definition, automated continuous monitoring, what is, automated, iot, monitoring system, what is acms'),
('ACMS','Why is IoT required for fire safety?','IoT enables real-time data collection, immediate alerts via SMS/email/app, cloud logging, and future integration with fire service control rooms, ensuring 24/7 vigilance without manual checks.','IoT, internet of things, real-time, why, why iot'),
('ACMS','How does ACMS work?','Sensors and digital inputs are connected to fire equipment (pumps, tanks, detectors, etc.). Data is collected by an IoT gateway and sent via 4G/5G/Ethernet/WiFi to a cloud server every 1 minute. Alerts are generated if parameters deviate.','how ACMS works, gateway, cloud, working, how does it work'),
('ACMS','What equipment is monitored under ACMS?','Hydrant and sprinkler pumps (main/standby/jockey/booster), diesel tank level, water tank levels (underground and overhead), pump power status, hydrant/sprinkler riser pressure, fire detection panel health, manual call points, public address system, staircase/lift lobby pressurisation fans, basement ventilation fans.','monitored equipment, pumps, tanks, fans, detectors, what equipment'),
('ACMS','What are the two phases of ACMS implementation?','Phase I: Alerts are sent only to the owner/occupier and the system installer (Licensed Agency). Phase II: Critical alarms (power failure, low pressure, fire/fault conditions) are sent directly to the local Fire and Emergency Services. Phase II will be implemented at a later stage.','phases, phase I, phase II, fire service alerts, implementation'),
('ACMS','How are cloud notifications sent?','The cloud portal sends real-time alerts via SMS, email, or a mobile app. An alarm is also triggered if no data is received from the gateway for more than 15 minutes.','cloud notifications, SMS, email, app, alerts, how notifications'),
('ACMS','What protocol is used for data transmission?','MQTTS protocol is used for machine-to-machine communication. The system must support future API integration for fire department access.','MQTTS, protocol, API, data transmission'),
('ACMS','What connectivity options are required for ACMS?','The IoT gateway must support 4G/5G, Ethernet, WiFi or any other reliable wired/wireless medium, with a UPS backup of at least 7 hours.','connectivity, 4G, 5G, Ethernet, WiFi, UPS, required'),
('ACMS','What data parameters are monitored for the hydrant system?','Main hydrant pump run status, standby pump run status, diesel tank level, power to main pump, hydrant riser low pressure (less than 5 Bar), jockey pump run status, booster pump run status.','hydrant parameters, pressure, pump status, monitored'),
('ACMS','How is the fire water tank level monitored?','Underground and overhead tank levels are monitored using an ultrasonic water level device. Low-level alerts are sent to the cloud.','tank level, ultrasonic, water tank, monitored'),
('ACMS','What sprinkler parameters are monitored?','Main sprinkler pump run status, power to main sprinkler pump, and sprinkler riser low pressure.','sprinkler, pump, riser pressure, monitored'),
('ACMS','How is the fire detection system integrated?','The fire alarm control panel provides POTS (Plain Old Telephone Service) free contacts to monitor detection operation status, control panel health, battery status, and manual call point operation.','detection system, fire panel, POTS, integrated'),
('ACMS','Can the ACMS generate maintenance reports?','Yes, the cloud portal must provide data reports and alarm reports with time stamps. Events are stored in an open-source database with at least 99% uptime.','reports, cloud portal, logs, maintenance'),
('ACMS','Who installs the ACMS?','The Licensed Agency appointed under Section 9 of the Act is responsible for designing, installing, and commissioning the ACMS in line with the Appendix.','licensed agency installer, ACMS installation, who installs, install');

-- CATEGORY: Responsibilities (7 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('Responsibilities','Who is responsible for ensuring compliance with the 2025 amendment?','The owner or occupier of the building is ultimately responsible for providing and maintaining fire safety measures, including ACMS, and submitting the required certificates.','owner responsibility, occupier, responsible, compliance, who is responsible, owner duties'),
('Responsibilities','What are the owner specific responsibilities under the new rules?','Arrange installation of ACMS, engage a Licensed Agency, obtain Form A-1 after installation and Form B-1 every January and July, ensure all fire systems are in good repair, and submit certificates to the Chief Fire Officer.','owner duties, form A-1, B-1, responsibilities, owner specific'),
('Responsibilities','What is the occupier role if the building is tenanted?','The occupier must cooperate with the owner, allow inspections, and not tamper with fire safety systems. In many cases the occupier is jointly responsible for maintenance.','occupier, tenant, cooperation, role, responsibilities'),
('Responsibilities','What is the role of a consultant (architect/engineer)?','Consultants must design buildings in accordance with NBC, Indian Standards, and the Fire Act. They are not directly mentioned in this amendment, but their plans must now account for ACMS provisions.','consultant, architect, engineer, role, responsibilities'),
('Responsibilities','What is the Licensed Agency responsibility?','The agency must install, test, and certify ACMS (Form A-1), conduct half-yearly inspections, issue Form B-1, maintain records (photos/videos), and ensure that its signatory possesses Rule 12 qualifications.','licensed agency role, certificate issuer, responsibility, agency duties'),
('Responsibilities','What are the duties of the Fire Department (MFES)?','The Director/Chief Fire Officer receives certificates, conducts inspections under Section 5, issues compliance reports in Form I, grants approvals, and enforces penalties. They also oversee the licensing of agencies and auditors.','fire department, MFES, director, inspection, duties, responsibilities'),
('Responsibilities','Can a building owner be penalised for a faulty ACMS?','Yes, if the ACMS is not installed or maintained, the owner is liable. The Licensed Agency can also be held accountable if it issued a false certificate.','penalty owner, ACMS failure, faulty, liable, responsibilities');

-- CATEGORY: Inspector / Auditor (10 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('Inspector','What is a Fire and Life Safety Auditor?','A newly created licensed professional who conducts a 360-degree fire safety audit of buildings, evaluates all active and passive measures, and issues a certificate in Form V.','auditor, fire and life safety auditor, FLS auditor, what is, fire auditor, life safety auditor, who can audit'),
('Inspector','Who can become a Fire and Life Safety Auditor?','An individual or association of persons where the proprietor/partner/director possesses specific qualifications: either a degree/diploma in Fire Engineering with 20+ years of experience (10 as Station Officer), OR a degree in any discipline with a PG Diploma in Fire and 7+ years in fire safety/installation work.','eligibility, qualification, auditor, rule 32, who can become, inspector'),
('Inspector','What are the exact qualifications for a Fire and Life Safety Auditor (Category A)?','(i) Degree/Adv. Diploma/Diploma in Fire Engineering from NFSC, or Fellow of IFE (UK), or Degree in Fire Engineering from UGC/AICTE approved institution; AND (ii) 20 years experience, of which at least 10 years as Station Officer or Fire Safety Manager, with experience in plan scrutiny, inspection, and compliance.','category A, auditor qualifications, 20 years experience, qualifications, inspector'),
('Inspector','What are the qualifications for Category B auditor?','(i) A degree in any discipline with PG Diploma in Fire from a recognised university, OR a degree in Mechanical/Electrical/Electronics/Chemical/Civil Engineering; AND (ii) minimum 7 years of experience in fire protection installation or fire and life safety in statutory companies/industries.','category B, auditor, 7 years experience, qualifications, inspector'),
('Inspector','Can an organisation be licensed as a Fire and Life Safety Auditor?','Yes, provided at least one member (proprietor/partner/director) possesses the required qualifications. The licence is non-transferable and any change in partners/directors must be reported to the Director.','organisation, association of persons, license, company, inspector'),
('Inspector','What documents are needed for an auditor licence application?','Application in Form W, court fee stamp of Rs 20, fee of Rs 25,000, photograph, firm registration documents, list of machinery/tools, self-attested certificate of not being blacklisted, and (for renewal) a self-declaration of previous year audit work.','documents auditor, form W, application, required, inspector'),
('Inspector','How long is a Fire and Life Safety Auditor licence valid?','Two years from the date of issue.','validity auditor, two years, how long, inspector'),
('Inspector','What are the duties of a Fire and Life Safety Auditor?','(i) 360-degree fire risk assessment, (ii) verify construction compliance, (iii) control ignition sources, (iv) evaluate storage compatibility, (v) check electrical hazards, (vi) test active and passive systems, (vii) evaluate Building Management System/Fire Control Room, (viii) assess staff training and readiness, (ix) submit signed Form V with audit report, (x) maintain photographic/video evidence with date/time stamp and owner representative signature.','duties auditor, 360 degree, form V, responsibilities, inspector'),
('Inspector','What is Form V?','Form V is the certificate issued by a Licensed Fire and Life Safety Auditor after evaluating fire prevention and life safety measures. It certifies that the systems are in good repair and efficient working condition.','form V, auditor certificate, what is, inspector'),
('Inspector','Can an auditor licence be suspended?','Yes, the Director may suspend or cancel the licence after issuing a show-cause notice in Form Y if contraventions or irregularities are found.','suspension, cancellation, auditor license, form Y, inspector');

-- CATEGORY: SOP (8 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('SOP','What should I do during an inspection?','Allow the inspecting officer (from MFES) or the Licensed Agency access to all fire installations. Ensure the owner/occupier or authorised representative is present. The officer will issue Form I if contraventions are found.','inspection, procedure, officer access, during, steps, process, how to, sop'),
('SOP','How should fire fighting equipment be maintained?','Maintain all systems as per manufacturer instructions and NBC. Conduct periodic tests (e.g., pump run, alarm test) and keep a logbook. ACMS will assist in continuous monitoring.','maintenance, logbook, testing, equipment, steps, process, how to, sop'),
('SOP','What should happen before a certification visit (Form A-1/B-1)?','The Licensed Agency will test all ACMS sensors, verify cloud connectivity, check alarm generation, and ensure all parameters listed in the Appendix are functioning. The building must be ready with all systems operational.','pre-certification, testing, agency visit, before, steps, sop'),
('SOP','How should ACMS be tested periodically?','The gateway data upload (every 1 min), alarm generation on parameter deviation, UPS backup (7 hours), and 15-min no-data alert must be verified. The agency should simulate fault conditions to confirm alerts.','ACMS testing, gateway, backup, periodically, steps, sop'),
('SOP','How often should maintenance occur?','Routine maintenance as per manufacturer guidelines. Additionally, the Licensed Agency must inspect and certify the ACMS every six months (January and July) using Form B-1.','half yearly maintenance, january july, how often, maintenance, sop'),
('SOP','What records should be maintained by the building owner?','All Form A-1 and B-1 certificates, inspection reports, maintenance logs, and photographs/videos from the auditor/agency. These should be preserved for at least the validity period of the fire approvals.','records, documents, retain, maintain, sop'),
('SOP','How are reports submitted to the fire department?','Certificates (Form A-1, B-1, V) can be handed over in person, mailed by registered post/courier, or uploaded through an online portal (if available).','submission, report, online, submit, steps, sop'),
('SOP','What happens after an inspection by the Fire Department?','If no inadequacies are found, the building is compliant. If contraventions exist, the inspecting officer issues a report in Form I and may specify a timeline for rectification. Failure to comply can lead to enforcement action.','post inspection, form I, contraventions, after, steps, sop');

-- CATEGORY: Citizen (6 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('Citizen','Why is fire safety important for me?','Fire safety measures protect your life, family, and property. The new ACMS ensures 24/7 monitoring, reducing the risk of undetected system failures.','importance, citizen, life safety, why, public, common man, for me, common citizen, public awareness, for public'),
('Citizen','How does the 2025 amendment benefit common citizens?','It brings automated oversight, qualified auditors, and stricter compliance, meaning safer residential and commercial buildings, quicker emergency responses, and accountability from owners and agencies.','benefits, public, safer buildings, citizen, common man'),
('Citizen','How can I check if my building is compliant?','Ask the society/owner for copies of Form A-1 (ACMS compliance) and Form B-1 (latest half-yearly certificate). These should be displayed or available. You can also contact the local fire station.','check building, ask owner, certificates, compliant, citizen, how to check'),
('Citizen','Who should I contact if I notice fire safety violations?','Contact the Director, Maharashtra Fire and Emergency Services, or the Chief Fire Officer of your municipal corporation. You can file a complaint in writing or through available online channels.','report violation, contact fire service, violations, citizen, who to contact'),
('Citizen','Can a resident request an inspection?','Yes, residents can bring concerns to the fire department. The department has the power to inspect under Section 5 of the Act after giving notice.','request inspection, resident right, request, citizen'),
('Citizen','What should I do if I see a fire?','Immediately call the fire brigade (101), activate the nearest manual call point if available, and evacuate following the building emergency plan.','emergency, fire, call 101, what to do, citizen');

-- CATEGORY: Department (6 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('Department','What is the role of Maharashtra Fire and Emergency Services?','It is the nodal state department responsible for fire prevention, life safety, emergency response, enforcement of the Fire Act, licensing of agencies and auditors, and approval of building fire safety plans.','MFES, role, department, fire and emergency services, government, fire service, mfes'),
('Department','What is the Director role under the new rules?','The Director, Maharashtra Fire and Emergency Services, grants licences to agencies and auditors, receives certificates, issues notices (Form Q, Y), and oversees overall compliance.','director, license, notices, role, department, government'),
('Department','Who grants licences to Fire and Life Safety Auditors?','The Director, Maharashtra Fire and Emergency Services, grants the auditor licence in Form X.','licence granting, director, form X, who grants, department'),
('Department','Who approves inspections and certificates?','The Director or Chief Fire Officer receives and acknowledges Forms A-1, B-1, and V. They do not approve each certificate but monitor compliance and can conduct their own inspections under Section 5.','approval, receive certificates, who approves, department'),
('Department','How do departments monitor compliance?','Through the submission of periodic certificates, random inspections, and in future, direct integration with ACMS Phase II for critical alarms.','monitor compliance, department, phase II, how, government'),
('Department','Where is the Director office located?','Urban Development Department, Mantralaya (Main Building), 4th floor, Madam Cama Marg, Hutatma Rajguru Chowk, Mumbai 400 032.','address, mantralaya, mumbai, location, office, department');

-- CATEGORY: FAQ (10 questions)
INSERT INTO faq (category, question, answer, keywords) VALUES
('FAQ','What is the Maharashtra Fire Prevention and Life Safety Measures Act, 2006?','It is the principal state Act (Mah. III of 2007) that provides for fire prevention, life safety measures, and the constitution of fire services in Maharashtra. The 2025 amendment updates the rules under this Act.','principal act, 2006, fire act, what is, general, basic, common question'),
('FAQ','What is the difference between Form A-1 and Form B-1?','Form A-1 certifies initial compliance of ACMS after installation. Form B-1 is a half-yearly certificate confirming ongoing maintenance and efficient working.','form A-1 vs B-1, difference, comparison, general, basic, common question'),
('FAQ','What is the National Building Code (NBC)?','The National Building Code of India provides comprehensive guidelines for building construction, including fire and life safety. The amendment mandates compliance with NBC in addition to the Act.','NBC, national building code, what is, general, basic, common question'),
('FAQ','What is the Indian Standard Code for fire safety?','The Indian Standard (IS) codes (e.g., IS 2189, IS 2190) prescribe specifications for fire fighting equipment and installation. Rule 4 now requires adherence to these standards.','IS code, indian standard, what is, general, basic, common question'),
('FAQ','What are Active and Passive fire protection measures?','Active measures include systems that require action or response (sprinklers, alarms, pumps). Passive measures are built-in features (fire-resistant walls, compartmentation, pressurisation). ACMS monitors both.','active passive, fire protection, what are, general, basic, common question'),
('FAQ','What is a POTS contact from a fire panel?','Plain Old Telephone Service (POTS) contacts are dry relay outputs from a fire alarm control panel that can be used to signal alarm/fault conditions to the ACMS gateway.','POTS, fire panel contact, what is, general, basic, common question'),
('FAQ','What is the fee for a Fire and Life Safety Auditor licence?','Rs 25,000, plus a court fee stamp of Rs 20 on the application form (Form W).','auditor fee, license fee, cost, how much, general, basic, common question'),
('FAQ','Can I submit documents online?','Yes, the amendment explicitly allows submission of certificates (A-1, B-1, V) online, in addition to in-person, post, or courier.','online submission, digital, submit online, general, basic, common question'),
('FAQ','What is the validity of a Licensed Agency licence now?','Two years (previously one year).','agency license validity, two years, how long, general, basic, common question'),
('FAQ','What is a Licensed Agency?','A firm or individual licensed under Section 9 of the Act to carry out the work of providing, installing, and maintaining fire prevention and life safety measures, including ACMS.','licensed agency, section 9, what is, general, basic, common question');

-- ============================================================
--  INTENTS - Keyword to Category Mapping
-- ============================================================
INSERT INTO intents (keyword, category) VALUES
('amendment','Amendment'), ('2025','Amendment'), ('gazette','Amendment'),
('new rules','New Rules'), ('changes','New Rules'), ('modified','New Rules'), ('newly added','New Rules'),
('compliance','Compliance'), ('mandatory','Compliance'), ('certificate','Compliance'),
('ACMS','ACMS'), ('iot','ACMS'), ('monitoring','ACMS'), ('sensor','ACMS'),
('owner','Responsibilities'), ('responsibility','Responsibilities'), ('occupier','Responsibilities'),
('auditor','Inspector'), ('inspector','Inspector'), ('license','Inspector'),
('sop','SOP'), ('procedure','SOP'), ('maintenance','SOP'),
('citizen','Citizen'), ('public','Citizen'), ('resident','Citizen'),
('department','Department'), ('director','Department'), ('fire service','Department'),
('penalty','Compliance'), ('fine','Compliance'), ('fee','Compliance');

-- ============================================================
--  RELATED QUESTIONS
-- ============================================================
INSERT INTO related_questions (question_id, related_question_id) VALUES
(1,3), (3,1), (1,4), (4,1), (6,10), (10,6), (7,8), (8,7),
(17,18), (18,17), (17,19), (19,17), (22,26), (26,22),
(29,30), (30,29), (31,32), (32,31), (38,39), (39,38),
(45,47), (47,45), (50,51), (51,50), (55,56), (56,55),
(62,63), (63,62), (68,71), (71,68);