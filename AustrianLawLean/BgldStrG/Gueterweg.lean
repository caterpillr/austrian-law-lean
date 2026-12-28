import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Straßengesetz 2005: Güterwege und Interessentengemeinschaft (§§ 18 bis 23)

Fassung: RIS, Landesrecht Burgenland, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000352.
Geltende Dokumente, alle seit 1. 10. 2005: § 18 `LBG40005855`, § 19 `LBG40005856`, § 20 `LBG40005857`, § 21 `LBG40005858`,
§ 22 `LBG40005859`, § 23 `LBG40005860`.
Zitate (RIS, Landesrecht Burgenland, Gesetzesnummer 20000352):
* **§ 18 Abs 1:** „Güterwege können von einer Interessentengemeinschaft nur im Einvernehmen mit der Gemeinde hergestellt werden. Die Kosten der Herstellung hat die Interessentengemeinschaft zu tragen.“
* **§ 19 Abs 3:** „Die Vereinbarung über die Bildung einer Interessentengemeinschaft hat eine Satzung und einen Trassenvorschlag für den Güterweg zu enthalten und bedarf zu ihrer Rechtswirksamkeit der Genehmigung der Gemeinde.“
* **§ 19 Abs 4:** „Die beabsichtigte Bildung der Interessentengemeinschaft ist der Gemeinde unter Vorlage der Satzung anzuzeigen und gilt als genehmigt, wenn seitens der Gemeinde nicht binnen vier Wochen ab Einlangen die Bildung der Interessentengemeinschaft untersagt wird.“
* **§ 20 Abs 2 Satz 1:** „Die Mitgliederversammlung ist erstmals von einem Gründungsmitglied der Interessentengemeinschaft innerhalb von zwei Monaten nach Erhalt der Rechtspersönlichkeit einzuberufen.“
* **§ 20 Abs 6 Satz 1:** „Für die Wahl des Vorsitzes, der Stellvertretung und der Kassenführung sowie für sonstige Beschlüsse der Mitgliederversammlung ist die einfache Mehrheit der abgegebenen Stimmen sowie die Zustimmung von mehr als einem Drittel der anwesenden Mitglieder erforderlich.“
* **§ 20 Abs 6 Satz 2:** „Jedes Mitglied hat so viele Stimmen, wie es seinem Beitragsanteil gemäß § 21 Abs. 3 entspricht.“
* **§ 22 Abs 2 Satz 1 und 2:** „Spätestens innerhalb von einem Jahr nach Abschluss des Güterwegbaues ist die Endabrechnung über die Kosten der Herstellung durchzuführen. Die Endabrechnung ist samt allen zur Beurteilung ihrer Richtigkeit und Vollständigkeit notwendigen Unterlagen mindestens drei Monate lang beim Amt der Burgenländischen Landesregierung zur Einsichtnahme durch die Mitglieder der Interessentengemeinschaft aufzulegen.“
* **§ 23 Abs 2:** „Ist die Herstellung des Güterweges abgeschlossen, so gilt die Interessentengemeinschaft als aufgelöst, wenn im Rahmen der Kollaudierung durch die Landesregierung festgestellt wird, dass sämtliche Verpflichtungen erfüllt sind, und der Gemeinderat den Weg mit Verordnung zum Güterweg erklärt hat.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Alle modellierten Bestimmungen gelten in dieser Fassung seit 1. 10. 2005; `genehmigt` nimmt den Tag des Einlangens und sagt `none` für frühere
Anzeigen.

## Lesarten

* **§ 20 Abs 6:** Die beiden Erfordernisse stehen nebeneinander: die einfache Mehrheit wird nach Stimmen (Beitragsanteilen) gezählt, das
  Drittel nach anwesenden Mitgliedern (Köpfen). ‚Einfache Mehrheit der abgegebenen Stimmen‘ heißt mehr Ja als Nein; Enthaltungen zählen nicht.
* **Fristen mit Handlung (§ 20 Abs 2, § 22 Abs 2):** Fällt das rechnerische Ende auf einen freien Tag, ist die Handlung bis zum verschobenen Ende
  `offen`; die Regel der Verschiebung ist Eingabe.
