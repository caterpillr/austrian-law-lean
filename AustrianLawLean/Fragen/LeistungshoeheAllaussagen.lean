import AustrianLawLean.AlVG.LeistungshoeheAllaussagen

/-!
# Fragen: Arbeitslosengeld, Schulungszuschlag und Nebenverdienst (§§ 20, 21a AlVG)

Beispielfragen an `AlVG.LeistungshoeheAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `AlVG.Leistungshoehe`; Fassung vom 16. Dezember 2026); Beträge in Cent, Grenzbetrag
und Zuschlag sind die Werte des Gesetzestextes ohne Anpassung nach § 108f ASVG (die Anpassung ab 2024 ist Eingabe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LeistungshoeheAllaussagen

open AustrianLawLean.AlVG.Leistungshoehe
open AustrianLawLean.AlVG.LeistungshoeheAllaussagen

/-- **Frage:** Ich besuche eine Schulung des Arbeitsmarktservice, die zwölf Monate dauert; mein Arbeitslosengeld plus der dreifache Schulungszuschlag würde den Grenzbetrag
von 46,67 € übersteigen. Bekomme ich trotzdem den dreifachen Schulungszuschlag?
**Antwort:** Ja, nach der im Modell gewählten Lesart des Satzbaus. Der Text nennt den Grenzbetrag nur im Satz über das Fünffache (§ 20 Abs 6 Satz 3), nicht beim Dreifachen
(Satz 2); er sagt nicht ausdrücklich, ob die Grenze auch das Dreifache kappt, und in der Abfrage der Justiz ist keine Entscheidung dazu gefunden (VwGH und VfGH nicht abgefragt). Im Modell bleibt es dann in beiden Lesarten der Grenze
beim Dreifachen. Beispiele: 44,00 € Arbeitslosengeld und 2,27 € Zuschlag ergeben 6,81 € täglich (zusammen 50,81 €); bei 48,00 € Arbeitslosengeld (über der Grenze) ebenso.
(Annahme: kein Zuschuss des Trägers oder anderer Stellen. 2,27 € und 46,67 € sind die Werte des Gesetzestextes; sie werden seit 2024 jährlich angepasst, die Beträge des Beispiels sind also nicht die heute zahlbaren.) -/
theorem frage_ueber_grenze :
    (∀ (l : GrenzLesart) (z g a : Nat), g < a + 3 * z → schulungszuschlag l z g a .abZwoelfMonate false false = 3 * z) ∧
    schulungszuschlag .soweit 227 4667 4400 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .ganzOderGar 227 4667 4400 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .soweit 227 4667 4800 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .ganzOderGar 227 4667 4800 .abZwoelfMonate false false = 681 :=
  ⟨fun l z g a h => schulungszuschlag_dreifach_bei_ueberschreitung l z g a h, by decide, by decide, by decide, by decide⟩

/-- **Frage:** Kann ich als Teilnehmer einer zwölfmonatigen Schulung mit höherem Arbeitslosengeld mehr Zuschlag bekommen als mit niedrigerem?
**Antwort:** Nein. Im Modell gibt es bei höherem Arbeitslosengeld nie
mehr Zuschlag als bei niedrigerem (für jede Dauerstufe, beide Lesarten, ohne oder mit Zuschuss). Beispiel (Lesart „soweit“): 20,00 € Arbeitslosengeld: 11,35 €; 36,00 €:
10,67 €; 44,00 €: 6,81 €. Welche Lesart gilt, sagt der Text nicht; nach ‚ganz oder gar nicht‘ liegt der Wert bei 36,00 € bei 6,81 €. -/
theorem frage_hoeheres_alg :
    (∀ (l : GrenzLesart) (z g a a' : Nat) (s : Dauerstufe) (t b : Bool), a ≤ a' →
      schulungszuschlag l z g a' s t b ≤ schulungszuschlag l z g a s t b) ∧
    schulungszuschlag .soweit 227 4667 2000 .abZwoelfMonate false false = 1135 ∧
    schulungszuschlag .soweit 227 4667 3600 .abZwoelfMonate false false = 1067 ∧
    schulungszuschlag .soweit 227 4667 4400 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .ganzOderGar 227 4667 3600 .abZwoelfMonate false false = 681 :=
  ⟨fun l z g a a' s t b h => schulungszuschlag_antiton_alg l z g a a' s t b h, by decide, by decide, by decide, by decide⟩

/-- **Frage:** Ich habe als Arbeitsloser zwei Wochen lang bei einem Event gearbeitet und netto 450 € verdient. Wird mir davon nach § 21a etwas auf das Arbeitslosengeld der übrigen Tage des Monats angerechnet?
**Antwort:** Nein, wenn das Nettoeinkommen die Geringfügigkeitsgrenze (Eingabe, § 5 Abs 2 ASVG) nicht übersteigt. **Die Frage betrifft nur die Anrechnung:** Ob für die Tage der Beschäftigung selbst Arbeitslosengeld gebührt, richtet sich nach § 12 AlVG (wer in einem Dienstverhältnis steht, gilt nicht als arbeitslos; die Ausnahmen für geringfügige Beschäftigung sind eng) und ist hier nicht modelliert. Im Modell ist die Anrechnung nach § 21a Abs 3 (der Zähler der Tagesanrechnung) für jedes Nettoeinkommen bis zur Grenze null, und
das tägliche Arbeitslosengeld bleibt unverändert (Annahme: die Beschäftigung war für weniger als vier Wochen vereinbart; als Geringfügigkeitsgrenze dient der Wert 2026 von 551,10 €
(`ASVG.Pflichtversicherung.grenze2026`; er steht nicht im AlVG)). Darüber werden 90 vH des übersteigenden Betrags, geteilt durch die Tage des Monats, angerechnet. -/
theorem frage_nebenverdienst_unter_grenze :
    (∀ (alg n g j m : Nat), n ≤ g →
      (tagesbetragNachAnrechnung alg (anrechnungTag n g j m)).1 =
        alg * (tagesbetragNachAnrechnung alg (anrechnungTag n g j m)).2) ∧
    anrechnungTag 45000 55110 2026 12 = (0, 3100) ∧
    anrechnungTag 65110 55110 2026 12 = (90 * 10000, 3100) ∧
    vorUebergehend 14 = true :=
  ⟨fun alg n g j m h => nach_anrechnung_unveraendert alg n g j m h, by decide, by decide, by decide⟩

end AustrianLawLean.Fragen.LeistungshoeheAllaussagen
