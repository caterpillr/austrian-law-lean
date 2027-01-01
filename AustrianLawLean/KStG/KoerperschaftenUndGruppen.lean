import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.MinBestG.Ergaenzungssteuer

/-! # Körperschaftsteuer und Mindestbesteuerung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, KStG 1988 § 22 (NOR40269396), § 24 (NOR40269397), § 26c (NOR40282426), AktG § 7 (NOR12040509), GmbHG § 6 (NOR40258368), FlexKapGG § 1 (NOR40258596), MinBestG § 3 (NOR40258635), § 58 (NOR40258690), § 79a (NOR40263449) und § 84 (NOR40273532).

§ 24 Abs 4 Z 1 Satz 1 KStG (Auszug): „Es ist für jedes volle Kalendervierteljahr des Bestehens der unbeschränkten Steuerpflicht eine Mindeststeuer in Höhe von 5% eines Viertels der gesetzlichen Mindesthöhe des Grund- oder Stammkapitals (§ 7 des Aktiengesetzes 1965, § 6 des GmbH-Gesetzes und Art. 4 der Verordnung (EG) Nr. 2157/2001 über das Statut der Europäischen Gesellschaft (SE) …) zu entrichten.“ Satz 3: „Ändert sich die für die Mindeststeuer maßgebliche Rechtsform während eines Kalendervierteljahres, ist dafür die am Beginn des Kalendervierteljahres bestehende Rechtsform maßgeblich.“

§ 58 Abs 1 MinBestG (Auszug): „Haben sich mehrere Unternehmensgruppen in einem der letzten vier aufeinanderfolgenden Geschäftsjahre, die dem geprüften Geschäftsjahr unmittelbar vorausgehen, zu einer Unternehmensgruppe zusammengeschlossen, gilt der Schwellenwert für ein Geschäftsjahr vor dem Zusammenschluss gemäß § 3 als erreicht, wenn die Summe der in ihren Konzernabschlüssen für das jeweilige Geschäftsjahr ausgewiesenen Umsatzerlöse mindestens 750 000 000 EUR beträgt.“

