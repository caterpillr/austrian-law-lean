import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.AktG.Grundzuege

/-!
# Aktiengesellschaft: Gründer, börsennotiert, Firma, Sitz, Grundkapital, Ausgabebetrag (§§ 2 bis 6, 8a AktG)

Das Modul erfasst, wer Gründer ist und wie viele es braucht (§ 2), wann die Aktiengesellschaft börsennotiert ist (§ 3), den Rechtsformzusatz der
Firma (§ 4), die Bestimmung des Sitzes (§ 5), das Grundkapital in Euro (§ 6) und die Ausgabe der Aktien unter dem Nennbetrag (§ 8a). Firma und Sitz
sind wie bei der GmbH gebaut und werden aus `GmbHG.Gesellschaftsvertrag4` aufgerufen; die Zerlegung des Grundkapitals in Aktien und die
Mindestbeträge stehen in `AktG.Grundzuege`. Jede Funktion bekommt den Tag, für den sie antworten soll, und antwortet nur ab dem Beginn der
gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 2 (`NOR40109135`), § 3 (`NOR40194642`), § 4 (`NOR40070135`), § 5 (`NOR40109137`), § 6 (`NOR12040508`), § 8a (`NOR40131479`).

Zitate:
* **§ 2 AktG:**
  * § 2 Abs 1: „Die Aktionäre, die den Gesellschaftsvertrag (die Satzung) festgestellt haben, sind die Gründer der Gesellschaft.“
  * § 2 Abs 2: „An der Feststellung der Satzung müssen sich eine oder mehrere Personen beteiligen, die Aktien übernehmen.“
* **§ 3 AktG:**
  * § 3 Satz 1: „Eine Aktiengesellschaft ist börsenotiert, wenn Aktien der Gesellschaft zum Handel an einer anerkannten Börse gemäß Art. 4 Abs. 1 Nummer 72 der Verordnung (EU) Nr. 575/2013 über Aufsichtsanforderungen an Kreditinstitute und Wertpapierfirmen und zur Änderung der Verordnung (EU) Nr. 646/2012, ABl. Nr. L 176 vom 27.06.2013 S. 1, zuletzt geändert durch die Delegierte Verordnung (EU) 2015/62, ABl. Nr. L 11 vom 17.01.2015 S. 37, oder einem gleichwertigen Markt mit Sitz in einem Drittland zugelassen sind.“
  * § 3 Satz 2: „Die Satzung kann vorsehen, dass eine solche Börsenotierung besteht oder beabsichtigt ist.“
* **§ 4 AktG:**
  * § 4: „Die Firma der Aktiengesellschaft muss, auch wenn sie nach § 22 UGB oder nach anderen gesetzlichen Vorschriften fortgeführt wird, die Bezeichnung „Aktiengesellschaft“ enthalten; die Bezeichnung kann abgekürzt werden.“
* **§ 5 AktG:**
  * § 5 Satz 1: „Als Sitz der Aktiengesellschaft ist der Ort, wo die Gesellschaft einen Betrieb hat, oder der Ort zu bestimmen, wo sich die Geschäftsleitung befindet oder die Verwaltung geführt wird.“
  * § 5 Satz 2: „Von dieser Vorschrift darf aus wichtigem Grund abgewichen werden.“
* **§ 6 AktG:**
  * § 6 Satz 1: „Das Grundkapital wird in Aktien zerlegt.“
  * § 6 Satz 2: „Es hat auf einen in Euro bestimmten Nennbetrag zu lauten.“
* **§ 8a AktG:**
  * § 8a Abs 1: „Für einen geringeren Betrag als den Nennbetrag oder den auf die einzelne Stückaktie entfallenden anteiligen Betrag des Grundkapitals dürfen Aktien nicht ausgegeben werden.“
  * § 8a Abs 2: „Für einen höheren Betrag ist die Ausgabe zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, je Paragraph ‚AktG §N‘: § 2 zwei Treffer, § 4 zehn Treffer, §§ 3, 5, 6 und 8a keine.

