import AustrianLawLean.BgldIPPC.Betreiberpflichten
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Bgld. IPPC-Anlagengesetz: Seveso III-Betriebe (§§ 13, 14 und 14a)

Burgenländisches IPPC-Anlagen-, SEVESO III-Betriebe- und Umweltinformationsgesetz (Bgld. IAG), Gesetzesnummer 20000607,
RIS, Landesrecht Burgenland, Fassung vom 29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 13 (`LBG40023571`), § 14 (`LBG40023572`) und § 14a (`LBG40023573`), seit 27. April 2021.

Zitate:
* § 13 Abs 2: „Spätestens drei Monate vor der Inbetriebnahme des Betriebs“; „spätestens drei Monate nach diesem Zeitpunkt“
* § 14 Abs 2: „ist das Sicherheitskonzept spätestens drei Monate vor Inbetriebnahme des neuen oder geänderten Betriebs zu erstellen“
* § 14 Abs 6: „mindestens jedoch alle fünf Jahre“
* § 14 Abs 7: „spätestens alle drei Jahre zu erproben“
* § 14 Abs 10 Z 1: „längstens alle fünf Jahre zu informieren; diese Informationen sind alle drei Jahre zu überprüfen“
* § 14a Abs 3: „darf ein Jahr bei Anlagen gemäß § 2 Abs. 2 Z 2 und drei Jahre bei Anlagen gemäß § 2 Abs. 2 Z 1 nicht überschreiten“
* § 14a Abs 7: „binnen vier Monaten nach der Vor-Ort-Besichtigung zu übermitteln“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung seit 27. April 2021; für frühere Stichtage (Tag der Inbetriebnahme, des Eintritts in den Abschnitt oder der letzten Besichtigung oder
Überprüfung) antworten die Funktionen mit `none`. Die Übergangsbestimmungen des § 31 für Betriebe, die bei Inkrafttreten 2007 schon bestanden,
sind nicht modelliert.

## Lesarten

* Alle Funktionen setzen voraus, dass der Betrieb unter das Gesetz fällt: Betriebe, die der Gewerbeordnung oder einem anderen in § 2a Abs 3 genannten
  Bundesgesetz unterliegen, sind ausgenommen.
* „Spätestens drei Monate vor“ der Inbetriebnahme: letzter Tag ist derselbe Tag drei Monate früher. Ist er frei, ist der nächste Werktag
  `offen` (das Gesetz ordnet die Verschiebung weder an noch schließt es sie aus). Ist der Tag der Inbetriebnahme der letzte Tag seines Monats, ist zwischen derselben
  Tageszahl und dem letzten Tag des Zielmonats `offen`.
* Nach dem Eintritt in den Abschnitt: drei Monate ab diesem Tag; freie Tage am Ende `offen`.
* § 14 Abs 6, 7 und 10: Die Höchstabstände werden ab der letzten Überprüfung, Erprobung, Information bzw. Überprüfung der Information gezählt.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden.

## Befunde

* Nur Betriebe der oberen Klasse (§ 2 Abs 2 Z 2) müssen einen Sicherheitsbericht erstellen und die Öffentlichkeit informieren (§ 14 Abs 4 und 10);
  das Sicherheitskonzept brauchen beide, die obere Klasse als Teil des Berichts (§ 14 Abs 1 und 4 Z 1) (`untere_klasse_ohne_bericht_obere_mit`).
* Die obere Klasse wird jährlich, die untere alle drei Jahre besichtigt (§ 14a Abs 3): ein Abstand von zwei Jahren ist nur bei der unteren Klasse
  zulässig (`zwei_jahre_nur_untere`).

## Nicht modelliert

* Die Angaben in Mitteilung, Konzept, Bericht und Notfallplan; die Mitteilungen nach Änderungen (§ 13 Abs 3) und nach einem schweren Unfall
  (§ 13 Abs 4, „unverzüglich“); Informationsaustausch zwischen Nachbarbetrieben (§ 14 Abs 9); Ausnahmen für ungefährliche Stoffe (§ 14 Abs 4).
* § 14 Abs 5: Die „angemessene Frist“ vor Inbetriebnahme für den vollständigen Bericht ist eine Wertung.

