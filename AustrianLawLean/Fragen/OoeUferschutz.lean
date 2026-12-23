import AustrianLawLean.Naturschutz.Tabelle

/-!
# Fragen: Uferschutz an Flüssen in Oberösterreich

Beispielfragen zur Ortslage in § 10 Abs 2 Oö. NSchG 2001 (siehe `AustrianLawLean.Naturschutz.Tabelle`). Die Antworten gelten im Modell und
für die Fassung seit 1. August 2019. Nachfragen: bei der Bezirksverwaltungsbehörde (Naturschutzbehörde nach § 48 Abs 1 Oö. NSchG 2001, soweit nichts anderes bestimmt ist). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeUferschutz

open AustrianLawLean.Naturschutz.Tabelle

/-- **Frage:** Muss für 12 m² versiegelten Boden auf einer Wiese 150 m von der Donau eine naturschutzrechtliche Bewilligung nach § 10 Abs 2 Oö. NSchG 2001 her, wenn die Wiese in einer
    geschlossenen Ortschaft ohne Bebauungsplan liegt? **Antwort:** Nein. Nach dem Ausschussbericht 1103/2019 genügt eines der beiden Merkmale (geschlossene Ortschaft oder Bebauungsplan);
    der Wortlaut mit „oder außerhalb“ ließe sich auch anders lesen, ein Gericht hat das nach der Suche des Modells nicht entschieden. Angenommen sind Grünland, dass nicht § 9 anzuwenden ist und keine Verordnung nach § 10 Abs 4 das Vorhaben ausnimmt (für die Donau gibt es eine Ausnahmeverordnung, hier nicht gelesen). Geprüft ist nur diese Bewilligung; andere naturschutzrechtliche
    Pflichten (etwa nach §§ 6, 11, 24 oder 25) und Verfahren nach anderem Recht sind es nicht. -/
theorem frage_ortschaft_ohne_plan :
    ooeImSchutzbereich .donauInnSalzach false 150 = true ∧
    ooeVersiegelungBewilligungspflichtig true true (ooeFliessAusnahmeMaterialien true false) 12 = false := by
  decide

/-- **Frage:** Und wenn die Wiese weder in einer geschlossenen Ortschaft noch in einem Gebiet mit Bebauungsplan liegt? **Antwort:** Ja, mehr als 5 m² sind dann bewilligungspflichtig;
    bei genau 5 m² nicht. Dieselben Annahmen wie oben. -/
theorem frage_freie_landschaft :
    ooeVersiegelungBewilligungspflichtig true true (ooeFliessAusnahmeMaterialien false false) 12 = true ∧
    ooeVersiegelungBewilligungspflichtig true true (ooeFliessAusnahmeMaterialien false false) 5 = false := by
  decide

end AustrianLawLean.Fragen.OoeUferschutz
