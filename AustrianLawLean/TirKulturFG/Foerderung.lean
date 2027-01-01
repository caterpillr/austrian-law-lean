import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Kulturförderungsgesetz 2010 (TirKulturFG): Immunitätszusage, Richtwert, Beschlüsse der Kulturbeiräte

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Kulturförderungsgesetz 2010, Tiroler, Gesetzesnummer `10000064`, Abruf vom 31. Dezember 2026
(Gesamtfassung, in Kraft am 1. Januar 2027). Modelliert sind:
* § 6 Abs 2 (`LTI40029226`, seit 2010-09-01): Richtwert für Kunst am Bau;
* § 12 Abs 3 bis 5 (`LTI40049798`, seit 2024-01-01): Beschlussfähigkeit, Beschluss und Umlaufbeschluss der Kulturbeiräte;
* § 14a Abs 2 (`LTI40042328`, seit 2019-03-29) und § 14b (`LTI40052614`, seit 2025-09-01): Immunitätszusage für Kulturgut-Leihgaben.

Vor dem Stichtag der jeweiligen Fassung sagt das Modul nichts (`none` bzw. `offen`). Die früheren Fassungen (§ 12 vor 2024, § 14b vor
2025) sind nicht gelesen und nicht verglichen. Geldbeträge stehen in Cent; `none` heißt „nicht ausrechenbar“.

Zitate (Wortlaut der Fassung oben):
* § 6 Abs 2: „Als Richtwert für die Aufwendungen für die künstlerische Gestaltung ist ein Betrag in der Höhe von 1. v. H. der Baukosten anzustreben“.
* § 12 Abs 3: „Die Kulturbeiräte sind beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und der Vorsitzende oder sein
  Stellvertreter und mindestens die Hälfte der weiteren Mitglieder anwesend sind.“
* § 12 Abs 4: „Die Kulturbeiräte fassen ihre Beschlüsse mit einfacher Mehrheit der Stimmen der anwesenden Mitglieder, sofern in der
  Geschäftsordnung nach Abs. 7 für einzelne Angelegenheiten nichts anderes bestimmt ist. Stimmenthaltung gilt als Ablehnung.“
* § 12 Abs 5: „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“
* § 14a Abs 2: „Er gilt insbesondere nicht für Ausstellungen der Bundesmuseen.“
* § 14b Abs 1: „so kann die Landesregierung auf schriftlichen und begründeten Antrag der Leitung dieser Ausstellung dem Leihgeber die
  vorübergehende sachliche Immunität des Kulturgutes rechtsverbindlich zusagen.“
* § 14b Abs 4: „Die Immunitätszusage ist vor der Einfuhr des Kulturgutes für die im Zusammenhang mit der Ausstellung erforderliche Zeit,
  längstens jedoch für ein Jahr ab der Einfuhr schriftlich und unter Gebrauch der Worte „rechtsverbindliche Immunitätszusage“ zu erteilen.“

Lesarten (der Wortlaut entscheidet sie nicht; ein Beispiel zeigt sie):
* **Richtwert:** § 6 Abs 2 sagt „anzustreben“ und setzt keine Pflicht. Die Rechnung ist nur dann ein Betrag, wenn er ohne Rest in Cent
  aufgeht; das Gesetz nennt keine Rundungsregel (`richtwertCent`).
* **Stimmenthaltung:** Nach § 12 Abs 4 Satz 2 zählt jede Stimmenthaltung als Ablehnung. Dann fallen die Lesarten von „einfacher Mehrheit
  der Stimmen“ und ‚Mehrheit der anwesenden Mitglieder‘ zusammen: `ja` muss mehr als die Hälfte der anwesenden Stimmberechtigten sein.
* **Umlauf:** Beim Umlaufbeschluss nach Abs 5 ist die Bezugsgröße nicht genannt. Die Lesart nimmt alle angeschriebenen Mitglieder ohne
  den Vorsitz; weil jede Nichtantwort als Ablehnung zählt, ist das für den Ausgang gleichgültig, solange jedes Mitglied eine Stimme abgibt
  oder schweigt.
* **Öffentliches Interesse:** Abs 2 nennt „insbesondere“ einen Fall, der das Interesse bejaht. Das ist ein Beispiel neben der Grundregel,
  keine Ersatzregel; die Wertung bleibt Eingabe.