@nicht-modelliert 20000607/p13@LBG40023571/abs1, 20000607/p13@LBG40023571/abs1a, 20000607/p13@LBG40023571/abs3, 20000607/p13@LBG40023571/abs4, 20000607/p13@LBG40023571/abs5: Grundpflichten und Mitteilungen ohne berechenbare Frist.
@nicht-modelliert 20000607/p14@LBG40023572/abs3, 20000607/p14@LBG40023572/abs5/satz1-4, 20000607/p14@LBG40023572/abs8, 20000607/p14@LBG40023572/abs9: Inhalt und Wertungen; „angemessene Frist“. Der vorläufige Sicherheitsbericht (Abs 5 Satz 1) ist eine Beilage zum Genehmigungsantrag, ohne eigene Frist.
@nicht-modelliert 20000607/p14a@LBG40023573/abs1, 20000607/p14a@LBG40023573/abs2, 20000607/p14a@LBG40023573/abs4, 20000607/p14a@LBG40023573/abs5, 20000607/p14a@LBG40023573/abs6: Plan, Inhalt und Befugnisse ohne berechenbare Frist.
-/
-- Modultabelle: §§ 13, 14, 14a Bgld. IPPC-Anlagengesetz (Seveso: drei Monate vor Inbetriebnahme, Prüfabstände fünf und drei Jahre, Besichtigung jährlich oder alle drei Jahre) | `BgldIPPC.Seveso.zwei_jahre_nur_untere`

namespace AustrianLawLean.BgldIPPC.Seveso

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Fassung seit 27. April 2021. -/
def geltungsbeginn : Datum := ⟨2021, 4, 27⟩

/-- Die Klasse des Betriebs nach § 2 Abs 2 (die Mengenschwellen der Anlage 5 sind nicht modelliert). -/
inductive Klasse where
  /-- § 2 Abs 2 Z 1: untere Klasse. -/
  | untere
  /-- § 2 Abs 2 Z 2: obere Klasse. -/
  | obere
  deriving DecidableEq, Repr

/-- Die Unterlagen, die § 14 verlangt. -/
inductive Unterlage where
  | sicherheitskonzept
  | sicherheitsbericht
  | notfallplan
  | information
  deriving DecidableEq, Repr

/-- Verlangt § 14 die Unterlage von einem Betrieb dieser Klasse? Konzept: untere Klasse (Abs 1) und, als Teil des Berichts, obere (Abs 4 Z 1); Bericht: obere (Abs 4);
interner Notfallplan: alle (Abs 7); Information der Öffentlichkeit: obere (Abs 10).

    @key 20000607/p14@LBG40023572/abs1, 20000607/p14@LBG40023572/abs4, 20000607/p14@LBG40023572/abs7 -/
def verlangt (stichtag : Datum) (k : Klasse) (u : Unterlage) : Option Bool :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <| match k, u with
    | .untere, .sicherheitskonzept => true
    | .untere, .notfallplan => true
    | .untere, _ => false
    | .obere, .sicherheitskonzept => true
    | .obere, _ => true

/-- Die untere Klasse schuldet weder Sicherheitsbericht noch Information der Öffentlichkeit, die obere beides. -/
theorem untere_klasse_ohne_bericht_obere_mit :
    verlangt ⟨2027, 1, 1⟩ .untere .sicherheitsbericht = some false ∧ verlangt ⟨2027, 1, 1⟩ .untere .information = some false ∧
      verlangt ⟨2027, 1, 1⟩ .obere .sicherheitsbericht = some true ∧ verlangt ⟨2027, 1, 1⟩ .obere .information = some true := by decide

/-- Rechtzeitigkeit „spätestens drei Monate vor“ dem Tag `beginn` (Mitteilung nach § 13 Abs 2, Konzept nach § 14 Abs 2, interner Notfallplan
nach § 14 Abs 7). Bis zum selben Tag drei Monate früher `ja`. Danach `offen` bis zum letzten Tag, den eine der Lesarten noch zulässt: das
Monatsende des Zielmonats, wenn `beginn` der letzte Tag seines Monats ist, und der nächste Werktag, wenn dieser Tag frei ist. -/
def dreiMonateVor (beginn tag : Datum) : Wertung :=
  let gleich := monateZurueck beginn 3
  let letzter : Datum :=
    if beginn.tag = Datum.tageImMonat beginn.jahr beginn.monat then
      { gleich with tag := Datum.tageImMonat gleich.jahr gleich.monat }
    else gleich
  if Datum.le tag gleich then .ja
  else if rechtzeitigMitOderOhneVerschiebung letzter tag = .nein then .nein else .offen