* **OGH RS0113061** (`ECLI:AT:OGH0002:2000:RS0113061`), zu § 4 AktG: »Der Zweck der Regelung, dass die Firma einer AG die Rechtsform zu enthalten hat, liegt darin, dass der Geschäftsverkehr eindeutig über die Haftungsverhältnisse der Gesellschaft informiert wird.«
  Im Modell: nicht gerechnet; ob der Zusatz die Rechtsform eindeutig erkennen lässt, ist über die Art der Abkürzung hinaus eine Frage des Einzelfalls.
* **OGH RS0121130** (6Ob15/05g, `ECLI:AT:OGH0002:2006:RS0121130`), zu §§ 4, 203, 205 AktG: »Die aufgelöste Gesellschaft führt an sich die Firma unverändert fort und muss die Firma der Abwicklungsgesellschaft den Anforderungen des § 4 AktG entsprechen.« Nicht modelliert (Abwicklung).
* Zu § 2 zitieren die zwei Treffer die Bestimmung nur am Rand (verbriefte Anteilsrechte, zu einer früheren Fassung; ein Kartellfall); kein Satz daraus ist gerechnet.

## Befunde

* **Eine Person genügt (`gruenderzahl_beispiele`):** An der Feststellung der Satzung (das ist der Gesellschaftsvertrag der Aktiengesellschaft) kann auch nur eine Person teilnehmen. Niemand, der Aktien übernimmt: keine Gründung.
* **„Börsennotiert“ ist gesetzlich umschrieben (`boersennotiert_gdw`):** Die Aktien müssen zum Handel an einer anerkannten Börse oder einem gleichwertigen Markt mit Sitz in einem Drittland zugelassen sein. Was anerkannt oder gleichwertig ist, entscheidet der Fall.
* **Die Firma braucht die Bezeichnung „Aktiengesellschaft“, auch wenn sie nur fortgeführt wird (`firma4_fortfuehrung`):** Abkürzen darf man.
* **Euro (`grundkapital_in_euro`):** Das Grundkapital lautet auf Euro. Ältere Gesellschaften können nach Übergangsrecht noch Schilling führen; das muss der Fall sagen.
* **Nicht unter pari (`unter_pari_nie`):** Aktien dürfen nicht für weniger als den Nennbetrag (bei Stückaktien: den anteiligen Betrag am Grundkapital) ausgegeben werden, für mehr schon.

**Annahmen:** (1) Beträge in Cent. (2) Bei § 8a ist der Bezugswert der Nennbetrag (Teiler 1) oder das Grundkapital geteilt durch die Zahl der Stückaktien.

## Nicht modelliert

* Die gesetzlichen Fortführungsvorschriften außerhalb des § 22 UGB, die Eindeutigkeit der Firma (§§ 17 ff UGB), Abwicklungsfirma.
* Frühere Fassungen: § 2, § 5 vor 1. August 2009, § 3 vor 3. Jänner 2018, § 4 vor 2007, § 6 vor 1999, § 8a vor 1. August 2011 (Ergebnis `none`).
* Die Umrechnung alter Schilling-Nennbeträge (siehe `AktG` Übergangsrecht).
* @nicht-modelliert p3/t1/satz2: Bloße Erlaubnis („Die Satzung kann vorsehen“); ohne eigene Rechtsfolge, sie wirkt erst bei § 10 Abs 1 Z 3 (Modul `Inhaberaktien`).
* @nicht-modelliert p6/t1/satz1: Die Zerlegung in Aktien und die Mindestbeträge rechnet `AktG.Grundzuege.aktienOk`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5, 6, 8a AktG, OGH RS0113061, RS0121130 | `unter_pari_nie`, `boersennotiert_gdw`, `firma4_fortfuehrung`

