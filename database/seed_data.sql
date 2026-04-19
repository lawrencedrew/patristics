-- Seed data: Core Church Fathers and foundational texts
-- This is a starter set; the database will grow over time

-- ============================================================
-- AUTHORS: Apostolic Fathers
-- ============================================================

INSERT INTO authors (name, name_greek, birth_year, death_year, era, tradition, episcopal_see, feast_day, title, biography, theological_significance) VALUES
('Clement of Rome', 'Κλήμης Ῥώμης', 35, 99, 'Apostolic', 'Greek', 'Rome', 'November 25', 'Pope of Rome',
 'Third or fourth bishop of Rome. Knew the Apostles Peter and Paul directly. His letter to the Corinthians is one of the earliest extant Christian documents outside the New Testament.',
 'Earliest witness to Roman primacy of honour and apostolic succession. First use of the phoenix as a resurrection symbol. Key source for early church order.'),

('Ignatius of Antioch', 'Ἰγνάτιος Ἀντιοχείας', 35, 108, 'Apostolic', 'Greek', 'Antioch', 'December 20', 'the God-Bearer (Θεοφόρος)',
 'Third bishop of Antioch, disciple of the Apostle John. Wrote seven letters while being transported to Rome for martyrdom. Fed to lions in the Colosseum.',
 'Earliest witness to monarchical episcopate, the Real Presence in the Eucharist, and the term "Catholic Church" (καθολικὴ ἐκκλησία). Central to Orthodox ecclesiology.'),

('Polycarp of Smyrna', 'Πολύκαρπος Σμύρνης', 69, 155, 'Apostolic', 'Greek', 'Smyrna', 'February 23', 'Bishop of Smyrna',
 'Disciple of the Apostle John. Bridge figure between apostolic and post-apostolic periods. Martyred at age 86, his death account is the earliest martyrdom narrative outside the NT.',
 'Living link to the Apostles. His letter to the Philippians preserves early ethical teaching. The Martyrdom of Polycarp shaped all subsequent hagiography.'),

('The Didache', NULL, NULL, NULL, 'Apostolic', 'Greek', NULL, NULL, 'Teaching of the Twelve Apostles',
 'Anonymous church order, likely from Syria. Possibly the earliest Christian document outside the NT (c. 50-120 AD). Rediscovered in 1873 in Constantinople.',
 'Invaluable witness to early liturgical practice: baptismal formula, Eucharistic prayers, fasting discipline, church governance. Shows Jewish-Christian continuity.');

-- ============================================================
-- AUTHORS: Ante-Nicene Fathers
-- ============================================================

INSERT INTO authors (name, name_greek, birth_year, death_year, era, tradition, episcopal_see, feast_day, title, biography, theological_significance) VALUES
('Justin Martyr', 'Ἰουστῖνος ὁ Μάρτυς', 100, 165, 'Ante-Nicene', 'Greek', NULL, 'June 1', 'Philosopher and Martyr',
 'Palestinian philosopher who converted after studying Platonism, Stoicism, and Pythagoreanism. Founded a school in Rome. Beheaded under Marcus Aurelius.',
 'First major Christian apologist. Logos theology: Christ as the divine Logos partially known to pagan philosophers (logos spermatikos). First detailed description of the Eucharistic liturgy.'),

('Irenaeus of Lyon', 'Εἰρηναῖος Λουγδούνου', 130, 202, 'Ante-Nicene', 'Greek', 'Lyon', 'June 23', 'Bishop of Lyon',
 'Born in Smyrna, heard Polycarp preach. Migrated to Gaul. Bridge between Eastern and Western Christianity. His Against Heresies is the foundational anti-Gnostic work.',
 'Father of Christian theology proper. Recapitulation theory of atonement. Rule of Faith. Apostolic succession as guarantor of truth. Canon consciousness. Theosis ("God became man so that man might become God").'),

('Clement of Alexandria', 'Κλήμης Ἀλεξανδρείας', 150, 215, 'Ante-Nicene', 'Greek', NULL, NULL, 'Head of Catechetical School',
 'Athenian convert, head of the Catechetical School of Alexandria. Teacher of Origen. Fled Alexandria during persecution of Septimius Severus.',
 'Christian Platonist. Pioneered the synthesis of Greek philosophy and Christian revelation. True Gnostic vs heretical gnosis. Pedagogy of the Logos. Influenced all subsequent Alexandrian theology.'),

