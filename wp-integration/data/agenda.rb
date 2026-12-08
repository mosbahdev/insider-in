# Agenda « En ce moment à Paris » de l'accueil (FR / EN / AR).
# Génère assets/js/agenda-{fr,en,ar}.js : les événements de saison ci-dessous
# + tous les salons de salons.html qui ont des dates précises.
# Le script stories.js n'affiche que ce qui a lieu aujourd'hui (et ce qui arrive bientôt).
# Lancer depuis la racine : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/agenda.rb
require "json"
require "date"

C = "https://upload.wikimedia.org/wikipedia/commons/thumb/"
def maps(q) = "https://www.google.com/maps/search/?api=1&query=" + q.gsub(" ", "+")

# Dates vérifiées début décembre 2026 (presse et sites d'agenda parisiens).
EVENTS = [
  { f: "2026-11-22", t: "2027-01-04", u: maps("Avenue des Champs-Élysées Paris"),
    i: C + "5/51/Illuminations_de_No%C3%ABl_2024_des_Champs-%C3%89lys%C3%A9es.jpg/960px-Illuminations_de_No%C3%ABl_2024_des_Champs-%C3%89lys%C3%A9es.jpg", cr: "Tangopaso · domaine public",
    fr: ["Illuminations et marché de Noël des Champs-Élysées", "Marché de Noël", "Avenue des Champs-Élysées, 8e",
         "L'avenue s'illumine jusqu'à l'Arc de Triomphe, et les chalets de Noël reviennent sur les Champs après près de dix ans d'absence."],
    en: ["Champs-Élysées Christmas lights and market", "Christmas market", "Avenue des Champs-Élysées, 8th",
         "The avenue is lit all the way up to the Arc de Triomphe, and Christmas chalets are back on the Champs after nearly ten years."],
    ar: ["أضواء وسوق عيد الميلاد في الشانزليزيه", "سوق عيد الميلاد", "جادة الشانزليزيه، الدائرة 8",
         "تتلألأ الجادة حتى قوس النصر، وتعود أكواخ عيد الميلاد إلى الشانزليزيه بعد غياب دام قرابة عشر سنوات."] },
  { f: "2026-11-14", t: "2027-01-03", u: maps("Jardin des Tuileries Paris"),
    i: C + "f/f6/Le_march%C3%A9_de_No%C3%ABl_europ%C3%A9en_au_Trocad%C3%A9ro_%28Paris%29_%284174451343%29.jpg/960px-Le_march%C3%A9_de_No%C3%ABl_europ%C3%A9en_au_Trocad%C3%A9ro_%28Paris%29_%284174451343%29.jpg", cr: "Jean-Pierre Dalbéra · CC BY 2.0",
    fr: ["La Magie de Noël aux Tuileries", "Marché de Noël", "Jardin des Tuileries, 1er",
         "Chalets, gourmandises et animations dans le jardin des Tuileries, entre le Louvre et la Concorde."],
    en: ["Christmas Magic at the Tuileries", "Christmas market", "Jardin des Tuileries, 1st",
         "Chalets, treats and fairground fun in the Tuileries garden, between the Louvre and Place de la Concorde."],
    ar: ["سحر عيد الميلاد في حديقة التويلري", "سوق عيد الميلاد", "حديقة التويلري، الدائرة 1",
         "أكواخ وحلويات وأنشطة في حديقة التويلري، بين اللوفر وساحة الكونكورد."] },
  { f: "2026-11-26", t: "2026-12-27", u: maps("Square René-Viviani Paris"),
    i: C + "f/ff/P%C3%A8re_No%C3%ABl_%C3%A0_Notre_Dame.jpg/960px-P%C3%A8re_No%C3%ABl_%C3%A0_Notre_Dame.jpg", cr: "Ninaceline63 · CC BY-SA 4.0",
    fr: ["Marché de Noël de Notre-Dame", "Marché de Noël", "Square René-Viviani, 5e",
         "Des chalets d'artisans et de producteurs face à Notre-Dame, de l'autre côté de la Seine, dans le square René-Viviani."],
    en: ["Notre-Dame Christmas market", "Christmas market", "Square René-Viviani, 5th",
         "Craft and food chalets facing Notre-Dame, across the Seine in Square René-Viviani."],
    ar: ["سوق عيد الميلاد في نوتردام", "سوق عيد الميلاد", "حديقة رينيه فيفياني، الدائرة 5",
         "أكواخ للحرفيين والمنتجين قبالة كاتدرائية نوتردام، على الضفة الأخرى من السين في حديقة رينيه فيفياني."] },
  { f: "2026-12-04", t: "2027-01-03", u: maps("Place de l'Hôtel-de-Ville Paris"),
    i: C + "b/b3/Sapins_No%C3%ABl_Place_H%C3%B4tel_Ville_Esplanade_Lib%C3%A9ration_-_Paris_IV_%28FR75%29_-_2021-12-20_-_1.jpg/960px-Sapins_No%C3%ABl_Place_H%C3%B4tel_Ville_Esplanade_Lib%C3%A9ration_-_Paris_IV_%28FR75%29_-_2021-12-20_-_1.jpg", cr: "Chabe01 · CC BY-SA 4.0",
    fr: ["Village de Noël de l'Hôtel de Ville", "Marché de Noël", "Place de l'Hôtel-de-Ville, 4e",
         "Un village de Noël et un grand sapin illuminé sur le parvis de l'Hôtel de Ville, en accès libre."],
    en: ["Hôtel de Ville Christmas village", "Christmas market", "Place de l'Hôtel-de-Ville, 4th",
         "A Christmas village and a big lit-up tree on the square in front of City Hall, free to enter."],
    ar: ["قرية عيد الميلاد أمام مبنى البلدية", "سوق عيد الميلاد", "ساحة مبنى البلدية، الدائرة 4",
         "قرية لعيد الميلاد وشجرة كبيرة مضاءة في الساحة أمام مبنى بلدية باريس، والدخول مجاني."] },
  { f: "2026-12-02", t: "2026-12-18", u: maps("Gare de l'Est Paris"),
    i: C + "6/68/Gare_de_l%27Est_red.jpg/960px-Gare_de_l%27Est_red.jpg", cr: "Tangopaso · domaine public",
    fr: ["Marché de Noël alsacien de la gare de l'Est", "Marché de Noël", "Gare de l'Est, 10e",
         "Bredele, vin chaud et spécialités d'Alsace dans la gare d'où partent les trains pour Strasbourg."],
    en: ["Alsatian Christmas market at Gare de l'Est", "Christmas market", "Gare de l'Est, 10th",
         "Bredele biscuits, mulled wine and Alsatian specialities in the station where the trains to Strasbourg leave."],
    ar: ["سوق عيد الميلاد الألزاسي في محطة الشرق", "سوق عيد الميلاد", "محطة الشرق (Gare de l'Est)، الدائرة 10",
         "بسكويت «بريدله» ونبيذ ساخن ومأكولات من الألزاس في المحطة التي تنطلق منها القطارات إلى ستراسبورغ."] },
  { f: "2026-11-12", t: "2026-12-31", u: maps("Parvis de La Défense"),
    i: C + "2/2a/March%C3%A9_de_no%C3%ABl_%C3%A0_La_D%C3%A9fense_4.jpg/960px-March%C3%A9_de_no%C3%ABl_%C3%A0_La_D%C3%A9fense_4.jpg", cr: "JJ Georges · CC BY-SA 4.0",
    fr: ["Marché de Noël de La Défense", "Marché de Noël", "Parvis de La Défense",
         "L'un des plus grands marchés de Noël d'Île-de-France, au pied des tours, à quelques stations de la ligne 1."],
    en: ["La Défense Christmas market", "Christmas market", "Parvis de La Défense",
         "One of the biggest Christmas markets around Paris, at the foot of the towers, a few stops along metro line 1."],
    ar: ["سوق عيد الميلاد في لا ديفانس", "سوق عيد الميلاد", "ساحة لا ديفانس",
         "من أكبر أسواق عيد الميلاد في منطقة باريس، عند أقدام الأبراج، على بعد محطات قليلة من خط المترو 1."] },
  { f: "2026-12-12", t: "2027-01-06", u: maps("Grand Palais Paris"),
    i: C + "0/0d/Bear_sculpture_at_the_Grand_Palais_ice_rink.jpg/960px-Bear_sculpture_at_the_Grand_Palais_ice_rink.jpg", cr: "Lexane Sirac · CC0",
    fr: ["Grand Palais des Glaces", "Patinoire", "Grand Palais, 8e",
         "La patinoire géante sous la verrière du Grand Palais, de jour comme de nuit. Billets en ligne uniquement, patins compris."],
    en: ["Grand Palais ice rink", "Ice rink", "Grand Palais, 8th",
         "A giant ice rink under the Grand Palais glass roof, by day and by night. Tickets online only, skates included."],
    ar: ["حلبة التزلج في القصر الكبير", "تزلج على الجليد", "القصر الكبير (Grand Palais)، الدائرة 8",
         "حلبة تزلج عملاقة تحت السقف الزجاجي للقصر الكبير، نهاراً وليلاً. التذاكر عبر الإنترنت فقط، والزلاجات مشمولة."] },
  { f: "2026-11-12", t: "2027-01-03", u: maps("Galeries Lafayette Haussmann Paris"),
    i: C + "6/6b/Galerie_Lafayette_Haussmann_Dome.jpg/960px-Galerie_Lafayette_Haussmann_Dome.jpg", cr: "Benh LIEU SONG · CC BY-SA 3.0",
    fr: ["Vitrines de Noël des grands magasins", "Vitrines", "Boulevard Haussmann, 9e",
         "Aux Galeries Lafayette, « Au cœur de Noël » signé Castelbajac et le sapin géant sous la coupole ; au Printemps, « Un Noël bien tricoté ». Gratuit."],
    en: ["Department store Christmas windows", "Windows", "Boulevard Haussmann, 9th",
         "At Galeries Lafayette, Castelbajac's “Au cœur de Noël” and the giant tree under the dome; at Printemps, “Un Noël bien tricoté”. Free."],
    ar: ["واجهات عيد الميلاد في المتاجر الكبرى", "واجهات", "بوليفار هوسمان، الدائرة 9",
         "في غاليري لافاييت واجهات «في قلب عيد الميلاد» من تصميم كاستلباجاك والشجرة العملاقة تحت القبة، وفي «برانتان» واجهات «عيد ميلاد محبوك». مجاناً."] },
  { f: "2026-12-10", t: "2026-12-13", u: maps("Paris expo Porte de Versailles"),
    i: C + "c/ce/Salon_des_Vins_des_Vignerons_Ind%C3%A9pendants_Strasbourg.jpg/960px-Salon_des_Vins_des_Vignerons_Ind%C3%A9pendants_Strasbourg.jpg", cr: "Lantus · CC BY-SA 3.0",
    fr: ["Salon des Vins des Vignerons Indépendants", "Salon", "Paris expo Porte de Versailles, 15e",
         "Des vignerons de toute la France font déguster et vendent leurs vins en direct : la 48e édition, juste à temps pour les fêtes."],
    en: ["Independent Winegrowers' Wine Fair", "Fair", "Paris expo Porte de Versailles, 15th",
         "Winegrowers from all over France pour tastings and sell direct: the 48th edition, just in time for the holidays."],
    ar: ["معرض نبيذ المزارعين المستقلين", "معرض", "باريس إكسبو بورت دو فرساي، الدائرة 15",
         "مزارعو كروم من كل أنحاء فرنسا يقدّمون التذوق ويبيعون منتجاتهم مباشرة: الدورة الثامنة والأربعون، قبيل الأعياد."] },
  { f: "2026-12-31", t: "2026-12-31", u: maps("Arc de Triomphe Paris"),
    i: "https://upload.wikimedia.org/wikipedia/commons/0/03/Eiffeltower_1-1-2000_kl_00.01.jpg", cr: "BKP · CC BY-SA 3.0",
    fr: ["Nouvel An sur les Champs-Élysées", "Fête", "Champs-Élysées et Arc de Triomphe, 8e",
         "Comme chaque année, compte à rebours, spectacle de lumières et feu d'artifice sur l'Arc de Triomphe. Programme annoncé par la Ville de Paris."],
    en: ["New Year's Eve on the Champs-Élysées", "Celebration", "Champs-Élysées and Arc de Triomphe, 8th",
         "As every year: the countdown, a light show and fireworks over the Arc de Triomphe. Programme announced by the City of Paris."],
    ar: ["ليلة رأس السنة في الشانزليزيه", "احتفال", "الشانزليزيه وقوس النصر، الدائرة 8",
         "كما في كل عام: العدّ التنازلي وعرض أضواء وألعاب نارية فوق قوس النصر. تعلن بلدية باريس البرنامج."] },
  { f: "2027-01-06", t: "2027-02-02", u: nil,
    i: C + "f/f5/Christmas_decorations_Paris%2C_France.jpg/960px-Christmas_decorations_Paris%2C_France.jpg", cr: "TorbeyCharbel · CC BY 4.0",
    fr: ["Soldes d'hiver", "Shopping", "Partout à Paris",
         "Grands magasins, boutiques du Marais et de Saint-Germain : quatre semaines de soldes, à partir de 8 h le premier jour."],
    en: ["Winter sales", "Shopping", "All over Paris",
         "Department stores, Marais and Saint-Germain boutiques: four weeks of sales, from 8 am on day one."],
    ar: ["تخفيضات الشتاء", "تسوّق", "في كل أنحاء باريس",
         "المتاجر الكبرى ومحلات حي ماريه وسان جيرمان: أربعة أسابيع من التخفيضات، تبدأ في الثامنة صباحاً من اليوم الأول."] },
  # Nouvel An chinois : 6 février 2027 (année de la Chèvre). Les festivités durent plusieurs semaines ;
  # la date du grand défilé du 13e est annoncée par la mairie du 13e et l'ARFOI.
  { f: "2027-02-06", t: "2027-02-28", u: maps("Avenue de Choisy Paris"),
    i: C + "3/34/D%C3%A9fil%C3%A9_du_nouvel_an_chinois_%283248172355%29.jpg/960px-D%C3%A9fil%C3%A9_du_nouvel_an_chinois_%283248172355%29.jpg", cr: "Adrian Tombu · CC BY 2.0",
    fr: ["Nouvel An chinois", "Fête", "Quartier asiatique, 13e · Belleville · Marais",
         "L'année de la Chèvre commence le 6 février : danses du lion et du dragon, tambours et pétards dans le 13e, à Belleville et dans le Marais. Date du grand défilé du 13e annoncée par la mairie."],
    en: ["Chinese New Year", "Celebration", "Chinatown, 13th · Belleville · Marais",
         "The Year of the Goat begins on 6 February: lion and dragon dances, drums and firecrackers in the 13th, Belleville and the Marais. The date of the big 13th-arrondissement parade is announced by the town hall."],
    ar: ["رأس السنة الصينية", "احتفال", "الحي الآسيوي، الدائرة 13 · بيلفيل · ماريه",
         "تبدأ سنة الماعز في 6 فبراير: رقصات الأسد والتنين وطبول ومفرقعات في الدائرة 13 وبيلفيل وحي ماريه. تعلن بلدية الدائرة 13 موعد الموكب الكبير."] },
  { f: "2027-06-21", t: "2027-06-21", u: nil,
    i: C + "7/77/F%C3%AAte_de_la_musique_le_21_juin_2004_%C3%A0_Paris_5.jpg/960px-F%C3%AAte_de_la_musique_le_21_juin_2004_%C3%A0_Paris_5.jpg", cr: "Syced · CC0",
    fr: ["Fête de la musique", "Fête", "Partout à Paris",
         "Le soir le plus long de l'année, Paris joue dehors : concerts gratuits dans les rues, les bars, les parcs et devant les monuments, jusque tard dans la nuit."],
    en: ["Fête de la Musique", "Celebration", "All over Paris",
         "On the longest evening of the year, Paris plays outdoors: free concerts in the streets, bars, parks and in front of monuments, until late into the night."],
    ar: ["عيد الموسيقى", "احتفال", "في كل أنحاء باريس",
         "في أطول أمسية في السنة تعزف باريس في الهواء الطلق: حفلات مجانية في الشوارع والمقاهي والحدائق وأمام المعالم حتى ساعة متأخرة من الليل."] },
  # Sport et grands rendez-vous 2027 (dates annoncées à l'automne 2026)
  { f: "2027-03-07", t: "2027-03-07", u: maps("Château de Vincennes"),
    i: C + "d/da/Sarah_Chepchirchir_-_Paris_Half_Marathon_-_5245.jpg/960px-Sarah_Chepchirchir_-_Paris_Half_Marathon_-_5245.jpg", cr: "Pierre-Selim Huard · CC BY 3.0",
    fr: ["Semi-marathon de Paris", "Course", "Départ et arrivée au bois de Vincennes, 12e",
         "Plus de 40 000 coureurs sur 21 km, du bois de Vincennes à la Bastille et le long de la Seine. Le long du parcours, l'ambiance est gratuite."],
    en: ["Paris Half Marathon", "Race", "Start and finish at Bois de Vincennes, 12th",
         "Over 40,000 runners over 21 km, from the Bois de Vincennes to Bastille and along the Seine. Cheering along the route is free."],
    ar: ["نصف ماراثون باريس", "سباق", "الانطلاق والوصول في غابة فانسان، الدائرة 12",
         "أكثر من 40 ألف عدّاء على مسافة 21 كلم، من غابة فانسان إلى الباستيل وعلى ضفاف السين. التشجيع على طول المسار مجاني."] },
  { f: "2027-04-04", t: "2027-04-04", u: nil,
    i: C + "7/73/Runners_along_the_Seine_in_the_2007_Paris_Marathon.jpg/960px-Runners_along_the_Seine_in_the_2007_Paris_Marathon.jpg", cr: "gadl · CC BY-SA 2.0",
    fr: ["Marathon de Paris", "Course", "À travers Paris",
         "La 50e édition : plus de 50 000 coureurs sur 42 km à travers Paris. Le parcours est publié par les organisateurs ; l'ambiance au bord des routes est gratuite."],
    en: ["Paris Marathon", "Race", "Across Paris",
         "The 50th edition: over 50,000 runners on 42 km across Paris. The route is published by the organisers; cheering from the roadside is free."],
    ar: ["ماراثون باريس", "سباق", "عبر باريس",
         "الدورة الخمسون: أكثر من 50 ألف عدّاء على مسافة 42 كلم عبر باريس. ينشر المنظمون المسار، والتشجيع على جانب الطريق مجاني."] },
  { f: "2027-05-17", t: "2027-06-06", u: maps("Stade Roland-Garros Paris"),
    i: C + "3/3c/Court_Philippe-Chatrier_2023.jpg/960px-Court_Philippe-Chatrier_2023.jpg", cr: "Remi Mathis · CC BY-SA 4.0",
    fr: ["Roland-Garros", "Tennis", "Stade Roland-Garros, 16e",
         "Le Grand Chelem sur terre battue : qualifications dès le 17 mai, tableau principal à partir du 23 mai, finales les 5 et 6 juin. Billets sur le site officiel."],
    en: ["Roland-Garros (French Open)", "Tennis", "Stade Roland-Garros, 16th",
         "The clay-court Grand Slam: qualifying from 17 May, main draw from 23 May, finals on 5 and 6 June. Tickets on the official website."],
    ar: ["رولان غاروس", "تنس", "ملعب رولان غاروس، الدائرة 16",
         "بطولة الغراند سلام على الملاعب الترابية: التصفيات من 17 مايو، والجدول الرئيسي من 23 مايو، والنهائيات يومي 5 و6 يونيو. التذاكر على الموقع الرسمي."] },
  { f: "2027-06-05", t: "2027-06-05", u: nil,
    i: C + "a/ab/Paris%2C_Parc_des_Buttes-Chaumont_%22_Nuit_Blanche_%22_Rune_Guneriussen_2009_%284882958663%29.jpg/960px-Paris%2C_Parc_des_Buttes-Chaumont_%22_Nuit_Blanche_%22_Rune_Guneriussen_2009_%284882958663%29.jpg", cr: "Vincent Desjardins · CC BY 2.0",
    fr: ["Nuit Blanche", "Art", "Partout à Paris",
         "Une nuit entière d'art contemporain gratuit : installations, performances et lieux ouverts jusqu'au matin. Date et programme confirmés par la Ville de Paris."],
    en: ["Nuit Blanche", "Art", "All over Paris",
         "A whole night of free contemporary art: installations, performances and venues open until morning. Date and programme confirmed by the City of Paris."],
    ar: ["الليلة البيضاء", "فن", "في كل أنحاء باريس",
         "ليلة كاملة من الفن المعاصر المجاني: أعمال تركيبية وعروض وأماكن مفتوحة حتى الصباح. تؤكد بلدية باريس الموعد والبرنامج."] },
  { f: "2027-07-14", t: "2027-07-14", u: maps("Champ de Mars Paris"),
    i: C + "9/97/Feu_d%27artifice_du_14_juillet_2014_-_Tour_Eiffel_%289%29.jpg/960px-Feu_d%27artifice_du_14_juillet_2014_-_Tour_Eiffel_%289%29.jpg", cr: "Yann Caradec · CC BY-SA 2.0",
    fr: ["14 Juillet", "Fête nationale", "Champs-Élysées et tour Eiffel",
         "Défilé militaire le matin sur les Champs-Élysées, concert et grand feu d'artifice à la tour Eiffel le soir. Arrivez tôt au Champ-de-Mars ou au Trocadéro."],
    en: ["Bastille Day", "National holiday", "Champs-Élysées and Eiffel Tower",
         "Military parade on the Champs-Élysées in the morning, concert and big fireworks at the Eiffel Tower at night. Get to the Champ-de-Mars or Trocadéro early."],
    ar: ["العيد الوطني 14 يوليو", "عيد وطني", "الشانزليزيه وبرج إيفل",
         "عرض عسكري صباحاً في الشانزليزيه، ثم حفل موسيقي وألعاب نارية كبيرة عند برج إيفل مساءً. احضروا باكراً إلى شان دو مارس أو تروكاديرو."] },
  { f: "2027-07-25", t: "2027-07-25", u: maps("Avenue des Champs-Élysées Paris"),
    i: C + "6/6b/Mark_Cavendish_20e_%C3%A9tape_du_Tour_de_France_2012_Paris_Rambouillet_et_Paris_les_Champs-%C3%89lys%C3%A9es.jpg/960px-Mark_Cavendish_20e_%C3%A9tape_du_Tour_de_France_2012_Paris_Rambouillet_et_Paris_les_Champs-%C3%89lys%C3%A9es.jpg", cr: "William Morice · CC BY 2.0",
    fr: ["Arrivée du Tour de France", "Cyclisme", "Montmartre et Champs-Élysées",
         "Dernière étape depuis Saint-Quentin-en-Yvelines, avec montées vers le Sacré-Cœur avant l'arrivée sur les Champs-Élysées. Gratuit, le long du parcours."],
    en: ["Tour de France finish", "Cycling", "Montmartre and Champs-Élysées",
         "The final stage from Saint-Quentin-en-Yvelines, with climbs up to the Sacré-Cœur before the finish on the Champs-Élysées. Free along the route."],
    ar: ["وصول طواف فرنسا للدراجات", "دراجات", "مونمارتر والشانزليزيه",
         "المرحلة الأخيرة من سان كانتان أون إيفلين، مع صعود نحو كنيسة القلب المقدس قبل خط الوصول في الشانزليزيه. المشاهدة مجانية على طول المسار."] },
  { f: "2027-09-18", t: "2027-09-19", u: nil,
    i: C + "6/68/Assembl%C3%A9e_Nationale_-_H%C3%A9micycle.JPG/960px-Assembl%C3%A9e_Nationale_-_H%C3%A9micycle.JPG", cr: "Sunala · CC BY-SA 3.0",
    fr: ["Journées européennes du patrimoine", "Culture", "Partout à Paris",
         "Le troisième week-end de septembre, ministères, palais et lieux d'habitude fermés ouvrent leurs portes, souvent gratuitement. Réservez tôt les visites les plus demandées."],
    en: ["European Heritage Days", "Culture", "All over Paris",
         "On the third weekend of September, ministries, palaces and usually closed places open their doors, often for free. Book the most popular visits early."],
    ar: ["أيام التراث الأوروبي", "ثقافة", "في كل أنحاء باريس",
         "في عطلة نهاية الأسبوع الثالثة من سبتمبر تفتح الوزارات والقصور وأماكن مغلقة عادةً أبوابها، ومجاناً في الغالب. احجزوا باكراً للزيارات الأكثر طلباً."] },
  # Dates 2027 pas encore officielles : estimées d'après 2026 (Paris Plages du 4 juillet au 30 août,
  # Fête des vendanges du 7 au 11 octobre). La carte le précise.
  { f: "2027-07-03", t: "2027-08-29", u: maps("Parc Rives de Seine Paris"),
    i: C + "b/bf/Paris_Plages_2013_DSC_0822w.jpg/960px-Paris_Plages_2013_DSC_0822w.jpg", cr: "P e z i · CC BY-SA 3.0",
    fr: ["Paris Plages", "Été", "Rives de Seine · bassin de la Villette",
         "Transats, parasols, baignade gratuite et activités sur les quais de Seine et au bassin de la Villette, tout l'été. Dates 2027 à confirmer par la Ville de Paris."],
    en: ["Paris Plages", "Summer", "Seine riverbanks · Bassin de la Villette",
         "Deckchairs, parasols, free swimming and activities on the Seine riverbanks and at the Bassin de la Villette, all summer long. 2027 dates to be confirmed by the City of Paris."],
    ar: ["شواطئ باريس", "صيف", "ضفاف السين · حوض لا فيليت",
         "كراسي استلقاء ومظلات وسباحة مجانية وأنشطة على ضفاف السين وفي حوض لا فيليت طوال الصيف. تؤكد بلدية باريس مواعيد 2027."] },
  { f: "2027-10-06", t: "2027-10-10", u: maps("Butte Montmartre Paris"),
    i: C + "c/c0/F%C3%AAte_des_vendanges_de_Montmartre_2017.jpg/960px-F%C3%AAte_des_vendanges_de_Montmartre_2017.jpg", cr: "Xenophôn · CC BY-SA 4.0",
    fr: ["Fête des vendanges de Montmartre", "Fête", "Butte Montmartre, 18e",
         "La vigne du Clos Montmartre fête ses vendanges : stands de produits du terroir sur la Butte, défilé, concerts et feu d'artifice. Gratuit, dates 2027 à confirmer."],
    en: ["Montmartre Grape Harvest Festival", "Celebration", "Butte Montmartre, 18th",
         "The Clos Montmartre vineyard celebrates its harvest: regional food stalls on the hill, a parade, concerts and fireworks. Free, 2027 dates to be confirmed."],
    ar: ["عيد قطاف العنب في مونمارتر", "احتفال", "تلة مونمارتر، الدائرة 18",
         "يحتفل كرم «كلو مونمارتر» بموسم القطاف: أكشاك لمنتجات الأقاليم على التلة وموكب وحفلات موسيقية وألعاب نارية. مجاناً، ومواعيد 2027 لم تُؤكَّد بعد."] },
]