/-- Mitteilung, Konzept oder Notfallplan vor Inbetriebnahme oder einer Änderung des Verzeichnisses gefährlicher Stoffe.

    @key 20000607/p13@LBG40023571/abs2, 20000607/p14@LBG40023572/abs2, 20000607/p14@LBG40023572/abs7 -/
def vorInbetriebnahme (inbetriebnahme abgabe : Datum) : Option Wertung :=
  if Datum.lt inbetriebnahme geltungsbeginn then none
  else some (dreiMonateVor inbetriebnahme abgabe)

/-- Fällt ein bestehender Betrieb erst nach seiner Inbetriebnahme in den Abschnitt: Mitteilung (§ 13 Abs 2) und Sicherheitskonzept (§ 14 Abs 2)
spätestens drei Monate ab diesem Tag.

    @key 20000607/p13@LBG40023571/abs2, 20000607/p14@LBG40023572/abs2 -/
def nachEintritt (eintritt abgabe : Datum) : Option Wertung :=
  if Datum.lt eintritt geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate eintritt 3) abgabe)

/-- Vollständiger Sicherheitsbericht (§ 14 Abs 5) und interner Notfallplan (§ 14 Abs 7) in diesem Fall: „unverzüglich, spätestens jedoch“ binnen
drei Monaten. Ob die Abgabe unverzüglich war, ist eine Wertung.

    @key 20000607/p14@LBG40023572/abs5/satz5, 20000607/p14@LBG40023572/abs7 -/
def nachEintrittUnverzueglich (eintritt abgabe : Datum) (unverzueglich : Wertung) : Option Wertung :=
  (nachEintritt eintritt abgabe).map (·.und unverzueglich)

/-- Überprüfung von Konzept oder Bericht mindestens alle fünf Jahre.

    @key 20000607/p14@LBG40023572/abs6 -/
def ueberpruefungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 5) naechste)

/-- Erprobung des internen Notfallplans spätestens alle drei Jahre. -/
def erprobungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 3) naechste)

/-- Information der betroffenen Personen (obere Klasse): längstens alle fünf Jahre. `none`: untere Klasse oder Stichtag vor der Fassung.

    @key 20000607/p14@LBG40023572/abs10 -/
def informationRechtzeitig (k : Klasse) (letzteInformation naechste : Datum) : Option Wertung :=
  if Datum.lt letzteInformation geltungsbeginn || k = .untere then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzteInformation 5) naechste)

/-- Überprüfung dieser Informationen: alle drei Jahre.

    @key 20000607/p14@LBG40023572/abs10 -/
def informationspruefungRechtzeitig (k : Klasse) (letztePruefung naechste : Datum) : Option Wertung :=
  if Datum.lt letztePruefung geltungsbeginn || k = .untere then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letztePruefung 3) naechste)

/-- Höchstabstand zwischen zwei Vor-Ort-Besichtigungen in Jahren. -/
def besichtigungsJahre : Klasse → Nat
  | .obere => 1
  | .untere => 3

/-- Darf die nächste Vor-Ort-Besichtigung am Tag `naechste` liegen, wenn die letzte am Tag `letzte` war?

    @key 20000607/p14a@LBG40023573/abs3/satz1-2 -/
def abstandZulaessig (k : Klasse) (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte (besichtigungsJahre k)) naechste)

/-- Zwei Jahre zwischen zwei Besichtigungen sind nur bei der unteren Klasse zulässig. -/
theorem zwei_jahre_nur_untere :
    abstandZulaessig .obere ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .nein ∧
      abstandZulaessig .untere ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .ja := by decide

/-- Zusätzliche Besichtigung binnen sechs Monaten nach einem schwerwiegenden Verstoß gegen den Bewilligungskonsens (§ 14a Abs 3 Satz 3).

    @key 20000607/p14a@LBG40023573/abs3/satz3 -/
def zusatzbesichtigung (inspektion tag : Datum) (schwerwiegend : Wertung) : Option Betreiberpflichten.Zusatzbesichtigung :=
  Betreiberpflichten.zusatzbesichtigung inspektion tag schwerwiegend