Das Modul hat drei voneinander unabhängige Teile: den Tarif nach dem Beginn des Wirtschaftsjahres (`tarifWJ`), die Mindeststeuer je Kalendervierteljahr für ein Kalenderjahr ab 2024 (`mindeststeuerJahr`) und die Umsatzprobe nach einem Zusammenschluss (`fusion`).

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* Art. 4 Abs. 2 der Verordnung (EG) Nr. 2157/2001 (SE-Statut) verlangt ein gezeichnetes Kapital von mindestens 120 000 EUR (Text über CELLAR abgerufen am 20.12.2026).

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004569/p22/abs2: Der Steuersatz für die Einkünfte einer Privatstiftung nach § 13 Abs 3 und 4 (27,5 % ab 2026) ist nicht Gegenstand dieses Moduls.
@nicht-modelliert 10004569/p22/abs3: Der Zuschlag von 25 % auf Beträge, deren Empfänger nicht genannt werden, ist nicht modelliert.
@nicht-modelliert 10004569/p24/abs1: Die Veranlagung nach Ablauf des Kalenderjahres ist der Rahmen der Jahresrechnung, keine Rechenregel dieses Moduls.
@nicht-modelliert 10004569/p24/abs2: Die Abgeltung durch den Steuerabzug bei beschränkt Steuerpflichtigen betrifft diesen Personenkreis nicht; das Modul rechnet nur unbeschränkt Steuerpflichtige.
@nicht-modelliert 10004569/p24/abs3: Die Vorauszahlungen und die Jahresveranlagung gehören zur Jahresabrechnung in `KStG.Koerperschaftsteuer`.
@nicht-modelliert 10004569/p24/abs4/z1/satz2: Für ausländische Körperschaften mit unbeschränkter Steuerpflicht (Mindestkapital fehlt oder liegt unter GmbHG § 6) gilt § 6 GmbHG; das Modell bildet die Rechtsform nicht ab, der Aufrufer wählt dafür `Quartal.gmbh`.
@nicht-modelliert 10004569/p24/abs4/z2/satz2: Anmerkung des RIS, dass Z 3 aufgehoben ist; keine Regelung.
@nicht-modelliert 10004569/p24/abs4/z4: Die Anrechnung der Mindeststeuer wie eine Vorauszahlung steht in `KStG.Koerperschaftsteuer` (Jahresabrechnung); dieses Modul rechnet nur den Betrag je Kalenderjahr.
@nicht-modelliert 10004569/p24/abs5: Die Sonderregeln dieses Absatzes (Vorauszahlungen und Anrechnungen) sind nicht Gegenstand dieses Moduls.
@nicht-modelliert 10004569/p24/abs6: Der Verweis auf § 108c EStG betrifft die Forschungsprämie, nicht die Mindeststeuer.
@nicht-modelliert 10004569/p24/abs7: Die Fassung dieses Absatzes betrifft Vorauszahlungen und Zuschläge, nicht die Mindeststeuer.
@nicht-modelliert 10004569/p26c: Die übrigen Übergangs- und Inkrafttretensbestimmungen (Ziffern vor 2023, Vorauszahlungen, Unternehmensgruppen, Privatstiftungen) liegen außerhalb der Tarifrechnung für ein einzelnes Wirtschaftsjahr; die Zuordnung des Tarifs nach § 26c Z 102 lit a ist als eigene Stelle ausgeführt.
@nicht-modelliert 20012473/p1/abs1: Die Begriffsbestimmung der FlexKapG; das Modell nimmt ihre Rechtsform als Eingabe (`Quartal.flexKapG`).
@nicht-modelliert 20012474/p3/abs1/satz2: Umsatzerlöse ausgenommener Einheiten sind in den Eingaben schon enthalten.
@nicht-modelliert 20012474/p3/abs1/satz3: Der Verweis auf § 58 ist der Anlass für `fusion`; die Rechenfolge des § 3 selbst steht in `MinBestG.Ergaenzungssteuer` (`grenzeErreicht`, `unterliegt`), die `fusion` aufruft.
@nicht-modelliert 20012474/p3/abs2: Die proportionale Anpassung für kürzere oder längere Geschäftsjahre steht in `MinBestG.Ergaenzungssteuer.grenzeErreicht`; `fusion` übernimmt sie für jedes Jahr.
@nicht-modelliert 20012474/p58/abs2: Der Zusammenschluss im geprüften Geschäftsjahr selbst (mit einer Einheit ohne Konzernabschluss) bekommt das Ergebnis `Umsatzprobe.imPruefjahr`; es wird nicht gerechnet, weil das Modell nicht weiß, ob eine der beiden Einheiten keinen Konzernabschluss erstellt hat.
@nicht-modelliert 20012474/p58/abs3: Die Teilung einer Unternehmensgruppe ist nicht modelliert.
@nicht-modelliert 20012474/p58/abs4/satz1: Einleitung der Begriffsbestimmungen ohne eigene Regel.
@nicht-modelliert 20012474/p58/abs4/z2: Die Begriffsbestimmung der Teilung gehört zu Abs 3, der nicht modelliert ist.
@nicht-modelliert 20012474/p79a: Die Umrechnung der Euro-Grenzen bei einem nicht in Euro aufgestellten Konzernabschluss braucht den Devisenkurs der EZB des letzten Monats des Kalenderjahres vor dem Geschäftsjahr, den das Modell nicht kennt; `fusion` meldet dafür `Umsatzprobe.nichtEuro`.
@nicht-modelliert 20012474/p84/abs1: Das Inkrafttreten zum 31. Dezember 2023 ist durch die Anwendungsregel in Abs 2 (`ausserhalbAnwendung`) erfasst.
@nicht-modelliert 20012474/p84/abs3: Betrifft die Erhebung der SES nach §§ 12 und 13, nicht die Umsatzprobe.
@nicht-modelliert 20012474/p84/abs4: Betrifft später geänderte Bestimmungen (§§ 2, 36 …), nicht die Umsatzprobe.
@nicht-modelliert 20012474/p84/abs5: Betrifft später geänderte Bestimmungen (§§ 1 Abs 1, 73 …), nicht die Umsatzprobe.
@nicht-modelliert 20012474/p84/abs6-12: Anwendungsbeginn der Änderungen durch BGBl. I Nr. 129/2026, betrifft nicht die Umsatzprobe.

## Befunde