* **§ 22 Abs 2 Satz 2:** `ende` ist der letzte Auflagetag. Endet die Auflage genau am Tag vor dem Tag, der drei Monate nach dem Beginn liegt, hängt
  das Ergebnis davon ab, ob der erste Tag mitzählt: `offen`.
* **§ 19 Abs 4:** Das Ende der vier Wochen wird mit der Regel des Aufrufers verschoben; welches Verfahrensrecht für das Untersagen gilt, sagt das
  Gesetz nicht. Zwischen dem rechnerischen und dem verschobenen Ende ist die Genehmigung `offen`. Die Untersagung der Gemeinde ist eine
  Verwaltungssache; die Beispiele nehmen deshalb § 33 Abs 2 AVG (auch 24. Dezember frei) an (**Lesart**).

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚Bgld StraßenG 2005‘ §§ 7, 10, 18, 26 (VwGH) sowie §§ 12, 14, 19, 35, 37, 41 (VwGH, auch ‚StraßenG Bgld 2005‘ §§ 12, 14, 37): 0 Treffer; Wortsuche ‚Straßengesetz Burgenland Sondernutzung‘ (VwGH, Justiz): 0. Die übrigen Paragraphen dieses Moduls wurden nicht einzeln abgefragt. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000352/p18/abs2: Kostenbeteiligung der Gemeinde durch Beschluss in Prozenten, Ermessen (‚können‘) ohne Grenze
* @nicht-modelliert 20000352/p18/abs3: Landesbeitrag, Ermessen (‚kann‘) ohne Maß
* @nicht-modelliert 20000352/p18/abs4: Bedingungen und Auflagen des Landes (‚können‘)
* Der Inhalt der Satzung außer den Stimmen (§ 21 Abs 1), die Aufgaben der Organe (§ 20 Abs 3 bis 5) und § 23 Abs 1 (Umbildung).
* @nicht-modelliert 20000352/p19/abs1: Rechtsform und Bildung durch schriftliche Vereinbarung
* @nicht-modelliert 20000352/p19/abs3: Inhalt und Genehmigung der Vereinbarung; nur die ausdrückliche Genehmigung geht als Tag in `genehmigt` ein
* @nicht-modelliert 20000352/p19/abs5: Rechtspersönlichkeit und Haftung nach der Satzung
* @nicht-modelliert 20000352/p20/abs1: Aufzählung der Organe
* @nicht-modelliert 20000352/p20/abs3: Aufgaben der Mitgliederversammlung
* @nicht-modelliert 20000352/p20/abs4: Vertretung durch den Vorsitz im Rahmen der Beschlüsse
* @nicht-modelliert 20000352/p20/abs5: Stellvertretung bei Verhinderung
* @nicht-modelliert 20000352/p20/abs7: Näheres in der Satzung
* @nicht-modelliert 20000352/p21/abs1: Mindestinhalt der Satzung
* @nicht-modelliert 20000352/p22/abs1: Beauftragung der Landesregierung mit der Abwicklung
* @nicht-modelliert 20000352/p23/abs1: Umbildung bei geänderten Umständen
* @nicht-modelliert 20000352/p18/abs1/satz2: Kostentragung der Herstellung durch die Interessentengemeinschaft; keine Funktion rechnet sie.
* @nicht-modelliert 20000352/p18/abs1/satz3: Planbeilage zur Verordnung des Gemeinderates, Formvorschrift.
* @nicht-modelliert 20000352/p20/abs2/satz2: weitere Einberufungen nach Bedarf und mindestens einmal jährlich; offen für ein weiteres Paket.
* @nicht-modelliert 20000352/p20/abs2/satz3: Wahl der Organe durch die Mitgliederversammlung.
* @nicht-modelliert 20000352/p20/abs6/satz2: Stimmengewicht nach Beitragsanteil; `beschlossen` erhält die Stimmen fertig als Eingabe.
* @nicht-modelliert 20000352/p21/abs2/satz1-2: Genehmigungspflicht und Genehmigungsmaßstab der Satzungsänderung; die Untersagungsfrist steht in `genehmigt`.
* @nicht-modelliert 20000352/p22/abs2/satz3: nachweisliche Verständigung der Mitglieder von der Auflage.
-/