('Origen of Alexandria', 'Ὠριγένης', 185, 254, 'Ante-Nicene', 'Greek', NULL, NULL, 'Adamantius',
 'Greatest scholar of the early Church. Head of the Catechetical School. Produced the Hexapla. Castrated himself (literally interpreting Matt 19:12). Tortured during Decian persecution, died from injuries.',
 'Father of biblical exegesis (literal, moral, allegorical/spiritual senses). Massive influence on all subsequent theology. Some positions later condemned (pre-existence of souls, apokatastasis, subordinationism). Orthodox tradition distinguishes "Origen" from "Origenism."'),

('Tertullian', NULL, 160, 220, 'Ante-Nicene', 'Latin', NULL, NULL, 'Father of Latin Theology',
 'North African lawyer, first major Latin theologian. Coined the term "Trinity" (trinitas). Later joined the Montanist movement, which limits his authority in Orthodox tradition.',
 'Created Latin theological vocabulary: trinitas, persona, substantia. Paradoxical style ("credo quia absurdum" — often misattributed). Important for Trinity and Christology despite his later Montanism.'),

('Cyprian of Carthage', NULL, 210, 258, 'Ante-Nicene', 'Latin', 'Carthage', 'August 31', 'Bishop of Carthage',
 'North African bishop, convert from rhetoric. Guided the Church through the Decian persecution. Martyred under Valerian. Disagreed with Pope Stephen I over rebaptism of heretics.',
 'Ecclesiology: "He cannot have God for his Father who does not have the Church for his mother." Unity of the Church rooted in episcopal collegiality. Lapsed controversy shaped penitential discipline.'),

('Athanasius of Alexandria', 'Ἀθανάσιος Ἀλεξανδρείας', 296, 373, 'Ante-Nicene', 'Greek', 'Alexandria', 'January 18', 'the Great',
 'Deacon at Nicaea (325), then Patriarch of Alexandria for 45 years. Exiled five times by four emperors for defending Nicene orthodoxy against Arianism. "Athanasius contra mundum."',
 'Champion of Nicene Christology: homoousios. On the Incarnation is the classic statement of Orthodox soteriology. First to list the 27 NT books (367 Festal Letter). Popularized monasticism via Life of Antony.');

-- ============================================================
-- AUTHORS: Nicene and Post-Nicene Fathers
-- ============================================================

INSERT INTO authors (name, name_greek, birth_year, death_year, era, tradition, episcopal_see, feast_day, title, biography, theological_significance) VALUES
('Basil of Caesarea', 'Βασίλειος Καισαρείας', 330, 379, 'Nicene', 'Greek', 'Caesarea in Cappadocia', 'January 1', 'the Great',
 'One of the Cappadocian Fathers. Studied in Athens with Gregory of Nazianzus. Founded cenobitic monasticism in the East. His liturgy is still used in Orthodox worship.',
 'Pneumatology: On the Holy Spirit established the Spirit''s full divinity. Trinitarian formula: one ousia, three hypostaseis. Monastic Rules shaped all Eastern monasticism. Liturgy of St. Basil.'),

('Gregory of Nazianzus', 'Γρηγόριος Ναζιανζηνός', 329, 390, 'Nicene', 'Greek', 'Constantinople', 'January 25', 'the Theologian',
 'Cappadocian Father. Briefly patriarch of Constantinople (381). Presided over the Council of Constantinople. Called "the Theologian" — a title shared only with the Apostle John and Symeon the New Theologian.',
 'Five Theological Orations: definitive statement of Trinitarian doctrine. "What is not assumed is not healed" — foundational for Christology. Supreme rhetorician of the Greek Fathers.'),

('Gregory of Nyssa', 'Γρηγόριος Νύσσης', 335, 395, 'Nicene', 'Greek', 'Nyssa', 'January 10', 'Father of Fathers',
 'Youngest Cappadocian, brother of Basil. Most philosophically sophisticated of the three. Bishop of the small town of Nyssa but a towering intellect.',
 'Apophatic theology: infinite incomprehensibility of God. Epektasis: eternal progress into God. Against Eunomius: definitive refutation of Neo-Arianism. Life of Moses: classic of mystical theology. Influenced Maximus and Palamas.'),

