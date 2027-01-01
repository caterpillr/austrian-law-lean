import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Informationsweiterverwendung: Regeln, die das Wiener WIWG 2022 und das Tiroler IWG 2021 gemeinsam haben

Keine Rechtsauskunft. Siehe README.

Beide Landesgesetze setzen die Richtlinie (EU) 2019/1024 um. Zahlen und Zeiträume sind dieselben; sie stehen hier
einmal. Die Gesetzesmodule `WienWIWG/…` und `TirIWG/…` rufen diese Funktionen auf. Die Gesetzesnummer 20000612 ist auch die des
niederösterreichischen Bezügegesetzes; die Schlüssel des Tiroler Gesetzes tragen deshalb die Dokumentnummer.

Zitate (RIS, Landesrecht; Wortlaut in Kraft am 1. Jänner 2027):

* Wien, WIWG 2022 (Gesetzesnummer 20000660), § 13 Abs 2 Satz 4 (`LWI40015367`): „spätestens zwei Monate“ vor dem Inkrafttreten.
* Wien, § 14 Abs 2 (`LWI40015368`): „für einen Zeitraum von höchstens zwei Jahren ab Inkrafttreten des Durchführungsrechtsakts“.
* Tirol, IWG 2021 (Gesetzesnummer 20000612), § 13 Abs 2 (`LTI40046129`): „mindestens jedoch alle drei Jahre“.
* Tirol, § 15 Abs 3 (`LTI40046134`): „für einen Zeitraum von höchstens zwei Jahren ab dem Inkrafttreten des Durchführungsrechtsaktes“.

Zählweise: Zinssatz in Hundertstel-Prozent (2,25 % ist 225). Geld in Cent. Zwei Monate und drei Jahre nach dem
Kalender (`AVG.Fristen.plusMonate`, `plusJahre`); ein Tag am Monatsende wird auf den letzten Tag des Zielmonats gesetzt
(Annahme, sie folgt dem Gebrauch der Grundlagen; das Gesetz sagt es nicht). Ob sich ein Fristende an einem
freien Tag verschiebt, berücksichtigt `ueberpruefungRechtzeitig` mit `offen`; die übrigen Funktionen (Vorlauf, Höchstdauer)
rechnen den rechnerischen Tag, eine Verschiebung ist dort offen.

Rechtsprechung: RIS-Suche nach dem Titel beider Gesetze am 31. Dezember 2026: kein Rechtssatz zu diesen Gesetzen
gefunden (Vwgh, Lvwg, Vfgh). Keine Rechtssätze eingebunden.

Fassung: Wien § 4 (`LWI40015358`), § 6 (`LWI40015360`), § 7 (`LWI40015361`), § 8 (`LWI40015362`), § 13 (`LWI40015367`), § 14
(`LWI40015368`); Tirol § 4 (`LTI40046123`), § 7 (`LTI40046125`), § 13 (`LTI40046129`), § 15 (`LTI40046134`). Tirol § 5 und
§ 14 gelten unverändert seit 26. August 2015 (`LTI40037749`, `LTI40037758`).

## Geltungsbeginn

Frühjahr 2020 (COVID-19): Wien (9. Juli 2022) und Tirol §§ 13 und 15 Abs 3 (15. Juli 2021) gelten erst danach, Tirol §§ 5 und 14 schon
seit 2015. Ob eine Frist, die 2020 lief, gehemmt war, ist nicht geprüft.

Wien: die Fassung gilt seit 9. Juli 2022 (siehe `WienWIWG.Ersuchen`). Tirol: die Fassungen von § 5 und § 14 gelten seit
26. August 2015, die von § 13 und § 15 Abs 3 seit 15. Juli 2021. Die Funktionen dieses Moduls prüfen keinen Stichtag; sie geben
die Regel dieser Fassungen auch für frühere Daten.

Nicht modelliert (gemeinsam):

* Kulturbestände: Die Fristen des § 13 Abs 2 (Überprüfung, zwei Monate) gelten nach Wien § 13 Abs 2 letzter Satz und Tirol § 13 Abs 5 Satz 1
  nicht für die Digitalisierung von Kulturbeständen. Die Funktionen gelten dafür nicht; der Aufrufer muss das ausschließen.
