import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Kulturförderungsgesetz 2001 (K-KulturFG): Kunst am Bau, Kulturgremium, Immunitätszusage

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Kulturförderungsgesetz 2001, Gesetzesnummer 20000113, Abruf vom 30. Dezember 2026
(Ganztext). § 4 (`LKT40005421`, seit 2009-04-09), § 8 (`LKT40008801`, seit 2013-09-01),
§ 14 (`LKT40006726`, seit 2011-09-27), § 17 (`LKT40006729`, seit 2011-09-27). Vor dem jeweiligen Stichtag sagt das Modul nichts
(`nichtGeregelt`); die früheren Fassungen sind nicht verglichen.

Zitate (Wortlaut der Fassung oben):
* § 4 Abs 2 Satz 3: „Ein angemessener Teil – jedenfalls aber 1 v. H. - des Bauaufwandes ist für die künstlerische Ausgestaltung zu
  verwenden.“ Satz 4 erlaubt eine Umschichtung zwischen mehreren Hochbauvorhaben („abweichend vom vorstehend festgelegten
  Mindesthundertsatz“), wenn einzelne Vorhaben im kulturellen Sinn höher zu bewerten sind und trotzdem ein angemessener Teil für alle
  verwendet wird; vorher ist der Fachbeirat für Baukultur zu hören.
* § 4 Abs 5: Abs 2 gilt auch für Bauvorhaben von Unternehmungen mit mindestens 50 Prozent Landesbeteiligung und von Fonds, Stiftungen
  und Anstalten unter Landesverwaltung.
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
zwischen dem letzten Tag des Zielmonats und dem Überlauftag. Fällt ein Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder
24. Dezember, sagt der Text nichts zur Verschiebung: offen zwischen dem vorangehenden und dem folgenden Werktag
(`Grundlagen.Fristende`, Tage wie in § 33 Abs 2 AVG, als Lesart). „Ein Jahr ab der Einfuhr“ endet am Tag vor dem Jahrestag der Einfuhr.

## Befunde

* Eine Ausstellung mit einer Einfuhr am 1. Juni 2027 braucht den Antrag spätestens am 1. März 2027 (Beispiel `beispielEinfuhrJuni`).
  Bei einer Einfuhr am 31. Mai 2027 ist der Antrag bis 26. Februar 2027 rechtzeitig; danach bis 3. März 2027 ist die Antwort
  offen (der 28. Februar ist ein Sonntag und der 31. Februar fehlt; Beispiel `beispielEinfuhrEnde`).
* Die Zusage ist eine Befugnis („darf“), keine Pflicht (§ 14 Abs 4: kein Rechtsanspruch). `zusageMoeglich` sagt nur, dass die
  Voraussetzungen des Abs 1 erfüllt sind, nicht dass die Zusage erteilt wird. Die Antragsfrist des Abs 3 ist gesondert zu
  prüfen (`antragRechtzeitig`): `ja` sagt nichts darüber, ob der Antrag rechtzeitig war.
* Die Wirkung der Zusage (zivil- und prozessrechtlich) richtet sich nach dem Bundesgesetz BGBl. I Nr. 133/2003 (§ 16 Abs 1). Das
  Modell gibt keine Aussage dazu; es prüft nur die Landesvoraussetzungen.
* Bei Kunst am Bau ist „jedenfalls aber 1 v. H.“ eine Untergrenze: In ganzen Cent ist sie der aufgerundete hundertste Teil.
* Bei mehreren Hochbauvorhaben in zeitlichem Zusammenhang darf der Satz bei einzelnen Vorhaben unterschritten werden (Abs 2
  Satz 4); das Modell antwortet dort `umschichtungOffen`, weil die Bewertung der Vorhaben nicht eingegeben wird.

## Nicht modelliert

* § 4 Abs 2 Satz 4 und Abs 3 (Voraussetzungen der Umschichtung: höhere kulturelle Bewertung, angemessener Teil für alle, Anhörung
  des Fachbeirats für Baukultur): nur der offene Ausgang `umschichtungOffen`. Abs 2 Sätze 2 und 5 bis 7 (früher Beginn,
  Fachbeirat, Architektenwettbewerb, Tiefbau): Verfahren und Ermessen.