* **Annahme** (`tarifWJ`) — KStG § 22 Abs 1 und 1a, § 26c Z 102 lit a. Nach § 26c Z 102 lit a (im RIS-Text unter der Nummer „102.“ nach Z 101, die Abfrage führt die Stelle als Z 101 lit a) sind § 22 Abs. 1 und 1a in der Fassung BGBl. I Nr. 62/2026 „erstmalig für Wirtschaftsjahre anzuwenden, die nach dem 31. Dezember 2027 beginnen“; es entscheidet der Beginn des Wirtschaftsjahres. Für ein Wirtschaftsjahr von Juli 2027 bis Juni 2028 gilt also noch der Satz von 2027, auch für Einkommensteile über 1 Million Euro. Die Funktion `steuerJahr` mit dem Kalenderjahr 2028 rechnet dafür anders; `tarifWJ` ist der richtige Einstieg. Ein Rumpf- oder Doppelwirtschaftsjahr ist nicht modelliert.
* **Lesart** (`FlexKapGLesart`) — KStG § 24 Abs 4 Z 1 nennt nur AktG, GmbHG und die SE-Verordnung. Für die FlexKapG nennt FlexKapGG § 3 nur eine Stammeinlage von mindestens 1 Euro, aber kein eigenes Mindeststammkapital; nach FlexKapGG § 1 Abs 2 gilt das GmbHG, soweit nichts anderes bestimmt ist. Das Modell trägt beide Ansichten als Eingabe: `wieGmbH` rechnet mit dem Mindeststammkapital nach GmbHG § 6, `ausgenommen` mit null.
* **Modellgrenze** (`mindeststeuerJahr`) — KStG § 24 Abs 4 Z 1 und 2. Ein Quartal zählt nur, wenn es voll besteht; ein nur teilweise bestehendes Quartal (`Quartal.nichtVoll`) bringt null, weil die Mindeststeuer „für jedes volle Kalendervierteljahr“ anfällt. Maßgeblich ist die Rechtsform zu Beginn des Quartals (Satz 3), die der Aufrufer je Quartal angibt. Ein Kalenderjahr vor 2024 ist außerhalb des Modells, weil das Mindeststammkapital der GmbH 2014 bis 2023 bei 35 000 Euro lag.
* **Annahme** (`fusion`) — MinBestG §§ 3 und 58. Vorausgesetzt sind Euroabschlüsse (sonst `Umsatzprobe.nichtEuro`), gleich lange Geschäftsjahre aller Gruppen in einem Jahr vor dem Zusammenschluss und genau vier Geschäftsjahre vor dem geprüften (die Gruppe darf nicht jünger sein). Der Normalfall eines Zusammenschlusses innerhalb der vier Jahre wird gerechnet, auch wenn davor kein Geschäftsjahr mehr in das Fenster fällt (`fusion_ohne_vorjahre`). Der Umsatztest ist unabhängig von der Mindestkörperschaftsteuer.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 68 Mutanten, 64 gültig, 62 getötet, 2 überlebt, 4 ungültig (Fehler in einer Definition). Die Überlebenden sind gleichwertig: In `tarifWJ` ist der Zweig `none` von `steuerJahr` für ein gültiges Jahr ab 2024 nie erreichbar (die Eingabe ist vorher auf 2024 und später beschränkt); `mindestkapitalSE` um einen Cent erhöht ändert nach der ganzzahligen Division durch vier und fünf Prozent nichts. Sätze ohne brechenden Mutanten: `einzelgruppe_genuegt_summe` (Monotonie der Summe; die Definition `fusion` wird von den Beispielen getötet) und `summe4` (Hilfssatz). Definitionen ohne Killer: keine. Nicht mutiert: `beispielNormal`, `beispielKurz`, `beispielProbe`.

## Nicht modelliert

* Beschränkt Steuerpflichtige nach § 22 Abs 1a KStG neuer Fassung, Gruppenveranlagung und die vollständige Ergänzungssteuer.
-/
-- Modultabelle: Körperschaftsteuer und Mindestbesteuerung | `tarif_beginn_2027_flach`, `volles_jahr_gmbh_wie_koerperschaftsteuer`, `rechtsformwechsel_zaehlt_je_quartal`, `einzelgruppe_genuegt_summe`, `fusion_ohne_vorjahre`

/- KStG §§ 22, 24 Abs 4 Z 1–2, 26c Z 102 lit a, BGBl. I 62/2026.
   Tarif nur für unbeschränkt steuerpflichtige inländische Körperschaften mit dem Satz von § 22 Abs 1.
   Ein Wirtschaftsjahr je Berechnung, Beginn ab 2024. Cent wie `steuerJahr`.
   Kein Rumpf- oder Doppelwirtschaftsjahr, keine Vorauszahlungen. Übergang
   2023/24 gemäß § 26c Z 85 lit. b ausgenommen. Bemessungsgrundlage ohne
   steuerfreie ausländische Einkünfte (§ 22 Abs. 1 Satz 4 nF). -/