/-- Ist der Bericht der Behörde an die Betriebsinhaberin oder den Betriebsinhaber am Tag `tag` noch rechtzeitig (vier Monate)?

    @key 20000607/p14a@LBG40023573/abs7 -/
def berichtRechtzeitig (besichtigung tag : Datum) : Option Wertung :=
  if Datum.lt besichtigung geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate besichtigung 4) tag)

/- Inbetriebnahme am 1. Juli 2027: letzter Tag 1. April 2027 (Donnerstag). -/
example : vorInbetriebnahme ⟨2027, 7, 1⟩ ⟨2027, 4, 1⟩ = some .ja := by decide
example : vorInbetriebnahme ⟨2027, 7, 1⟩ ⟨2027, 4, 2⟩ = some .nein := by decide
/- Inbetriebnahme am 30. September 2027 (Monatsende): 30. Juni ist der letzte Tag im Zielmonat, keine zweite Lesart. -/
example : vorInbetriebnahme ⟨2027, 9, 30⟩ ⟨2027, 7, 1⟩ = some .nein := by decide
/- Inbetriebnahme am 28. Februar 2027 (Monatsende): bis 28. November 2026 sicher rechtzeitig, bis 30. November offen. -/
example : vorInbetriebnahme ⟨2027, 2, 28⟩ ⟨2026, 11, 28⟩ = some .ja := by decide
example : vorInbetriebnahme ⟨2027, 2, 28⟩ ⟨2026, 11, 30⟩ = some .offen := by decide
example : vorInbetriebnahme ⟨2027, 2, 28⟩ ⟨2026, 12, 1⟩ = some .nein := by decide
example : vorInbetriebnahme ⟨2021, 4, 26⟩ ⟨2021, 1, 1⟩ = none := by decide
example : nachEintritt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja := by decide
example : nachEintritt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein := by decide
example : ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2030, 6, 4⟩ = some .nein := by decide
example : erprobungRechtzeitig ⟨2025, 6, 2⟩ ⟨2028, 6, 2⟩ = some .ja := by decide
example : erprobungRechtzeitig ⟨2025, 6, 2⟩ ⟨2028, 6, 5⟩ = some .nein := by decide
example : informationRechtzeitig .obere ⟨2025, 6, 2⟩ ⟨2030, 6, 2⟩ = some .ja := by decide
example : informationRechtzeitig .obere ⟨2025, 6, 2⟩ ⟨2030, 6, 4⟩ = some .nein := by decide
example : informationRechtzeitig .untere ⟨2025, 6, 2⟩ ⟨2030, 6, 2⟩ = none := by decide
example : informationspruefungRechtzeitig .obere ⟨2025, 6, 2⟩ ⟨2028, 6, 2⟩ = some .ja := by decide
example : informationspruefungRechtzeitig .obere ⟨2025, 6, 2⟩ ⟨2028, 6, 6⟩ = some .nein := by decide
example : abstandZulaessig .obere ⟨2025, 6, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide
example : abstandZulaessig .untere ⟨2025, 6, 2⟩ ⟨2028, 6, 6⟩ = some .nein := by decide
example : verlangt ⟨2027, 1, 1⟩ .obere .sicherheitskonzept = some true := by decide
example : verlangt ⟨2021, 4, 26⟩ .obere .sicherheitsbericht = none := by decide
example : berichtRechtzeitig ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = some .offen := by decide +kernel
example : berichtRechtzeitig ⟨2026, 10, 31⟩ ⟨2027, 3, 2⟩ = some .nein := by decide +kernel
example : zusatzbesichtigung ⟨2026, 8, 31⟩ ⟨2027, 3, 2⟩ .ja = some (.rechtzeitig .nein) := by decide +kernel
/- Inbetriebnahme am 28. Mai 2027: drei Monate davor ist Sonntag, der 28. Februar. -/
example : vorInbetriebnahme ⟨2027, 5, 28⟩ ⟨2027, 3, 1⟩ = some .offen := by decide
example : vorInbetriebnahme ⟨2027, 5, 28⟩ ⟨2027, 3, 2⟩ = some .nein := by decide
example : nachEintrittUnverzueglich ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .offen = some .offen := by decide
example : nachEintrittUnverzueglich ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ .ja = some .nein := by decide

end AustrianLawLean.BgldIPPC.Seveso