* **Zusage zu spät:** Abs 4 verlangt die Zusage vor der Einfuhr, nennt aber keine Folge für eine spätere. Das Modell gibt dann `offen`.
* **Bundeszuständigkeit:** § 14a Abs 2 nennt als Zuständigkeiten des Bundes die künstlerischen und wissenschaftlichen Sammlungen,
  den Denkmalschutz und das Ausfuhrverbot. Ob eine Ausstellung davon berührt ist, ist eine Eingabe.

## Geltungsbeginn

Die Fassungen gelten ab den Stichtagen `gilt_ab_richtwert` (§ 6), `gilt_ab_beirat` (§ 12) und `gilt_ab_immunitaet` (§§ 14a, 14b).
Vor dem Stichtag gibt die Funktion `none` bzw. `offen`.

## Nicht modelliert

* § 1 bis § 5 (Ziele, Grundsätze, Förderarten, Begriffe): Zwecke und Wertungen ohne Rechnung; § 2 Abs 3 (kein Rechtsanspruch) ist in
  § 14b Abs 3 für die Zusage wiederholt.
* § 6 Abs 1 (Integration der Kunst in Neu- und Zubauten): Soll-Vorschrift ohne Zahl.
* § 7 (Zuschüsse, Bedingungen, Fristen für die Entscheidung): Wertungen und Verfahren; § 7 Abs 7 („angemessene Frist“) ist ohne Zahl.
* § 8 bis § 9 (Experten, Jurys, Richtlinien): Organisation.
* § 10, § 11 Abs 1 bis 3 (Zusammensetzung der Kulturbeiräte, höchstens zehn weitere Mitglieder, Bestellung ohne Vorschlag): Organisation;
  die Zahl zehn steht nur in der Kommentierung von `beschlussfaehigFestgestellt`.
* § 11 Abs 4 (Funktionsdauer bis zur Gesetzgebungsperiode und Verbleib im Amt): Organisation ohne Frist, die hier zu rechnen wäre.
* § 12 Abs 1, 2, 6 bis 8 (Einberufung, Videokonferenz, Ehrenamt, Geschäftsordnung): Verfahren.
* § 13 (Kulturbericht), § 14 (Datenschutz): keine Frist.
* § 14b Abs 4 letzter Satz („Sie kann weder zurückgenommen noch widerrufen werden“): Rechtsfolge ohne Rechnung; die Zusage ist danach
  unwiderruflich, das Modell rechnet keinen Widerruf.
* § 15 (Übergang der Kulturbeiräte und erste Bestellung binnen drei Monaten nach 2010): abgelaufen, ohne laufende Wirkung.
* § 16 (Inkrafttreten 1. September 2010, Außerkrafttreten des Gesetzes LGBl. Nr. 35/1979): der Stichtag der Fassung; für Daten davor gibt
  das Modell `none`/`offen`.

## Rechtsprechung

* Abfragen am 1. Januar 2027 (`judikatur`, Gerichte Vwgh, Vfgh, Lvwg, Justiz): Normen ‚KulturFG Tir‘ und der Titel ‚Kulturförderungsgesetz‘ (Normfeld): kein Treffer. Begriffe ‚Immunitätszusage‘, ‚Kulturgut-Leihgaben‘ und ‚Kunst am Bau‘ in den Rechtssätzen und im Entscheidungstext (`--entscheidungstexte`): kein Treffer bei Lvwg, Vwgh und Vfgh; bei Justiz warnt das Werkzeug, dass neuere Texte ohne Normangabe fehlen. Daraus folgt: hier ist keine Entscheidung gefunden, nicht, dass es keine gibt. Die Zusage (§ 14b) und die Richtwertregel (§ 6 Abs 2) sind deshalb auf den Wortlaut gestützt.

## Befunde

* Die Immunitätszusage ist eine Befugnis der Landesregierung („kann“): Das Modell sagt `ja` nur, dass sie zusagen darf, nicht, dass
  sie zusagt (`beispielImmunitaet`).
* Das Bundesmuseum und eine Bundeszuständigkeit schließen die Zusage aus (`bundesmuseum`, `bundeszustaendig`); der übrige Teil der
  Bundeszuständigkeit ist eine Eingabe, nicht geprüft.
* Ein Beschluss ist nur mit mehr als der Hälfte der anwesenden Stimmberechtigten mit Ja möglich, weil eine Enthaltung als Ablehnung
  zählt (`tir_beschluss_mehrheit`; `beschluss 3 6` ist `nein`).