namespace AustrianLawLean.AktG.GruenderFirma

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.GmbHG.Gesellschaftsvertrag4 (Firma5 Rechtsformzusatz5 rechtsformzusatz5 sitzbestimmungGenuegt5)

/-- Die Antwort `x` gilt nur, wenn `tag` nicht vor dem Beginn `ab` der gelesenen Fassung liegt; sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if Datum.lt tag ab then none else some x

/-- Beginn der gelesenen Fassungen der Novelle 2009 (§§ 2, 5, 11 ff AktG, soweit unten verwendet). -/
def fassung2009 : Datum := ⟨2009, 8, 1⟩

/-- Beginn der gelesenen Fassung des § 3. -/
def fassung3 : Datum := ⟨2018, 1, 3⟩

/-- Beginn der gelesenen Fassung des § 4. -/
def fassung4 : Datum := ⟨2007, 1, 1⟩

/-- Beginn der gelesenen Fassung des § 6. -/
def fassung6 : Datum := ⟨1999, 1, 1⟩

/-- Beginn der gelesenen Fassungen der Novelle 2011 (§§ 8a, 9, 13, 27). -/
def fassung2011 : Datum := ⟨2011, 8, 1⟩

/-! ## Gründer (§ 2) -/

/-- **§ 2 Abs 1:** Die Aktionäre, die die Satzung festgestellt haben, sind die Gründer. Sind beide Merkmale erfüllt, besteht die Gründereigenschaft;
    sonst sagt der Satz über die Person nichts.
    * @key p2/abs1 -/
def istGruender (tag : Datum) (aktionaer satzungFestgestellt : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (aktionaer && satzungFestgestellt)))

/-- **§ 2 Abs 2:** An der Feststellung der Satzung müssen sich eine oder mehrere Personen beteiligen, die Aktien übernehmen. Ohne eine solche Person
    `ausgeschlossen`; mit einer oder mehreren folgt daraus allein nichts weiter.
    * @key p2/abs2 -/
def gruenderzahl (tag : Datum) (personenMitAktienuebernahme : Nat) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool (decide (0 < personenMitAktienuebernahme))))

/-! ## Börsennotiert (§ 3) -/

/-- **§ 3 Satz 1:** Börsennotiert ist eine AG, wenn Aktien zum Handel an einer anerkannten Börse (Art 4 Abs 1 Nr 72 VO (EU) 575/2013) oder an einem
    gleichwertigen Markt mit Sitz in einem Drittland zugelassen sind. Gesetzliche Umschreibung: ohne Zulassung nicht börsennotiert. Ob der Markt
    anerkannt oder gleichwertig ist, ist eine Wertung.
    * @key p3/t1/satz1 -/
def boersennotiert (tag : Datum) (aktienZumHandelZugelassen : Bool) (marktAnerkanntOderGleichwertig : Wertung) : Option Wertung :=
  seit fassung3 tag (Wertung.und (Wertung.ofBool aktienZumHandelZugelassen) marktAnerkanntOderGleichwertig)

/-! ## Firma (§ 4), Sitz (§ 5) -/

/-- **§ 4:** Die Firma muss, auch wenn sie nach § 22 UGB oder anderen Vorschriften fortgeführt wird, die Bezeichnung ‚Aktiengesellschaft‘ enthalten;
    abgekürzt darf sie sein. Gleiche Bauart wie § 5 Abs 1 GmbHG (`rechtsformzusatz5`; bei `abgekuerzt` ist die Wertung, ob es eine Abkürzung der
    Bezeichnung ‚Aktiengesellschaft‘ ist).
    * @key p4/t1 -/
def firma4 (tag : Datum) (f : Firma5) : Option Ausgang := seit fassung4 tag (rechtsformzusatz5 f)

