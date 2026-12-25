import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
/-!
# Oberösterreich: Hunde führen, melden, Sachkunde, Haftpflicht (Oö. Hundehaltegesetz 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Oberösterreich, Gesetzesnummer
`20001317`). § 2 (`LOO40025291`), § 3 (`LOO40025292`), § 4 (`LOO40025293`), § 5 (`LOO40025294`), § 6 (`LOO40025911`, ab
1. Mai 2025), § 9 (`LOO40025298`), § 23 (`LOO40025312`).

Zitate:
* **§ 2 Abs 1 Satz 1:** „Eine Person, die einen über zwölf Wochen alten Hund hält, hat dies der Gemeinde, in
  der sie ihren Hauptwohnsitz hat, binnen fünf Werktagen zu melden.“
* **§ 3 Abs 1 Satz 1:** „Hunde dürfen nur von Personen gehalten werden, die das 16. Lebensjahr vollendet
  haben, über die nötige Sachkunde für das Halten von Hunden (§ 4 Abs. 1) verfügen“.
* **§ 3 Abs 2 Satz 1:** „Für jeden Hund muss eine Haftpflichtversicherung über eine Mindestdeckungssumme von
  725.000 Euro bestehen.“
* **§ 4 Abs 1 Satz 2:** „Die Sachkunde ist eine Ausbildung von mindestens sechs Stunden“.
* **§ 5 Abs 1 und 2** (Auszug): „Ein großer Hund ist ein Hund, der ausgewachsen eine Widerristhöhe von
  mindestens 40 cm oder ein physiologisch unauffälliges Gewicht von mindestens 20 kg aufweist.“ Wer ihn hält,
  hat „zusätzlich zur Sachkunde-Ausbildung gemäß § 4 Abs. 1 mit dem Hund eine Alltagstauglichkeitsprüfung zu
  absolvieren.“
* **§ 5 Abs 5 und 6** (Auszug): Wird die Bestätigung „nicht fristgerecht vorgelegt, ist bis zu deren Vorlage der
  Hund an öffentlichen Orten mit Leine und Maulkorb zu führen.“ Bei nicht fristgerecht bestandener Prüfung
  „gilt der Hund als auffälliger Hund gemäß § 7 Abs. 1 Z 1“.
* **§ 23 Abs 3 und 4 Satz 1:** „Hunde, die im Zeitpunkt des Inkrafttretens dieses Landesgesetzes gemäß § 2
  Abs. 1 Oö. Hundehaltegesetz 2002 gemeldet sind, gelten nicht als große Hunde gemäß § 5. Erfolgt jedoch danach
  ein Halterinnen- oder Halterwechsel, gelten auch für diese Hunde ab diesem Zeitpunkt die Bestimmungen gemäß
  § 5.“ Für spezielle Rassen gilt das nicht: „Unabhängig von Abs. 3 gelten Hunde spezieller Rassen gemäß § 6
  Abs. 1 mit Inkrafttreten dieses Landesgesetzes als große Hunde gemäß § 5.“
* **§ 6 Abs 1:** „Hunde der Rassen Bullterrier, American Staffordshire Terrier, Staffordshire Bullterrier,
  Dogo Argentino, American Pit Bull Terrier und Tosa Inu und deren Kreuzungen untereinander gelten als
  potentiell gefährliche Hunde“.
* **§ 9 Abs 1 bis 3:** „Hunde müssen an öffentlichen Orten im Ortsgebiet an der Leine oder mit Maulkorb
  geführt werden.“ – „In öffentlichen Verkehrsmitteln, Schulen, Kindergärten, Horten und sonstigen
  Kinderbetreuungseinrichtungen, auf gekennzeichneten Kinderspielplätzen, in Gaststätten sowie bei größeren
  Menschenansammlungen“ […] „müssen Hunde an der Leine und mit Maulkorb geführt werden.“ – „Hunde spezieller
  Rassen gemäß § 6 ab dem vollendeten 12. Lebensmonat, sofern kein Befreiungsbescheid gemäß § 6 Abs. 3
  vorliegt, und auffällige Hunde gemäß § 7 müssen an öffentlichen Orten, ausgenommen in eingezäunten
  Freilaufflächen (Abs. 5 Z 1), an der Leine und mit Maulkorb geführt werden“.
