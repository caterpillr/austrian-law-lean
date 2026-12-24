import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bienenzuchtgesetz (StmkBZG): Abstand der Hausbienenstände und Wanderbienenstände (§ 4, § 12, § 16)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 24. Dezember 2026, CC BY 4.0. Steiermärkisches Bienenzuchtgesetz – BZG
(Gesetzesnummer `20000846`, LGBl. Nr. 18/1998, zuletzt geändert durch LGBl. Nr. 68/2025).
Dokumentnummern der zitierten Bestimmungen (Fassung vom 24. Dezember 2026): § 4 `LST40012011`, § 12 `LST40012019`,
§ 16 `LST40012023`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 4 Abs 1:** „Bei Neuaufstellung von Hausbienenständen, deren Flugöffnungen gegen ein fremdes Grundstück (Verkehrsweg) gerichtet sind, ist ein Mindestabstand von 7 m von der Grenze bis zum Hausbienenstand einzuhalten, falls nicht der Grundeigentümer eine geringere Entfernung gestattet.“
* **§ 4 Abs 2:** „Ein geringerer Abstand als 7 m ist zulässig“, wenn a) ein wenigstens 2 m hohes, zweckentsprechendes Scheidemittel … besteht … oder b) die Flugöffnungen gegenüber unbebauten Flächen mindestens 3 m höher als diese liegen.
* **§ 4 Abs 3:** „In Berücksichtigung besonderer Örtlichkeiten oder Geländeverhältnisse kann der Bürgermeister über Antrag oder von Amts wegen nach Anhören eines Sachverständigen (§ 10) und des betroffenen Anrainers Abweichungen von den Entfernungsbestimmungen (Abs.2) verfügen.“
* **§ 4 Abs 5:** „Sind die Flugöffnungen von den in Abs. 1 genannten Örtlichkeiten abgewendet, können Hausbienenstände auch in beliebig geringerer Entfernung und ohne ein Scheidemittel aufgestellt werden.“
* **§ 12 Abs 2:** „Bei Aufstellung von Wanderbienenständen ist bei einer Anzahl bis zu 50 Völkern ein Abstand von 500 m, bei einer Anzahl von über 50 Völkern ein solcher von 1000 m Luftlinie vom nächsten besiedelten Ortsbienenstand einzuhalten.“
* **§ 12 Abs 3:** „Geringere Abstände können mit Einverständnis der benachbarten Ortsimker vereinbart werden.“
* **§ 16 Abs 1:** „Die Aufstellung der Wandervölker hat ohne Rücksicht auf deren Zahl so zu erfolgen, daß sie wenigstens 100 m nach beiden Seitenrichtungen von anderen Wanderbienenständen und mindestens 200 m von der Flugfront bereits stehender Wanderbienenstände entfernt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS: ‚Bienenzuchtgesetz‘ bei Vwgh, Lvwg und Justiz (Rechtssätze und Entscheidungstexte): keine Treffer. Vfgh nicht abgefragt. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Sieben Meter zur Grenze, wenn die Flugöffnungen zum Verkehrsweg oder zum fremden Grundstück zeigen (`stmk_heim_sieben`).** Sechs Meter genügen nicht.
* **Ein kleinerer Abstand nennt keine Zahl (`stmk_unter_sieben_offen`):** Scheidemittel, 3 m Höhenunterschied, Zustimmung des Grundeigentümers und Bescheid des Bürgermeisters lassen weniger als 7 m zu, das Gesetz nennt dafür aber keine Untergrenze. Das Modell sagt `none`, nie 0 und nie ‚zulässig‘.
* **Abgewendete Flugöffnungen haben keinen Mindestabstand (`stmk_abgewendet_null`):** Abs 5 erlaubt ‚beliebig geringere Entfernung‘; das Modell gibt `0` aus und meint damit ‚kein Mindestabstand‘.
* **Wanderstände 500 m bei bis zu 50 Völkern, 1000 m bei mehr (`stmk_wander_500_1000`).** Der Einklang mit den Ortsimkern (§ 12 Abs 3) ist eine Eingabe und führt zu `none`.
* **Wanderstände untereinander 100 m seitlich und 200 m zur Flugfront (`stmk_wander_100_200`).**

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Ein Scheidemittel und die Höhe nach Abs 2 sind Tatsachen des Aufrufers; das Modell prüft sie nicht. (3) Der Bürgermeister-Bescheid nach Abs 3 ist eine Eingabe `abweichung`; er setzt keine Zahl, daher `none`. (4) § 12 zählt Völker; das Modell rechnet mit Völkern.