* Die Beschlussfähigkeit verlangt den Vorsitz oder seine Vertretung und die Hälfte der weiteren Mitglieder (`beschlussfaehigFestgestellt`).
-/

namespace AustrianLawLean.TirKulturFG

open AustrianLawLean.Grundlagen

/-- Stichtag § 6 (Fassung seit 2010-09-01, Inkrafttreten des Gesetzes). -/
def gilt_ab_richtwert : Datum := ⟨2010, 9, 1⟩

/-- Stichtag § 12 Abs 3 bis 5 (Fassung seit 2024-01-01). -/
def gilt_ab_beirat : Datum := ⟨2024, 1, 1⟩

/-- Stichtag §§ 14a und 14b (§ 14b Fassung seit 2025-09-01; § 14a seit 2019-03-29 – für beide gilt der spätere Tag). -/
def gilt_ab_immunitaet : Datum := ⟨2025, 9, 1⟩

/-- § 6 Abs 2: Richtwert von 1 v. H. der Baukosten, in Cent. `some` nur, wenn die Rechnung ohne Rest aufgeht (Lesart: keine Rundungsregel).
    Ein Richtwert, keine Pflicht (Wortlaut „anzustreben“).
    @key p6/abs2
    @nicht-modelliert p6/abs1: Integration der Kunst in Neu- und Zubauten: Soll-Vorschrift ohne Zahl -/
def richtwertCent (baukostenCent : Nat) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag gilt_ab_richtwert then none
  else if baukostenCent % 100 = 0 then some (baukostenCent / 100) else none

/-- § 12 Abs 3: Beschlussfähigkeit der Kulturbeiräte. `weitere` sind die weiteren Mitglieder (höchstens zehn nach § 11 Abs 1 lit b);
    „mindestens die Hälfte“ heißt `weitere ≤ 2 * weitereAnwesend`. `true` nur, wenn alle Voraussetzungen zutreffen; vor dem Stichtag
    rechnet das Modell nicht (siehe `beschluss`).
    @key p12/abs3
    @nicht-modelliert p12/abs1: Einberufung nach Bedarf: Verfahren ohne Rechnung
    @nicht-modelliert p12/abs2: Videokonferenz: Verfahren
    @nicht-modelliert p12/abs6: Ehrenamt und Reisekosten: ohne Betrag
    @nicht-modelliert p12/abs7: Geschäftsordnung durch Verordnung: Verfahren
    @nicht-modelliert p12/abs8: Geschäftsstelle: Organisation -/
def beschlussfaehigFestgestellt (alleEingeladen vorsitzOderStellvertretung : Bool) (weitere weitereAnwesend : Nat) : Bool :=
  alleEingeladen && vorsitzOderStellvertretung && decide (weitereAnwesend ≤ weitere) && decide (weitere ≤ 2 * weitereAnwesend)

/-- § 12 Abs 4: Beschluss mit einfacher Mehrheit. `ja` und `anwesend` zählen die anwesenden Stimmberechtigten (ohne Vorsitz);
    Stimmenthaltung ist in `anwesend`, aber nicht in `ja`, und zählt als Ablehnung. `goAbweichend`: die Geschäftsordnung nach Abs 7
    (nicht gelesen) kann für diese Angelegenheit etwas anderes bestimmen, dann `offen`. `none`: mehr Ja-Stimmen als Anwesende.
    Vor dem Stichtag: `offen` (Vorfassung nicht gelesen).
    @key p12/abs4 -/
def beschluss (ja anwesend : Nat) (goAbweichend : Bool) (stichtag : Datum) : Option Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab_beirat then some .offen
  else if ja > anwesend then none
  else if goAbweichend then some .offen
  else if 2 * ja > anwesend then some .ja
  else some .nein

/-- § 12 Abs 5: Umlaufbeschluss; `dringend`: der Umlauf ist nur in dringenden Fällen zulässig (Satz 1), sonst `false` (Folge der Unzulässigkeit nennt das Gesetz nicht). Wer nicht binnen der Frist abstimmt, zählt als Ablehnung. `ja` von `empfaenger` angeschriebenen
    Mitgliedern (ohne Vorsitz): Beschluss, wenn mehr als die Hälfte mit Ja stimmt.
    @key p12/abs5 -/
def umlaufBeschlossenFestgestellt (dringend : Bool) (ja empfaenger : Nat) : Bool :=
  dringend && decide (ja ≤ empfaenger) && decide (empfaenger < 2 * ja)