('John Chrysostom', 'Ἰωάννης Χρυσόστομος', 349, 407, 'Post-Nicene', 'Greek', 'Constantinople', 'November 13', 'Golden-Mouth',
 'Greatest preacher of the early Church. Patriarch of Constantinople. Exiled twice for criticizing Empress Eudoxia and the court. Died in exile. His liturgy is the standard Orthodox Eucharistic rite.',
 'Supreme exegete of the Antiochene school (literal-historical method). Social justice: radical teaching on wealth and poverty. Liturgy of St. John Chrysostom. Over 700 homilies extant. Paschal Homily read every Easter.'),

('Cyril of Alexandria', 'Κύριλλος Ἀλεξανδρείας', 376, 444, 'Post-Nicene', 'Greek', 'Alexandria', 'June 9', 'Pillar of Faith',
 'Patriarch of Alexandria. Principal opponent of Nestorius. Presided over the Council of Ephesus (431). Controversial political figure but doctrinally authoritative.',
 'Hypostatic union: one physis of God the Word incarnate. Theotokos. Twelve Anathemas. Definitive Christology that became the basis for Chalcedon. "One of the Holy Trinity suffered in the flesh."'),

('Maximus the Confessor', 'Μάξιμος ὁ Ὁμολογητής', 580, 662, 'Later Byzantine', 'Greek', NULL, 'January 21', 'the Confessor',
 'Byzantine monk-theologian. Opposed Monothelitism (one will in Christ). Had his tongue cut out and right hand cut off for refusing to accept imperial heresy. Died in exile. Vindicated at Constantinople III (681).',
 'Greatest systematic theologian of the East. Cosmic liturgy: creation as theophany. Two wills, two energies in Christ. Synthesis of Cappadocians, Ps-Dionysius, and Chalcedon. Logoi of creation. Gnomic vs natural will.'),

('John of Damascus', 'Ἰωάννης Δαμασκηνός', 676, 749, 'Later Byzantine', 'Greek', NULL, 'December 4', 'the Last of the Fathers',
 'Monk at Mar Saba monastery. Served as administrator under the Umayyad Caliphate. Three Treatises on the Divine Images defended icons against iconoclasm. The Fount of Knowledge is the first systematic theology.',
 'Summa of Greek patristic thought. Exact Exposition of the Orthodox Faith: systematic theology for the East (equivalent to Aquinas for the West). Icon theology: image theory grounded in Incarnation. Hymnographer (Octoechos).'),

('Symeon the New Theologian', 'Συμεὼν ὁ Νέος Θεολόγος', 949, 1022, 'Palamite', 'Greek', NULL, 'March 12', 'the New Theologian',
 'Byzantine mystic and poet. Abbot of St. Mamas monastery in Constantinople. Exiled for his radical insistence on experiential knowledge of God. Third person to receive the title "Theologian."',
 'Experience of divine light as criterion of authentic theology. Insisted all Christians can and must experience the Holy Spirit consciously. Weeping as spiritual gift. Bridge between patristic and hesychast traditions.'),

('Gregory Palamas', 'Γρηγόριος Παλαμᾶς', 1296, 1359, 'Palamite', 'Greek', 'Thessaloniki', 'November 14 / Second Sunday of Great Lent', 'the Hesychast',
 'Athonite monk, then Archbishop of Thessaloniki. Defended hesychast prayer against Barlaam of Calabria. His theology was affirmed by the councils of 1341, 1347, and 1351.',
 'Essence-energies distinction: God is unknowable in essence but truly participable in his uncreated energies. Theosis is real participation in divine life, not metaphor. Uncreated Light of Tabor. Crowning synthesis of Orthodox theology.');

-- ============================================================
-- ECUMENICAL COUNCILS
-- ============================================================

INSERT INTO councils (name, council_type, year, location, convened_by, number_of_bishops, primary_issue, dogmatic_definitions, canons_summary, heresies_condemned, key_figures, significance) VALUES
('First Council of Nicaea', 'Ecumenical', 325, 'Nicaea (Bithynia)', 'Emperor Constantine I', 318,
 'The Arian controversy: Is the Son of the same substance (homoousios) as the Father, or a creature?',
 'Nicene Creed (original form). The Son is "of one substance (homoousios) with the Father," "begotten not made," "true God from true God."',
 '20 canons on church discipline, Easter date, readmission of lapsed, organization of provinces.',
 'Arianism (Arius): the Son is a creature, "there was when he was not."',
 'Athanasius (deacon), Alexander of Alexandria, Hosius of Cordoba, Eusebius of Caesarea, Arius',
 'First ecumenical council. Established the homoousios as the touchstone of Christological orthodoxy. Created the conciliar model for resolving doctrinal disputes.'),

