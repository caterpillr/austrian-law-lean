import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Kulturförderungsgesetz 2001 (K-KulturFG): Kunst am Bau, Kulturgremium, Immunitätszusage

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Kulturförderungsgesetz 2001, Gesetzesnummer 20000113, Abruf vom 30. Dezember 2026
(Gesamtfassung). § 4 (`LKT40005421`, seit 2009-04-09), § 8 (`LKT40008801`, seit 2013-09-01),
§ 14 (`LKT40006726`, seit 2011-09-27), § 17 (`LKT40006729`, seit 2011-09-27). Vor dem jeweiligen Stichtag sagt das Modul nichts
(`nichtGeregelt`); die früheren Fassungen sind nicht verglichen.

Zitate (Wortlaut der Fassung oben):
* § 4 Abs 2 Satz 3: „Ein angemessener Teil – jedenfalls aber 1 v. H. - des Bauaufwandes ist für die künstlerische Ausgestaltung zu
  verwenden.“ Satz 4 erlaubt eine Umschichtung zwischen mehreren Hochbauvorhaben („abweichend vom vorstehend festgelegten
  Mindesthundertsatz“), wenn einzelne Vorhaben im kulturellen Sinn höher zu bewerten sind und trotzdem ein angemessener Teil für alle
  verwendet wird; vorher ist der Fachbeirat für Baukultur zu hören.
* § 4 Abs 5: Abs 2 gilt auch für öffentlichen Zwecken dienende Bauvorhaben von Unternehmungen mit mindestens 50 Prozent Landesbeteiligung
  oder die das Land betreibt, und von Fonds, Stiftungen, Anstalten und sonstigen Einrichtungen, die von Landesorganen oder von dazu bestellten
  Personen verwaltet werden.
* § 8 Abs 1: „Das Kulturgremium besteht aus 24, 32 oder 40 Mitgliedern, … Je ein Achtel der Mitglieder ist jeweils aus nachstehenden
  Fachbereichen zu bestellen: …“ (acht Fachbereiche).
* § 14 Abs 1: „Die Landesregierung darf auf schriftlichen und begründeten Antrag der Leitung einer öffentlichen Ausstellung dem
  Leihgeber die vorübergehende sachliche Immunität des Kulturgutes rechtsverbindlich zusagen, wenn a) ausländisches Kulturgut
  vorübergehend für eine öffentliche Ausstellung in Kärnten ausgeliehen werden soll und b) die Ausstellung im öffentlichen Interesse
  liegt und c) der Antragsteller eine mit Nachweisen versehene schriftliche Erklärung abgibt, …“
* § 14 Abs 2: Ein öffentliches Interesse besteht „insbesondere dann“, wenn das Kulturgut ein wichtiger Teil der Ausstellung ist und
  ohne Zusage nicht oder nur unter unverhältnismäßigen Kosten ausgestellt werden könnte.
* § 14 Abs 3: „Der Antrag gemäß Abs. 1 ist spätestens drei Monate vor der beabsichtigten Einfuhr des Kulturgutes zu stellen.“
* § 17: „Die Immunitätszusage ist für die im Zusammenhang mit der Ausstellung erforderliche Zeit, längstens jedoch für ein Jahr
  ab der Einfuhr, zu erteilen.“

Zählweise (Annahmen): „drei Monate vor“ ist der gleiche Tag im dritten Vormonat, und wenn dieser Tag dort fehlt, dessen letzter
Tag (`monateZurueck`). Für den Tag, der nur durch Überlauf entstünde (31. Mai zurück auf den 31. Februar), ist die Antwort offen
zwischen dem letzten Tag des Zielmonats und dem Überlauftag. „Ein Jahr ab der Einfuhr“ ist bis zum Tag vor dem Jahrestag sicher eingehalten; der Jahrestag selbst ist offen. Fällt der letzte Tag der
Antragsfrist auf einen freien Tag (`frei`), ist die Zeit seit dem vorangehenden Werktag offen (Lesart). Die Hemmung 2020 (COVID-19) ist
nicht gerechnet: Liegt das Fristende zwischen 22. März und 30. April 2020, ist ein späterer Antrag bis zur Einfuhr `offen`; nach der
Einfuhr ist er `nein` (nach ihr kommt jede Lesart zu spät).

