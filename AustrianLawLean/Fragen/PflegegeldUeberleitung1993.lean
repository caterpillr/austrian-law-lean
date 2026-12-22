import AustrianLawLean.BPGG.Uebergang1993BPGGAllaussagen

/-!
# Fragen: Pflegegeld, Überleitung 1993 (§§ 38 bis 43 BPGG)

Beispielfragen an `BPGG/Uebergang1993BPGGAllaussagen.lean` und `BPGG/Uebergang1993BPGG.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflegegeldUeberleitung1993

open AustrianLawLean.BPGG.Uebergang1993BPGG
open AustrianLawLean.BPGG.Uebergang1993BPGGAllaussagen

/-- **Frage:** Jemand bezog bis 1993 Hilflosenzuschuss nach einem der Gesetze des § 3 BPGG; die Zuerkennung wurde am 30. Juni 1993 rechtskräftig, die Person gehört zum Personenkreis
    des § 3. Wurde ihr das Pflegegeld nach § 38 Abs 1 BPGG von Amts wegen in Höhe der Stufe 2 mit Wirkung vom 1. Juli 1993 gewährt? Und wenn die Zuerkennung in einem am 1. Juli 1993 anhängigen
    Verfahren erst 1994 rechtskräftig wurde?
    **Antwort:** Ja, im Modell, in beiden Fällen (`ueberleitung_stufe2_gdw`). Für die spätere Rechtskraft ist das eine Lesart: § 38 Abs 1 erster Satz gilt nach § 43 Abs 2 Satz 1
    „sinngemäß“. War das Verfahren am 1. Juli 1993 noch nicht eingeleitet, erfasst das Modell die Leistung nicht; fällt die Rechtskraft auf den 1. Juli 1993 selbst oder ist die
    Anhängigkeit unbekannt, ist es offen. Annahme: Die Leistung ist am 30. Juni 1993 noch zuerkannt. -/
theorem frage_ueberleitung_stufe2 :
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .ja, some false⟩ = .stufe2Ab ⟨1993, 7, 1⟩ ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1994, 1, 1⟩, .ja, some true⟩ = .stufe2Ab ⟨1993, 7, 1⟩ ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1994, 1, 1⟩, .ja, some false⟩ = .nichtErfasst ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 1⟩, .ja, some true⟩ = .offen := by
  decide

/-- **Frage:** Eine Person bezog bis Juni 1993 ausschließlich eine landesgesetzliche Pflegeleistung; ob sie zum Personenkreis des § 3 zählt, ist ungeklärt. Hilft die offene Frage zur Überleitung
    nach § 38 Abs 1 BPGG?
    **Antwort:** Nein, § 38 Abs 1 erfasst im Modell ausschließlich landesgesetzliche Leistungen nicht, auch wenn der Personenkreis offen ist (`ueberleitung_landesrecht_nie`;
    Feststehendes schlägt Offenes). ‚Nicht erfasst‘ heißt: die Norm ordnet nichts an, nicht dass kein Anspruch nach anderen Vorschriften bestünde. -/
theorem frage_landesrecht_offen :
    ueberleitung ⟨.ausschliesslichLandesrecht, ⟨1993, 6, 30⟩, .offen, none⟩ = .nichtErfasst := by
  decide

/-- **Frage:** Ein Verfahren über die frühere Leistung wurde genau am 1. Juli 1993 rechtskräftig abgeschlossen. Gilt für die Zeit bis 30. Juni 1993 das bisherige materielle Recht nach § 43 Abs 2
    Satz 1 BPGG?
    **Antwort:** Offen. Ob ein Verfahren, das am Stichtag rechtskräftig wird, ‚am 1. Juli 1993 noch nicht rechtskräftig abgeschlossen‘ war, sagt der Wortlaut nicht; das Modell
    entscheidet die Lesart nicht (`bisherige_bestimmungen_offen_gdw`). Bei einem laufenden Verfahren gilt das bisherige Recht für jeden Zeitpunkt vor dem 1. Juli 1993, ab diesem Tag ordnet
    § 43 Abs 2 nichts an (`bisherige_bestimmungen_gdw`, `bisherige_bestimmungen_ab_stichtag`). -/
theorem frage_rechtskraft_am_stichtag :
    bisherigeBestimmungen beginnNeuesRecht (some beginnNeuesRecht) letzterTagAltesRecht = .offen ∧
    bisherigeBestimmungen beginnNeuesRecht none letzterTagAltesRecht = .angeordnet ∧
    bisherigeBestimmungen beginnNeuesRecht none beginnNeuesRecht = .nichtAngeordnet := by
  decide

/-- **Frage:** Jemand erhält für Juli 1993 noch 50 Euro der früheren Leistung ausbezahlt, das Pflegegeld beträgt 200 Euro. Bleiben nach § 39 Abs 2 BPGG 150 Euro Pflegegeld?
    **Antwort:** Ja, im Modell (Beträge als Beispiel, gerechnet in Cent) für den Zeitraum ab 1. Juli 1993 (Anrechnung der bisherigen Leistung); für Zeiträume bis einschließlich 30. Juni 1993 rechnet das Modell nichts an (`anrechnung_vor_stichtag`; § 39 Abs 2 schweigt dazu, die Null ist eine Lesart). Wurde mehr als das Pflegegeld ausbezahlt, bleibt im Modell nichts übrig (Lesart: Deckelung mit dem Pflegegeld, `nach_anrechnung_null_gdw_bpgg`). -/
theorem frage_anrechnung_juli :
    pflegegeldNachAnrechnung ⟨1993, 7, 1⟩ 5000 20000 = 15000 ∧ pflegegeldNachAnrechnung ⟨1993, 6, 30⟩ 5000 20000 = 20000 ∧
    pflegegeldNachAnrechnung ⟨1993, 7, 1⟩ 25000 20000 = 0 := by
  decide

end AustrianLawLean.Fragen.PflegegeldUeberleitung1993