namespace AustrianLawLean.KStG.Koerperschaftsteuer
open AustrianLawLean.Grundlagen

/-- Ergebnis der Tarifberechnung nach dem Beginn des Wirtschaftsjahres. -/
inductive Tarif where
  /-- Der Beginn des Wirtschaftsjahres ist kein gültiger Kalendertag. -/
  | eingabeUngueltig
  /-- Das Wirtschaftsjahr beginnt vor 2024: Der Tarif der früheren Fassungen und die Übergangsbestimmung sind nicht modelliert. -/
  | vorModellbeginn
  /-- Die Körperschaftsteuer in Cent. -/
  | steuer (cent : Nat)
  deriving DecidableEq, Repr

/-- Die Körperschaftsteuer in Cent für ein Wirtschaftsjahr, das am Tag `beginn` beginnt: Es entscheidet der Beginn des
    Wirtschaftsjahres (§ 26c Z 102 lit a: anzuwenden „für Wirtschaftsjahre …, die nach dem 31. Dezember 2027 beginnen“), nicht das Kalenderjahr
    des Endes.
    @key 10004569/p22/abs1
    @key 10004569/p26c/z101/lita -/
def tarifWJ (beginn : Datum) (einkommen : Int) : Tarif :=
  if !beginn.gueltig then .eingabeUngueltig
  else if beginn.jahr < 2024 then .vorModellbeginn
  else match steuerJahr beginn.jahr einkommen with
    | some c => .steuer c
    | none => .vorModellbeginn

/-- **Wirtschaftsjahr Juli 2027 bis Juni 2028:** Beginnt das Wirtschaftsjahr im Jahr 2027, gilt für jedes Einkommen der Satz von 23 % ohne
    zweite Stufe, auch für Einkommensteile über 1 Million Euro. Die Stufe von 24 % gilt erst für Wirtschaftsjahre, die 2028 beginnen
    (siehe das Beispiel mit 2 Millionen Euro). -/
theorem tarif_beginn_2027_flach (d : Datum) (hg : d.gueltig = true) (hj : d.jahr = 2027) (e : Int) :
    tarifWJ d e = .steuer (e.toNat * 23 / 100) := by
  have h24 : ¬ d.jahr < 2024 := by omega
  have hs : steuerJahr d.jahr e = some (e.toNat * 23 / 100) := by
    have h1 : satz d.jahr = some 23 := by simp [satz, hj]
    have h2 : satzObere d.jahr = some 23 := by simp [satzObere, satz, hj]
    simp only [steuerJahr, h1, h2, obergrenze]
    congr 1
    omega
  simp [tarifWJ, hg, h24, hs]

example : tarifWJ ⟨2023,7,1⟩ 200000000 = .vorModellbeginn ∧
    tarifWJ ⟨2027,2,30⟩ 200000000 = .eingabeUngueltig ∧
    tarifWJ ⟨2027,7,1⟩ 200000000 = .steuer 46000000 ∧
    tarifWJ ⟨2028,1,1⟩ 200000000 = .steuer 47000000 ∧
    tarifWJ ⟨2028,1,1⟩ 100000000 = .steuer 23000000 := by decide
end AustrianLawLean.KStG.Koerperschaftsteuer

namespace AustrianLawLean.Fusionsgrenze
open AustrianLawLean.MinBestG.Ergaenzungssteuer AustrianLawLean.Grundlagen
/- MinBestG 20012474 §§ 3, 58 Abs. 1 und 4 Z 1 lit. a, 79a, 84 Abs. 2.
   Vier unmittelbar vorangehende Berichtsperioden, vor dem Zusammenschluss
   jeweils gleich lang für alle Gruppen. Nur Euroabschlüsse einschließlich
   ausgenommener Einheiten. Keine Teilung. Prüft nur die Umsatzgrenze. -/

/-- Ein Geschäftsjahr vor dem Zusammenschluss: die Dauer in Monaten (für alle Gruppen dieses Jahres gleich angenommen) und die
    Umsatzerlöse jeder der zusammengeschlossenen Gruppen laut deren Konzernabschluss, in Cent. -/