## Befunde

* Eine Ausstellung mit einer Einfuhr am 1. Juni 2027 braucht den Antrag spätestens am 1. März 2027 (Beispiel `beispielEinfuhrJuni`).
  Bei einer Einfuhr am 31. Mai 2027 ist der Antrag bis 26. Februar 2027 rechtzeitig (der 28. Februar 2027 ist ein Sonntag, die
  Frist kann auf den Freitag zurückrücken; der 27. und 28. Februar sind also offen); für den 1. bis 3. März 2027 ist die Antwort offen (Beispiel `beispielEinfuhrEnde`).
* Die Zusage ist eine Befugnis („darf“), keine Pflicht (§ 14 Abs 4: kein Rechtsanspruch). `zusageMoeglich` sagt nur, dass die
  Voraussetzungen des Abs 1 erfüllt sind und der Antrag nach Abs 3 rechtzeitig war, nicht dass die Zusage erteilt wird.
* Die Wirkung der Zusage (zivil- und prozessrechtlich) richtet sich nach dem Bundesgesetz BGBl. I Nr. 133/2003 (§ 16 Abs 1). Das
  Modell gibt keine Aussage dazu; es prüft nur die Landesvoraussetzungen.
* Bei Kunst am Bau ist der Mindestbetrag nur in ganzen Cent genau bestimmt. Ist der Bauaufwand nicht durch 100 teilbar, sagt das
  Modell `unrundet` (das Gesetz rundet nicht).

## Nicht modelliert

* § 4 Abs 2 Satz 4 und Abs 3 (Zuordnung des Gesamtbetrags bei mehreren Hochbauvorhaben, Anhörung des Fachbeirats): Liegen die
  beiden Gründe der Umschichtung vor, sagt das Modell nur `umschichtbar`, nicht den Betrag je Vorhaben. Abs 2 Sätze 5 bis 7 (Architektenwettbewerb,
  Tiefbau): Sollvorschriften ohne Zahl.
* § 4 Abs 2 und Abs 5 bei Tiefbauten gleichgestellter Träger: Satz 1 und 3 sprechen von Hochbauvorhaben, Satz 7 sagt für
  Tiefbauten des Landes nur „ist anzustreben“, Abs 5 spricht allgemein von Bauvorhaben; ob er die Pflicht auf Tiefbauten erstreckt,
  ist offen (`offen`).
* § 4 Abs 4 (vom Land geförderte Bauvorhaben ohne privaten Wohnbau): Die Förderung ist an die Grundsätze des Abs 2 zu binden
  (`foerderbedingung`); was die Bedingung im Einzelnen verlangt, sagt das Modell nicht.
* § 5 bis § 7 (Förderungsantrag, Gutachtenpflichten, Preise): Einzelprüfung und Organisation; § 5 Abs 7 (Zusage über ein Kalenderjahr
  hinaus) ohne Frist.
* § 8 Abs 6 (eine Wiederbestellung), § 10 Abs 2 (Einberufung mindestens zweimal jährlich): Organisation; § 11 Abs 2 und 3 (Zahl der
  Preise): Organisation.
* § 15 (Schriftform mit den Worten ‚rechtsverbindliche Immunitätszusage‘) und § 18 (Auskunft über die Immunität): Formvorschriften und
  Auskunftsrecht, keine Frist.
* § 19 (Datenverarbeitung), § 20 (Sprache): nicht Gegenstand.

## Rechtsprechung

Keine Entscheidung zu den modellierten Paragraphen gefunden (Abfragen im RIS am 30. Dezember 2026: VwGH und LVwG nach dem Wort
Kulturförderungsgesetz, Treffer nur zu anderen Ländern; VwGH nach dem Wort Immunitätszusage und LVwG nach den Worten Kunst am Bau, keine
Treffer).

## Geltungsbeginn

Stichtage: § 4 ab 2009-04-09; § 8 ab 2013-09-01; §§ 14 und 17 ab 2011-09-27. Ein früheres Datum sagt das Modul nicht
(`nichtGeregelt`). Anl. 1 enthält Übergangsbestimmungen verschiedener Novellen (unter anderem späteres Inkrafttreten von
§ 8 Abs 1, § 10 Abs 2 und § 11 Abs 2, 3, 5 mit Beginn einer Gesetzgebungsperiode); sie werden nicht gerechnet.
-/