('First Council of Constantinople', 'Ecumenical', 381, 'Constantinople', 'Emperor Theodosius I', 150,
 'Pneumatology: the divinity of the Holy Spirit. Also Apollinarianism.',
 'Niceno-Constantinopolitan Creed (the Creed used in liturgy today). Holy Spirit "proceeds from the Father," "with the Father and the Son together is worshipped and glorified."',
 '7 canons. Canon 3: Constantinople has primacy of honour after Rome (seeds of later controversy).',
 'Macedonianism/Pneumatomachi (denied divinity of Spirit), Apollinarianism (denied Christ had human mind), remnants of Arianism.',
 'Gregory of Nazianzus (president, briefly), Gregory of Nyssa, Meletius of Antioch',
 'Completed Trinitarian dogma. The Creed recited in every Orthodox liturgy comes from this council.'),

('Council of Ephesus', 'Ecumenical', 431, 'Ephesus', 'Emperor Theodosius II', 200,
 'Christological: Is Mary Theotokos (God-bearer) or merely Christotokos (Christ-bearer)?',
 'Mary is truly Theotokos. The one born of her is one and the same Son, both God and man. Anathematized Nestorius.',
 '8 canons. Affirmed the Nicene Creed may not be altered.',
 'Nestorianism: two persons in Christ, the divine Logos and the human Jesus, joined by moral union only.',
 'Cyril of Alexandria, Nestorius of Constantinople, John of Antioch, Pope Celestine I (legates)',
 'Secured the unity of Christ''s person. Theotokos as Christological (not merely Mariological) dogma.'),

('Council of Chalcedon', 'Ecumenical', 451, 'Chalcedon', 'Emperor Marcian', 520,
 'Christological: How do the two natures (divine and human) relate in the one person of Christ?',
 'Chalcedonian Definition: Christ is one person (hypostasis) in two natures (physeis), "without confusion, without change, without division, without separation" (ἀσυγχύτως, ἀτρέπτως, ἀδιαιρέτως, ἀχωρίστως).',
 '27 canons. Canon 28: Constantinople equal privileges to Rome (rejected by Rome).',
 'Eutychianism/Monophysitism: Christ has only one nature after the union (the human absorbed into the divine).',
 'Pope Leo I (Tome of Leo), Dioscorus of Alexandria (deposed), Emperor Marcian',
 'Definitive Christological formula. The four adverbs became the grammar of Christology. Led to the Oriental Orthodox schism.'),

('Second Council of Constantinople', 'Ecumenical', 553, 'Constantinople', 'Emperor Justinian I', 165,
 'Reconciliation with non-Chalcedonians by condemning three Nestorian-leaning writers (Three Chapters).',
 'Condemned the Three Chapters (Theodore of Mopsuestia, certain writings of Theodoret and Ibas). Affirmed Cyrilline Christology within Chalcedonian framework.',
 '14 anathemas.',
 'Origenism (certain propositions attributed to Origen, including pre-existence of souls). Neo-Nestorianism.',
 'Emperor Justinian, Pope Vigilius (reluctant assent)',
 'Interpreted Chalcedon in a Cyrilline direction. "Neo-Chalcedonian" synthesis. Condemnation of Origenist propositions.'),

('Third Council of Constantinople', 'Ecumenical', 681, 'Constantinople', 'Emperor Constantine IV', 174,
 'Does Christ have one will (Monothelitism) or two wills (Dyothelitism)?',
 'Christ has two natural wills and two natural energies/operations, divine and human, without confusion or opposition. The human will follows the divine will freely, not by compulsion.',
 '1 canon (Quinisext Council in 692 supplied disciplinary canons).',
 'Monothelitism (one will in Christ), Monoenergism (one energy/operation). Pope Honorius I condemned posthumously.',
 'Maximus the Confessor (vindicated posthumously), Emperor Constantine IV',
 'Completed Christological dogma. Safeguarded the full reality of Christ''s human freedom and agency. Vindicated Maximus the Confessor.'),