-- Modultabelle: §§ 18 bis 23 Bgld. Straßengesetz 2005 (Güterweg: Gemeinschaft, Genehmigungsfiktion, Mehrheiten, Endabrechnung, Auflösung) | `genehmigt_nach_fristablauf`, `beschluss_braucht_drittel`

namespace AustrianLawLean.BgldStrG.Gueterweg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Beginn der modellierten Fassung. -/
def geltung : Datum := ⟨2005, 10, 1⟩

/-! ## § 18 Abs 1 und § 19 Abs 2: Herstellung und Interessenten -/

/-- **§ 18 Abs 1**: Ist die notwendige Bedingung der Herstellung erfüllt (‚nur im Einvernehmen mit der Gemeinde‘)? `ja` heißt nur das; die
    Herstellung braucht außerdem die Gemeinschaft nach § 19.
    @key 20000352/p18/abs1/satz1 -/
def einvernehmenErfuellt (einvernehmen : Bool) : Wertung := Wertung.ofBool einvernehmen

/-- **§ 19 Abs 2**: Ist jemand Interessent? Eigentümer aufgeschlossener Betriebe oder Grundstücke (Z 1) sind es; sonstige Personen mit
    besonderem verkehrsmäßigen Vorteil nur, wenn sie beitreten wollen (Z 2).
    @key 20000352/p19/abs2 -/
def istInteressent (aufgeschlossenerEigentuemer : Bool) (besondererVorteil : Wertung) (willBeitreten : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool aufgeschlossenerEigentuemer) (Wertung.und besondererVorteil (Wertung.ofBool willBeitreten))

example : istInteressent true nein false = ja ∧ istInteressent false ja true = ja ∧ istInteressent false ja false = nein
    ∧ istInteressent false offen true = offen ∧ einvernehmenErfuellt false = nein := by decide

/-! ## § 19 Abs 4: Genehmigungsfiktion -/

/-- Die vier Wochen des § 19 Abs 4 und des § 21 Abs 2 in Tagen. -/
def fristTage : Nat := 28

/-- Ende der vier Wochen ab Einlangen: frühestens rechnerisch, spätestens nach der Regel `r` verschoben. -/
def fristEnde (r : Regel) (k : Fristkalender) (einlangen : Datum) : Ende :=
  Ende.aus (einlangen.toTag + fristTage) (max (einlangen.toTag + fristTage) (r.ende k (einlangen.toTag + fristTage)).spaet)

/-- **§ 19 Abs 4** (ebenso die Satzungsänderung nach § 21 Abs 2 Satz 3): Gilt die Bildung am Stichtag als genehmigt? Nach einer rechtzeitigen
    Untersagung nie; nach ausdrücklicher Genehmigung (§ 19 Abs 3, Tag `genehmigtAm`) `ja`; sonst `ja` nach Ablauf der vier Wochen, vorher `nein`,
    dazwischen `offen`. Vorausgesetzt ist eine Anzeige unter Vorlage der Satzung. `untersagtAm` ist
    der Tag, an dem die Untersagung zugestellt wurde (erst damit wirkt sie). Eine Untersagung nach Fristablauf hindert die Fiktion nicht. `none` für ein Einlangen vor dem 1. 10. 2005.
    @key 20000352/p19/abs4
    @key 20000352/p21/abs2/satz3 -/
def genehmigt (r : Regel) (k : Fristkalender) (einlangen stichtag : Datum) (untersagtAm genehmigtAm : Option Datum) : Option Wertung :=
  if einlangen.lt geltung then none
  else
    let e := fristEnde r k einlangen
    let abgelaufen : Wertung :=
      if stichtag.toTag ≤ e.frueh then nein else if e.spaet < stichtag.toTag then ja else offen
    let untersagtRechtzeitig : Wertung :=
      match untersagtAm with
      | none => nein
      | some u => e.rechtzeitig u.toTag
    let ausdruecklich : Wertung :=
      match genehmigtAm with
      | none => nein
      | some g => Wertung.ofBool (!Datum.lt stichtag g)
    some (Wertung.und (Wertung.oder ausdruecklich abgelaufen) (Wertung.nicht untersagtRechtzeitig))

