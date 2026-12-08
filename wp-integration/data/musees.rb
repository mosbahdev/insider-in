# Musées et monuments ajoutés à la page « À visiter » (FR, EN, AR), dans les catégories Musées et Monuments :
# Orsay, Orangerie, Bourse de Commerce, Fondation Louis Vuitton, Galerie Dior, Maison Gainsbourg, Atelier des Lumières,
# Hôtel de la Marine, Grand Palais, Grande Galerie de l'Évolution, Cité des sciences, Cité de l'architecture,
# Sainte-Chapelle et Conciergerie, Catacombes, Opéra Garnier, Château de Versailles.
# Tarifs donnés en fourchettes (€ = moins de 25 €, €€ = 25 à 60 €) : ils changent, le bouton mène au site officiel.
# Photos : Wikimedia Commons, sous licence libre, avec auteur et licence affichés sous chaque photo.
# Textes rédigés par insider in. Le script est idempotent.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/musees.rb
# puis : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-accueil.rb (index de recherche, cœurs)

COMMONS = "https://upload.wikimedia.org/wikipedia/commons/thumb/"

MUSEE = ["Musée", "Museum", "متحف"]
MONUMENT = ["Monument", "Monument", "معلم"]
EXPO = ["Expositions", "Exhibitions", "معارض"]