('Second Council of Nicaea', 'Ecumenical', 787, 'Nicaea', 'Empress Irene', 367,
 'The legitimacy of venerating icons (holy images).',
 'Icons are to be venerated (proskynesis/τιμητικὴ προσκύνησις) but not worshipped with latria (λατρεία, due to God alone). "The honour paid to the image passes to the prototype." Iconoclasm is heresy.',
 '22 canons on church discipline and monasticism.',
 'Iconoclasm: the veneration of images is idolatry.',
 'Patriarch Tarasios, Empress Irene, John of Damascus (writings cited extensively)',
 'Established the theology of the image grounded in the Incarnation. "He who does not venerate icons does not believe in the Incarnation." Triumph of Orthodoxy (843) celebrates this council.');

-- ============================================================
-- HERESIES
-- ============================================================

INSERT INTO heresies (name, founder, period, core_error, orthodox_refutation, condemned_at, key_refuters, modern_echoes) VALUES
('Arianism', 'Arius of Alexandria', '4th century',
 'The Son/Logos is a creature, the first and greatest of creatures, but not God by nature. "There was when he was not." The Son is homoiousios (of similar substance) not homoousios (of the same substance).',
 'The Son is eternally begotten of the Father, homoousios (consubstantial). Begetting is not making. The Son is true God from true God.',
 'Nicaea I (325), Constantinople I (381)',
 'Athanasius, Cappadocians, Hilary of Poitiers',
 'Jehovah''s Witnesses, Unitarianism, some forms of liberal Protestantism'),

('Nestorianism', 'Nestorius of Constantinople', '5th century',
 'Two separate persons (prosopa) in Christ — a divine person and a human person joined by moral conjunction. Mary bore the human person only (Christotokos, not Theotokos).',
 'One person (hypostasis) of the eternal Logos assumed human nature. The union is hypostatic, not merely moral. Mary is Theotokos because she bore the one person who is God.',
 'Ephesus (431)',
 'Cyril of Alexandria',
 'Some Evangelical Christologies that over-separate Christ''s natures'),

('Monophysitism (Eutychianism)', 'Eutyches', '5th century',
 'Christ has only one nature (physis) after the Incarnation — the human nature was absorbed into the divine "like a drop of honey in the ocean."',
 'Christ is one person in two natures, without confusion. The human nature persists fully, otherwise salvation is incomplete ("what is not assumed is not healed").',
 'Chalcedon (451)',
 'Pope Leo I (Tome), Council Fathers',
 'Note: Oriental Orthodox (Coptic, Armenian, Ethiopian, Syriac) reject the label "Monophysite" and prefer "Miaphysite" — one composite nature. The modern dialogue recognizes this may be a terminological rather than substantive difference.'),

('Iconoclasm', 'Emperor Leo III, Constantine V', '8th-9th century',
 'Veneration of icons is idolatry. God cannot be depicted. Images of Christ either circumscribe his divinity (impossible) or separate his natures (Nestorianism).',
 'Because God became man in the Incarnation, the human nature of Christ is depictable. The icon depicts the person (hypostasis), not the nature. Veneration (proskynesis) is distinct from worship (latreia). "The honour paid to the image passes to the prototype."',
 'Nicaea II (787), Triumph of Orthodoxy (843)',
 'John of Damascus, Theodore the Studite, Patriarch Nicephorus',
 'Some Reformed/Calvinist iconoclasm, certain Evangelical attitudes toward religious art'),

('Monothelitism', 'Patriarch Sergius I of Constantinople', '7th century',
 'Christ has only one will (thelema) — either a fused divine-human will or only a divine will. Proposed as a compromise between Chalcedonians and Monophysites.',
 'Christ has two natural wills corresponding to his two natures. The human will freely follows the divine will without compulsion. Christ''s human will is the instrument of salvation — in Gethsemane, he willed humanly to do the Father''s will.',
 'Constantinople III (681)',
 'Maximus the Confessor, Pope Martin I',
 'Any theology that effectively denies Christ''s genuine human decision-making or freedom');

-- ============================================================
-- THEOLOGICAL CONCEPTS
-- ============================================================

INSERT INTO theological_concepts (term, term_greek, term_transliteration, definition, category, development_history, orthodox_position, heterodox_contrasts, scriptural_basis) VALUES
('Theosis / Deification', 'θέωσις', 'theosis',
 'The process by which human beings become partakers of the divine nature (2 Peter 1:4), becoming "gods by grace" while God remains God by nature. Not absorption into God but real participation in divine life through the uncreated energies.',
 'Soteriological',
 'Irenaeus: "God became man so man might become god." Athanasius amplified this. Cappadocians developed it. Maximus systematized it. Palamas gave it its definitive formulation through the essence-energies distinction.',
 'Theosis is the purpose of creation, the goal of the Incarnation, and the destiny of the redeemed. It is real (not metaphorical) participation in divine life through the uncreated energies of God, without confusion of natures.',
 'Western satisfaction/juridical models focus on sin-removal rather than ontological transformation. Protestant "forensic justification" declares righteous without making righteous. Eastern and Western approaches are complementary but weighted differently.',
 '2 Peter 1:4, Psalm 82:6, John 10:34-35, Romans 8:29, 2 Corinthians 3:18, 1 John 3:2'),