structure Vorjahr where
  /-- Dauer des Geschäftsjahres in Monaten. -/
  monate : Nat
  /-- Umsatzerlöse je zusammengeschlossener Gruppe in Cent. -/
  gruppenCent : List Nat

/-- Ergebnis der Umsatzprobe nach § 3 und § 58 Abs 1 MinBestG. Jeder Grund, aus dem keine Antwort folgt, ist ein eigener Ausgang. -/
inductive Umsatzprobe where
  /-- Die Eingaben passen nicht zusammen: ungültiges Datum, nicht genau vier Geschäftsjahre, ein Geschäftsjahr ohne Monate oder Gruppenzahlen, die nicht gleich lang sind. -/
  | eingabeUnstimmig
  /-- Das Geschäftsjahr beginnt vor dem 31. Dezember 2023: Das Gesetz gilt dafür nicht (§ 84 Abs 2). -/
  | ausserhalbAnwendung
  /-- Der Konzernabschluss ist nicht in Euro: Die Euro-Grenze braucht den Devisenkurs nach § 79a, den das Modell nicht kennt. -/
  | nichtEuro
  /-- Es gibt keine Vereinbarung nach § 58 Abs 4 Z 1: § 58 ist nicht anzuwenden, § 3 allein entscheidet. -/
  | keinZusammenschluss
  /-- Der Zusammenschluss liegt erst im geprüften Geschäftsjahr selbst (§ 58 Abs 2); das Modell rechnet es nicht. -/
  | imPruefjahr
  /-- Die Gruppe unterliegt der Mindeststeuer (mindestens zwei Jahre über der Grenze). -/
  | unterliegt
  /-- Die Gruppe unterliegt der Mindeststeuer nicht. -/
  | unterliegtNicht
  deriving DecidableEq, Repr

/-- Der Ausgang der Zählung nach § 3 Abs 1 für eine Liste von Geschäftsjahren. -/
def zaehlung (js : List Geschaeftsjahr) : Umsatzprobe :=
  if unterliegt js then .unterliegt else .unterliegtNicht

/-- Die Umsatzprobe für ein geprüftes Geschäftsjahr, das am Tag `beginn` beginnt: `vor` sind die Jahre vor dem Zusammenschluss (jedes mit
    den Umsätzen aller Gruppen, § 58 Abs 1 summiert sie), `abFusion` die Jahre der zusammengeschlossenen Gruppe, zusammen genau vier. Ist `vor`
    leer, liegt der Zusammenschluss vor dem Vierjahresfenster und § 58 ändert nichts; die Probe rechnet dann § 3 allein. Ein Jahr vor dem
    Zusammenschluss zählt, wenn die Summe der Konzernumsätze die (nach der Dauer angepasste) Grenze erreicht, auch wenn keine Gruppe sie allein erreicht.
    @key 20012474/p58/abs1
    @key 20012474/p58/abs4/z1
    @key 20012474/p3/abs1/satz1
    @key 20012474/p79a/abs1
    @key 20012474/p84/abs2 -/
def fusion (beginn : Datum) (gemeinsameKontrolle euroAbschluss : Bool)
    (vor : List Vorjahr) (abFusion : List Geschaeftsjahr) : Umsatzprobe :=
  if !beginn.gueltig then .eingabeUnstimmig
  else if beginn.lt ⟨2023,12,31⟩ then .ausserhalbAnwendung
  else if !euroAbschluss then .nichtEuro
  else if vor.length + abFusion.length != 4 || vor.any (fun x => x.monate == 0) ||
      abFusion.any (fun x => x.monate == 0) then .eingabeUnstimmig
  else match vor with
    | [] => zaehlung abFusion
    | v :: _ =>
      if !gemeinsameKontrolle then .keinZusammenschluss
      else if abFusion.isEmpty then .imPruefjahr
      else if v.gruppenCent.length < 2 || vor.any (fun x => x.gruppenCent.length != v.gruppenCent.length) then
        .eingabeUnstimmig
      else zaehlung ((vor.map fun x => ⟨x.gruppenCent.sum, x.monate⟩) ++ abFusion)

/-- **Normalfall ohne Vorjahre im Fenster:** Liegt der Zusammenschluss vor dem Vierjahresfenster (`vor` leer), ist die Probe die einfache
    Zählung nach § 3 über die vier Jahre der Gruppe, gleich ob eine gemeinsame Kontrolle angegeben ist. -/