/-- **Ohne Untersagung ist die Gemeinschaft nach dem spätesten Fristende genehmigt.** -/
theorem genehmigt_nach_fristablauf (r : Regel) (k : Fristkalender) (e s : Datum) (hg : e.lt geltung = false)
    (h : (fristEnde r k e).spaet < s.toTag) : genehmigt r k e s none none = some ja := by
  have hf : (fristEnde r k e).frueh ≤ (fristEnde r k e).spaet := by
    unfold fristEnde Ende.aus
    split
    · exact Nat.le_refl _
    · exact Nat.le_max_left _ _
  have h1 : ¬ s.toTag ≤ (fristEnde r k e).frueh := Nat.not_le.mpr (Nat.lt_of_le_of_lt hf h)
  simp [genehmigt, hg, h1, h, Wertung.und, Wertung.oder, Wertung.nicht]

/-- Befund: Endet die Frist rechnerisch am 24. Dezember (Einlangen 26. November 2026), ist die Gemeinschaft am 28. Dezember nach § 33 Abs 2
    AVG noch `offen`, nach der zivilrechtlichen Regel schon genehmigt. -/
theorem genehmigt_24_dezember :
    genehmigt Regel.avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ none none = some offen ∧
    genehmigt Regel.avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 11, 26⟩ ⟨2026, 12, 29⟩ none none = some ja ∧
    genehmigt Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ none none = some ja := by
  decide +kernel

/-! ## § 20 Abs 6: Mehrheiten -/

/-- Eine Abstimmung in der Mitgliederversammlung: Stimmen nach Beitragsanteilen und zustimmende bzw. anwesende Mitglieder nach Köpfen. -/
structure Abstimmung where
  /-- Ja-Stimmen (nach Anteilen). -/
  jaStimmen : Nat
  /-- Nein-Stimmen (nach Anteilen). -/
  neinStimmen : Nat
  /-- Anwesende Mitglieder. -/
  anwesend : Nat
  /-- Zustimmende Mitglieder. -/
  zustimmend : Nat
  deriving DecidableEq, Repr

/-- **§ 20 Abs 6**: Ist ein Beschluss (oder eine Wahl) zustande gekommen? Mehr Ja- als Nein-Stimmen **und** die Zustimmung von mehr als einem
    Drittel der anwesenden Mitglieder. `none`, wenn die Zahlen nicht möglich sind (mehr Zustimmende als Anwesende, oder Ja-Stimmen ohne ein
    zustimmendes Mitglied).
    @key 20000352/p20/abs6/satz1 -/
def beschlossen (a : Abstimmung) : Option Bool :=
  if a.anwesend < a.zustimmend || (a.zustimmend == 0 && decide (0 < a.jaStimmen)) then none
  else some (decide (a.neinStimmen < a.jaStimmen) && decide (a.anwesend < 3 * a.zustimmend))

/-- **Die Stimmenmehrheit allein genügt nicht**: Ohne die Zustimmung von mehr als einem Drittel der anwesenden Mitglieder ist nichts
    beschlossen, so groß der Stimmenanteil auch ist. -/
theorem beschluss_braucht_drittel (a : Abstimmung) (h : 3 * a.zustimmend ≤ a.anwesend) :
    beschlossen a ≠ some true := by
  unfold beschlossen
  split
  · simp
  · simp; omega

/-- Befund: Ja-Stimmen ohne ein zustimmendes Mitglied sind eine unmögliche Eingabe. -/
theorem beschlossen_ohne_zustimmende_none : beschlossen ⟨90, 10, 6, 0⟩ = none ∧ beschlossen ⟨0, 10, 6, 0⟩ = some false := by decide

example : beschlossen ⟨90, 10, 6, 2⟩ = some false ∧ beschlossen ⟨90, 10, 6, 3⟩ = some true
    ∧ beschlossen ⟨50, 50, 6, 6⟩ = some false ∧ beschlossen ⟨10, 90, 6, 5⟩ = some false ∧ beschlossen ⟨1, 0, 2, 3⟩ = none
    ∧ beschlossen ⟨90, 10, 2, 1⟩ = some true ∧ beschlossen ⟨1, 0, 2, 0⟩ = none := by decide