* Altbestand: Wien § 13 Abs 5 nimmt Vereinbarungen aus, die unter die Ausnahmen des Abs 2 und 3 fallen. Tirol § 13 Abs 7 verweist dafür
  auf ‚Abs. 2 zweiter Satz‘ und ‚Abs. 4‘; Abs 2 hat dort aber nur einen Satz. Das Modell prüft die Ausnahmen nicht.
* Entgeltausnahmen: Welche Stellenart vorliegt, ob nur unentgeltlich erlaubt ist und ob Wien ermächtigt, sind Eingaben;
  welche Datensätze hochwertig sind, legen Rechtsakte fest, die hier nicht gelesen sind.
* Grenzkosten: die Kostenliste (Erfassung, Erstellung, Reproduktion, Verbreitung, Speicherung, Anonymisierung, Schutz vertraulicher
  Geschäftsinformationen) ist eine Summe, die der Aufrufer bildet.

## Stellen

@key 20000660/p4/z14
@key 20000660/p6/abs2/satz1
@key 20000660/p13/abs4/satz1
@key 20000660/p13/abs2/satz2
@nicht-modelliert 20000660/p13/abs2/satz3: Kündigungsrecht der öffentlichen Stelle; ohne Zahl.
@key 20000660/p13/abs2/satz4
@key 20000660/p13/abs2/satz5
@nicht-modelliert 20000660/p13/abs2/satz6: Ausnahme für die Digitalisierung von Kulturbeständen.
@key 20000660/p13/abs5
@key 20000660/p14/abs2
@nicht-modelliert 20000660/p4: Begriffsbestimmungen außer Z 14, die Zahlen nicht enthalten.
@nicht-modelliert 20000660/p14/abs1: Verordnung der Landesregierung zu hochwertigen Datensätzen; ohne Frist.
@nicht-modelliert 20000660/p13/abs1/satz1: Pflicht, die Dokumente allen Marktteilnehmern zur Verfügung zu stellen, auch bei schon genutzten Mehrwertprodukten; Anspruch ohne Frist, Zahl oder eigene Rechtsfolge neben dem Verbot in Satz 2.
@nicht-modelliert 20000660/p13/abs3/satz3: Kündigungsrecht bei der Überprüfung; Vertragsklausel.
@nicht-modelliert 20000660/p13/abs3/satz4: Transparenz und Bekanntmachung; ohne Frist.
@nicht-modelliert 20000660/p8/abs5: Liste der Stellen mit Einnahmeauftrag; keine Rechtsfolge mit Zahl.
@nicht-modelliert 20000660/p13/abs4/satz2-4: Überprüfung „mindestens jedoch alle drei Jahre“ für rechtliche oder praktische Vereinbarungen ohne Ausschließlichkeit (Satz 2), Kündigungsrecht (Satz 3), Transparenz (Satz 4); Satz 2 gilt mit `ueberpruefungRechtzeitig`.
@nicht-modelliert 20000660/p13/abs3/satz5-6: unentgeltliche Kopie der digitalisierten Kulturbestände an die öffentliche Stelle und deren Weiterverwendung am Ende der Ausschließlichkeit; Pflichten ohne Zahl.

