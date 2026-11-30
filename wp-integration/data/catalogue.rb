# Catalogue des prestations réservables via notre conciergerie (partenaire Mon Petit Paris).
# Repris de l'extranet partenaire : uniquement les noms publics des prestations.
# Exclus volontairement : prix, commissions, challenge de vente, produits internes (« Interne EXP », « Interne PJTM »),
# offres saisonnières expirées et libellés trop vagues (« Spectacle »).
#
# Format : [catégorie, nom FR, nom EN, nom AR]

CATALOGUE = [
  # Musées et monuments
  ["musees", "Musée du Louvre", "Louvre Museum", "متحف اللوفر"],
  ["musees", "Tour Eiffel", "Eiffel Tower", "برج إيفل"],
  ["musees", "Notre-Dame de Paris", "Notre-Dame de Paris", "كاتدرائية نوتردام"],
  ["musees", "Sainte-Chapelle & Conciergerie", "Sainte-Chapelle & Conciergerie", "سانت شابيل والكونسييرجري"],
  ["musees", "Musée d'Orsay & musée de l'Orangerie", "Musée d'Orsay & Musée de l'Orangerie", "متحف أورسيه ومتحف الأورانجري"],
  ["musees", "Opéra Garnier", "Palais Garnier opera house", "دار أوبرا غارنييه"],
  ["musees", "Château de Versailles", "Palace of Versailles", "قصر فرساي"],
  ["musees", "Hôtel de la Marine", "Hôtel de la Marine", "أوتيل دو لا مارين"],
  ["musees", "Catacombes de Paris", "Paris Catacombs", "سراديب باريس"],
  ["musees", "Fondation Louis Vuitton", "Fondation Louis Vuitton", "مؤسسة لويس فويتون"],
  ["musees", "Bourse de Commerce – Pinault Collection", "Bourse de Commerce – Pinault Collection", "بورصة التجارة – مجموعة بينو"],
  ["musees", "Grand Palais", "Grand Palais", "القصر الكبير (غران باليه)"],
  ["musees", "Atelier des Lumières", "Atelier des Lumières", "أتولييه دي لوميير"],
  ["musees", "Galerie Dior", "Galerie Dior", "غاليري ديور"],
  ["musees", "Maison Gainsbourg", "Maison Gainsbourg", "بيت غينسبورغ"],
  ["musees", "Muséum national d'Histoire naturelle", "National Museum of Natural History", "المتحف الوطني للتاريخ الطبيعي"],
  ["musees", "Cité des sciences & Cité de l'architecture", "Cité des sciences & Cité de l'architecture", "مدينة العلوم ومدينة العمارة"],
  ["musees", "Châteaux autour de Paris", "Châteaux around Paris", "قصور حول باريس"],
  ["musees", "Paris Museum Pass", "Paris Museum Pass", "بطاقة Paris Museum Pass"],

  # Croisières sur la Seine
  ["croisieres", "Bateaux-Mouches", "Bateaux-Mouches", "باتو موش"],
  ["croisieres", "Bateaux Parisiens", "Bateaux Parisiens", "باتو باريزيان"],
  ["croisieres", "Vedettes de Paris", "Vedettes de Paris", "فيديت دو باري"],
  ["croisieres", "Batobus", "Batobus (hop-on hop-off boat)", "باتوبوس (قارب صعود ونزول حر)"],
  ["croisieres", "Paris Seine", "Paris Seine", "باري سين"],
  ["croisieres", "Diamant Bleu", "Diamant Bleu", "ديامان بلو"],
  ["croisieres", "Maxim's – dîner-croisière", "Maxim's dinner cruise", "عشاء ماكسيمز على متن السين"],
  ["croisieres", "Ducasse sur Seine", "Ducasse sur Seine", "دوكاس على السين"],
  ["croisieres", "Trattoria en Seine", "Trattoria en Seine", "تراتوريا على السين"],
  ["croisieres", "Croisières privées", "Private cruises", "رحلات نهرية خاصة"],

  # Visites et transport
  ["transport", "Tootbus", "Tootbus", "حافلة Tootbus"],
  ["transport", "Big Bus", "Big Bus", "حافلة Big Bus"],
  ["transport", "Turtle – balades en vélo-cab", "Turtle – pedicab rides", "Turtle – جولات بالدراجة الأجرة"],
  ["transport", "Visite à vélo", "Bike tour", "جولة بالدراجة"],
  ["transport", "Visite à vélo électrique", "E-bike tour", "جولة بالدراجة الكهربائية"],
  ["transport", "Visite en side-car", "Sidecar tour", "جولة بالدراجة النارية ذات العربة الجانبية"],
  ["transport", "Dolce Via – location de vélos", "Dolce Via – bike rental", "Dolce Via – تأجير الدراجات"],

  # Visites guidées
  ["guidees", "Visite d'un quartier", "Neighbourhood tour", "جولة في أحد الأحياء"],
  ["guidees", "Visite histoire & art", "History & art tour", "جولة التاريخ والفن"],
  ["guidees", "Visite gourmande", "Food tour", "جولة تذوّق الطعام"],

  # Excursions depuis Paris
  ["excursions", "Versailles", "Versailles", "فرساي"],
  ["excursions", "Giverny", "Giverny", "جيفرني"],
  ["excursions", "Châteaux de la Loire", "Loire Valley châteaux", "قصور وادي اللوار"],
  ["excursions", "Mont-Saint-Michel", "Mont-Saint-Michel", "مون سان ميشيل"],
  ["excursions", "Normandie", "Normandy", "نورماندي"],
  ["excursions", "Bruges", "Bruges", "بروج"],
  ["excursions", "Wineday Tours – escapades dans les vignobles", "Wineday Tours – vineyard trips", "Wineday Tours – رحلات إلى الكروم"],

  # Spectacles et restaurants
  ["shows", "Moulin Rouge", "Moulin Rouge", "مولان روج"],
  ["shows", "Crazy Horse", "Crazy Horse", "كريزي هورس"],
  ["shows", "Paradis Latin", "Paradis Latin", "باراديس لاتان"],
  ["shows", "Madame Brasserie (tour Eiffel)", "Madame Brasserie (Eiffel Tower)", "مدام براسري (برج إيفل)"],
  ["shows", "Bus Toqué – Champs-Élysées", "Bus Toqué – Champs-Élysées", "باص توكيه – الشانزليزيه"],
  ["shows", "Bus Toqué – Saint-Germain", "Bus Toqué – Saint-Germain", "باص توكيه – سان جيرمان"],

  # Parcs et activités
  ["parcs", "Disneyland Paris", "Disneyland Paris", "ديزني لاند باريس"],
  ["parcs", "Parc zoologique de Paris", "Paris Zoological Park", "حديقة حيوانات باريس"],
  ["parcs", "La Ménagerie – zoo du Jardin des Plantes", "La Ménagerie – Jardin des Plantes zoo", "لا ميناجري – حديقة حيوانات جاردان دي بلانت"],

  # Aéroport
  ["aeroport", "Accueil VIP à l'aéroport CDG", "VIP welcome at CDG airport", "استقبال كبار الشخصيات في مطار شارل ديغول"],
  ["aeroport", "Transfert aéroport CDG", "CDG airport transfer", "نقل من وإلى مطار شارل ديغول"],
  ["aeroport", "Transfert aéroport Orly", "Orly airport transfer", "نقل من وإلى مطار أورلي"],

  # Services
  ["services", "Voiture avec chauffeur", "Car with driver", "سيارة مع سائق"],
  ["services", "Turtle – trajets en vélo-cab", "Turtle – pedicab transfers", "Turtle – تنقلات بالدراجة الأجرة"],
  ["services", "Séance photo", "Photo shoot", "جلسة تصوير"],
  ["services", "Babysitting", "Babysitting", "مجالسة الأطفال"],
  ["services", "Carte SIM", "SIM card", "شريحة اتصال"],
  ["services", "Prestation sur mesure", "Tailor-made request", "خدمة حسب الطلب"],
]