example : beschlossen ⟨90, 10, 6, 2⟩ ≠ some true := beschluss_braucht_drittel _ (by decide)

/-! ## § 20 Abs 2, § 22 Abs 2 und § 23 Abs 2 -/

/-- Ende einer Frist mit Handlung: rechnerisch der Tag `d`, verschoben nach der Regel `r`. -/
def handlungsEnde (r : Regel) (k : Fristkalender) (d : Datum) : Ende := Ende.aus d.toTag (max d.toTag (r.ende k d.toTag).spaet)

/-- **§ 20 Abs 2 Satz 1**: Wurde die erste Mitgliederversammlung rechtzeitig (binnen zwei Monaten ab Erhalt der Rechtspersönlichkeit)
    einberufen? Rechnerisches Ende nach § 902 Abs 2 ABGB.
    @key 20000352/p20/abs2/satz1 -/
def ersteVersammlungRechtzeitig (r : Regel) (k : Fristkalender) (rechtspersoenlichkeit einberufen : Datum) : Wertung :=
  (handlungsEnde r k (rechtspersoenlichkeit.plusMonate 2)).rechtzeitig einberufen.toTag

/-- **§ 22 Abs 2 Satz 1**: Wurde die Endabrechnung rechtzeitig (binnen einem Jahr ab Abschluss des Baus) durchgeführt?
    @key 20000352/p22/abs2/satz1 -/
def endabrechnungRechtzeitig (r : Regel) (k : Fristkalender) (bauabschluss durchgefuehrt : Datum) : Wertung :=
  (handlungsEnde r k (bauabschluss.plusJahre 1)).rechtzeitig durchgefuehrt.toTag

/-- **§ 22 Abs 2 Satz 2**: Genügt die Auflage zur Einsicht vom `beginn` bis einschließlich `ende`? Mindestens drei Monate.
    @key 20000352/p22/abs2/satz2 -/
def auflageGenuegt (beginn ende : Datum) : Wertung :=
  let soll := (beginn.plusMonate 3).toTag
  if soll ≤ ende.toTag then ja else if ende.toTag + 1 = soll then offen else nein

example : ersteVersammlungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 1, 2⟩ ⟨2026, 3, 2⟩ = ja
    ∧ ersteVersammlungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 1, 2⟩ ⟨2026, 3, 3⟩ = nein
    ∧ endabrechnungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ = ja
    ∧ endabrechnungRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2025, 3, 2⟩ ⟨2026, 3, 3⟩ = nein
    ∧ auflageGenuegt ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = ja ∧ auflageGenuegt ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ = offen
    ∧ auflageGenuegt ⟨2026, 3, 2⟩ ⟨2026, 5, 31⟩ = nein := by decide +kernel

/-- **§ 23 Abs 2**: Greift die Auflösungsfiktion? `some true`: Herstellung abgeschlossen, Erfüllung aller Verpflichtungen bei der Kollaudierung
    festgestellt und Weg zum Güterweg erklärt. Sonst `none`: Der Satz sagt nur, wann die Gemeinschaft als aufgelöst gilt.
    @key 20000352/p23/abs2 -/
def aufgeloest (abgeschlossen erfuelltFestgestellt gueterwegErklaert : Bool) : Option Bool :=
  if abgeschlossen && erfuelltFestgestellt && gueterwegErklaert then some true else none

/-- **Die Fiktion greift genau dann, wenn alle drei Voraussetzungen vorliegen** (entfaltet die Definition). -/
theorem aufgeloest_bgld_gdw (a b c : Bool) : aufgeloest a b c = some true ↔ a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> decide

example : aufgeloest true true true = some true ∧ aufgeloest true true false = none ∧ aufgeloest true false true = none := by decide

/-- Enthaltungen zählen nicht (Lesart): 40 Ja, 30 Nein und 30 von 100 Anteilen Enthaltung ist eine einfache Mehrheit der abgegebenen Stimmen,
    obwohl 40 nicht die Hälfte aller Anteile ist. -/
example : beschlossen ⟨40, 30, 6, 3⟩ = some true := by decide

end AustrianLawLean.BgldStrG.Gueterweg