* § 4 Abs 4: Das Land hat die Förderung an die Grundsätze des Abs 2 zu binden (`foerderbindung`); den Inhalt der Förderbedingung
  und den Betrag für das geförderte Vorhaben rechnet das Modell nicht.
* § 5 (Antrag bei Stipendien und Beiträgen nach Abs 1, „darf nur“-Voraussetzungen und Höchstmaß nach Abs 2 bis 4, Bindung an
  Rückzahlung nach Abs 5) enthält Regeln mit Rechtsfolge, die nicht modelliert sind; § 7 (Gutachtenpflichten), Preise.
* § 8 Abs 6 (eine Wiederbestellung), § 10 Abs 2 (Einberufung mindestens zweimal jährlich), § 10 Abs 6 und 7 (Beschlussfähigkeit und
  Mehrheiten von Kulturgremium und Fachbeirat, Geschäftsordnung mit zwei Dritteln): nicht modelliert.
* § 11 Abs 2 und 3 (welche Preise vergeben werden und wie viele Förderungspreise je Fachbereich): nicht modelliert.
* § 15 (Schriftform mit den Worten ‚rechtsverbindliche Immunitätszusage‘) und § 18 (Auskunft über die Immunität): Formvorschriften und
  Auskunftsrecht, keine Frist.
* § 19 (Datenverarbeitung), § 20 (Sprache): nicht Gegenstand.

## Rechtsprechung

Abgefragt am 30. Dezember 2026, Suchworte in Rechtssätzen und Entscheidungstexten: VwGH „Immunitätszusage“ keine Treffer; LVwG
„Kunst am Bau“ keine Treffer (LVwG ab 2014). VwGH „Kulturförderungsgesetz“ 2 Treffer: Ra 2026/09/0039 (Vorarlberg,
Informationsfreiheit) und 2006/12/0061 (nach den Schlagworten Tirol, Dienstrecht; nicht gelesen). LVwG „Kulturförderungsgesetz“
2 Treffer, beide Vorarlberg. VwGH „Leihgaben“ 5 Treffer, gelesen nur 2009/09/0035 (Denkmalschutzgesetz, nicht einschlägig).
Justiz und VfGH wurden zu diesem Gesetz nicht abgefragt, ebenso wenig einzelne Paragraphen.

## Geltungsbeginn

Stichtage: § 4 ab 2009-04-09; § 8 ab 2013-09-01; §§ 14 und 17 ab 2011-09-27. Ein früheres Datum sagt das Modul nicht
(`nichtGeregelt`). Das Inkrafttreten des Gesetzes selbst: 1. Monatserster nach der Kundmachung (Anl. 1), einzelne Bestimmungen
(§ 8 Abs 1, § 10 Abs 2, § 11 Abs 2, 3, 5) am Tag des Beginns der nächsten Gesetzgebungsperiode (Anl. 1 Abs 2).
-/

-- Modultabelle: § 4 Abs 2 (Kunst am Bau, 1 v. H.), § 8 Abs 1 (24, 32 oder 40 Mitglieder, je ein Achtel), § 14 und 17 (Immunitätszusage, Antragsfrist drei Monate, Dauer ein Jahr) | `beispielEinfuhrJuni`, `beispielEinfuhrEnde`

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
  /-- Kein Hochbau im Sinne des Abs 2 oder 5 (Eingabe). -/
  | nichtAnwendbar
  /-- Mindestbetrag in ganzen Cent für dieses Bauvorhaben (1 v. H. des Bauaufwandes, aufgerundet). -/
  | mindestens (cent : Nat)
  /-- Mehrere Vorhaben in zeitlichem Zusammenhang: der Gesamtbetrag darf abweichend vom Satz zugeordnet werden (Abs 2 Satz 4),
      wenn die Voraussetzungen vorliegen. Der Betrag je Vorhaben ist offen. -/
  | umschichtungOffen
  /-- Vom Land gefördert (nicht privater Wohnbau): Die Förderung ist an die Grundsätze des Abs 2 zu binden (Abs 4). -/
  | foerderbindung
  deriving DecidableEq, Repr