## Geltungsbeginn

Die Abstände gelten in der Fassung vom 24. Dezember 2026. Die Stammfassung (LGBl. Nr. 18/1998) und die Änderungen durch LGBl. Nr. 58/2000 und 5/2010 sind nicht gegen den Wortlaut verglichen; was dort stand, wird nicht gerechnet. Eine Angabe zum Bestandsschutz ist im Gesetz nicht gefunden und daher nicht modelliert.

## Nicht modelliert

§ 2 (Verhältnis zu anderen Vorschriften, Abstände von Verkehrswegen nach anderen Gesetzen), § 3 (Begriffe), § 5 (Abwehr von Übergriffen), § 6 (Bienenschwärme), § 7 (Raubbienen), § 8 (Transport), § 9 (Zählung), § 10 und § 25a (Sachverständige, Landeskammer), § 11, § 13 bis § 15, § 17 bis § 19 (Wanderung, Seuchenfreiheit, Zustimmung, Haftpflicht, Meldung, Honigverkauf), § 16 Abs 2 bis 5 (Waldtracht, Trachtschutz im Umkreis von 3 km), § 20 bis § 23 (Belegstellen, Schutzgebiet 4 km, Bienenrassen, Pflanzenschutz), § 24 (Strafen bis 750 Euro, nur als Hinweis), § 25 (Gemeinde). Die Anlage 1 (Ausweis) ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkBZG.Bienenstand

/-! ## Hausbienenstand: Abstand zur Grenze (§ 4) -/

/-- § 4 Abs 1 bis 5: Mindestabstand des Hausbienenstandes von der Grenze in Metern. `none`: keine feste Zahl (Zustimmung,
Scheidemittel, 3 m Höhenunterschied, Bescheid nach Abs 3 oder keine Neuaufstellung). `some 0`: Abs 5, Flugöffnungen abgewendet,
‚beliebig geringere Entfernung‘. `some 7`: Abs 1. -/
def heimMindestabstand (neuaufstellung flugGegenVerkehrsweg zustimmung scheidemittel hoeher abweichung : Bool) : Option Nat :=
  if !neuaufstellung then none
  else if !flugGegenVerkehrsweg then some 0
  else if zustimmung || scheidemittel || hoeher || abweichung then none
  else some 7

/-- § 4 Abs 1: Bei Neuaufstellung mit Flugöffnungen zum Verkehrsweg sind 6 m zu wenig, 7 m genügen. -/
theorem stmk_heim_sieben :
    heimMindestabstand true true false false false false = some 7 ∧
    (decide (6 < 7)) = true := by
  decide

/-- § 4 Abs 2, 3: Mit Scheidemittel, Höhe, Abweichung oder Zustimmung gibt es keine feste Zahl; das Modell sagt `none`. -/
theorem stmk_unter_sieben_offen :
    heimMindestabstand true true false true false false = none ∧
    heimMindestabstand true true false false true false = none ∧
    heimMindestabstand true true false false false true = none ∧
    heimMindestabstand true true true false false false = none := by
  decide

/-- § 4 Abs 5: Abgewendete Flugöffnungen haben keinen festen Mindestabstand; das Modell gibt 0 aus. -/
theorem stmk_abgewendet_null :
    heimMindestabstand true false false false false false = some 0 := by
  decide