* **§ 9 Abs 8 Satz 1:** „Eine Person darf nicht mehr als zwei große Hunde gleichzeitig führen.“
* **§ 9 Abs 9 Satz 1** (Auszug): „Auffällige Hunde und Hunde spezieller Rassen dürfen an öffentlichen Orten
  nur von Personen geführt werden, welche das 16. Lebensjahr vollendet haben“.
* **§ 23 Abs 4 Satz 3:** „Die gemäß § 9 Abs. 3 geltende Leinen- und Maulkorbpflicht für Hunde spezieller Rassen
  gilt nicht für Hunde, die im Zeitpunkt des Inkrafttretens dieses Landesgesetzes bereits das 8. Lebensjahr
  vollendet haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "HundehalteG OÖ 2024 §9"` (LVwG 0 Treffer; VwGH 1 Rechtssatz,
Ro 2026/02/0003, zu § 7 und § 9 Abs 3, nicht gelesen) und `"HundehalteG OÖ 2002 §6"` (0 Treffer). Keine
Rechtssätze zitiert.

## Befunde

* **Zwei Regeln nebeneinander (`ooe_hund_leine_oder_maulkorb`):** Im Ortsgebiet genügt für einen
  gewöhnlichen Hund Leine oder Maulkorb; an den in Abs 2 genannten Orten braucht er beides.
* **Große Hunde (`ooe_grosser_hund_ohne_pruefung`):** Wer für einen großen Hund (ab 40 cm oder 20 kg, spezielle
  Rassen immer) die Alltagstauglichkeitsprüfung nicht fristgerecht vorlegt, braucht an öffentlichen Orten Leine
  und Maulkorb; am 1. Dezember 2024 schon gemeldete Hunde ohne Halterwechsel sind davon ausgenommen.
* **Alte Hunde spezieller Rassen (`ooe_alte_spezialrasse`):** Ein Hund spezieller Rasse, der am
  1. Dezember 2024 das 8. Lebensjahr vollendet hatte, fällt nicht unter die Pflicht zu beidem.

**Annahmen:** Ob die Frist des § 5 Abs 3 oder 4 versäumt wurde, ist Eingabe (bis zum 18. Lebensmonat bei
Welpen, sonst sechs Monate nach der Meldung, nicht ab dem 8. Lebensjahr bei der Meldung). Bei versäumter Frist
rechnet das Modell Leine und Maulkorb auch nach einer späteren Vorlage (§ 5 Abs 6). „Gemeinde darf“ (§ 9 Abs 5) ist nicht eingerechnet; die Funktion zeigt, was das Gesetz selbst
verlangt. Vor dem 1. Mai 2025 (Fassung des § 6) gibt sie nichts aus.

## Nicht modelliert

* Berechnung der Fristen des § 5 Abs 3 und 4, Einrichtungen nach § 5 Abs 7, auffällige Hunde (§ 7) als
  Einstufungsverfahren, Verlässlichkeit (§ 8), Freilaufflächen und Verordnungen der Gemeinde (§ 9 Abs 5), Maulkorb-Attest und
  Transportbox (§ 9 Abs 7), Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 9 Oö. Hundehaltegesetz 2024 | `ooe_hund_leine_oder_maulkorb`, `ooe_alte_spezialrasse`, `ooe_grosser_hund_ohne_pruefung`

namespace AustrianLawLean.OoeHHG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 6 (1. Mai 2025); davor gibt die Prüfung nichts aus.

@nicht-modelliert 20001317/p23/abs1-2: Inkrafttreten des Gesetzes und Außerkrafttreten des Gesetzes von 2002
@nicht-modelliert 20001317/p23/abs5-9: Verordnungen, alte Sachkundenachweise und Bescheide -/
def inkraft : Datum := ⟨2025, 5, 1⟩

/-- § 2 Abs 1: Frist der Meldung in Werktagen.

@key 20001317/p2/abs1/satz1
@nicht-modelliert 20001317/p2/abs1/satz2: Inhalt der Meldung
@nicht-modelliert 20001317/p2/abs1/z1-3: Inhalt der Meldung
@nicht-modelliert 20001317/p2/abs2-8: Beilagen, Versicherungswechsel, Beendigung, Datenverarbeitung -/
def meldefristWerktage : Nat := 5

/-- Die Meldepflicht gilt erst für Hunde über 12 Wochen. -/
def meldealterWochen : Nat := 12

/-- § 2 Abs 1: Meldepflichtig ist, wer einen über zwölf Wochen alten Hund hält.

@key 20001317/p2/abs1/satz1 -/
def meldepflichtig (alterWochen : Nat) : Bool := meldealterWochen < alterWochen

/-- § 3 Abs 1: Mindestalter der Halterin oder des Halters in Jahren.

@key 20001317/p3/abs1/satz1
@nicht-modelliert 20001317/p3/abs1/satz2: Assistenzhunde
@nicht-modelliert 20001317/p3/abs3-5: Verwahren, Überlassen, Züchtungsverbot -/
def mindestalterHalter : Nat := 16

/-- § 3 Abs 2: Mindestdeckungssumme der Haftpflichtversicherung in Cent (725 000 Euro) je Hund.

@key 20001317/p3/abs2/satz1
@nicht-modelliert 20001317/p3/abs2/satz2-4: Form der Versicherung und Auskünfte -/
def mindestdeckung : Nat := 72500000

/-- § 4 Abs 1: Mindeststunden der Sachkunde-Ausbildung vor Beginn der Haltung.

@key 20001317/p4/abs1
@nicht-modelliert 20001317/p4/abs2-5: Zusatzausbildung, Verordnung, Aufsicht -/
def sachkundeStunden : Nat := 6

/-- § 6 Abs 1: die speziellen Rassen.

@key 20001317/p6/abs1
@nicht-modelliert 20001317/p6/abs2-4: Zweifelsgutachten, Befreiungsantrag, Mitführen -/
def spezielleRassen : List String :=
  ["Bullterrier", "American Staffordshire Terrier", "Staffordshire Bullterrier", "Dogo Argentino",
   "American Pit Bull Terrier", "Tosa Inu"]

/-- Der Hund. -/
structure Hund where
  /-- § 6 Abs 1: Rasse oder Kreuzung aus der Liste. -/
  spezialrasse : Bool
  /-- Vollendete Lebensmonate. -/
  alterMonate : Nat
  /-- § 9 Abs 3: auffälliger Hund nach § 7. -/
  auffaellig : Bool
  /-- § 6 Abs 3: Befreiungsbescheid von der Leinen- und Maulkorbpflicht liegt vor. -/
  befreit : Bool
  /-- § 23 Abs 4: am 1. Dezember 2024 schon das 8. Lebensjahr vollendet. -/
  achtBeiInkrafttreten : Bool
  /-- § 5 Abs 1: Widerristhöhe in Zentimetern (ausgewachsen). -/
  widerristCm : Nat
  /-- § 5 Abs 1: Gewicht in Kilogramm (physiologisch unauffällig). -/
  gewichtKg : Nat
  /-- § 23 Abs 3: am 1. Dezember 2024 nach dem Gesetz von 2002 gemeldet. -/
  gemeldet2024 : Bool
  /-- § 23 Abs 3 Satz 2: seither Halterinnen- oder Halterwechsel. -/
  halterwechsel : Bool
  /-- § 5 Abs 3 bis 5: Frist für die Bestätigung der Alltagstauglichkeitsprüfung versäumt. -/
  pruefungsfristVersaeumt : Bool
  deriving DecidableEq, Repr

/-- Der Ort (immer ein öffentlicher Ort im Ortsgebiet, sonst sagt das Gesetz nichts). -/
inductive Ort where
  /-- Öffentlicher Ort im Ortsgebiet. -/
  | ortsgebiet
  /-- Ort nach § 9 Abs 2 (Verkehrsmittel, Schulen, Spielplätze, Gaststätten, Menschenansammlungen). -/
  | abs2
  deriving DecidableEq, Repr

/-- § 5 Abs 1 bis 4, § 6 Abs 1, § 23 Abs 3 und 4: Ist es ein großer Hund?

@key 20001317/p5/abs1
@key 20001317/p6/abs1
@key 20001317/p23/abs3
@key 20001317/p23/abs4/satz1
@nicht-modelliert 20001317/p5/abs7: Tierheime und andere bewilligte Einrichtungen -/
def grosserHund (h : Hund) : Bool :=
  h.spezialrasse || ((decide (40 ≤ h.widerristCm) || decide (20 ≤ h.gewichtKg)) && !(h.gemeldet2024 && !h.halterwechsel))

/-- § 5 Abs 5 und 6: Leine und Maulkorb, weil die Prüfung des großen Hundes nicht fristgerecht vorliegt.

@key 20001317/p5/abs2
@key 20001317/p5/abs5
@key 20001317/p5/abs6
@nicht-modelliert 20001317/p5/abs3-4: Berechnung der Fristen; `pruefungsfristVersaeumt` ist Eingabe -/
def ohnePruefung (h : Hund) : Bool := grosserHund h && h.pruefungsfristVersaeumt

/-- § 9 Abs 3 mit § 5 Abs 5 und 6: Braucht dieser Hund stets Leine und Maulkorb? -/
def immerBeides (h : Hund) : Bool :=
  h.auffaellig || ohnePruefung h ||
    (h.spezialrasse && decide (12 ≤ h.alterMonate) && !h.befreit && !h.achtBeiInkrafttreten)

/-- § 9 Abs 1 bis 3 mit § 5: Ist die Leinen- und Maulkorbpflicht an diesem Ort mit dieser Ausstattung erfüllt?
    Geprüft ist nur diese Pflicht (nicht Gemeindeverordnungen und Aufsichtspflicht). `none` vor dem 1. Mai 2025.

@key 20001317/p9/abs1
@key 20001317/p9/abs2
@key 20001317/p9/abs3
@key 20001317/p23/abs4/satz3
@nicht-modelliert 20001317/p23/abs4/satz2: Frist der Prüfung für spezielle Rassen; `pruefungsfristVersaeumt` ist Eingabe
@nicht-modelliert 20001317/p23/abs4/satz4-6: Verlässlichkeit (§ 8 ist nicht modelliert)
@nicht-modelliert 20001317/p9/abs4-7: Exkremente, Gemeindeverordnungen, Ausnahmen, Beschaffenheit
@nicht-modelliert 20001317/p9/abs9/satz2: Führen mehrerer auffälliger Hunde -/
def leineMaulkorbPflichtErfuellt (d : Datum) (h : Hund) (o : Ort) (maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none
  else some (if immerBeides h || o == .abs2 then maulkorb && leine else maulkorb || leine)

/-- § 9 Abs 8: Wie viele große Hunde eine Person gleichzeitig führen darf.

@key 20001317/p9/abs8/satz1
@nicht-modelliert 20001317/p9/abs8/satz2: Schlittenhundefahrten -/
def grosseHundeGleichzeitig : Nat := 2

/-- § 9 Abs 9: Mindestalter zum Führen auffälliger Hunde und spezieller Rassen an öffentlichen Orten.

@key 20001317/p9/abs9/satz1 -/
def mindestalterFuehrenGefaehrlich : Nat := 16

/-- Gewöhnlicher, kleiner Hund (30 cm, 12 kg). -/
def gewoehnlich : Hund := ⟨false, 24, false, false, false, 30, 12, false, false, false⟩

/-- Befund: Im Ortsgebiet genügt eines von beiden, an den Orten nach Abs 2 nicht; vor dem 1. Mai 2025 keine
    Aussage. -/
theorem ooe_hund_leine_oder_maulkorb :
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ gewoehnlich .ortsgebiet false true = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ gewoehnlich .ortsgebiet true false = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ gewoehnlich .ortsgebiet false false = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ gewoehnlich .abs2 false true = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ gewoehnlich .abs2 true true = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2025, 4, 30⟩ gewoehnlich .ortsgebiet true true = none := by decide

/-- Befund: Spezielle Rasse ab 12 Monaten braucht beides, außer mit Befreiung oder wenn sie am 1. 12. 2024
    schon acht war. -/
theorem ooe_alte_spezialrasse :
    immerBeides ⟨true, 12, false, false, false, 30, 12, false, false, false⟩ = true ∧
    immerBeides ⟨true, 11, false, false, false, 30, 12, false, false, false⟩ = false ∧
    immerBeides ⟨true, 110, false, false, true, 30, 12, false, false, false⟩ = false ∧
    immerBeides ⟨true, 36, false, true, false, 30, 12, false, false, false⟩ = false ∧
    immerBeides ⟨false, 36, true, false, false, 30, 12, false, false, false⟩ = true := by decide

/-- Befund: Ab 40 cm oder 20 kg (spezielle Rassen immer) ist der Hund groß; fehlt die Prüfung nach Fristablauf,
    braucht er Leine und Maulkorb; am 1. 12. 2024 gemeldete Hunde sind ausgenommen, außer spezielle Rassen oder
    nach Halterwechsel. -/
theorem ooe_grosser_hund_ohne_pruefung :
    grosserHund ⟨false, 24, false, false, false, 40, 12, false, false, false⟩ = true ∧
    grosserHund ⟨false, 24, false, false, false, 39, 20, false, false, false⟩ = true ∧
    grosserHund ⟨false, 24, false, false, false, 39, 19, false, false, false⟩ = false ∧
    grosserHund ⟨false, 24, false, false, false, 50, 30, true, false, false⟩ = false ∧
    grosserHund ⟨false, 24, false, false, false, 50, 30, true, true, false⟩ = true ∧
    grosserHund ⟨true, 24, false, false, false, 30, 12, true, false, false⟩ = true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ ⟨false, 24, false, false, false, 50, 30, false, false, true⟩
      .ortsgebiet false true = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ ⟨false, 24, false, false, false, 50, 30, false, false, false⟩
      .ortsgebiet false true = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ ⟨false, 24, false, false, false, 30, 12, false, false, true⟩
      .ortsgebiet false true = some true := by decide

/-- Beispiel: Meldung ab dem 13. Lebenswoche. -/
example : meldepflichtig 12 = false ∧ meldepflichtig 13 = true := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    meldefristWerktage = 5 ∧ meldealterWochen = 12 ∧ mindestalterHalter = 16 ∧ mindestdeckung = 72500000 ∧
    sachkundeStunden = 6 ∧ spezielleRassen.length = 6 ∧ grosseHundeGleichzeitig = 2 ∧
    mindestalterFuehrenGefaehrlich = 16 ∧ (leineMaulkorbPflichtErfuellt ⟨2025, 5, 1⟩ gewoehnlich .ortsgebiet true true = some true) := by decide

/-- Höchstzahl an Hunden: nur die Grenze beim gleichzeitigen Führen großer Hunde. -/
def hoechstzahlHalten : Grundlagen.Geregelt Nat := .schweigt "keine Höchstzahl beim Halten in den gelesenen Bestimmungen"

end AustrianLawLean.OoeHHG.Hundehaltung