-- Modultabelle: § 4 Abs 2 (Kunst am Bau, 1 v. H.), § 8 Abs 1 (24, 32 oder 40 Mitglieder, je ein Achtel), § 14 und 17 (Immunitätszusage, Antragsfrist drei Monate, Dauer ein Jahr) | `kkfg_zusage_verspaetet`, `kunstAmBau_ein_prozent`

namespace AustrianLawLean.KKFG

open AustrianLawLean.Grundlagen

/-- Stichtag § 4 Abs 2 (Fassung seit 2009-04-09). -/
def gilt_ab_kunst : Datum := ⟨2009, 4, 9⟩

/-- Stichtag § 8 Abs 1 (Fassung seit 2013-09-01). -/
def gilt_ab_gremium : Datum := ⟨2013, 9, 1⟩

/-- Stichtag §§ 14 und 17 (Fassung seit 2011-09-27). -/
def gilt_ab_immunitaet : Datum := ⟨2011, 9, 27⟩

/-- Ergebnis der Kunst-am-Bau-Prüfung. -/
inductive KunstAmBau where
  | nichtGeregelt
  /-- Abs 2 gilt für das Vorhaben nicht. -/
  | nichtAnwendbar
  /-- Abs 4: Das Land bindet seine Förderung an die Grundsätze des Abs 2. -/
  | foerderbedingung
  /-- Mindestbetrag in Cent (1 v. H. des Bauaufwandes). -/
  | mindestens (cent : Nat)
  /-- Mehrere Hochbauvorhaben (Abs 2 Satz 4): Der Gesamtbetrag darf anders zugeordnet werden; der Betrag je Vorhaben ist offen. -/
  | umschichtbar
  /-- Offen: ob Abs 5 die Pflicht auch auf Tiefbauten gleichgestellter Träger erstreckt, oder ob die Gründe der Umschichtung vorliegen. -/
  | offen
  /-- Der Bauaufwand ist nicht in ganzen Cent durch 100 teilbar; das Gesetz rundet nicht. -/
  | unrundet
  deriving DecidableEq, Repr

/-- Wer das Vorhaben trägt. -/
inductive Traeger where
  | land
  /-- Gleichgestellt nach § 4 Abs 5. -/
  | gleichgestellt
  /-- Vom Land nur gefördert, kein privater Wohnbau (Abs 4). -/
  | nurGefoerdert
  | sonstige
  deriving DecidableEq, Repr

/-- Eingabe für ein Bauvorhaben. Tatsachen sind Pflichtfelder.
    @nicht-modelliert 20000113/p4@LKT40005421/abs1: Förderungsmaßnahmen (Wettbewerbe, Ankauf, Stipendien); Förderarten ohne Zahl.
    @nicht-modelliert 20000113/p4@LKT40005421/abs3: Anhörung des Fachbeirats zur Angemessenheit des Bauaufwandes; Verfahren ohne Zahl.
    @nicht-modelliert 20000113/p4@LKT40005421/abs4: Bindung der Förderung des Landes an Bauvorhaben an die Grundsätze des Abs 2 (offen, siehe Kopf).
    @nicht-modelliert 20000113/p4@LKT40005421/t1: Überschrift „Förderungsmaßnahmen“. -/
structure Hochbau where
  traeger : Traeger
  /-- Hochbau (Abs 2 Satz 1); bei Vorhaben des Landes erforderlich. -/
  hochbau : Bool
  /-- Mehrere solche Hochbauvorhaben in zeitlichem Zusammenhang (Abs 2 Satz 4). -/
  mehrereVorhaben : Bool
  /-- Einzelne der Hochbauvorhaben sind im kulturellen Sinn höher zu bewerten als andere (Abs 2 Satz 4; nur bei mehreren gelesen). -/
  hoeherBewertet : Wertung.Wertung
  /-- Trotz der Unterschreitung wird noch ein angemessener Teil für alle Vorhaben verwendet (Abs 2 Satz 4; nur bei mehreren gelesen). -/
  angemessenFuerAlle : Wertung.Wertung
  /-- Dient öffentlichen Zwecken (Abs 2 Satz 1). -/
  oeffentlichenZwecken : Bool
  /-- Bauaufwand in Cent. -/
  bauaufwandCent : Nat