/-- § 4 (‚bei Neuaufstellung‘): Für Bestandsstände nennt das Gesetz in dieser Vorschrift keine Zahl; das Modell sagt `none`. -/
theorem stmk_nur_neuaufstellung :
    heimMindestabstand false true false false false false = none := by
  decide

/-- Nicht-Leerheit: je ein Beispiel für 7, 0 und `none`. -/
example : heimMindestabstand true true false false false false = some 7 ∧
    heimMindestabstand true false false false false false = some 0 ∧
    heimMindestabstand true true false true false false = none := by
  decide

/-! ## Wanderbienenstände (§ 12 Abs 2, § 16 Abs 1) -/

/-- § 12 Abs 2: Mindestabstand des Wanderbienenstandes zum nächsten besiedelten Ortsbienenstand in Metern (Luftlinie). `voelker`
ist die Anzahl der Völker des Wanderbienenstandes. Das Einverständnis der Ortsimker (§ 12 Abs 3) ist eine Eingabe; dann `none`. -/
def wanderAbstandOrt (voelker : Nat) (einverstaendnis : Bool) : Option Nat :=
  if einverstaendnis then none
  else if 50 < voelker then some 1000
  else some 500

/-- § 16 Abs 1: Abstand zu anderen Wanderbienenständen seitlich (100 m) und zur Flugfront (200 m) in Metern. -/
def wanderSeitlich : Nat := 100

/-- § 16 Abs 1: Abstand zur Flugfront in Metern. -/
def wanderFront : Nat := 200

/-- § 12 Abs 2: 50 Völker ergeben 500 m, 51 Völker ergeben 1000 m. -/
theorem stmk_wander_500_1000 :
    wanderAbstandOrt 50 false = some 500 ∧ wanderAbstandOrt 51 false = some 1000 := by
  decide

/-- § 12 Abs 3: Mit Einverständnis der Ortsimker nennt das Gesetz keine Zahl; das Modell sagt `none`. -/
theorem stmk_einverstaendnis_offen : wanderAbstandOrt 60 true = none := by
  decide

/-- § 16 Abs 1: 100 m seitlich und 200 m zur Flugfront. -/
theorem stmk_wander_100_200 : wanderSeitlich = 100 ∧ wanderFront = 200 := by
  decide

/-- Nicht-Leerheit: ein Wanderstand mit 60 Völkern braucht 1000 m zum Ortsbienenstand. -/
example : wanderAbstandOrt 60 false = some 1000 := by decide

/-! ## Stichtag: Fassung nach Datum (§ 4, § 12, § 16 seit 17. März 1998) -/

/-- Beginn der Fassung von § 4, § 12 und § 16 (RIS: ab 1998-03-17; `LST40012011`, `LST40012019`, `LST40012023`). -/
def fassungAb : Grundlagen.Datum := ⟨1998, 3, 17⟩

/-- § 4 am Stichtag: Vor dem 17. März 1998 sagt das Modell `none`. -/
def heimMindestabstandAm (stichtag : Grundlagen.Datum) (neuaufstellung flugGegenVerkehrsweg zustimmung scheidemittel hoeher abweichung : Bool) :
    Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungAb then none
  else heimMindestabstand neuaufstellung flugGegenVerkehrsweg zustimmung scheidemittel hoeher abweichung

/-- § 12 Abs 2 am Stichtag: Vor dem 17. März 1998 sagt das Modell `none`. -/
def wanderAbstandOrtAm (stichtag : Grundlagen.Datum) (voelker : Nat) (einverstaendnis : Bool) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungAb then none
  else wanderAbstandOrt voelker einverstaendnis

/-- Grenztage: 16. März 1998 vor der Fassung (`none`), 17. März 1998 gilt § 4 (7 m). -/
theorem stmk_stichtag_fassung :
    heimMindestabstandAm ⟨1998, 3, 16⟩ true true false false false false = none ∧
    heimMindestabstandAm ⟨1998, 3, 17⟩ true true false false false false = some 7 := by
  decide

end AustrianLawLean.StmkBZG.Bienenstand