theorem fusion_ohne_vorjahre (beginn : Datum) (k e : Bool) (abFusion : List Geschaeftsjahr)
    (hg : beginn.gueltig = true) (ha : beginn.lt ⟨2023,12,31⟩ = false) (he : e = true)
    (hl : abFusion.length = 4) (hm : abFusion.any (fun x => x.monate == 0) = false) :
    fusion beginn k e [] abFusion = zaehlung abFusion := by
  simp [fusion, hg, ha, he, hl, hm]

/-- **Eine Gruppe genügt:** Erreicht in einem Jahr schon eine einzelne Gruppe die Grenze, erreicht sie auch die Summe aller Gruppen
    (bei gleicher Dauer); die Summe nach § 58 Abs 1 ist nie schwächer als die Prüfung der einzelnen Gruppe. -/
theorem einzelgruppe_genuegt_summe (monate : Nat) (gs : List Nat) (g : Nat) (hg : g ∈ gs)
    (h : grenzeErreicht ⟨g, monate⟩ = true) :
    grenzeErreicht ⟨gs.sum, monate⟩ = true := by
  have hle : g ≤ gs.sum := by
    induction gs with
    | nil => simp at hg
    | cons a t ih =>
      simp only [List.sum_cons]
      rcases List.mem_cons.mp hg with rfl | ht
      · omega
      · have := ih ht; omega
  simp only [grenzeErreicht, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_left 12 hle)

private def beispielNormal : Vorjahr := ⟨12, [40000000000, 35000000000]⟩
private def beispielKurz : Vorjahr := ⟨6, [20000000000, 20000000000]⟩
private def beispielProbe (v : List Vorjahr) := fusion ⟨2026,1,1⟩ true true v (List.replicate 2 ⟨0,12⟩)

/-- Zwei Gruppen mit je weniger als 750 Millionen Euro Umsatz erreichen zusammen die Grenze (400 + 350 Millionen Euro im Jahr vor dem Zusammenschluss);
    im halben Jahr zählt die halbe Grenze (400 Millionen Euro gegen 375). Zählt ein zweites Jahr nicht, ist die Gruppe nicht betroffen. -/
example : beispielProbe [beispielNormal, beispielKurz] = .unterliegt ∧
    beispielProbe [beispielNormal, {beispielKurz with monate := 12}] = .unterliegtNicht ∧
    fusion ⟨2026,1,1⟩ true true [] (List.replicate 4 ⟨0,12⟩) = .unterliegtNicht ∧
    fusion ⟨2026,1,1⟩ true true [] (List.replicate 4 ⟨100000000000, 12⟩) = .unterliegt ∧
    fusion ⟨2026,1,1⟩ true true [beispielNormal, beispielKurz] [] = .eingabeUnstimmig ∧
    fusion ⟨2026,1,1⟩ true true [beispielNormal, beispielNormal, beispielNormal, beispielNormal] [] = .imPruefjahr ∧
    fusion ⟨2026,1,1⟩ false true [beispielNormal, beispielKurz] (List.replicate 2 ⟨0,12⟩) = .keinZusammenschluss ∧
    fusion ⟨2026,1,1⟩ true false [beispielNormal, beispielKurz] (List.replicate 2 ⟨0,12⟩) = .nichtEuro ∧
    fusion ⟨2023,12,30⟩ true true [beispielNormal, beispielKurz] (List.replicate 2 ⟨0,12⟩) = .ausserhalbAnwendung ∧
    fusion ⟨2023,12,31⟩ true true [beispielNormal, beispielKurz] (List.replicate 2 ⟨0,12⟩) = .unterliegt ∧
    fusion ⟨2026,2,30⟩ true true [beispielNormal, beispielKurz] (List.replicate 2 ⟨0,12⟩) = .eingabeUnstimmig ∧
    fusion ⟨2026,1,1⟩ true true [⟨12, [40000000000]⟩, ⟨12, [40000000000]⟩] (List.replicate 2 ⟨0,12⟩) = .eingabeUnstimmig ∧
    fusion ⟨2026,1,1⟩ true true [⟨0, [40000000000, 35000000000]⟩, beispielKurz] (List.replicate 2 ⟨0,12⟩) = .eingabeUnstimmig ∧
    fusion ⟨2026,1,1⟩ true true [beispielNormal, beispielKurz] [⟨0,12⟩, ⟨0,0⟩] = .eingabeUnstimmig ∧
    fusion ⟨2026,1,1⟩ true true [beispielNormal, ⟨6, [20000000000]⟩] (List.replicate 2 ⟨0,12⟩) = .eingabeUnstimmig ∧
    fusion ⟨2026,1,1⟩ true true [beispielNormal, ⟨1, [20000000000, 20000000000]⟩] (List.replicate 2 ⟨0,12⟩) = .unterliegt := by
  decide