/-- Eingabe für einen Hochbau. Tatsachen sind Pflichtfelder.
    @nicht-modelliert 20000113/p4/abs1: Förderungsmaßnahmen (Wettbewerbe, Ankauf, Stipendien); Förderarten ohne Zahl.
    @nicht-modelliert 20000113/p4/abs3: Anhörung des Fachbeirats zur Angemessenheit des Bauaufwandes; Verfahren ohne Zahl.
    @nicht-modelliert 20000113/p4/t1: Überschrift „Förderungsmaßnahmen“. -/
structure Hochbau where
  /-- Vom Land errichtet oder nach § 4 Abs 5 gleichgestellt (Landesbeteiligung 50 Prozent, Fonds, Stiftungen unter Landesverwaltung). -/
  vomLandOderGleichgestellt : Bool
  /-- Dient öffentlichen Zwecken (Abs 2 Satz 1). -/
  oeffentlichenZwecken : Bool
  /-- Mehrere solche Hochbauvorhaben sollen in zeitlichem Zusammenhang errichtet werden (Abs 2 Satz 4). -/
  mehrereVorhabenImZusammenhang : Bool
  /-- Vom Land gefördertes Bauvorhaben, das nicht privater Wohnbau ist (Abs 4). -/
  gefoerdertOhnePrivatenWohnbau : Bool
  /-- Bauaufwand in Cent. -/
  bauaufwandCent : Nat

/-- § 4 Abs 2 Sätze 1, 3 und 4, Abs 4 und Abs 5: Mindestbetrag für die künstlerische Ausgestaltung. Gleichgestellt (Abs 5) sind
    Unternehmungen, an denen das Land mit mindestens 50 Prozent beteiligt ist oder die das Land betreibt, sowie Fonds, Stiftungen,
    Anstalten und sonstige Einrichtungen, die von Landesorganen oder von ihnen bestellten Personen verwaltet werden.
    @key 20000113/p4/abs2/satz1
    @key 20000113/p4/abs2/satz3
    @key 20000113/p4/abs2/satz4
    @key 20000113/p4/abs4
    @key 20000113/p4/abs5
    @nicht-modelliert 20000113/p4/abs2/satz2: Früher Beginn der künstlerischen Einflussnahme; ohne Zahl.
    @nicht-modelliert 20000113/p4/abs2/satz5-7: Anhörung des Fachbeirats, Architektenwettbewerb, Tiefbauten; Verfahren und Ermessen. -/
def kunstAmBau (h : Hochbau) (stichtag : Datum) : KunstAmBau :=
  if Datum.lt stichtag gilt_ab_kunst then .nichtGeregelt
  else if h.vomLandOderGleichgestellt && h.oeffentlichenZwecken then
    if h.mehrereVorhabenImZusammenhang then .umschichtungOffen
    else .mindestens ((h.bauaufwandCent + 99) / 100)
  else if h.gefoerdertOhnePrivatenWohnbau then .foerderbindung
  else .nichtAnwendbar

/-- § 8 Abs 1: Je ein Achtel der Mitglieder des Kulturgremiums gehört jedem der acht Fachbereiche an. Zulässige Größen 24, 32 und 40.
    Ergebnis: Zahl je Fachbereich, `none` bei anderer Größe oder vor dem Stichtag.
    @key 20000113/p8/abs1
    @nicht-modelliert 20000113/p8/abs2: Einladung zur Bewerbung für das Kulturgremium; Verfahren ohne Zahl.
    @nicht-modelliert 20000113/p8/abs3: Auswahl und Ausgewogenheit der Bestellung; Ermessen.
    @nicht-modelliert 20000113/p8/abs4: Zustimmung des Betroffenen und Unparteilichkeit; keine Frist.
    @nicht-modelliert 20000113/p8/abs5: Nachbestellung bei Ausscheiden; Verfahren.
    @nicht-modelliert 20000113/p8/abs6: Wiederbestellung nur einmal; Grenze der Amtszeit, ohne Rechtsfolge im Modell.
    @nicht-modelliert 20000113/p8/abs7: Ersatzmitglied; Organisation.
    @nicht-modelliert 20000113/p8/abs8: Kundmachung der Namen; Publizität.
    @nicht-modelliert 20000113/p8/abs9: Ehrenamt, Reisekostenvergütung und Sitzungsgeld; Verordnung.
    @nicht-modelliert 20000113/p8/abs10: Weiterführung des Amtes nach Ablauf der Funktionsperiode. -/
