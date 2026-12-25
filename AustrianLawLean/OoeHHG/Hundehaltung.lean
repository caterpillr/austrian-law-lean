import AustrianLawLean.Grundlagen.Datum
/-!
# Oberösterreich: Hunde führen, melden, Sachkunde, Haftpflicht (Oö. Hundehaltegesetz 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Oberösterreich, Gesetzesnummer
`20001317`). § 2 (`LOO40025291`), § 3 (`LOO40025292`), § 4 (`LOO40025293`), § 6 (`LOO40025911`, ab
1. Mai 2025), § 9 (`LOO40025298`), § 23 (`LOO40025312`).

Zitate:
* **§ 2 Abs 1 Satz 1:** „Eine Person, die einen über zwölf Wochen alten Hund hält, hat dies der Gemeinde, in
  der sie ihren Hauptwohnsitz hat, binnen fünf Werktagen zu melden.“
* **§ 3 Abs 1 Satz 1:** „Hunde dürfen nur von Personen gehalten werden, die das 16. Lebensjahr vollendet
  haben, über die nötige Sachkunde für das Halten von Hunden (§ 4 Abs. 1) verfügen“.
* **§ 3 Abs 2 Satz 1:** „Für jeden Hund muss eine Haftpflichtversicherung über eine Mindestdeckungssumme von
  725.000 Euro bestehen.“
* **§ 4 Abs 1 Satz 2:** „Die Sachkunde ist eine Ausbildung von mindestens sechs Stunden“.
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
* **Alte Hunde spezieller Rassen (`ooe_alte_spezialrasse`):** Ein Hund spezieller Rasse, der am
  1. Dezember 2024 das 8. Lebensjahr vollendet hatte, fällt nicht unter die Pflicht zu beidem.

**Annahmen:** „Gemeinde darf“ (§ 9 Abs 5) ist nicht eingerechnet; die Funktion zeigt, was das Gesetz selbst
verlangt. Vor dem 1. Mai 2025 (Fassung des § 6) gibt sie nichts aus.

## Nicht modelliert

* Alltagstauglichkeitsprüfung für große Hunde (§ 5), auffällige Hunde (§ 7) als Einstufungsverfahren,
  Verlässlichkeit (§ 8), Freilaufflächen und Verordnungen der Gemeinde (§ 9 Abs 5), Maulkorb-Attest und
  Transportbox (§ 9 Abs 7), Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 9 Oö. Hundehaltegesetz 2024 | `ooe_hund_leine_oder_maulkorb`, `ooe_alte_spezialrasse`

namespace AustrianLawLean.OoeHHG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 6 (1. Mai 2025); davor gibt die Prüfung nichts aus.

@nicht-modelliert 20001317/p23/abs1-2: Inkrafttreten des Gesetzes und Außerkrafttreten des Gesetzes von 2002
@nicht-modelliert 20001317/p23/abs3: Übergang großer Hunde (§ 5 ist nicht modelliert)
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
  deriving DecidableEq, Repr

/-- Der Ort (immer ein öffentlicher Ort im Ortsgebiet, sonst sagt das Gesetz nichts). -/
inductive Ort where
  /-- Öffentlicher Ort im Ortsgebiet. -/
  | ortsgebiet
  /-- Ort nach § 9 Abs 2 (Verkehrsmittel, Schulen, Spielplätze, Gaststätten, Menschenansammlungen). -/
  | abs2
  deriving DecidableEq, Repr

/-- § 9 Abs 3: Braucht dieser Hund stets Leine und Maulkorb? -/
def immerBeides (h : Hund) : Bool :=
  h.auffaellig || (h.spezialrasse && decide (12 ≤ h.alterMonate) && !h.befreit && !h.achtBeiInkrafttreten)

/-- § 9 Abs 1 bis 3: Ist der Hund mit dieser Ausstattung an diesem Ort erlaubt? `none` vor dem 1. Mai 2025.

@key 20001317/p9/abs1
@key 20001317/p9/abs2
@key 20001317/p9/abs3
@key 20001317/p23/abs4/satz3
@nicht-modelliert 20001317/p23/abs4/satz1-2: große Hunde und Alltagstauglichkeit (§ 5 ist nicht modelliert)
@nicht-modelliert 20001317/p23/abs4/satz4-6: Verlässlichkeit (§ 8 ist nicht modelliert)
@nicht-modelliert 20001317/p9/abs4-7: Exkremente, Gemeindeverordnungen, Ausnahmen, Beschaffenheit
@nicht-modelliert 20001317/p9/abs9/satz2: Führen mehrerer auffälliger Hunde -/
def erlaubt (d : Datum) (h : Hund) (o : Ort) (maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none
  else some (if immerBeides h || o == .abs2 then maulkorb && leine else maulkorb || leine)

/-- § 9 Abs 8: Wie viele große Hunde eine Person gleichzeitig führen darf.

@key 20001317/p9/abs8/satz1
@nicht-modelliert 20001317/p9/abs8/satz2: Schlittenhundefahrten -/
def grosseHundeGleichzeitig : Nat := 2

/-- § 9 Abs 9: Mindestalter zum Führen auffälliger Hunde und spezieller Rassen an öffentlichen Orten.

@key 20001317/p9/abs9/satz1 -/
def mindestalterFuehrenGefaehrlich : Nat := 16

/-- Gewöhnlicher Hund. -/
def gewoehnlich : Hund := ⟨false, 24, false, false, false⟩

/-- Befund: Im Ortsgebiet genügt eines von beiden, an den Orten nach Abs 2 nicht; vor dem 1. Mai 2025 keine
    Aussage. -/
theorem ooe_hund_leine_oder_maulkorb :
    erlaubt ⟨2026, 12, 25⟩ gewoehnlich .ortsgebiet false true = some true ∧
    erlaubt ⟨2026, 12, 25⟩ gewoehnlich .ortsgebiet true false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ gewoehnlich .ortsgebiet false false = some false ∧
    erlaubt ⟨2026, 12, 25⟩ gewoehnlich .abs2 false true = some false ∧
    erlaubt ⟨2026, 12, 25⟩ gewoehnlich .abs2 true true = some true ∧
    erlaubt ⟨2025, 4, 30⟩ gewoehnlich .ortsgebiet true true = none := by decide

/-- Befund: Spezielle Rasse ab 12 Monaten braucht beides, außer mit Befreiung oder wenn sie am 1. 12. 2024
    schon acht war. -/
theorem ooe_alte_spezialrasse :
    immerBeides ⟨true, 12, false, false, false⟩ = true ∧ immerBeides ⟨true, 11, false, false, false⟩ = false ∧
    immerBeides ⟨true, 110, false, false, true⟩ = false ∧ immerBeides ⟨true, 36, false, true, false⟩ = false ∧
    immerBeides ⟨false, 36, true, false, false⟩ = true := by decide

/-- Beispiel: Meldung ab dem 13. Lebenswoche. -/
example : meldepflichtig 12 = false ∧ meldepflichtig 13 = true := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    meldefristWerktage = 5 ∧ meldealterWochen = 12 ∧ mindestalterHalter = 16 ∧ mindestdeckung = 72500000 ∧
    sachkundeStunden = 6 ∧ spezielleRassen.length = 6 ∧ grosseHundeGleichzeitig = 2 ∧
    mindestalterFuehrenGefaehrlich = 16 ∧ (erlaubt ⟨2025, 5, 1⟩ gewoehnlich .ortsgebiet true true = some true) := by decide

end AustrianLawLean.OoeHHG.Hundehaltung