@nicht-modelliert 20000612/p4@LTI40046123/abs1: Öffentliche Stellen; Geltungsbereich.
@nicht-modelliert 20000612/p4@LTI40046123/abs2-12: Begriffsbestimmungen ohne Zahl.
@key 20000612/p4@LTI40046123/abs13
@nicht-modelliert 20000612/p4@LTI40046123/abs14-16: Begriffsbestimmungen ohne Zahl.
@nicht-modelliert 20000612/p7@LTI40046125/abs4: Mitteilung und Liste der Stellen mit Einnahmeauftrag; Pflicht ohne Zahl.
@nicht-modelliert 20000612/p13@LTI40046129/abs1/satz3: Kündigungsrecht; Vertragsklausel.
@key 20000612/p13@LTI40046129/abs2
@nicht-modelliert 20000612/p13@LTI40046129/abs3/satz1: Transparenz; ohne Zahl.
@key 20000612/p13@LTI40046129/abs3/satz2
@key 20000612/p13@LTI40046129/abs3/satz3
@key 20000612/p13@LTI40046129/abs4/satz1
@key 20000612/p13@LTI40046129/abs4/satz2
@nicht-modelliert 20000612/p13@LTI40046129/abs4/satz3: Kündigungsrecht; Vertragsklausel.
@nicht-modelliert 20000612/p13@LTI40046129/abs4/satz4: Transparenz und Veröffentlichung der endgültigen Bedingungen; ohne Frist.
@nicht-modelliert 20000612/p13@LTI40046129/abs6: Transparenz, Veröffentlichung und unentgeltliche Kopie; Pflichten ohne Zahl.
@key 20000612/p13@LTI40046129/abs7
@nicht-modelliert 20000612/p15@LTI40046134/abs1: Verordnung zu hochwertigen Datensätzen; ohne Frist.
@nicht-modelliert 20000612/p15@LTI40046134/abs2: Eigenschaften hochwertiger Datensätze (kostenlos, maschinenlesbar, API); ohne Frist.
@key 20000612/p15@LTI40046134/abs3
-/
-- Modultabelle: § 6 Abs 2 WIWG 2022 und § 5 Abs 2 IWG Tirol (Präzisierung); § 8 Abs 3, 6, 7 WIWG 2022, § 7 Abs 1, 3, 5 IWG Tirol (Entgelt); § 13 WIWG 2022 und IWG Tirol (Ausschließlichkeit, Überprüfung); § 14 Abs 2 WIWG 2022, § 15 Abs 3 IWG Tirol (Befreiung) | `iwg_einnahmenGrenze_zins_mono`

namespace AustrianLawLean.IWG

open AustrianLawLean.AVG.Fristen (Datum tagNr plusMonate plusJahre)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Präzisierung des Ersuchens (Wien § 6 Abs 2, Tirol § 5 Abs 2) -/

/-- Wien § 6 Abs 2 Satz 1, Tirol § 5 Abs 2 Satz 1: Die Frist, innerhalb der das Ersuchen präzisiert werden muss, darf zwei Wochen
    nicht übersteigen (Wien „nicht übersteigenden“, Tirol „längstens zweiwöchigen“). `tage` ist die gesetzte Frist in Tagen;
    das Gesetz setzt eine Obergrenze, keine feste Zahl. -/
def praezisierungFristZulaessig (tage : Nat) : Bool := decide (tage ≤ 14)

/-- Folge einer Aufforderung zur Präzisierung. -/
inductive Praezisierung where
  /-- Die Bearbeitungsfrist beginnt mit dem Einlangen des verbesserten Ersuchens neu. -/
  | neuBeginn (einlangen : AustrianLawLean.AVG.Fristen.Tag)
  /-- Das Ersuchen gilt als nicht eingebracht. -/
  | nichtEingebracht
  /-- Nach den Eingaben nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Wien § 6 Abs 2 Satz 2 und 3, Tirol § 5 Abs 2 Satz 2 und 3: Wird die Aufforderung rechtzeitig (`rechtzeitig`) und
    ausreichend (`erfuellt`, in Tirol „vollständig“) erfüllt, beginnt die Frist mit dem Einlangen (`einlangen`) neu; sonst gilt das
    Ersuchen als nicht eingebracht. Ist die gesetzte Frist länger als erlaubt, sagt der Text nichts: `offen`. -/
def praezisierung (fristZulaessig : Bool) (rechtzeitig erfuellt : Wertung) (einlangen : AustrianLawLean.AVG.Fristen.Tag) :
    Praezisierung :=
  if !fristZulaessig then .offen
  else match Wertung.und rechtzeitig erfuellt with
    | .ja => .neuBeginn einlangen
    | .nein => .nichtEingebracht
    | .offen => .offen

/-! ## Entgelte: Einnahmen, Gewinnspanne, Grenzkosten -/