/-- Angaben zu einer Immunitätszusage nach § 14b (Fassung seit 2025-09-01). Jede Tatsache ist eine Eingabe; die Wertungen haben
    die Voreinstellung `offen` nicht, sondern werden beim Aufruf gesetzt. -/
structure Immunitaet where
  /-- § 14b Abs 1: ausländisches Kulturgut wird vorübergehend zu einer öffentlichen Ausstellung ausgeliehen. -/
  auslaendischesKulturgut : Bool
  /-- § 14b Abs 1: die Ausstellung findet in Tirol statt. -/
  ausstellungInTirol : Bool
  /-- § 14a Abs 2: Ausstellung eines Bundesmuseums; der Abschnitt gilt dafür nicht. -/
  bundesmuseum : Bool
  /-- § 14a Abs 2 Satz 1: berührt die Ausstellung eine Zuständigkeit des Bundes (Sammlungen, Denkmalschutz, Ausfuhrverbot). -/
  bundeszustaendig : Wertung.Wertung
  /-- § 14b Abs 1 und 2: öffentliches Interesse an der Ausstellung. -/
  oeffentlichesInteresse : Wertung.Wertung
  /-- § 14b Abs 1: schriftlicher und begründeter Antrag der Leitung der Ausstellung. -/
  schriftlichBegruendetBeantragt : Bool
  /-- Tag, an dem die Zusage erteilt wird. -/
  zusageTag : Datum
  /-- Tag der Einfuhr des Kulturguts. -/
  einfuhr : Datum
  /-- Letzter Tag, bis zu dem die Zusage gilt. -/
  ende : Datum

/-- § 14b Abs 1 bis 3 und § 14a Abs 2: Darf die Landesregierung zusagen? `ja`: Befugnis, keine Pflicht und kein Rechtsanspruch
    (Abs 3). `nein`: das Bundesmuseum oder eine Bundeszuständigkeit schließt den Abschnitt aus, oder ein Tatbestandsmerkmal fehlt.
    `offen`: das öffentliche Interesse oder die Bundeszuständigkeit ist offen. Vor dem Stichtag des Tages der Zusage `offen`.
    @key p14b/abs1
    @key p14b/abs2
    @key p14b/abs3
    @key p14a/abs2
    @nicht-modelliert p14a/abs1: Geltungsbereich des Abschnitts: Zuständigkeit, keine Frist -/
def zusageMoeglich (i : Immunitaet) : Wertung.Wertung :=
  if Datum.lt i.zusageTag gilt_ab_immunitaet then .offen
  else if i.bundesmuseum || decide (i.bundeszustaendig = .ja) then .nein
  else if i.auslaendischesKulturgut && i.ausstellungInTirol && i.schriftlichBegruendetBeantragt then
    Wertung.Wertung.und (Wertung.Wertung.nicht i.bundeszustaendig) i.oeffentlichesInteresse
  else .nein

/-- § 14b Abs 4 Satz 1: „vor der Einfuhr“. `ja`, wenn die Zusage vor dem Tag der Einfuhr erteilt wird. Am Einfuhrtag und danach
    `offen`: das Gesetz nennt für eine spätere Zusage keine Folge.
    @key p14b/abs4 -/
def zusageZeitig (i : Immunitaet) : Wertung.Wertung :=
  if Datum.lt i.zusageTag i.einfuhr then .ja else .offen

/-- § 14b Abs 4 Satz 1: „längstens jedoch für ein Jahr ab der Einfuhr“. Zählweise (Annahme, im Kopf genannt): Die Zusage darf bis zum Tag
    vor dem Jahrestag der Einfuhr gelten (`ja`); am Jahrestag selbst `offen`; später `nein`. Die Zusage kann kürzer sein
    („erforderliche Zeit“), das ist keine Frist.
    @key p14b/abs4 -/
def dauerInnerhalbEinesJahres (einfuhr ende : Datum) : Wertung.Wertung :=
  let j := Datum.plusJahre einfuhr 1
  if Datum.le ende (Datum.vortag j) then .ja
  else if Datum.le ende j then .offen
  else .nein

/-- § 14b Abs 4 Satz 1: „schriftlich und unter Gebrauch der Worte „rechtsverbindliche Immunitätszusage““. Nur `true`, wenn beides vorliegt.
    Das Gesetz nennt für das Fehlen keine Folge; das Modell stellt nur fest, ob die Form erfüllt ist.
    @key p14b/abs4 -/