end AustrianLawLean.Fusionsgrenze

namespace AustrianLawLean.KStG.KoerperschaftenUndGruppen
open AustrianLawLean AustrianLawLean.Grundlagen
/- KStG § 24 Abs. 4 Z 1–2, AktG § 7, FlexKapGG § 1 Abs. 2, GmbHG § 6,
   SE-VO Art. 4. Kalenderjahr ab 2024 ohne Gruppe. Je Quartal die
   Rechtsform zu Quartalsbeginn. Keine Minimumsteuer nach MinBestG. -/

/-- Die Lesart für die Flexible Kapitalgesellschaft (Lesart, keine Voreinstellung): § 24 Abs 4 Z 1 KStG nennt AktG, GmbHG und SE, nicht die FlexKapG. -/
inductive FlexKapGLesart where
  /-- FlexKapGG § 1 Abs 2: Das GmbHG gilt mangels abweichender Regelung, also das Mindeststammkapital nach GmbHG § 6. -/
  | wieGmbH
  /-- Die FlexKapG fällt nicht unter den Wortlaut von Z 1 und zahlt keine Mindeststeuer. -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- Die Rechtsform einer unbeschränkt steuerpflichtigen Körperschaft zu Beginn eines Kalendervierteljahres, soweit das Quartal voll besteht. -/
inductive Quartal where
  /-- Kein volles Kalendervierteljahr der unbeschränkten Steuerpflicht: keine Mindeststeuer. -/
  | nichtVoll
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  /-- Flexible Kapitalgesellschaft. -/
  | flexKapG
  /-- Aktiengesellschaft. -/
  | ag
  /-- Europäische Gesellschaft (SE) mit dem Mindestkapital von 120 000 Euro (Art 4 Abs 2 SE-VO). -/
  | se
  /-- Kreditinstitut oder Versicherungsunternehmen in der Rechtsform einer Kapitalgesellschaft (Z 2). -/
  | kreditOderVersicherung
  deriving DecidableEq, Repr

/-- Das Mindestkapital der SE in Cent (Art 4 Abs 2 SE-VO: 120 000 Euro). -/
def mindestkapitalSE : Nat := 12000000

open KStG.Koerperschaftsteuer in
/-- Die Mindeststeuer eines vollen Kalendervierteljahres in Cent: 5 % eines Viertels des Mindestkapitals (Z 1), für Kreditinstitute
    und Versicherungsunternehmen 1 363 Euro (Z 2), für ein nicht volles Quartal null.
    @key 10004569/p24/abs4/satz1
    @key 10004569/p24/abs4/z1/satz1
    @key 10004569/p24/abs4/z1/satz3
    @key 10004569/p24/abs4/z2/satz1
    @key 10002070/p7/t1
    @key 10001720/p6/abs1/satz2
    @key 20012473/p1/abs2 -/
def viertel (l : FlexKapGLesart) : Quartal → Nat
  | .nichtVoll => 0
  | .gmbh => mindeststeuerViertel
  | .flexKapG => match l with
    | .wieGmbH => mindeststeuerViertel
    | .ausgenommen => 0
  | .ag => AktG.Grundzuege.mindestGrundkapital / 4 * 5 / 100
  | .se => mindestkapitalSE / 4 * 5 / 100
  | .kreditOderVersicherung => mindestKredit

/-- Ergebnis der Mindeststeuer für ein Kalenderjahr. -/
inductive Mindeststeuer where
  /-- Das Kalenderjahr liegt vor 2024: Das Mindeststammkapital der GmbH war damals ein anderes (35 000 Euro von 2014 bis 2023); außerhalb des Modells. -/
  | ausserhalbModell
  /-- Die Mindeststeuer des Kalenderjahres in Cent. -/
  | cent (betrag : Nat)
  deriving DecidableEq, Repr