('Homoousios', 'ὁμοούσιος', 'homoousios',
 '"Of one substance/essence." The Son is of the same essence as the Father — not similar (homoiousios), not different (heteroousios), but identical in being.',
 'Trinitarian',
 'Not a biblical term. First used christologically by Gnostics (Paul of Samosata). Rehabilitated at Nicaea I (325) through Athanasius and Hosius. Initially controversial even among the orthodox. The Cappadocians made it universally accepted by distinguishing ousia from hypostasis.',
 'The three persons of the Trinity share one and the same divine essence. The Son is eternally begotten of the Father, the Spirit eternally proceeds from the Father. One God in three coequal, coeternal persons.',
 'Arianism: homoiousios or anomoios. Semi-Arianism: similar but not identical substance. Modalism: one person appearing in three modes.',
 'John 10:30, John 14:9, Colossians 2:9'),

('Essence-Energies Distinction', 'οὐσία / ἐνέργειαι', 'ousia / energeiai',
 'God''s essence (ousia) is absolutely unknowable and imparticipable. God''s energies (energeiai) are his real, uncreated operations/activities by which he goes out of himself toward creation. The energies are truly God — not created intermediaries.',
 'Trinitarian',
 'Rooted in the Cappadocians (esp. Basil, Against Eunomius). Developed by Ps-Dionysius and Maximus. Given definitive formulation by Gregory Palamas in the 14th century against Barlaam of Calabria. Affirmed by the councils of 1341 and 1351.',
 'Real distinction in God between essence (imparticipable) and energies (participable). The energies are not created; they are God himself in his self-communication. This grounds theosis: we participate in God truly but without becoming God by nature.',
 'Western scholasticism (Thomism): God is absolutely simple (divine simplicity), no real distinction between essence and attributes/operations. Barlaamism: the light of Tabor was created.',
 'Exodus 33:20-23 (cannot see face but can see glory), Acts 2:3-4 (tongues of fire), 2 Peter 1:4, Matthew 17:1-8 (Transfiguration)'),

('Hypostatic Union', 'ὑποστατικὴ ἕνωσις', 'hypostatike henosis',
 'The union of the divine and human natures in the one person (hypostasis) of Christ. Not a union of natures (which would produce a tertium quid) but a union in the person of the Logos who assumes human nature.',
 'Christological',
 'Term formalized at Chalcedon (451) drawing on Cyril of Alexandria. The Logos is the single hypostasis/person who possesses both natures. Developed further by Leontius of Byzantium (enhypostasia: the human nature is "in-hypostasized" in the Logos — it has its personal existence in the person of the Logos).',
 'One person, two natures, without confusion, without change, without division, without separation. The human nature is real, complete, and permanent. Each nature retains its properties. The communion of properties (communicatio idiomatum) means what is true of either nature can be predicated of the one person.',
 'Nestorianism: two persons. Monophysitism: one nature. Monothelitism: one will.',
 'John 1:14, Philippians 2:5-11, Colossians 2:9, 1 Timothy 3:16'),

('Theotokos', 'Θεοτόκος', 'Theotokos',
 '"God-bearer" or "Mother of God." Title of the Virgin Mary affirming that she bore in her womb the person of God the Son incarnate — not that she is the origin of his divinity.',
 'Christological',
 'In use from at least the 3rd century (Sub Tuum Praesidium, earliest Marian prayer). Defined dogmatically at Ephesus (431) against Nestorius who proposed Christotokos. The title is primarily Christological, not Mariological: it safeguards the unity of Christ''s person.',
 'Mary is truly Theotokos because the one she bore is the divine Logos in human flesh. She did not bear a mere man who was later united to God. From the moment of conception, the child in her womb was God the Son.',
 'Nestorianism: Christotokos only. Some Protestants reject the title as unbiblical or as promoting Mary-worship.',
 'Luke 1:43 ("the mother of my Lord"), Luke 1:35, Galatians 4:4'),