def zusageFormFestgestellt (schriftlich worte : Bool) : Bool := schriftlich && worte

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein Gemälde aus Italien für eine Ausstellung in Innsbruck; das Interesse ist bejaht, der Antrag ist begründet und
    schriftlich, die Zusage erfolgt am 1. Februar 2027 vor der Einfuhr am 1. März 2027 und gilt bis 30. Juni 2027. -/
def beispielImmunitaet : Immunitaet :=
  { auslaendischesKulturgut := true, ausstellungInTirol := true, bundesmuseum := false, bundeszustaendig := .nein,
    oeffentlichesInteresse := .ja, schriftlichBegruendetBeantragt := true,
    zusageTag := ⟨2027, 2, 1⟩, einfuhr := ⟨2027, 3, 1⟩, ende := ⟨2027, 6, 30⟩ }

example : zusageMoeglich beispielImmunitaet = .ja := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with bundesmuseum := true } = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with bundeszustaendig := .ja } = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with bundeszustaendig := .offen } = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with oeffentlichesInteresse := .offen } = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with schriftlichBegruendetBeantragt := false } = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with zusageTag := ⟨2025, 8, 31⟩ } = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with zusageTag := ⟨2025, 9, 1⟩ } = .ja := by decide +kernel

example : zusageZeitig beispielImmunitaet = .ja := by decide +kernel
example : zusageZeitig { beispielImmunitaet with zusageTag := ⟨2027, 3, 1⟩ } = .offen := by decide +kernel
example : zusageZeitig { beispielImmunitaet with zusageTag := ⟨2027, 3, 2⟩ } = .offen := by decide +kernel

example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

example : zusageFormFestgestellt true true = true := rfl
example : zusageFormFestgestellt true false = false := rfl

example : richtwertCent 200000000 ⟨2026, 12, 30⟩ = some 2000000 := by decide +kernel
example : richtwertCent 12345 ⟨2026, 12, 30⟩ = none := by decide +kernel
example : richtwertCent 200000000 ⟨2010, 8, 31⟩ = none := by decide +kernel

example : beschlussfaehigFestgestellt true true 10 5 = true := by decide +kernel
example : beschlussfaehigFestgestellt true true 9 5 = true := by decide +kernel
example : beschlussfaehigFestgestellt true true 9 4 = false := by decide +kernel
example : beschlussfaehigFestgestellt true false 10 10 = false := by decide +kernel
example : beschlussfaehigFestgestellt false true 10 10 = false := by decide +kernel

example : beschluss 3 6 false ⟨2026, 12, 30⟩ = some .nein := by decide +kernel
example : beschluss 4 6 false ⟨2026, 12, 30⟩ = some .ja := by decide +kernel
example : beschluss 3 5 false ⟨2026, 12, 30⟩ = some .ja := by decide +kernel
example : beschluss 4 6 true ⟨2026, 12, 30⟩ = some .offen := by decide +kernel
example : beschluss 7 6 false ⟨2026, 12, 30⟩ = none := by decide +kernel
example : beschluss 4 6 false ⟨2023, 12, 31⟩ = some .offen := by decide +kernel

example : umlaufBeschlossenFestgestellt true 6 10 = true := by decide +kernel
example : umlaufBeschlossenFestgestellt true 5 10 = false := by decide +kernel
example : umlaufBeschlossenFestgestellt true 4 9 = false := by decide +kernel
example : umlaufBeschlossenFestgestellt true 5 9 = true := by decide +kernel

/-- **Satz (Vor dem Stichtag der Immunitätszusage gilt nichts):** Liegt der Tag der Zusage vor dem Stichtag 2025-09-01, ist die
    Befugnis `offen`, gleich welche Eingaben sonst gelten. -/
theorem tir_zusage_vor_stichtag (i : Immunitaet) (h : Datum.lt i.zusageTag gilt_ab_immunitaet = true) :
    zusageMoeglich i = .offen := by
  unfold zusageMoeglich
  simp [h]

/-- **Satz (Ein Bundesmuseum schließt die Zusage aus):** Nach dem Stichtag ist bei einer Ausstellung eines Bundesmuseums die
    Befugnis `nein`, gleich welches öffentliche Interesse vorliegt. -/
theorem tir_bundesmuseum_nein (i : Immunitaet) (h : Datum.lt i.zusageTag gilt_ab_immunitaet = false) :
    zusageMoeglich { i with bundesmuseum := true } = .nein := by
  unfold zusageMoeglich
  simp [h]

end AustrianLawLean.TirKulturFG