/-- **§ 5 Satz 1 und 2:** Sitz ist der Ort eines Betriebs, der Geschäftsleitung oder der Verwaltung; aus wichtigem Grund darf davon abgewichen
    werden. Rechnung wie § 5 Abs 2 GmbHG (`sitzbestimmungGenuegt5`).
    * @key p5/t1/satz1
    * @key p5/t1/satz2 -/
def sitz5 (tag : Datum) (betriebAmOrt geschaeftsleitungAmOrt verwaltungAmOrt wichtigerGrundZurAbweichung : Wertung) : Option Wertung :=
  seit fassung2009 tag (sitzbestimmungGenuegt5 betriebAmOrt geschaeftsleitungAmOrt verwaltungAmOrt wichtigerGrundZurAbweichung)

/-! ## Grundkapital (§ 6) und Ausgabebetrag (§ 8a) -/

/-- **§ 6 Satz 2:** Das Grundkapital hat auf einen in Euro bestimmten Nennbetrag zu lauten. Notwendige Bedingung; Übergangsrecht kann eine alte
    Schilling-Angabe zulassen (Wertung des Falls, etwa nach dem 1. Euro-Justiz-Begleitgesetz, BGBl. I Nr. 125/1998).
    * @key p6/t1/satz2 -/
def grundkapitalWaehrung6 (tag : Datum) (grundkapitalInEuro : Bool) (uebergangsrechtErlaubtSchilling : Wertung) : Option Ausgang :=
  seit fassung6 tag (notwendigeBedingung (Wertung.oder (Wertung.ofBool grundkapitalInEuro) uebergangsrechtErlaubtSchilling))

/-- **§ 8a Abs 1 und 2:** Unter dem Nennbetrag (oder dem auf die Stückaktie entfallenden anteiligen Betrag des Grundkapitals) darf nicht ausgegeben
    werden, darüber ist es zulässig. Verglichen wird `ausgabebetrag · teiler` mit `bezug` (Cent): bei Nennbetragsaktien `bezug` der Nennbetrag und
    `teiler` 1, bei Stückaktien `bezug` das Grundkapital und `teiler` die Zahl der Aktien. Genau der Bezugsbetrag: beide Sätze sagen nichts.
    Ohne Aktien (`teiler` 0): `none`.
    * @key p8a/abs1
    * @key p8a/abs2 -/
def ausgabe8a (tag : Datum) (ausgabebetrag bezug teiler : Nat) : Option Ausgang :=
  if teiler = 0 then none
  else seit fassung2011 tag (if ausgabebetrag * teiler < bezug then .ausgeschlossen
    else if bezug < ausgabebetrag * teiler then .besteht else .nichtGeregelt)

/-! ## Sätze -/

/-- Eine Person genügt, keine genügt nicht (§ 2 Abs 2). -/
theorem gruenderzahl_beispiele :
    gruenderzahl ⟨2026, 12, 24⟩ 0 = some .ausgeschlossen ∧ gruenderzahl ⟨2026, 12, 24⟩ 1 = some .nichtGeregelt ∧
    gruenderzahl ⟨2009, 7, 31⟩ 1 = none := by decide

/-- § 3: börsennotiert genau dann, wenn zugelassen und der Markt anerkannt oder gleichwertig ist. -/
theorem boersennotiert_gdw (z : Bool) (m : Wertung) :
    boersennotiert ⟨2026, 12, 24⟩ z m = some .ja ↔ z = true ∧ m = .ja := by
  cases z <;> cases m <;> decide

/-- § 4: Fortführung der Firma ersetzt die Bezeichnung nicht. -/
theorem firma4_fortfuehrung (z : Rechtsformzusatz5) (w : Wertung) (a b : Bool) :
    firma4 ⟨2026, 12, 24⟩ ⟨z, w, a⟩ = firma4 ⟨2026, 12, 24⟩ ⟨z, w, b⟩ := by
  cases z <;> rfl