('Apophaticism', 'ἀπόφασις', 'apophasis',
 'Negative or apophatic theology: the recognition that God transcends all human concepts and categories. We can say what God is not more accurately than what God is. All affirmative (cataphatic) statements about God must be balanced by their negation.',
 'Epistemological',
 'Rooted in Clement of Alexandria and Origen. Systematized by Ps-Dionysius the Areopagite (Mystical Theology). Central to the Cappadocians (esp. Gregory of Nyssa). Maximus the Confessor integrated cataphatic and apophatic approaches. Palamas: apophaticism applies even to the energies (they are knowable by experience, not by conceptual comprehension).',
 'God is beyond all affirmation and negation. He is not merely the "highest being" but beyond being itself. Theology must proceed by negation: God is not finite, not temporal, not composite, not comprehensible. This is not agnosticism — it is the recognition that experiential knowledge (gnosis) exceeds conceptual knowledge.',
 'Western scholasticism tends toward more cataphatic confidence in analogical knowledge of God. Aquinas uses analogy of being (analogia entis); Orthodoxy is cautious about this.',
 'Exodus 20:4, 1 Timothy 6:16, 1 Kings 8:12, Psalm 97:2, Romans 11:33-36');

-- ============================================================
-- KEY TEXTS (without full_text — to be populated later)
-- ============================================================

INSERT INTO texts (author_id, title, title_original, original_language, genre, date_composed, date_composed_year, summary, source_edition) VALUES
-- Apostolic Fathers
(1, 'First Epistle to the Corinthians', 'Πρὸς Κορινθίους Α', 'Greek', 'Letter', 'c. 96 AD', 96,
 'Letter from the Church of Rome to the Church of Corinth addressing a schism. Appeals to apostolic order, succession, and the example of Christ''s humility. Earliest evidence of Roman intervention in another church''s affairs.',
 'Lightfoot, Apostolic Fathers'),

(2, 'Letter to the Ephesians', 'Πρὸς Ἐφεσίους', 'Greek', 'Letter', 'c. 107 AD', 107,
 'One of seven letters written en route to martyrdom. Urges unity under the bishop. Contains the famous statement: "Where the bishop is, there is the Catholic Church." Earliest clear Real Presence language.',
 'Lightfoot, Apostolic Fathers'),

(2, 'Letter to the Romans', 'Πρὸς Ῥωμαίους', 'Greek', 'Letter', 'c. 107 AD', 107,
 'Begs the Roman Christians not to prevent his martyrdom. "I am God''s wheat, ground by the teeth of beasts, that I may be found pure bread of Christ." Most passionate of the Ignatian letters.',
 'Lightfoot, Apostolic Fathers'),

-- Major Treatises
(6, 'Against Heresies', 'Adversus Haereses / Ἔλεγχος καὶ ἀνατροπὴ τῆς ψευδωνύμου γνώσεως', 'Greek', 'Polemical', 'c. 180 AD', 180,
 'Five books exposing and refuting Gnostic systems, especially Valentinianism. Contains the recapitulation theory: Christ recapitulates all of Adam''s life, undoing the Fall point by point. Rule of Faith. Apostolic succession.',
 'SC 263-264, 293-294, 210-211; ANF 1'),

(12, 'On the Incarnation', 'Περὶ τῆς ἐνανθρωπήσεως τοῦ Λόγου', 'Greek', 'Treatise', 'c. 318 AD', 318,
 'Classic statement of why God became man. Creation from nothing implies a tendency toward nothing; only the Logos who created can re-create. The Word became flesh to restore the image of God and destroy death. C.S. Lewis wrote the introduction to the popular English edition.',
 'PG 25; SC 199; NPNF Series 2, Vol. 4'),

(13, 'On the Holy Spirit', 'Περὶ τοῦ Ἁγίου Πνεύματος', 'Greek', 'Treatise', 'c. 375 AD', 375,
 'Establishes the divinity of the Holy Spirit against the Pneumatomachi. Argues from liturgical practice (doxology) to theological truth. The Spirit is worshipped and glorified together with the Father and Son — this liturgical fact implies ontological equality.',
 'PG 32; SC 17bis; NPNF Series 2, Vol. 8'),