/-- Die Mindeststeuer für ein Kalenderjahr ab 2024: die Summe der vier Quartalsbeträge, jeweils nach der Rechtsform zu Beginn des
    Quartals. Ein Quartal, das nicht voll besteht, bringt nichts.
    @key 10004569/p24/abs4/z1/satz1 -/
def mindeststeuerJahr (l : FlexKapGLesart) (jahr : Nat) (q : Fin 4 → Quartal) : Mindeststeuer :=
  if jahr < 2024 then .ausserhalbModell
  else .cent (((List.finRange 4).map (fun i => viertel l (q i))).sum)

/-- Die Summe über die vier Quartale (Hilfssatz). -/
private theorem summe4 (f : Fin 4 → Nat) : ((List.finRange 4).map f).sum = f 0 + f 1 + f 2 + f 3 := by
  have : (List.finRange 4) = [0, 1, 2, 3] := by decide
  rw [this]; simp; omega

open KStG.Koerperschaftsteuer in
/-- **Ein volles Jahr als GmbH:** Besteht die GmbH vier volle Quartale, ist die Mindeststeuer des Kalenderjahres ab 2024 dieselbe wie die
    der Jahresabrechnung in `KStG.Koerperschaftsteuer.mindeststeuer` für vier Quartale: ein Modell, nicht zwei. -/
theorem volles_jahr_gmbh_wie_koerperschaftsteuer (l : FlexKapGLesart) (jahr : Nat) (h : 2024 ≤ jahr) :
    mindeststeuerJahr l jahr (fun _ => .gmbh) = .cent (mindeststeuer 4) := by
  have h' : ¬ jahr < 2024 := by omega
  simp only [mindeststeuerJahr, h', ite_false, summe4, mindeststeuer, viertel]
  congr 1

/-- **Rechtsformwechsel nach dem zweiten Quartal:** Bestand die Gesellschaft in den ersten zwei Quartalen in der Rechtsform `a` und
    ändert sich die Rechtsform danach auf `b`, ist die Mindeststeuer zweimal der Betrag von `a` und zweimal der von `b` (Satz 3: die
    Rechtsform zu Beginn des Quartals zählt). -/
theorem rechtsformwechsel_zaehlt_je_quartal (l : FlexKapGLesart) (jahr : Nat) (h : 2024 ≤ jahr) (a b : Quartal) :
    mindeststeuerJahr l jahr (fun i => if i.val < 2 then a else b) = .cent (2 * viertel l a + 2 * viertel l b) := by
  have h' : ¬ jahr < 2024 := by omega
  simp only [mindeststeuerJahr, h', ite_false, summe4]
  have e0 : (if (0 : Fin 4).val < 2 then a else b) = a := by simp
  have e1 : (if (1 : Fin 4).val < 2 then a else b) = a := by simp
  have e2 : (if (2 : Fin 4).val < 2 then a else b) = b := by simp
  have e3 : (if (3 : Fin 4).val < 2 then a else b) = b := by
    have : ¬ (3 : Fin 4).val < 2 := by decide
    simp [this]
  rw [e0, e1, e2, e3]
  congr 1
  omega

example : mindeststeuerJahr .wieGmbH 2026 (fun _ => .ag) = .cent 350000 ∧
    mindeststeuerJahr .wieGmbH 2026 (fun _ => .flexKapG) = .cent 50000 ∧
    mindeststeuerJahr .ausgenommen 2026 (fun _ => .flexKapG) = .cent 0 ∧
    mindeststeuerJahr .wieGmbH 2026 (fun _ => .se) = .cent 600000 ∧
    mindeststeuerJahr .wieGmbH 2026 (fun _ => .kreditOderVersicherung) = .cent 545200 ∧
    mindeststeuerJahr .wieGmbH 2026 (fun i => if i.val < 2 then .gmbh else .ag) = .cent 200000 ∧
    mindeststeuerJahr .wieGmbH 2026 (fun i => if i.val = 0 then .nichtVoll else .gmbh) = .cent 37500 ∧
    mindeststeuerJahr .wieGmbH 2026 (fun _ => .nichtVoll) = .cent 0 ∧
    mindeststeuerJahr .wieGmbH 2023 (fun _ => .gmbh) = .ausserhalbModell ∧
    mindeststeuerJahr .wieGmbH 2024 (fun _ => .gmbh) = .cent 50000 := by decide
end AustrianLawLean.KStG.KoerperschaftenUndGruppen