def jeFachbereich (gremium : Nat) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag gilt_ab_gremium then none
  else if gremium = 24 ∨ gremium = 32 ∨ gremium = 40 then some (gremium / 8)
  else none

/-- Eingaben nach § 14 Abs 1 und 2. Tatsachen sind Pflichtfelder; das öffentliche Interesse ist eine Wertung ohne Voreinstellung.
    @nicht-modelliert 20000113/p14/abs2: Beispiele für das öffentliche Interesse („insbesondere“); als Wertung eingegeben, nicht abgeleitet.
    @nicht-modelliert 20000113/p14/abs4: Kein Rechtsanspruch; die Zusage bleibt eine Befugnis, im Modell nur als Auslegung von `zusageMoeglich` genannt. -/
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

/-- § 14 Abs 1: Voraussetzungen der Immunitätszusage. `ja`: die Landesregierung darf zusagen (Befugnis, keine Pflicht, Abs 4).
    `nein`: ein Tatbestandsmerkmal fehlt oder der Abschnitt gilt nicht.
    @key 20000113/p14/abs1 -/
def zusageMoeglich (i : Immunitaet) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab_immunitaet then .offen
  else if i.bundesmuseum then .nein
  else if i.auslaendischesKulturgut && i.erklaerungMitNachweisen && i.schriftlichBegruendetBeantragt then i.oeffentlichesInteresse
  else .nein

/-- § 14 Abs 3: Der Antrag ist spätestens drei Monate vor der Einfuhr zu stellen. Ergebnis `ja`, wenn der Antrag am Tag `antrag`
    rechtzeitig ist. Zählweise im Kopf: `ja` bis zum vorangehenden Werktag, `nein` nach dem folgenden Werktag des Überlauftags,
    dazwischen `offen`.
    @key 20000113/p14/abs3 -/
def antragRechtzeitig (einfuhr antrag : Datum) : Wertung.Wertung :=
  let c := DatumZurueck.monateZurueck einfuhr 3
  let erster : Datum := ⟨c.jahr, c.monat, 1⟩
  let ueberlauf := Datum.plusTage erster (einfuhr.tag - 1)
  let frueh := (Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) c.toTag).frueh
  let spaet := (Fristende.fristendeAvg33 ueberlauf).toTag
  if Datum.lt einfuhr gilt_ab_immunitaet then .offen
  else if Datum.lt antrag ⟨2000, 1, 1⟩ then .offen
  -- COVID-19-Hemmung (2020-03-22 bis 2020-04-30, nicht gesondert geprüft): Frist nicht als versäumt werten.
  else if antrag.toTag > frueh && Datum.le ⟨2020, 3, 22⟩ c && Datum.le c ⟨2020, 4, 30⟩ then .offen
  else (Fristende.Ende.aus frueh spaet).rechtzeitig antrag.toTag

/-- § 17: Die Immunitätszusage gilt längstens für ein Jahr ab der Einfuhr; Zählweise: letzter Tag ist der Tag vor dem Jahrestag.
    `ja`, wenn das Ende der Zusage nicht später liegt. Die Zusage kann kürzer sein (erforderliche Zeit).
    @key 20000113/p17/t1/satz1
    @nicht-modelliert 20000113/p17/t1/satz2: Abstimmung der Zeit mit einem anderen Museum; keine Frist, Organisation. -/