# [slug, catégorie, pastille, nom FR/EN/AR, arr FR/EN/AR, quartier FR/EN/AR, adresse, métro FR/EN/AR, texte FR/EN/AR,
#  puces FR/EN/AR, budget, prix FR/EN/AR, site officiel, [chemin Commons, auteur, licence, légende FR/EN/AR]]
PLACES = [
  ["musee-d-orsay", "musee", MUSEE, ["Le musée d'Orsay", "Musée d'Orsay", "متحف أورسيه"],
   ["7<sup>e</sup> arr.", "7th arr.", "الدائرة 7"], ["Saint-Germain-des-Prés", "Saint-Germain-des-Prés", "سان جيرمان دي بري"],
   "Esplanade Valéry-Giscard-d'Estaing, 75007",
   ["RER C Musée d'Orsay · Métro 12 Solférino", "RER C Musée d'Orsay · Metro 12 Solférino", "القطار RER C محطة متحف أورسيه · المترو 12 سولفيرينو"],
   ["Une ancienne gare de 1900 au bord de la Seine, devenue en 1986 le musée des impressionnistes : Monet, Renoir, Degas, Van Gogh. Ne manquez pas la grande horloge du 5ᵉ étage, avec vue sur la Seine et le Louvre.",
    "A 1900 railway station on the Seine that became the home of the Impressionists in 1986: Monet, Renoir, Degas, Van Gogh. Don't miss the great clock on the 5th floor, looking out over the Seine and the Louvre.",
    "محطة قطار قديمة من عام 1900 على ضفاف السين، تحوّلت عام 1986 إلى متحف الانطباعيين: مونيه ورينوار وديغا وفان غوخ. لا تفوّت الساعة الكبيرة في الطابق الخامس المطلّة على السين واللوفر."],
   [["Impressionnistes", "Nocturne le jeudi"], ["Impressionists", "Late opening on Thursdays"], ["الانطباعيون", "مفتوح ليلاً يوم الخميس"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.musee-orsay.fr/",
   ["a/a2/Mus%C3%A9e_d%27Orsay_from_on_the_water_of_the_Seine.jpg", "Richard N Horne", "CC BY 4.0",
    ["Le musée d'Orsay vu depuis la Seine", "The Musée d'Orsay seen from the Seine", "متحف أورسيه من نهر السين"]]],

  ["musee-de-l-orangerie", "musee", MUSEE, ["Le musée de l'Orangerie", "Musée de l'Orangerie", "متحف لورانجري"],
   ["1<sup>er</sup> arr.", "1st arr.", "الدائرة 1"], ["Concorde", "Concorde", "الكونكورد"],
   "Jardin des Tuileries, place de la Concorde, 75001",
   ["Métro 1, 8 et 12 Concorde", "Metro 1, 8 and 12 Concorde", "المترو 1 و8 و12 محطة الكونكورد"],
   ["Au bout du jardin des Tuileries, deux salles ovales baignées de lumière naturelle abritent les grands Nymphéas de Claude Monet. Un musée à taille humaine, idéal pour une heure de calme entre deux balades.",
    "At the end of the Tuileries garden, two oval rooms bathed in daylight hold Claude Monet's great Water Lilies. A museum on a human scale, perfect for a quiet hour between two walks.",
    "في طرف حديقة التويلري، تضمّ قاعتان بيضاويتان يغمرهما ضوء النهار لوحات «زنابق الماء» الكبيرة لكلود مونيه. متحف بحجم إنساني، مثالي لساعة هادئة بين نزهتين."],
   [["Nymphéas de Monet", "1 h"], ["Monet's Water Lilies", "1 h"], ["زنابق الماء لمونيه", "ساعة واحدة"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.musee-orangerie.fr/",
   ["5/54/Orangerie_Tuileries.jpg", "Jebulon", "CC0",
    ["Le musée de l'Orangerie dans le jardin des Tuileries", "The Musée de l'Orangerie in the Tuileries garden", "متحف لورانجري في حديقة التويلري"]]],

  ["bourse-de-commerce", "musee", MUSEE, ["Bourse de Commerce – Pinault Collection", "Bourse de Commerce – Pinault Collection", "بورصة التجارة – مجموعة بينو"],
   ["1<sup>er</sup> arr.", "1st arr.", "الدائرة 1"], ["Les Halles", "Les Halles", "لي آل"],
   "2 rue de Viarmes, 75001",
   ["Métro 4 Les Halles · RER Châtelet – Les Halles", "Metro 4 Les Halles · RER Châtelet – Les Halles", "المترو 4 محطة لي آل · القطار RER شاتليه – لي آل"],
   ["L'ancienne bourse aux grains, une rotonde sous une immense coupole peinte, transformée par l'architecte Tadao Ando. Elle expose depuis 2021 la collection d'art contemporain de François Pinault.",
    "The former grain exchange, a rotunda beneath a huge painted dome, transformed by architect Tadao Ando. Since 2021 it has shown François Pinault's contemporary art collection.",
    "بورصة الحبوب القديمة، قاعة دائرية تحت قبة ضخمة مرسومة، أعاد تصميمها المهندس تاداو أندو. تعرض منذ 2021 مجموعة فرانسوا بينو للفن المعاصر."],
   [["Art contemporain", "Coupole"], ["Contemporary art", "Dome"], ["فن معاصر", "القبة"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.pinaultcollection.com/fr/boursedecommerce",
   ["6/64/La_Bourse_de_commerce_transform%C3%A9e_par_Tadao_Ando_%28Paris%29_%2851271877176%29.jpg", "Jean-Pierre Dalbéra", "CC BY 2.0",
    ["La rotonde de la Bourse de Commerce", "The rotunda of the Bourse de Commerce", "القاعة الدائرية في بورصة التجارة"]]],

  ["fondation-louis-vuitton", "musee", MUSEE, ["Fondation Louis Vuitton", "Fondation Louis Vuitton", "مؤسسة لوي فويتون"],
   ["16<sup>e</sup> arr.", "16th arr.", "الدائرة 16"], ["Bois de Boulogne", "Bois de Boulogne", "غابة بولونيا"],
   "8 avenue du Mahatma-Gandhi, 75116",
   ["Métro 1 Les Sablons", "Metro 1 Les Sablons", "المترو 1 محطة لي سابلون"],
   ["Un vaisseau de verre signé Frank Gehry, posé dans le bois de Boulogne depuis 2014. Ses grandes expositions d'art moderne et contemporain comptent parmi les plus courues de Paris : réservez votre créneau.",
    "A glass ship designed by Frank Gehry, moored in the Bois de Boulogne since 2014. Its major modern and contemporary art shows are among the most popular in Paris: book your time slot.",
    "سفينة من زجاج صمّمها فرانك غيري، راسية في غابة بولونيا منذ 2014. معارضها الكبرى للفن الحديث والمعاصر من الأكثر إقبالاً في باريس: احجز موعدك مسبقاً."],
   [["Architecture Gehry", "Réservation conseillée"], ["Gehry architecture", "Booking advised"], ["عمارة غيري", "يُنصح بالحجز"]],
   1, ["Selon l'exposition", "Depends on the exhibition", "حسب المعرض"], "https://www.fondationlouisvuitton.fr/",
   ["7/71/Fondation_Louis_Vuitton_20160413_South_02.jpg", "Tosek", "CC BY-SA 4.0",
    ["Les voiles de verre de la Fondation Louis Vuitton", "The glass sails of the Fondation Louis Vuitton", "الأشرعة الزجاجية لمؤسسة لوي فويتون"]]],

  ["la-galerie-dior", "musee", MUSEE, ["La Galerie Dior", "La Galerie Dior", "غاليري ديور"],
   ["8<sup>e</sup> arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   "11 rue François-Iᵉʳ, 75008 (30 avenue Montaigne)",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Le musée de la maison Dior, ouvert en 2022 à côté du 30 avenue Montaigne où Christian Dior présenta son « New Look » en 1947. Robes, croquis et un escalier tapissé de miniatures en couleurs.",
    "The Dior house museum, opened in 2022 next to 30 avenue Montaigne, where Christian Dior unveiled his New Look in 1947. Gowns, sketches and a staircase lined with colourful miniatures.",
    "متحف دار ديور، افتُتح عام 2022 بجوار 30 جادة مونتين حيث قدّم كريستيان ديور «النيو لوك» عام 1947. فساتين ورسومات ودرج تكسوه مجسّمات صغيرة ملوّنة."],
   [["Mode et haute couture", "Réservation conseillée"], ["Fashion and haute couture", "Booking advised"], ["الموضة والأزياء الراقية", "يُنصح بالحجز"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.galeriedior.com/",
   ["f/f7/Christian_Dior%2C_30_Avenue_Montaigne%2C_Paris_2016.jpg", "Frédéric Bisson", "CC BY 2.0",
    ["La maison Dior, 30 avenue Montaigne", "The Dior house, 30 avenue Montaigne", "دار ديور، 30 جادة مونتين"]]],

  ["maison-gainsbourg", "musee", MUSEE, ["Maison Gainsbourg", "Maison Gainsbourg", "منزل غينسبور"],
   ["7<sup>e</sup> arr.", "7th arr.", "الدائرة 7"], ["Saint-Germain-des-Prés", "Saint-Germain-des-Prés", "سان جيرمان دي بري"],
   "5 bis et 14 rue de Verneuil, 75007",
   ["Métro 12 Rue du Bac", "Metro 12 Rue du Bac", "المترو 12 محطة رو دو باك"],
   ["La maison de Serge Gainsbourg, restée telle qu'il l'a laissée en 1991, se visite depuis 2023 avec un audioguide raconté par sa fille Charlotte. En face, un musée retrace sa vie et sa musique. Les billets partent très vite.",
    "Serge Gainsbourg's house, left just as it was in 1991, has been open since 2023 with an audio guide narrated by his daughter Charlotte. Across the street, a museum tells his life and music. Tickets sell out fast.",
    "منزل سيرج غينسبور، الباقي كما تركه عام 1991، مفتوح للزيارة منذ 2023 مع دليل صوتي بصوت ابنته شارلوت. وفي الجهة المقابلة متحف يروي حياته وموسيقاه. التذاكر تنفد بسرعة."],
   [["Chanson française", "Billets à réserver tôt"], ["French chanson", "Book tickets early"], ["الأغنية الفرنسية", "احجز التذاكر مبكراً"]],
   2, ["Maison et musée", "House and museum", "المنزل والمتحف"], "https://www.maisongainsbourg.fr/",
   ["1/14/Maison_de_Serge_Gainsbourg%2C_Paris_7%C3%A8me.jpg", "KolofKtulu", "CC BY 4.0",
    ["Le mur tagué de la maison de Serge Gainsbourg, rue de Verneuil", "The graffiti-covered wall of Serge Gainsbourg's house, rue de Verneuil", "الجدار المغطّى بالكتابات لمنزل سيرج غينسبور، شارع فيرنوي"]]],

  ["atelier-des-lumieres", "musee", MUSEE, ["L'Atelier des Lumières", "Atelier des Lumières", "أتيليه دي لوميير"],
   ["11<sup>e</sup> arr.", "11th arr.", "الدائرة 11"], ["Oberkampf", "Oberkampf", "أوبركامف"],
   "38 rue Saint-Maur, 75011",
   ["Métro 9 Voltaire · Métro 3 Rue Saint-Maur", "Metro 9 Voltaire · Metro 3 Rue Saint-Maur", "المترو 9 فولتير · المترو 3 رو سان مور"],
   ["Dans une ancienne fonderie du XIXᵉ siècle, les œuvres des grands peintres sont projetées en musique sur les murs et le sol. On s'assoit par terre et on se laisse emporter : une sortie qui plaît aussi aux enfants.",
    "In a former 19th-century foundry, great painters' works are projected to music across the walls and floor. Sit on the ground and let it carry you away: an outing children love too.",
    "في مسبك قديم من القرن التاسع عشر، تُعرض أعمال كبار الرسامين بالضوء والموسيقى على الجدران والأرض. اجلس على الأرض ودع العرض يأخذك: نزهة يحبّها الأطفال أيضاً."],
   [["Expérience immersive", "En famille"], ["Immersive experience", "Family friendly"], ["تجربة غامرة", "للعائلة"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.atelier-lumieres.com/",
   ["3/38/Atelier_des_Lumi%C3%A8res_Klimt.jpg", "Caroline Léna Becker", "CC BY 3.0",
    ["L'exposition immersive Klimt à l'Atelier des Lumières", "The immersive Klimt show at the Atelier des Lumières", "معرض كليمت الغامر في أتيليه دي لوميير"]]],

  ["hotel-de-la-marine", "musee", MUSEE, ["L'Hôtel de la Marine", "Hôtel de la Marine", "أوتيل دو لا مارين"],
   ["8<sup>e</sup> arr.", "8th arr.", "الدائرة 8"], ["Concorde", "Concorde", "الكونكورد"],
   "2 place de la Concorde, 75008",
   ["Métro 1, 8 et 12 Concorde", "Metro 1, 8 and 12 Concorde", "المترو 1 و8 و12 محطة الكونكورد"],
   ["L'ancien Garde-Meuble de la Couronne, puis siège de la Marine nationale, ouvert au public depuis 2021. Salons du XVIIIᵉ siècle restaurés, appartements d'époque et loggia qui domine la place de la Concorde.",
    "The former royal furniture store, later headquarters of the French Navy, open to the public since 2021. Restored 18th-century salons, period apartments and a loggia overlooking the Place de la Concorde.",
    "مخزن الأثاث الملكي سابقاً، ثم مقرّ البحرية الفرنسية، مفتوح للجمهور منذ 2021. صالونات من القرن الثامن عشر مرمّمة وشقق تاريخية وشرفة تطلّ على ساحة الكونكورد."],
   [["XVIIIᵉ siècle", "Vue sur la Concorde"], ["18th century", "View over Concorde"], ["القرن الثامن عشر", "إطلالة على الكونكورد"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.hotel-de-la-marine.paris/",
   ["6/63/H%C3%B4tel_Marine_Concorde.jpg", "Jebulon", "CC0",
    ["La façade de l'Hôtel de la Marine, place de la Concorde", "The Hôtel de la Marine on the Place de la Concorde", "واجهة أوتيل دو لا مارين، ساحة الكونكورد"]]],

  ["grand-palais", "musee", EXPO, ["Le Grand Palais", "Grand Palais", "القصر الكبير"],
   ["8<sup>e</sup> arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   "17 avenue du Général-Eisenhower, 75008",
   ["Métro 1 et 13 Champs-Élysées – Clemenceau", "Metro 1 and 13 Champs-Élysées – Clemenceau", "المترو 1 و13 محطة شانزليزيه – كليمنصو"],
   ["Construit pour l'Exposition universelle de 1900, il a rouvert en 2025 après une grande restauration. Sous sa nef de verre et d'acier se succèdent grandes expositions, salons et événements.",
    "Built for the 1900 World's Fair, it reopened in 2025 after a major restoration. Beneath its glass and steel nave, major exhibitions, fairs and events follow one another.",
    "شُيّد للمعرض العالمي عام 1900، وأعيد افتتاحه عام 2025 بعد ترميم كبير. تحت قبته الزجاجية والفولاذية تتوالى المعارض الكبرى والصالونات والفعاليات."],
   [["Nef de verre", "Grandes expositions"], ["Glass nave", "Major exhibitions"], ["القبة الزجاجية", "معارض كبرى"]],
   1, ["Selon l'exposition", "Depends on the exhibition", "حسب المعرض"], "https://www.grandpalais.fr/",
   ["5/54/Facade_of_Grand_Palais%2C_Paris_9_November_2012_005.jpg", "Freepenguin", "CC BY-SA 3.0",
    ["La façade et la verrière du Grand Palais", "The façade and glass roof of the Grand Palais", "واجهة القصر الكبير وسقفه الزجاجي"]]],

  ["grande-galerie-de-l-evolution", "musee", MUSEE, ["Muséum d'Histoire naturelle – Grande Galerie de l'Évolution", "Natural History Museum – Grande Galerie de l'Évolution", "متحف التاريخ الطبيعي – رواق التطوّر الكبير"],
   ["5<sup>e</sup> arr.", "5th arr.", "الدائرة 5"], ["Quartier latin", "Latin Quarter", "الحي اللاتيني"],
   "36 rue Geoffroy-Saint-Hilaire, 75005 (Jardin des Plantes)",
   ["Métro 7 Censier – Daubenton", "Metro 7 Censier – Daubenton", "المترو 7 محطة سانسييه – دوبنتون"],
   ["Au Jardin des Plantes, une grande caravane d'animaux naturalisés défile sous une verrière du XIXᵉ siècle : éléphants, girafes, baleine. Le musée préféré des enfants, à combiner avec la ménagerie et les serres.",
    "In the Jardin des Plantes, a great parade of stuffed animals marches beneath a 19th-century glass roof: elephants, giraffes, a whale. Children's favourite museum, to combine with the zoo and the greenhouses.",
    "في حديقة النباتات، يسير موكب كبير من الحيوانات المحنّطة تحت سقف زجاجي من القرن التاسع عشر: فيلة وزرافات وحوت. المتحف المفضّل لدى الأطفال، ويمكن الجمع بينه وبين حديقة الحيوانات والبيوت الزجاجية."],
   [["En famille", "Jardin des Plantes"], ["Family friendly", "Jardin des Plantes"], ["للعائلة", "حديقة النباتات"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.mnhn.fr/",
   ["9/93/Paris_75005_Grande_Galerie_de_l%27Evolution_20110707.jpg", "Alvesgaspar", "CC BY-SA 3.0",
    ["La caravane des animaux de la Grande Galerie de l'Évolution", "The animal parade in the Grande Galerie de l'Évolution", "موكب الحيوانات في رواق التطوّر الكبير"]]],

  ["cite-des-sciences", "musee", MUSEE, ["La Cité des sciences et de l'industrie", "Cité des Sciences et de l'Industrie", "مدينة العلوم والصناعة"],
   ["19<sup>e</sup> arr.", "19th arr.", "الدائرة 19"], ["La Villette", "La Villette", "لا فيليت"],
   "30 avenue Corentin-Cariou, 75019",
   ["Métro 7 Porte de la Villette", "Metro 7 Porte de la Villette", "المترو 7 محطة بورت دو لا فيليت"],
   ["Le grand musée des sciences du parc de la Villette, ouvert en 1986 : expositions à toucher, planétarium, sous-marin et la Cité des enfants pour les 2-12 ans. Juste devant, la Géode et sa boule miroir.",
    "The big science museum in the Parc de la Villette, opened in 1986: hands-on exhibitions, a planetarium, a submarine and the Cité des enfants for ages 2 to 12. Right in front, the mirrored ball of La Géode.",
    "متحف العلوم الكبير في منتزه لا فيليت، افتُتح عام 1986: معارض تفاعلية وقبة فلكية وغوّاصة و«مدينة الأطفال» من سنتين إلى 12 سنة. وأمامه مباشرة كرة «لا جيود» المرآتية."],
   [["En famille", "Planétarium"], ["Family friendly", "Planetarium"], ["للعائلة", "قبة فلكية"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.cite-sciences.fr/",
   ["5/5a/Vue_sur_la_Cit%C3%A9_des_sciences_et_de_l%27industrie_et_la_G%C3%A9ode%2C_Paris_-_Juillet_2026.jpg", "Mammysou17", "CC BY-SA 4.0",
    ["La Cité des sciences et la Géode", "The Cité des Sciences and La Géode", "مدينة العلوم و«لا جيود»"]]],

  ["cite-de-l-architecture", "musee", MUSEE, ["La Cité de l'architecture et du patrimoine", "Cité de l'Architecture et du Patrimoine", "مدينة العمارة والتراث"],
   ["16<sup>e</sup> arr.", "16th arr.", "الدائرة 16"], ["Trocadéro", "Trocadéro", "تروكاديرو"],
   "Palais de Chaillot, 1 place du Trocadéro, 75116",
   ["Métro 6 et 9 Trocadéro", "Metro 6 and 9 Trocadéro", "المترو 6 و9 محطة تروكاديرو"],
   ["Au palais de Chaillot, face à la tour Eiffel : des moulages grandeur nature de portails de cathédrales, des peintures murales et une maquette de Paris. Peu de monde, beaucoup d'espace et une belle vue.",
    "In the Palais de Chaillot, facing the Eiffel Tower: life-size casts of cathedral portals, wall paintings and models of buildings. Few crowds, lots of space and a fine view.",
    "في قصر شايو قبالة برج إيفل: نسخ بالحجم الطبيعي لبوابات الكاتدرائيات ورسوم جدارية ومجسّمات للمباني. زوّار قليلون ومساحة واسعة وإطلالة جميلة."],
   [["Cathédrales", "Vue sur la tour Eiffel"], ["Cathedrals", "Eiffel Tower view"], ["الكاتدرائيات", "إطلالة على برج إيفل"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.citedelarchitecture.fr/",
   ["3/31/Cite_de_l%27architecture_et_du_patrimoine.jpg", "Architecture Patrimoine", "CC BY-SA 3.0",
    ["La galerie des moulages de la Cité de l'architecture", "The cast gallery of the Cité de l'Architecture", "رواق النسخ في مدينة العمارة"]]],

  ["sainte-chapelle-et-conciergerie", "monument", MONUMENT, ["La Sainte-Chapelle et la Conciergerie", "Sainte-Chapelle and Conciergerie", "لا سانت شابيل والكونسييرجري"],
   ["1<sup>er</sup> arr.", "1st arr.", "الدائرة 1"], ["Île de la Cité", "Île de la Cité", "جزيرة لا سيتيه"],
   "10 boulevard du Palais, 75001",
   ["Métro 4 Cité", "Metro 4 Cité", "المترو 4 محطة سيتي"],
   ["Bâtie au XIIIᵉ siècle par Saint Louis, la Sainte-Chapelle est presque entièrement faite de vitraux : par beau temps, la chapelle haute devient un écrin de lumière. Juste à côté, la Conciergerie, où fut emprisonnée Marie-Antoinette.",
    "Built in the 13th century by Saint Louis, the Sainte-Chapelle is made almost entirely of stained glass: on a sunny day the upper chapel becomes a jewel box of light. Next door, the Conciergerie, where Marie Antoinette was imprisoned.",
    "بناها القديس لويس في القرن الثالث عشر، وتكاد لا سانت شابيل تكون كلها من الزجاج الملوّن: في يوم مشمس تتحوّل الكنيسة العليا إلى علبة من الضوء. وبجوارها الكونسييرجري حيث سُجنت ماري أنطوانيت."],
   [["Vitraux", "Billet couplé"], ["Stained glass", "Combined ticket"], ["زجاج ملوّن", "تذكرة مشتركة"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.sainte-chapelle.fr/",
   ["a/a8/Sainte-Chapelle%2C_Paris%2C_upper_chapel_windows.jpg", "Gerda Arendt", "CC0",
    ["Les vitraux de la chapelle haute de la Sainte-Chapelle", "The stained glass of the Sainte-Chapelle's upper chapel", "الزجاج الملوّن في الكنيسة العليا لسانت شابيل"]]],

  ["catacombes-de-paris", "monument", MONUMENT, ["Les Catacombes de Paris", "Catacombs of Paris", "سراديب باريس"],
   ["14<sup>e</sup> arr.", "14th arr.", "الدائرة 14"], ["Montparnasse", "Montparnasse", "مونبارناس"],
   "1 avenue du Colonel-Henri-Rol-Tanguy, 75014",
   ["Métro 4 et 6 Denfert-Rochereau", "Metro 4 and 6 Denfert-Rochereau", "المترو 4 و6 محطة دنفير روشرو"],
   ["À 20 mètres sous terre, d'anciennes carrières où furent transférés, à partir de la fin du XVIIIᵉ siècle, les ossements de millions de Parisiens. Une heure de marche dans les galeries : billets horodatés à réserver.",
    "Twenty metres underground, former quarries where the bones of millions of Parisians were moved from the late 18th century. An hour's walk through the tunnels: book a timed ticket.",
    "على عمق 20 متراً تحت الأرض، مقالع قديمة نُقلت إليها منذ أواخر القرن الثامن عشر عظام ملايين الباريسيين. ساعة من المشي في الأنفاق: احجز تذكرة بموعد محدّد."],
   [["Souterrain", "Billet horodaté"], ["Underground", "Timed ticket"], ["تحت الأرض", "تذكرة بموعد"]],
   2, ["Réservation en ligne", "Online booking", "حجز عبر الإنترنت"], "https://www.catacombes.paris.fr/",
   ["3/38/Catacombes_de_Paris_%2822428736146%29.jpg", "Jorge Láscar", "CC BY 2.0",
    ["Les galeries d'ossements des Catacombes", "The bone-lined galleries of the Catacombs", "أروقة العظام في السراديب"]]],

  ["opera-garnier", "monument", MONUMENT, ["L'Opéra Garnier", "Palais Garnier (Opera)", "أوبرا غارنييه"],
   ["9<sup>e</sup> arr.", "9th arr.", "الدائرة 9"], ["Opéra", "Opéra", "الأوبرا"],
   "Place de l'Opéra, 75009",
   ["Métro 3, 7 et 8 Opéra", "Metro 3, 7 and 8 Opéra", "المترو 3 و7 و8 محطة الأوبرا"],
   ["Le palais de Charles Garnier, inauguré en 1875 : grand escalier de marbre, foyer couvert d'or et plafond peint par Chagall dans la salle. Se visite en journée, hors répétitions, ou le temps d'un ballet.",
    "Charles Garnier's palace, opened in 1875: a grand marble staircase, a gilded foyer and a ceiling painted by Chagall in the auditorium. Visit by day, outside rehearsals, or come for a ballet.",
    "قصر شارل غارنييه، افتُتح عام 1875: درج رخامي كبير وبهو مكسوّ بالذهب وسقف رسمه شاغال في القاعة. يُزار نهاراً خارج أوقات التمارين، أو خلال عرض باليه."],
   [["Grand escalier", "Plafond de Chagall"], ["Grand staircase", "Chagall ceiling"], ["الدرج الكبير", "سقف شاغال"]],
   1, ["Moins de 25 €", "Under €25", "أقل من 25 €"], "https://www.operadeparis.fr/",
   ["2/24/Principal_facade_of_the_Op%C3%A9ra_Garnier_20150803.jpg", "Suicasmo", "CC BY-SA 4.0",
    ["La façade de l'Opéra Garnier", "The façade of the Palais Garnier", "واجهة أوبرا غارنييه"]]],

  ["chateau-de-versailles", "monument", MONUMENT, ["Le château de Versailles", "Palace of Versailles", "قصر فرساي"],
   ["Hors Paris", "Outside Paris", "خارج باريس"], ["Versailles", "Versailles", "فرساي"],
   "Place d'Armes, 78000 Versailles",
   ["RER C Versailles Château – Rive Gauche (environ 40 min)", "RER C Versailles Château – Rive Gauche (about 40 min)", "القطار RER C محطة فرساي شاتو – الضفة اليسرى (نحو 40 دقيقة)"],
   ["Le château de Louis XIV : galerie des Glaces, Grands Appartements, jardins de Le Nôtre et domaine de Trianon. Prévoyez la journée, arrivez tôt et réservez votre billet à l'avance. Fermé le lundi.",
    "Louis XIV's palace: the Hall of Mirrors, the State Apartments, Le Nôtre's gardens and the Trianon estate. Allow a full day, arrive early and book your ticket in advance. Closed on Mondays.",
    "قصر لويس الرابع عشر: قاعة المرايا والأجنحة الكبرى وحدائق لو نوتر وقصور التريانون. خصّص يوماً كاملاً، واحضر باكراً واحجز تذكرتك مسبقاً. مغلق يوم الاثنين."],
   [["Galerie des Glaces", "Une journée"], ["Hall of Mirrors", "A full day"], ["قاعة المرايا", "يوم كامل"]],
   2, ["Billet Passeport", "Passport ticket", "تذكرة «باسبور»"], "https://www.chateauversailles.fr/",
   ["d/de/2017_Cour_de_Marbre_du_Ch%C3%A2teau_de_Versailles_P24.jpg", "Luis Miguel Bugallo Sánchez", "CC BY-SA 4.0",
    ["La cour de Marbre du château de Versailles", "The Marble Courtyard of the Palace of Versailles", "ساحة الرخام في قصر فرساي"]]],
]

T = {
  "" => { col: 0, photo: "Photo", site: "Site officiel" },
  "en/" => { col: 1, photo: "Photo", site: "Official site" },
  "ar/" => { col: 2, photo: "صورة", site: "الموقع الرسمي" },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'

T.each do |dir, t|
  f = dir + "a-visiter.html"
  s = File.read(f, encoding: "utf-8")
  c = t[:col]
  added = 0
  PLACES.each do |slug, cat, pill, name, arr, quartier, addr, metro, text, chips, budget, price, site, photo|
    next if s.include?(%(data-place="#{slug}"))
    path, author, license, caption = photo
    file = path.split("/").last
    card = <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="#{cat}" data-quartier="#{quartier[c]}" data-budget="#{budget}">
                  <div class="place__media">
                    <img src="#{COMMONS}#{path}/960px-#{file}" alt="#{caption[c]}" loading="lazy">
                    <span class="pill pill--light">#{pill[c]}</span>
                  </div>
                  <p class="bakery__credit">#{t[:photo]} : <a href="https://commons.wikimedia.org/wiki/File:#{file}" target="_blank" rel="noopener">#{author}, #{license}</a> · Wikimedia Commons</p>
                  <div class="place__body">
                    <span class="place__meta">#{arr[c]} · #{quartier[c]}</span>
                    <h3><bdi>#{name[c]}</bdi></h3>
                    <p class="place__line">#{PIN}<bdi>#{addr}</bdi></p>
                    <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>
                    <p>#{text[c]}</p>
                    <ul class="chips">#{chips[c].map { |x| "<li>#{x}</li>" }.join}</ul>
                    <div class="place__foot">
                      <div class="place__price"><strong>#{"€" * budget}</strong><span>#{price[c]}</span></div>
                      <a href="#{site}" class="btn btn--dark btn--sm" target="_blank" rel="noopener">#{t[:site]}</a>
                    </div>
                  </div>
                </article>
    CARD
    # Musées après le musée Carnavalet, monuments après l'Arc de triomphe
    anchor = cat == "musee" ? "musee-carnavalet" : "l-arc-de-triomphe"
    last_of_group = PLACES.take_while { |p| p[0] != slug }.reverse.find { |p| p[1] == cat && s.include?(%(data-place="#{p[0]}")) }
    anchor_attr = last_of_group ? %(data-place="#{last_of_group[0]}") : %(data-key="#{anchor}")
    start = s.index(anchor_attr) or abort("#{f}: ancre #{anchor_attr} introuvable")
    stop = s.index("</article>", start) + "</article>".length
    s.insert(stop, "\n\n          #{card}")
    added += 1
  end
  File.write(f, s)
  puts "#{f}: #{added} lieux ajoutés"
end
