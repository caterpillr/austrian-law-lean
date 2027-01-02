import AustrianLawLean.VBG.Hochschullehrpersonen
import AustrianLawLean.VBG.HochschulEntgelt
import AustrianLawLean.VBG.LehrpersonenKuendigung
import AustrianLawLean.VBG.SqmEntgelt

/-!
# Fragen: Vertragsbedienstete des Bundes an Pädagogischen Hochschulen, Schulen und im Schulqualitätsmanagement

Beispielfragen an die Module `VBG.Hochschullehrpersonen`, `VBG.HochschulEntgelt`, `VBG.LehrpersonenKuendigung` und `VBG.SqmEntgelt`. Die
Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragshochschullehrpersonenBund

/-! ## Dienstverhältnis -/

open AustrianLawLean.VBG.Hochschullehrpersonen in
/-- **Frage:** Ich bin seit mehr als fünf Jahren mit befristeten Verträgen an einer Pädagogischen Hochschule in Österreich angestellt (Bund,
Vertragshochschullehrperson, nicht in der Funktion Assistenz). Bin ich jetzt unbefristet?
**Antwort:** Ja, ab dem Überschreiten der fünf Jahre gilt Ihr letzter Vertrag als unbefristet. Genau fünf Jahre genügen noch nicht. Die
Verträge müssen aufeinander folgen. Für die Assistenz ist die Frage offen. -/
theorem frage_vbgph_befristung : gilteAlsUnbefristet false 60 0 = .nein ∧ gilteAlsUnbefristet false 60 1 = .ja := by decide

/-! ## Lehrverpflichtung und Vergütung -/

open AustrianLawLean.VBG.Hochschullehrpersonen in
/-- **Frage:** Ich bin Vertragshochschullehrperson ph 2 an einer österreichischen Pädagogischen Hochschule mit voller Beschäftigung und ohne
besondere Funktion. Muss ich ohne meine Zustimmung mehr als 640 Lehrveranstaltungsstunden im Studienjahr halten?
**Antwort:** Nein. Über 480 Stunden geht es nur im Bedarfsfall, und mehr als 640 Stunden brauchen Ihre Zustimmung; bei 800 Stunden ist
Schluss. -/
theorem frage_vbgph_stunden :
    beauftragung (.normal .ph2 .keine) 640 1000 true false = .ja ∧ beauftragung (.normal .ph2 .keine) 641 1000 true false = .nein ∧
    beauftragung (.normal .ph2 .keine) 801 1000 true true = .nein := by decide

open AustrianLawLean.VBG.HochschulEntgelt in
/-- **Frage:** Ich bin Vertragshochschullehrperson ph 1 an einer österreichischen Pädagogischen Hochschule, voll beschäftigt, ohne Sonderfall (keine
Institutsleitung, nicht überwiegend Forschung, Fortbildung oder Schulentwicklung),
mit 352 Lehrveranstaltungsstunden. Bekomme ich im Jahr 2027 eine Lehrvergütung?
**Antwort:** Ja, 121,30 Euro im Monat. Sie gebührt für die Stunden über 320; je 32 Stunden sind es in ph 1 121,30 Euro. -/
theorem frage_vbgph_verguetung : lehrverguetung ⟨2027, 1, 1⟩ .ph1 false .normal 352 1000 0 = some (12130, 12130) := by decide

/-! ## Vertragslehrpersonen an Schulen -/

open AustrianLawLean.VBG.LehrpersonenKuendigung in
/-- **Frage:** Ich bin Vertragslehrerin beim Bund in Österreich und muss noch mein Masterstudium nachholen (Allgemeinbildung). Wie lange habe ich
Zeit?
**Antwort:** Acht Jahre ab der ersten Anstellung; Mutterschutz, Karenz und Präsenz- oder Zivildienst können die Frist verlängern. Liegen die
Gründe bei Ihnen und fehlt der Abschluss danach, darf der Dienstgeber deshalb kündigen. -/
theorem frage_vbgbund_master :
    kuendigungsgrundStudium true .masterAllgemein false false true (fristende ⟨2019, 9, 1⟩ 0 0) ⟨2027, 9, 1⟩ = .nein ∧
    kuendigungsgrundStudium true .masterAllgemein false false true (fristende ⟨2019, 9, 1⟩ 0 0) ⟨2027, 9, 2⟩ = .ja := by decide +kernel

/-! ## Schulqualitätsmanagement -/

open AustrianLawLean.VBG.SqmEntgelt in
/-- **Frage:** Ich beginne 2027 in Österreich als Vertragsbedienstete des Bundes im Schulqualitätsmanagement. Wie hoch sind Monatsentgelt und
Vergütung am Anfang?
**Antwort:** Das Monatsentgelt beträgt in der Stufe 1 7 274,90 Euro. Dazu kommt eine monatliche Vergütung von 3,5 Prozent des Entgelts. -/
theorem frage_vbgsqm_entgelt :
    stufe 0 0 0 = some 1 ∧ monatsentgelt ⟨2027, 1, 1⟩ 1 = some 727490 ∧ verguetung 727490 = (25462, 25463) := by decide

end AustrianLawLean.Fragen.VertragshochschullehrpersonenBund