def dauerInnerhalbEinesJahres (einfuhr ende : Datum) : Wertung.Wertung :=
  let j := Datum.plusJahre einfuhr 1
  if Datum.lt einfuhr gilt_ab_immunitaet then .offen
  else if Datum.le ende (Datum.vortag j) then .ja
  else if Datum.le ende j then .offen
  else .nein

/-! ## Beispiele und Sätze -/

/-- Beispiel: Ausstellungshalle, vom Land errichtet, 2.000.000 Euro Bauaufwand (200.000.000 Cent). -/
def beispielHochbau : Hochbau :=
  { vomLandOderGleichgestellt := true, oeffentlichenZwecken := true, mehrereVorhabenImZusammenhang := false,
    gefoerdertOhnePrivatenWohnbau := false, bauaufwandCent := 200000000 }

example : kunstAmBau beispielHochbau ⟨2026, 12, 30⟩ = .mindestens 2000000 := by decide +kernel
example : kunstAmBau { beispielHochbau with bauaufwandCent := 12345 } ⟨2026, 12, 30⟩ = .mindestens 124 := by decide +kernel
example : kunstAmBau { beispielHochbau with mehrereVorhabenImZusammenhang := true } ⟨2026, 12, 30⟩ = .umschichtungOffen := by
  decide +kernel
example : kunstAmBau { beispielHochbau with vomLandOderGleichgestellt := false, gefoerdertOhnePrivatenWohnbau := true }
    ⟨2026, 12, 30⟩ = .foerderbindung := by decide +kernel
example : kunstAmBau { beispielHochbau with oeffentlichenZwecken := false } ⟨2026, 12, 30⟩ = .nichtAnwendbar := by decide +kernel
example : jeFachbereich 32 ⟨2026, 12, 30⟩ = some 4 := by decide +kernel
example : jeFachbereich 30 ⟨2026, 12, 30⟩ = none := by decide +kernel

/-- Beispiel: vollständige Voraussetzungen, öffentliches Interesse bejaht. -/
def beispielImmunitaet : Immunitaet :=
  { auslaendischesKulturgut := true, oeffentlichesInteresse := .ja, erklaerungMitNachweisen := true,
    schriftlichBegruendetBeantragt := true, bundesmuseum := false }

example : zusageMoeglich beispielImmunitaet ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with erklaerungMitNachweisen := false } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with oeffentlichesInteresse := .offen } ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : zusageMoeglich { beispielImmunitaet with bundesmuseum := true } ⟨2026, 12, 30⟩ = .nein := by decide +kernel

/-- Beispiel: Einfuhr am 1. Juni 2027. Der Antrag ist bis 1. März 2027 rechtzeitig. -/
def beispielEinfuhrJuni : Datum := ⟨2027, 6, 1⟩

example : antragRechtzeitig beispielEinfuhrJuni ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : antragRechtzeitig beispielEinfuhrJuni ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- Beispiel: Einfuhr am 31. Mai 2027. Der dritte Vormonat hat keinen 31. Tag. -/
def beispielEinfuhrEnde : Datum := ⟨2027, 5, 31⟩

example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 2, 26⟩ = .ja := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 3, 1⟩ = .offen := by decide +kernel
example : antragRechtzeitig beispielEinfuhrEnde ⟨2027, 3, 4⟩ = .nein := by decide +kernel
-- Ende am 6. Jänner 2027 (Feiertag)
example : antragRechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 1, 5⟩ = .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 1, 7⟩ = .offen := by decide +kernel
example : antragRechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 1, 8⟩ = .nein := by decide +kernel
example : antragRechtzeitig ⟨2020, 6, 1⟩ ⟨2020, 3, 5⟩ = .nein := by decide +kernel
example : antragRechtzeitig ⟨2020, 6, 22⟩ ⟨2020, 3, 23⟩ = .offen := by decide +kernel
example : antragRechtzeitig ⟨2010, 6, 1⟩ ⟨2010, 1, 1⟩ = .offen := by decide +kernel

example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen := by decide +kernel
example : dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.KKFG