(14, 'Five Theological Orations', 'Λόγοι Θεολογικοί', 'Greek', 'Treatise', 'c. 380 AD', 380,
 'Definitive statement of Trinitarian theology delivered in Constantinople. Orations 27-31 in Gregory''s corpus. Distinguishes between theology (knowledge of God) and economy (God''s action in history). Articulates the procession of the Spirit from the Father.',
 'PG 36; SC 250'),

(16, 'Homilies on Matthew', 'Ὁμιλίαι εἰς τὸ κατὰ Ματθαῖον', 'Greek', 'Homily', 'c. 390 AD', 390,
 '90 homilies on the Gospel of Matthew. Classic Antiochene exegesis: historical-grammatical, morally applied. Fierce social commentary on wealth, poverty, and the obligations of Christians toward the poor.',
 'PG 57-58; NPNF Series 1, Vol. 10'),

(18, 'Ambigua to John / Ambigua to Thomas', 'Ἄπορα / Ambigua', 'Greek', 'Treatise', 'c. 628-634 AD', 630,
 'Maximian masterwork resolving "difficulties" (ambigua/aporia) in Gregory of Nazianzus and Ps-Dionysius. Contains the logoi doctrine, cosmic liturgy, and the fullest Orthodox account of creation, fall, and deification.',
 'PG 91; Dumbarton Oaks Medieval Library'),

(19, 'Exact Exposition of the Orthodox Faith', 'Ἔκδοσις ἀκριβὴς τῆς ὀρθοδόξου πίστεως', 'Greek', 'Dogmatic', 'c. 743 AD', 743,
 'First systematic theology of the Christian East. Part III of the Fount of Knowledge. 100 chapters covering God, Trinity, creation, Christology, sacraments, icons, eschatology. Became the standard dogmatic textbook of Orthodoxy.',
 'PG 94; FC 37'),

(19, 'Three Treatises on the Divine Images', 'Λόγοι ἀπολογητικοὶ πρὸς τοὺς διαβάλλοντας τὰς ἁγίας εἰκόνας', 'Greek', 'Apologetic', 'c. 726-730 AD', 728,
 'Definitive defense of icon veneration against iconoclasm. Six kinds of images. The icon is grounded in the Incarnation: because God took visible form, he can be depicted. Distinction between veneration (proskynesis) and worship (latreia).',
 'PG 94; St. Vladimir''s Seminary Press'),

(21, 'Triads in Defence of the Holy Hesychasts', 'Ὑπὲρ τῶν ἱερῶς ἡσυχαζόντων', 'Greek', 'Polemical', 'c. 1338-1341 AD', 1340,
 'Defence of hesychast prayer and the reality of the uncreated light against Barlaam of Calabria. Three triads of three treatises each. Contains the essence-energies distinction, theology of the uncreated light of Tabor, and the fullest account of deification.',
 'Meyendorff edition; CWS');

-- ============================================================
-- SAMPLE QA PAIRS (for AI training)
-- ============================================================

INSERT INTO qa_pairs (question, answer, source_text_ids, concept_ids, difficulty) VALUES
('What is theosis and why is it central to Orthodox soteriology?',
 'Theosis (θέωσις, deification) is the process by which human beings become partakers of the divine nature (2 Peter 1:4). It is the purpose of the Incarnation: "God became man so that man might become god" (Irenaeus, Athanasius). In Orthodox theology, salvation is not merely forgiveness of sins (a juridical concept) but ontological transformation — real participation in the divine life through the uncreated energies of God. Gregory Palamas distinguished between God''s essence (which remains forever inaccessible) and his energies (which are truly God and truly participable), grounding theosis in both divine transcendence and immanence. Theosis does not mean becoming God by nature but becoming "gods by grace" — the creature remains creature while being filled with the uncreated light and life of God.',
 NULL, '[1]', 'intermediate'),

('Explain the Chalcedonian Definition and its significance.',
 'The Council of Chalcedon (451) defined that Christ is one person (hypostasis) in two natures (physeis) — divine and human — united "without confusion (ἀσυγχύτως), without change (ἀτρέπτως), without division (ἀδιαιρέτως), without separation (ἀχωρίστως)." The first two adverbs guard against Monophysitism (which confuses or changes the natures), while the latter two guard against Nestorianism (which divides or separates them). The Definition does not explain the mystery of the Incarnation but sets the boundaries within which all orthodox Christology must operate. It was interpreted in a Cyrilline direction by Constantinople II (553), ensuring that "one person" means specifically the pre-existent person of the Logos, not a new composite person.',
 NULL, '[4]', 'intermediate');