/-- § 4 Abs 2 Satz 2 und Abs 5: Mindestbetrag für die künstlerische Ausgestaltung; 1 v. H. des Bauaufwandes, nur in ganzen Cent.
    @key 20000113/p4@LKT40005421/abs2/satz3
    @key 20000113/p4@LKT40005421/abs2/satz4
    @key 20000113/p4@LKT40005421/abs5
    @nicht-modelliert 20000113/p4@LKT40005421/abs2/satz1: Integrierte künstlerische Gestaltung; Pflicht ohne Zahl.
    @nicht-modelliert 20000113/p4@LKT40005421/abs2/satz2: Frühzeitiger Beginn der künstlerischen Einflussnahme; ohne Zahl.
    @nicht-modelliert 20000113/p4@LKT40005421/abs2/satz5: Anhörung des Fachbeirats vor der Umschichtung; Verfahren.
    @nicht-modelliert 20000113/p4@LKT40005421/abs2/satz6: Architektenwettbewerb („soll“); ohne Zahl.
    @nicht-modelliert 20000113/p4@LKT40005421/abs2/satz7: Tiefbauten („ist anzustreben“); ohne Zahl. -/
def kunstAmBau (h : Hochbau) (stichtag : Datum) : KunstAmBau :=
  if Datum.lt stichtag gilt_ab_kunst then .nichtGeregelt
  else if h.traeger = .nurGefoerdert then .foerderbedingung
  else if h.traeger = .sonstige || !h.oeffentlichenZwecken || (h.traeger = .land && !h.hochbau) then .nichtAnwendbar
  else if h.traeger = .gleichgestellt && !h.hochbau then .offen
  else
    let mindest : KunstAmBau :=
      if h.bauaufwandCent % 100 = 0 then .mindestens (h.bauaufwandCent / 100) else .unrundet
    if h.mehrereVorhaben then
      match Wertung.Wertung.und h.hoeherBewertet h.angemessenFuerAlle with
      | .ja => .umschichtbar
      | .nein => mindest
      | .offen => .offen
    else mindest

/-- § 8 Abs 1: Je ein Achtel der Mitglieder des Kulturgremiums gehört jedem der acht Fachbereiche an. Zulässige Größen 24, 32 und 40.
    Ergebnis: Zahl je Fachbereich, `none` bei anderer Größe oder vor dem Stichtag.
    @key 20000113/p8@LKT40008801/abs1
    @nicht-modelliert 20000113/p8@LKT40008801/abs2: Einladung zur Bewerbung für das Kulturgremium; Verfahren ohne Zahl.
    @nicht-modelliert 20000113/p8@LKT40008801/abs3: Auswahl und Ausgewogenheit der Bestellung; Ermessen.
    @nicht-modelliert 20000113/p8@LKT40008801/abs4: Zustimmung des Betroffenen und Unparteilichkeit; keine Frist.
    @nicht-modelliert 20000113/p8@LKT40008801/abs5: Nachbestellung bei Ausscheiden; Verfahren.
    @nicht-modelliert 20000113/p8@LKT40008801/abs6: Wiederbestellung nur einmal; Grenze der Amtszeit, ohne Rechtsfolge im Modell.
    @nicht-modelliert 20000113/p8@LKT40008801/abs7: Ersatzmitglied; Organisation.
    @nicht-modelliert 20000113/p8@LKT40008801/abs8: Kundmachung der Namen; Publizität.
    @nicht-modelliert 20000113/p8@LKT40008801/abs9: Ehrenamt, Reisekostenvergütung und Sitzungsgeld; Verordnung.
    @nicht-modelliert 20000113/p8@LKT40008801/abs10: Weiterführung des Amtes nach Ablauf der Funktionsperiode. -/
def jeFachbereich (gremium : Nat) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag gilt_ab_gremium then none
  else if gremium = 24 ∨ gremium = 32 ∨ gremium = 40 then some (gremium / 8)
  else none