/-- § 4: Ohne Bezeichnung ist die Firma ausgeschlossen. -/
theorem firma4_ohne_zusatz (w : Wertung) (f : Bool) :
    firma4 ⟨2026, 12, 24⟩ ⟨.keiner, w, f⟩ = some .ausgeschlossen := rfl

/-- § 6: Euro genügt der Währungsvorschrift; ohne Euro und ohne Übergangsrecht ausgeschlossen. -/
theorem grundkapital_in_euro :
    grundkapitalWaehrung6 ⟨2026, 12, 24⟩ true .nein = some .nichtGeregelt ∧
    grundkapitalWaehrung6 ⟨2026, 12, 24⟩ false .nein = some .ausgeschlossen ∧
    grundkapitalWaehrung6 ⟨2026, 12, 24⟩ false .ja = some .nichtGeregelt := by decide

/-- § 8a: Unter pari nie zulässig; 70 000 Euro in 7 000 Stückaktien heißt mindestens 10 Euro je Aktie. -/
theorem unter_pari_nie (a b t : Nat) (ht : 0 < t) (h : a * t < b) : ausgabe8a ⟨2026, 12, 24⟩ a b t = some .ausgeschlossen := by
  have h0 : ¬ t = 0 := by omega
  have hd : Datum.lt ⟨2026, 12, 24⟩ fassung2011 = false := by decide
  simp [ausgabe8a, seit, h0, hd, h]

/-- Grenzwerte zu § 8a: 9,99 Euro nicht, 10,01 Euro zulässig; zu genau 10 Euro sagt § 8a nichts. -/
theorem ausgabe8a_grenzen :
    ausgabe8a ⟨2026, 12, 24⟩ 999 7000000 7000 = some .ausgeschlossen ∧
    ausgabe8a ⟨2026, 12, 24⟩ 1000 7000000 7000 = some .nichtGeregelt ∧
    ausgabe8a ⟨2026, 12, 24⟩ 1001 7000000 7000 = some .besteht ∧
    ausgabe8a ⟨2026, 12, 24⟩ 1000 7000000 0 = none := by decide

/-- Am ersten Tag der gelesenen Fassung gibt es eine Antwort, am Vortag keine; Gründer ist nur, wer Aktionär ist und festgestellt hat (§ 2 Abs 1). -/
theorem stichtage_gruender :
    istGruender ⟨2009, 8, 1⟩ true true ≠ none ∧
    istGruender ⟨2009, 7, 31⟩ true true = none ∧
    gruenderzahl ⟨2009, 8, 1⟩ 1 ≠ none ∧
    gruenderzahl ⟨2009, 7, 31⟩ 1 = none ∧
    boersennotiert ⟨2018, 1, 3⟩ true .ja ≠ none ∧
    boersennotiert ⟨2018, 1, 2⟩ true .ja = none ∧
    firma4 ⟨2007, 1, 1⟩ ⟨.ausgeschrieben, .ja, false⟩ ≠ none ∧
    firma4 ⟨2006, 12, 31⟩ ⟨.ausgeschrieben, .ja, false⟩ = none ∧
    sitz5 ⟨2009, 8, 1⟩ .ja .nein .nein .nein ≠ none ∧
    sitz5 ⟨2009, 7, 31⟩ .ja .nein .nein .nein = none ∧
    grundkapitalWaehrung6 ⟨1999, 1, 1⟩ true .nein ≠ none ∧
    grundkapitalWaehrung6 ⟨1998, 12, 31⟩ true .nein = none ∧
    ausgabe8a ⟨2011, 8, 1⟩ 1 1 1 ≠ none ∧
    ausgabe8a ⟨2011, 7, 31⟩ 1 1 1 = none ∧
    istGruender ⟨2026, 12, 24⟩ true true = some .besteht ∧
    istGruender ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    istGruender ⟨2026, 12, 24⟩ false true = some .nichtGeregelt := by decide +kernel

end AustrianLawLean.AktG.GruenderFirma