/-- Welche Entgeltregel eine Stelle trifft (Wien § 8 Abs 4, Tirol § 7 Abs 2). -/
inductive Stellenart where
  /-- Alle übrigen öffentlichen Stellen: Entgelt höchstens in Höhe der Grenzkosten. -/
  | sonstige
  /-- Stellen, deren Auftrag das Erzielen von Einnahmen für einen wesentlichen Teil ihrer Kosten erfordert. -/
  | einnahmenErfordernis
  /-- Bibliotheken (auch Hochschulbibliotheken), Museen und Archive. -/
  | bibliothekMuseumArchiv
  deriving DecidableEq, Repr

/-- Wien § 8 Abs 6 und 7, Tirol § 7 Abs 3 und 5 (die Verweise auf „Abs. 3 lit. a und b“ sind als Abs 2 gelesen, siehe
`site/fehler/tir-iwg-7-abs-3-und-4-verweise.md`): Bei den Ausnahmestellen dürfen die Gesamteinnahmen aus der Bereitstellung und der
    Genehmigung der Weiterverwendung in einer Abrechnungsperiode die Kosten „zuzüglich einer angemessenen Gewinnspanne“ nicht
    übersteigen. Die Gewinnspanne (Wien § 4 Z 14, Tirol § 4 Abs 13) ist höchstens fünf Prozentpunkte über dem EZB-Zinssatz. Welcher
    Zinssatz gemeint ist, sagt das Gesetz nicht; er ist Eingabe `zinsHundertstel`. Der Höchstbetrag `kosten * (10000 + zins + 500) / 10000`
    kann gebrochen sein, und das Gesetz rundet nicht. Deshalb prüft die Funktion die Ungleichung ohne Rundung.
    Beispiel: Kosten 10 000 Cent, Zins 2,25 % (225): Einnahmen bis 10 725 Cent halten die Grenze ein, 10 726 nicht.
    `ja` heißt nur: Diese Obergrenze ist eingehalten (die Kriterien und die Buchführung prüft die Funktion nicht).

    `unentgeltlichPflicht` sind Forschungsdaten (Wien § 8 Abs 1, Tirol § 1 Abs 4) und hochwertige Datensätze ohne Befreiung
    (Wien § 14, Tirol § 15): dann ist nur 0 erlaubt. Für die übrigen Stellen gibt es keine Obergrenze der Gesamteinnahmen:
    `offen`. Die Kosten bei Bibliotheken, Museen und Archiven sind die größere Liste aus Abs 7 (mit Bewahrung und Rechteklärung);
    der Aufrufer gibt die Summe ein.

@key 20000660/p8/abs6
@key 20000660/p8/abs7
@key 20000660/p8/abs1
@key 20000660/p8/abs4
@key 20000612/p7@LTI40046125/abs3
@key 20000612/p7@LTI40046125/abs5
-/
def einnahmenGrenzeGewahrt (art : Stellenart) (unentgeltlichPflicht : Bool) (einnahmen kosten zinsHundertstel : Nat) : Wertung :=
  if unentgeltlichPflicht then (if einnahmen = 0 then .ja else .nein)
  else match art with
    | .sonstige => .offen
    | _ => if einnahmen * 10000 ≤ kosten * (10000 + zinsHundertstel + 500) then .ja else .nein

/-- Wien § 8 Abs 2 und 3, Tirol § 7 Abs 1: Ein Entgelt darf höchstens die Grenzkosten der Reproduktion, Bereitstellung,
    Verbreitung und Anonymisierung (samt Schutzmaßnahmen) decken. Beträge in Cent; `grenzkosten` ist die belegte Summe.
    Wien erlaubt ein Entgelt nur mit Ermächtigung (`ermaechtigt`, § 8 Abs 2); Tirol erlaubt die Erstattung der Grenzkosten
    unmittelbar (§ 7 Abs 1), dort ist `ermaechtigt` wahr. Ist nur unentgeltlich erlaubt (`unentgeltlichPflicht`), ist nur 0
    zulässig. Für die Ausnahmestellen gilt diese Grenze nicht (Wien § 8 Abs 4, Tirol § 7 Abs 2): `offen`.