/-- Eingaben nach § 14 Abs 1 und 2. Tatsachen sind Pflichtfelder; das öffentliche Interesse ist eine Wertung ohne Voreinstellung.
    @nicht-modelliert 20000113/p14@LKT40006726/abs2: Beispiele für das öffentliche Interesse („insbesondere“); als Wertung eingegeben, nicht abgeleitet.
    @nicht-modelliert 20000113/p14@LKT40006726/abs4: Kein Rechtsanspruch; die Zusage bleibt eine Befugnis, im Modell nur als Auslegung von `zusageMoeglich` genannt. -/
structure Immunitaet where
  /-- Lit a: ausländisches Kulturgut, vorübergehend für eine öffentliche Ausstellung in Kärnten. -/
  auslaendischesKulturgut : Bool
  /-- Lit b: öffentliches Interesse (Abs 2 nennt Beispiele, ohne abschließend zu sein). Wertung, keine Voreinstellung. -/
  oeffentlichesInteresse : Wertung.Wertung
  /-- Lit c: schriftliche Erklärung mit Nachweisen über fehlende Rückgabegründe Dritter. -/
  erklaerungMitNachweisen : Bool
  /-- Abs 1 Eingangssatz: schriftlicher und begründeter Antrag der Leitung der Ausstellung. -/
  schriftlichBegruendetBeantragt : Bool
  /-- § 13 Abs 2: Ausstellung der Bundesmuseen fällt nicht unter diesen Abschnitt. -/
  bundesmuseum : Bool
  /-- § 14 Abs 3: Tag der beabsichtigten Einfuhr. -/
  einfuhr : Datum
  /-- § 14 Abs 3: Tag, an dem der Antrag gestellt wurde. -/
  antragsTag : Datum

/-- Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag oder 24. Dezember (Lesart wie § 33 Abs 2 AVG). -/
def frei (d : Datum) : Bool :=
  decide (5 ≤ Datum.wochentag d) || ARG.Feiertage.istFeiertag d || Fristende.istKarfreitag d.toTag || Fristende.istHeiligerAbend d.toTag

