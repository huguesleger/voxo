const String pronoteHeader =
    '﻿Élèves;Encouragement/Valorisation;Né(e) le;Sexe;Adresse E-mail;Entrée;Sortie;;'
    'Classe de rattachement;Tuteur;Cnx Ele.;Cnx Resp.;Option 1;Option 2;Option 3;Autres options;Régime';

String pronoteRow(String name, String accommodations) =>
    '"$name";"";"01/01/2013";"Féminin";"eleve@exemple.fr";01/09/2026;;"$accommodations";"";"";'
    '"29/11/2026";"";"ANGLAIS LV1";"ESPAGNOL LV2";"";"";"EXTERNE LIBRE"';

final String pronoteCsv = <String>[
  pronoteHeader,
  pronoteRow('DURAND Alice', ''),
  pronoteRow('DE LA TOUR MARTIN Élise', 'PAP, PAP'),
  pronoteRow('PETIT Jean-Marc', 'PPS avec AESH, PPS'),
  pronoteRow('ROUX Zoé', 'PAP (Troubles spécifiques du langage écrit), PAP'),
  pronoteRow('LEFORT Noé', 'PAP (Dysgraphie, Dysorthographie) (PAP EN COURS)'),
  '',
].join('\r\n');