@key 20000660/p8/abs2
@key 20000660/p8/abs3
@key 20000612/p7@LTI40046125/abs1
@key 20000612/p7@LTI40046125/abs2
-/
def grenzkostenGrenzeGewahrt (art : Stellenart) (unentgeltlichPflicht ermaechtigt : Bool) (entgelt grenzkosten : Nat) : Wertung :=
  if unentgeltlichPflicht then (if entgelt = 0 then .ja else .nein)
  else match art with
    | .sonstige =>
      if entgelt = 0 then .ja
      else if !ermaechtigt then .nein
      else if entgelt ≤ grenzkosten then .ja else .nein
    | _ => .offen

/-- Wien § 8 Abs 6 (Einnahmen): Zinsen höher, Grenze höher. Eine eingehaltene Grenze bleibt bei höherem Zins eingehalten. -/
theorem iwg_einnahmenGrenze_zins_mono {a : Stellenart} {e k z z' : Nat} (h : einnahmenGrenzeGewahrt a false e k z = .ja)
    (hz : z ≤ z') : einnahmenGrenzeGewahrt a false e k z' = .ja := by
  cases a <;> simp [einnahmenGrenzeGewahrt] at h ⊢ <;> exact Nat.le_trans h (Nat.mul_le_mul_left k (by omega))

/-! ## Vorlauf von Veröffentlichungen, Überprüfungen, Altbestand -/

/-- Wien § 13 Abs 2 Satz 4 und Abs 4 Satz 1, Tirol § 13 Abs 3 Satz 2 und Abs 4 Satz 1: Die wesentlichen Aspekte sind
    „spätestens zwei Monate“ vor dem Inkrafttreten zu veröffentlichen. Allgemein: `veroeffentlicht` ist mindestens `n`
    Kalendermonate Vorlauf zu `ereignis`. Datum.toTag zählt ab 2000; alle Daten hier liegen danach. -/
def mindestensMonateVorher (n : Nat) (veroeffentlicht ereignis : Datum) : Bool :=
  -- Datum.toTag zählt ab 2000; alle Daten hier liegen danach.
  decide ((plusMonate veroeffentlicht n).toTag ≤ ereignis.toTag)

/-- Zwei Monate Vorlauf zum Inkrafttreten (Wien § 13 Abs 2 Satz 4, Tirol § 13 Abs 3 Satz 2). -/
def zweiMonateVorher (veroeffentlicht inkraft : Datum) : Bool := mindestensMonateVorher 2 veroeffentlicht inkraft

/-- Wien § 13 Abs 2 Satz 1 und Abs 4 Satz 2, Tirol § 13 Abs 2 und Abs 4 Satz 2: Die Überprüfung erfolgt „mindestens jedoch alle
    drei Jahre“. `letzte` ist die letzte Überprüfung, `naechste` die nächste. Bis zum rechnerischen Tag `ja`; zwischen ihm und dem
    nächsten Werktag `offen` (die Verschiebung ordnet nur Wien § 18 Abs 2 an); danach `nein`. -/
def ueberpruefungRechtzeitig (letzte naechste : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le naechste (plusJahre letzte 3) then .ja
  else if AustrianLawLean.Grundlagen.Datum.le naechste (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 (plusJahre letzte 3)) then .offen
  else .nein

/-- Wien § 13 Abs 3 Satz 1 und Satz 2, Tirol § 13 Abs 5 Satz 2 und Satz 3: Ein ausschließliches Recht an der Digitalisierung von
    Kulturbeständen darf „im Allgemeinen“ (Wien) bzw. „grundsätzlich“ (Tirol) für höchstens zehn Jahre gewährt werden. Wird es für mehr
    als zehn Jahre gewährt, ist die Gewährungsdauer im elften Jahr und danach gegebenenfalls alle sieben Jahre zu überprüfen. `monate` ist
    die Gewährungsdauer in Monaten (kleinste Einheit; zehn Jahre sind 120 Monate). Die Funktion sagt, ob eine Überprüfung ab dem elften Jahr
    fällig wird (mehr als 120 Monate). Ob die Dauer ausnahmsweise länger sein darf, sagt das Gesetz nicht; die Ausnahme (Satz 2 Wien:
    „im Allgemeinen“) ist in der Funktion nicht geregelt. -/
def kulturUeberpruefungFaellig (monate : Nat) : Bool := decide (120 < monate)

/-- Wien § 13 Abs 3 Satz 2, Tirol § 13 Abs 5 Satz 3: Die Jahre der Gewährungsdauer, in denen zu überprüfen ist (elftes Jahr),
    und die weiteren, in denen „gegebenenfalls“ alle sieben Jahre zu überprüfen ist (18, 25, …). Nur Jahre, die in der Dauer
    (`monate`) beginnen. Ab dem zweiten Eintrag ist die Überprüfung nicht sicher verpflichtend.
@key 20000660/p13/abs3/satz2
@key 20000612/p13@LTI40046129/abs5/satz3 -/
def kulturUeberpruefungsJahre (monate : Nat) : List Nat :=
  ((List.range (monate / 84 + 1)).map (fun k => 11 + 7 * k)).filter (fun j => decide ((j - 1) * 12 < monate))

/-- Wien § 13 Abs 1 bis 3, Tirol § 13 Abs 1 und 5: Ist die Vereinbarung eines ausschließlichen Rechts an der Weiterverwendung
    verboten? `ja`: verboten. Bei der Digitalisierung von Kulturbeständen (`kulturDigitalisierung`) gilt das Verbot nicht, solange
    die Gewährung höchstens zehn Jahre (`monate ≤ 120`) dauert; für längere Dauer sagt der Text nur „im Allgemeinen“ bzw.
    „grundsätzlich“: `offen`. Sonst ist sie verboten, außer ein Dienst im öffentlichen Interesse macht sie erforderlich
    (`dienstErforderlich`). `nein` heißt nur: Das Verbot steht nicht entgegen; Überprüfung, Kündigungsrecht und Veröffentlichung
    sind weitere Pflichten. Für Vereinbarungen ohne ausdrückliches ausschließliches Recht (Abs 4) gilt die Funktion nicht.
@key 20000660/p13/abs1/satz2
@key 20000660/p13/abs2/satz1
@key 20000660/p13/abs3/satz1
@key 20000612/p13@LTI40046129/abs1/satz1
@key 20000612/p13@LTI40046129/abs1/satz2
@key 20000612/p13@LTI40046129/abs5/satz1
@key 20000612/p13@LTI40046129/abs5/satz2 -/
def ausschliesslichkeitVerboten (kulturDigitalisierung : Bool) (monate : Nat) (dienstErforderlich : Wertung) : Wertung :=
  if kulturDigitalisierung then (if monate ≤ 120 then .nein else .offen)
  else Wertung.nicht dienstErforderlich

/-- Wien § 13 Abs 5, Tirol § 13 Abs 7: Am 17. Juli 2013 bestehende Ausschließlichkeitsvereinbarungen enden „spätestens jedoch mit
    Ablauf des 18. Juli 2043“ (Wien) bzw. gelten spätestens mit diesem Ablauf als aufgelöst (Tirol). `ende` ist der Tag des
    Vertragsablaufs oder der Auflösung. -/
def altbestandEndetSpaetestens (ende : Datum) : Bool :=
  -- Datum.toTag zählt ab 2000; alle Daten hier liegen danach.
  decide (ende.toTag ≤ tagNr 2043 7 18)

/-- Wien § 13 Abs 2 Satz 5 („am oder nach dem 16. Juli 2019“), Tirol § 13 Abs 3 Satz 3 („nach dem 15. Juli 2019“): Ab diesem Tag
    sind die Aspekte der Vereinbarungen öffentlich zu machen. Der Gegenstand ist nicht derselbe: Wien verlangt die „endgültigen
    Bedingungen“, Tirol alle „wesentlichen Aspekte“; das Modell nennt nur den Tag. -/
def veroeffentlichungspflichtSeit2019 (abschluss : Datum) : Bool :=
  -- Datum.toTag zählt ab 2000; alle Daten hier liegen danach.
  decide (tagNr 2019 7 16 ≤ abschluss.toTag)

/-- Wien § 14 Abs 2, Tirol § 15 Abs 3: Die Befreiung von der kostenlosen Bereitstellung hochwertiger Datensätze gilt „für einen
    Zeitraum von höchstens zwei Jahren ab“ dem Inkrafttreten des Durchführungsrechtsakts. `ende` ist das Ende der Befreiung.
    Geprüft wird nur die Dauer, nicht die übrigen Voraussetzungen der Befreiung. -/
def befreiungDauerGewahrt (durchfuehrungsakt ende : Datum) : Bool :=
  -- Datum.toTag zählt ab 2000; alle Daten hier liegen danach.
  decide (ende.toTag ≤ (plusJahre durchfuehrungsakt 2).toTag)

/-! ## Beispiele -/

example : einnahmenGrenzeGewahrt .einnahmenErfordernis false 10725 10000 225 = .ja ∧
    einnahmenGrenzeGewahrt .bibliothekMuseumArchiv false 10726 10000 225 = .nein ∧
    einnahmenGrenzeGewahrt .sonstige false 10726 10000 225 = .offen ∧
    einnahmenGrenzeGewahrt .einnahmenErfordernis true 1 10000 225 = .nein ∧
    einnahmenGrenzeGewahrt .einnahmenErfordernis true 0 10000 225 = .ja := by
  decide

example : grenzkostenGrenzeGewahrt .sonstige false true 50 50 = .ja ∧ grenzkostenGrenzeGewahrt .sonstige false true 51 50 = .nein ∧
    grenzkostenGrenzeGewahrt .sonstige false false 50 50 = .nein ∧ grenzkostenGrenzeGewahrt .sonstige false false 0 50 = .ja ∧
    grenzkostenGrenzeGewahrt .einnahmenErfordernis false true 51 50 = .offen ∧
    grenzkostenGrenzeGewahrt .bibliothekMuseumArchiv false true 51 50 = .offen ∧
    grenzkostenGrenzeGewahrt .sonstige true true 1 50 = .nein ∧ grenzkostenGrenzeGewahrt .sonstige true true 0 50 = .ja := by
  decide

example : praezisierung true .ja .ja 7 = .neuBeginn 7 ∧ praezisierung true .nein .ja 7 = .nichtEingebracht ∧
    praezisierung true .ja .nein 7 = .nichtEingebracht ∧ praezisierung true .offen .ja 7 = .offen ∧
    praezisierung false .ja .ja 7 = .offen := by
  decide

example : ausschliesslichkeitVerboten true 120 .nein = .nein ∧ ausschliesslichkeitVerboten true 121 .nein = .offen ∧
    ausschliesslichkeitVerboten false 60 .ja = .nein ∧ ausschliesslichkeitVerboten false 60 .nein = .ja ∧
    ausschliesslichkeitVerboten false 60 .offen = .offen := by
  decide

example : kulturUeberpruefungsJahre 120 = [] ∧ kulturUeberpruefungsJahre 121 = [11] ∧ kulturUeberpruefungsJahre 204 = [11] ∧
    kulturUeberpruefungsJahre 205 = [11, 18] ∧ kulturUeberpruefungsJahre 289 = [11, 18, 25] := by
  decide

example : praezisierungFristZulaessig 14 = true ∧ praezisierungFristZulaessig 15 = false := by
  decide

/-- Beispiel Zwei-Monats-Grenze: Veröffentlichung am 31. Dezember 2026, Inkrafttreten am 28. Februar 2027 (Monatsende geklemmt,
    Annahme): zulässig. Am 27. Februar 2027 nicht. -/
example : zweiMonateVorher ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧ zweiMonateVorher ⟨2026, 12, 31⟩ ⟨2027, 2, 27⟩ = false := by
  decide

example : altbestandEndetSpaetestens ⟨2043, 7, 18⟩ = true ∧ altbestandEndetSpaetestens ⟨2043, 7, 19⟩ = false := by
  decide

example : veroeffentlichungspflichtSeit2019 ⟨2019, 7, 15⟩ = false ∧ veroeffentlichungspflichtSeit2019 ⟨2019, 7, 16⟩ = true := by
  decide

example : ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = .ja ∧ ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩ = .offen ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2029, 1, 3⟩ = .nein := by
  decide +kernel

example : befreiungDauerGewahrt ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧ befreiungDauerGewahrt ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = false := by
  decide

example : kulturUeberpruefungFaellig 120 = false ∧ kulturUeberpruefungFaellig 121 = true := by
  decide

end AustrianLawLean.IWG