/-- Der letzte Tag bis `d`, der nicht frei ist (höchstens `n` Schritte zurück). -/
def vorWerktag (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => if frei d then vorWerktag (Datum.vortag d) n else d

/-- § 14 Abs 3: Der Antrag ist spätestens drei Monate vor der Einfuhr zu stellen. Ergebnis `ja`, wenn der Antrag am Tag `antrag`
    rechtzeitig ist. Zählweise im Kopf: bei Überlauf ist der Bereich zwischen letztem Tag des Zielmonats und dem Überlauftag offen; fällt die Frist auf einen freien Tag, ist der Bereich seit dem vorangehenden Werktag offen (Verschiebung nicht gesetzlich geregelt).
    @key 20000113/p14@LKT40006726/abs3 -/
def antragRechtzeitig (einfuhr antrag : Datum) : Wertung.Wertung :=
  let c := DatumZurueck.monateZurueck einfuhr 3
  let werktag := vorWerktag c 6
  if Datum.lt einfuhr gilt_ab_immunitaet then .offen
  else if Datum.le antrag c then
    -- Fällt die Frist auf einen freien Tag, kann sie auf den Werktag davor zurückrücken (Lesart: offen)
    if Datum.lt werktag antrag then .offen else .ja
  -- COVID-19-Hemmung (2020-03-22 bis 2020-04-30, nicht gesondert geprüft): Frist nicht als versäumt werten.
  else if Datum.le ⟨2020, 3, 22⟩ c && Datum.le c ⟨2020, 4, 30⟩ then
    (if Datum.le antrag einfuhr then .offen else .nein)
  else
    let erster : Datum := ⟨c.jahr, c.monat, 1⟩
    let ueberlauf := Datum.plusTage erster (einfuhr.tag - 1)
    if Datum.le antrag ueberlauf then .offen else .nein

/-- § 14 Abs 1 und 3: Voraussetzungen der Immunitätszusage samt rechtzeitigem Antrag. `ja`: die Landesregierung darf zusagen
    (Befugnis, keine Pflicht, Abs 4). `nein`: ein Tatbestandsmerkmal fehlt, der Antrag ist zu spät oder der Abschnitt gilt nicht.
    @key 20000113/p14@LKT40006726/abs1 -/
def zusageMoeglich (i : Immunitaet) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab_immunitaet then .offen
  else if i.bundesmuseum then .nein
  else if i.auslaendischesKulturgut && i.erklaerungMitNachweisen && i.schriftlichBegruendetBeantragt then
    Wertung.Wertung.und i.oeffentlichesInteresse (antragRechtzeitig i.einfuhr i.antragsTag)
  else .nein

/-- § 17: Die Immunitätszusage gilt längstens für ein Jahr ab der Einfuhr; Zählweise: bis zum Tag vor dem Jahrestag `ja`, am Jahrestag `offen`.
    `ja`, wenn das Ende der Zusage nicht später liegt. Die Zusage kann kürzer sein (erforderliche Zeit).
    @key 20000113/p17@LKT40006729/t1/satz1
    @nicht-modelliert 20000113/p17@LKT40006729/t1/satz2: Abstimmung der Zeit mit einem anderen Museum; keine Frist, Organisation. -/
def dauerInnerhalbEinesJahres (einfuhr ende : Datum) : Wertung.Wertung :=
  let j := Datum.plusJahre einfuhr 1
  if Datum.lt einfuhr gilt_ab_immunitaet then .offen
  else if Datum.le ende (Datum.vortag j) then .ja
  else if Datum.le ende j then .offen
  else .nein

/-! ## Beispiele und Sätze -/

/-- Beispiel: Ausstellungshalle, vom Land errichtet, 2.000.000 Euro Bauaufwand (200.000.000 Cent). -/
def beispielHochbau : Hochbau :=
  { traeger := .land, hochbau := true, mehrereVorhaben := false, hoeherBewertet := .nein, angemessenFuerAlle := .nein, oeffentlichenZwecken := true, bauaufwandCent := 200000000 }

example : kunstAmBau beispielHochbau ⟨2026, 12, 30⟩ = .mindestens 2000000 := by decide +kernel
example : kunstAmBau { beispielHochbau with bauaufwandCent := 12345 } ⟨2026, 12, 30⟩ = .unrundet := by decide +kernel
example : kunstAmBau { beispielHochbau with oeffentlichenZwecken := false } ⟨2026, 12, 30⟩ = .nichtAnwendbar := by decide +kernel
example : kunstAmBau { beispielHochbau with mehrereVorhaben := true, hoeherBewertet := .ja, angemessenFuerAlle := .ja } ⟨2026, 12, 30⟩ = .umschichtbar := by decide +kernel
example : kunstAmBau { beispielHochbau with mehrereVorhaben := true } ⟨2026, 12, 30⟩ = .mindestens 2000000 := by decide +kernel
example : kunstAmBau { beispielHochbau with mehrereVorhaben := true, hoeherBewertet := .ja, angemessenFuerAlle := .offen } ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : kunstAmBau { beispielHochbau with traeger := .gleichgestellt, hochbau := false } ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : kunstAmBau { beispielHochbau with traeger := .gleichgestellt } ⟨2026, 12, 30⟩ = .mindestens 2000000 := by decide +kernel
example : kunstAmBau { beispielHochbau with traeger := .sonstige } ⟨2026, 12, 30⟩ = .nichtAnwendbar := by decide +kernel
example : kunstAmBau beispielHochbau ⟨2009, 4, 8⟩ = .nichtGeregelt := by decide +kernel
example : kunstAmBau { beispielHochbau with traeger := .nurGefoerdert } ⟨2026, 12, 30⟩ = .foerderbedingung := by decide +kernel
example : kunstAmBau { beispielHochbau with hochbau := false } ⟨2026, 12, 30⟩ = .nichtAnwendbar := by decide +kernel
example : antragRechtzeitig ⟨2027, 4, 1⟩ ⟨2026, 12, 31⟩ = .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = .offen := by decide +kernel
example : jeFachbereich 32 ⟨2026, 12, 30⟩ = some 4 := by decide +kernel
example : jeFachbereich 30 ⟨2026, 12, 30⟩ = none := by decide +kernel

/-- Beispiel: vollständige Voraussetzungen, öffentliches Interesse bejaht. -/
def beispielImmunitaet : Immunitaet :=
  { auslaendischesKulturgut := true, oeffentlichesInteresse := .ja, erklaerungMitNachweisen := true,
    schriftlichBegruendetBeantragt := true, bundesmuseum := false, einfuhr := ⟨2027, 6, 1⟩, antragsTag := ⟨2027, 3, 1⟩ }

example : zusageMoeglich beispielImmunitaet ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with erklaerungMitNachweisen := false } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with oeffentlichesInteresse := .offen } ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with bundesmuseum := true } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
/-- Ein Antrag nach Ablauf der drei Monate trägt keine Zusage. -/
theorem kkfg_zusage_verspaetet : zusageMoeglich { beispielImmunitaet with antragsTag := ⟨2027, 3, 2⟩ } ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

