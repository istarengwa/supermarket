products = [
  [ "Arbre à Chat 'Forêt Enchantée'", :arbre_chat, 18_900, "Structure en bois de chêne recyclé avec plateformes en mousse végétale. Hauteur 180cm.", "Best-seller", "🌳" ],
  [ "Flipper 'Solaris 1978'", :flipper, 249_900, "Machine vintage restaurée, éclairage LED solarpunk, mécanisme 100% mécanique.", "Vintage", "🎰" ],
  [ "Carte Dragon Aetherium - Édition Limitée", :cartes, 4_500, "Carte holographique avec encres végétales. Série numérotée 1/500.", "Rare", "🐉" ],
  [ "Lampe à Huile 'Luciole'", :lampe, 7_900, "Verre soufflé artisanal, huile végétale bio, autonomie 12h.", nil, "🪔" ],
  [ "Arbre à Chat 'Cocon Minimaliste'", :arbre_chat, 12_900, "Design scandinave en bambou certifié FSC. Parfait pour petits espaces.", "Éco-responsable", "🎋" ],
  [ "Flipper 'Botanica Pinball'", :flipper, 329_900, "Édition spéciale solarpunk avec table végétalisée intégrée.", "Nouveau", "🌿" ],
  [ "Set Cartes 'Botanistes Célèbres'", :cartes, 2_400, "Collection de 12 cartes illustrant les pionniers de la botanique.", nil, "🌺" ],
  [ "Lampe à Huile 'Phare Antique'", :lampe, 14_900, "Laiton recyclé, design maritime du XIXe siècle restauré.", "Authentique", "⚓" ],
  [ "Arbre à Chat 'Cité suspendue'", :arbre_chat, 29_900, "Installation murale modulaire avec 5 niveaux et hamacs.", "Premium", "🏙️" ],
  [ "Carte 'Mécanisme Ancestral'", :cartes, 8_900, "Carte mécanique avec engrenages en mouvement. Édition artisanale.", "Mécanique", "⚙️" ],
  [ "Lampe à Huile 'Alchimiste'", :lampe, 19_900, "Verre borosilicate avec spirale de refroidissement intégrée.", "Scientifique", "⚗️" ],
  [ "Flipper 'Arcadia 1985'", :flipper, 189_900, "Classique des années 80, entièrement rénové avec pièces d'origine.", "Retro", "👾" ]
]

products.each_with_index do |(name, category, price_cents, description, badge, emoji), index|
  product = Product.find_or_initialize_by(name:)
  product.update!(
    category:,
    price_cents:,
    description:,
    badge:,
    emoji:,
    position: index,
    active: true
  )
end

admin_email = ENV.fetch("ADMIN_EMAIL", "admin@verdant.test")
admin_password = ENV.fetch("ADMIN_PASSWORD", "password123")

admin = User.find_or_initialize_by(email: admin_email)
admin.update!(
  name: "Administrateur Verdant",
  password: admin_password,
  password_confirmation: admin_password,
  is_admin: true
)