MOIS = %w[janvier février mars avril mai juin juillet août septembre octobre novembre décembre]
def iso(d, m, y) = format("%04d-%02d-%02d", y.to_i, MOIS.index(m) + 1, d.to_i)
def strip(h) = h.to_s.gsub(/<[^>]+>/, "").gsub("&amp;", "&").gsub(/\s+/, " ").strip

def fairs(file)
  File.read(file).split('<li class="fair"').drop(1).map do |b|
    { n: strip(b[%r{<h3>(.*?)</h3>}m, 1]), m: strip(b[%r{class="fair__venue">(.*?)</p>}m, 1]),
      c: strip(b[%r{class="fair__cat">(.*?)</span>}m, 1]), i: b[/<img src="([^"]+)"/, 1],
      d: strip(b[%r{</figure>\s*<p>(.*?)</p>}m, 1]), dates: strip(b[%r{<dd>(.*?)</dd>}m, 1]) }
  end
end

fr_fairs = fairs("salons.html")
dates = fr_fairs.map do |f|
  case f[:dates]
  when /\A(\d+)\s*–\s*(\d+) (\p{L}+) (\d{4})\z/ then [iso($1, $3, $4), iso($2, $3, $4)]
  when /\A(\d+)(?:er)? (\p{L}+) – (\d+)(?:er)? (\p{L}+) (\d{4})\z/ then [iso($1, $2, $5), iso($3, $4, $5)]
  end
end

{ "fr" => "", "en" => "en/", "ar" => "ar/" }.each do |lang, dir|
  list = EVENTS.map do |e|
    n, c, m, d = e[lang.to_sym]
    { n: n, c: c, m: m, d: d, i: e[:i], cr: e[:cr], u: e[:u], f: e[:f], t: e[:t] }
  end
  fairs("#{dir}salons.html").each_with_index do |f, k|
    next unless dates[k]
    next if Date.parse(dates[k][1]) - Date.parse(dates[k][0]) > 45 # plusieurs saisons (Fashion Week) : pas une actualité du jour
    list << { n: f[:n], c: f[:c], m: f[:m], d: f[:d], i: f[:i], u: "salons.html", f: dates[k][0], t: dates[k][1] }
  end
  list.sort_by! { |e| e[:f] }
  out = "assets/js/agenda-#{lang}.js"
  File.write(out, "/* Généré par wp-integration/data/agenda.rb, ne pas modifier à la main */\nwindow.AGENDA = #{JSON.generate(list.map(&:compact))};\n")
  puts "#{out} : #{list.size} événements (#{EVENTS.size} de saison + #{list.size - EVENTS.size} salons)"
end