example : zusageMoeglich { beispielImmunitaet with auslaendischesKulturgut := false } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with schriftlichBegruendetBeantragt := false } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : zusageMoeglich beispielImmunitaet ⟨2011, 9, 26⟩ = .offen := by decide +kernel

/-- Beispiel: Einfuhr am 1. Juni 2027. Der Antrag ist bis 1. März 2027 rechtzeitig. -/
def beispielEinfuhrJuni : Datum := ⟨2027, 6, 1⟩

example : antragRechtzeitig beispielEinfuhrJuni ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : antragRechtzeitig beispielEinfuhrJuni ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- Beispiel: Einfuhr am 31. Mai 2027. Der dritte Vormonat hat keinen 31. Tag. -/
def beispielEinfuhrEnde : Datum := ⟨2027, 5, 31⟩

example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 2, 26⟩ = .ja := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 2, 27⟩ = .offen := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 3, 1⟩ = .offen := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 3, 4⟩ = .nein := by decide +kernel
example : antragRechtzeitig ⟨2020, 6, 1⟩ ⟨2020, 3, 5⟩ = .nein := by decide +kernel
example : antragRechtzeitig ⟨2020, 6, 22⟩ ⟨2020, 3, 23⟩ = .offen := by decide +kernel
example : antragRechtzeitig ⟨2020, 6, 22⟩ ⟨2020, 6, 22⟩ = .offen := by decide +kernel
example : antragRechtzeitig ⟨2020, 6, 22⟩ ⟨2020, 6, 23⟩ = .nein := by decide +kernel
example : antragRechtzeitig ⟨2010, 6, 1⟩ ⟨2010, 1, 1⟩ = .offen := by decide +kernel

example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-- Jeder vom Modell genannte Mindestbetrag ist genau ein Hundertstel des Bauaufwandes (§ 4 Abs 2 Satz 3). -/
theorem kunstAmBau_ein_prozent (h : Hochbau) (s : Datum) (c : Nat) (e : kunstAmBau h s = .mindestens c) :
    c * 100 = h.bauaufwandCent := by
  unfold kunstAmBau at e
  repeat' split at e
  all_goals first | (injection e with e; omega) | cases e

-- Am ersten Tag der Fassungen wird schon gerechnet.
example : kunstAmBau beispielHochbau gilt_ab_kunst = .mindestens 2000000 ∧ zusageMoeglich beispielImmunitaet gilt_ab_immunitaet = .ja ∧
    antragRechtzeitig gilt_ab_immunitaet ⟨2011, 6, 1⟩ = .ja := by decide +kernel
-- Frühjahr 2020: Fristende 22. März und 30. April liegen im Fenster, 21. März und 1. Mai nicht.
example : antragRechtzeitig ⟨2020, 6, 22⟩ ⟨2020, 4, 1⟩ = .offen ∧ antragRechtzeitig ⟨2020, 6, 21⟩ ⟨2020, 4, 1⟩ = .nein ∧
    antragRechtzeitig ⟨2020, 7, 30⟩ ⟨2020, 5, 5⟩ = .offen ∧ antragRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 5, 2⟩ = .nein := by decide +kernel
-- Überlauf: Drei Monate vor dem 31. Mai 2027 gibt es keinen 31. Februar; bis zum 3. März bleibt es offen.
example : antragRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 3, 3⟩ = .offen ∧ antragRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 3, 4⟩ = .nein := by
  decide +kernel

end AustrianLawLean.KKFG
