import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorrangseinräumung (GBG § 30)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 30 (`NOR12025546`).

Die Rangordnung nach dem Einlangen (§ 29) rechnet `GBG.Rangordnung`; dieses Modul rechnet die Änderung durch Vertrag.

Zitate:
* **§ 30 Abs 1 Satz 1 GBG:** „Durch Einverleibung oder Vormerkung der Vorrangseinräumung kann die Rangordnung der auf einer Liegenschaft verbücherten Rechte geändert werden.“
* **§ 30 Abs 1 Satz 2 GBG:** „Dazu bedarf es der Einwilligung des zurücktretenden und des vortretenden Berechtigten, ferner, wenn das zurücktretende Recht eine Hypothek ist, des Eigentümers und, wenn es mit dem Recht eines Dritten belastet ist, auch dessen Zustimmung.“
* **§ 30 Abs 1 Satz 3 GBG:** „Umfang und Rang der übrigen verbücherten Rechte werden dadurch nicht berührt.“
* **§ 30 Abs 2 GBG:** „Das vortretende Recht erhält ohne Beschränkung die Rangstelle des zurücktretenden, wenn es bücherlich unmittelbar auf dieses folgt oder ihm der Vorrang auch von allen Zwischenberechtigten eingeräumt wird.“
* **§ 30 Abs 3 GBG:** „Hat eine Vorrangseinräumung zwischen nicht unmittelbar aufeinanderfolgenden Rechten ohne Zustimmung der Zwischenberechtigten stattgefunden, so wird dem vortretenden Recht im Umfang und nach der Beschaffenheit des zurücktretenden dessen Rang erworben.“
* **§ 30 Abs 4 GBG:** „Das vortretende Recht geht, wenn nichts anderes vereinbart ist, dem zurücktretenden Recht auch an seiner ursprünglichen Stelle vor.“
* **§ 30 Abs 5 GBG:** „Treten mehrere Rechte infolge einer gleichzeitig verbücherten Vorrangseinräumung an die Stelle eines anderen, so geht an dieser Stelle, wenn nichts anderes vereinbart ist, das bis dahin im Range frühere vor.“
* **§ 30 Abs 6 GBG:** „Nachträgliche Änderungen im Bestand oder Umfange des zurücktretenden Rechtes üben, wenn nichts anderes vereinbart ist, auf den Rang des vortretenden Rechtes keinen Einfluß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0060537** (`ECLI:AT:OGH0002:1992:RS0060537`): Zu § 29 Abs 1 (`GBG.Rangordnung`), nur zitiert: »Für den Rang einer bücherlichen Eintragung ist auch im umgestellten Grundbuch gemäß § 29 Abs 1 GBG ausschließlich der Zeitpunkt des Einlangens der Grundbuchseingabe beim Buchgericht maßgeblich.«
* **RS0011465** (`ECLI:AT:OGH0002:1964:RS0011465`): nicht modelliert: Rang und Konkurseröffnung.
* **RS0060527** (`ECLI:AT:OGH0002:1992:RS0060527`): nicht modelliert: Tagebuchzahlen.
* **RS0119202** (`ECLI:AT:OGH0002:2004:RS0119202`): nicht einschlägig: Konkursmasse.
* **RS0109489** (`ECLI:AT:OGH0002:1998:RS0109489`): nicht modelliert: Gleichrang nach § 103 Abs 2 (Paket 2); zu § 29 Abs 2 siehe `GBG.Rangordnung.gleicherRang`.
* **RS0130086** (`ECLI:AT:OGH0002:2015:RS0130086`): Zu § 29 Abs 1, nur zitiert: »Das Einlegen einer Eingabe (hier: des schriftlichen Rangordnungsbescheids) in ein Postfach der Behörde ist noch kein "Einlangen". Wesentlich ist das Einlangen in der Einlaufstelle.«
* **RS0105081** (`ECLI:AT:OGH0002:1996:RS0105081`): nicht modelliert: Verbesserungsauftrag im Exekutionsverfahren.
* **RS0011387** (`ECLI:AT:OGH0002:1980:RS0011387`): nicht modelliert: Rang bei mehreren Verpfändungspflichten.
* **RS0123184** (`ECLI:AT:OGH0002:2008:RS0123184`): nicht modelliert: Rang eines Veräußerungsverbots.
* **RS0016305** (`ECLI:AT:OGH0002:1994:RS0016305`): nicht modelliert: mehrere Fruchtgenussrechte (§ 29).
* **RS0122435** (`ECLI:AT:OGH0002:2007:RS0122435`): nicht modelliert: Haftung des Fruchtnießers bei Vorrangeinräumung.
* **RS0011451** (`ECLI:AT:OGH0002:1984:RS0011451`): Lesart zu § 30 Abs 1 Satz 3 und Abs 6 (nur zitiert): »Das zurücktretende Recht rückt bei Wegfall des vortretenden wieder in seinen früheren Rang ein. Die Vorrangeinräumung wirkt relativ. Der zurücktretende Gläubiger tritt zur zugunsten des vortretenden, nicht aber auch zugunsten eines Zwischenhypothekars oder des Liegenschaftseigentümers zurück.«
* **RS0114275** (`ECLI:AT:OGH0002:2000:RS0114275`): Zu § 30 (`betragImVorrang`), nur zitiert: Teilvorrangeinräumung ist unbedenklich. »Eine ganz offensichtlich dem Bedürfnis der Praxis im Hypothekenwesen entsprechende Teilvorrangseinräumung ist unbedenklich.«
* **RS0108862** (`ECLI:AT:OGH0002:1997:RS0108862`): nicht modelliert: Bezeichnung der zurücktretenden Rechte in der Urkunde.
* **RS0060557** (`ECLI:AT:OGH0002:1992:RS0060557`): Zu § 30 Abs 2 und 3 (`volleRangstelle`), nur zitiert: »Die Regelung des § 30 Abs 3 GBG dient bloß dem Schutz der Zwischenberechtigten, weil sie nach dem vorangehenden Abs 2 nicht Platz greift, wenn das vortretende Recht bücherlich unmittelbar auf das zurücktretende Recht folgt oder ihm der Vorrang auch von allen Zwischenberechtigten eingeräumt wird.«
* **RS0060564** (`ECLI:AT:OGH0002:1992:RS0060564`): nicht modelliert: Beschaffenheit bei Übernahme durch den Ersteher.
* **RS0060546** (`ECLI:AT:OGH0002:1991:RS0060546`): nicht modelliert: Nachweis der Willenseinigung.
* **RS0003042** (`ECLI:AT:OGH0002:1988:RS0003042`): nicht modelliert: Verteilung bei Vorrangseinräumung (EO).
* **RS0060562** (`ECLI:AT:OGH0002:1987:RS0060562`): nicht modelliert: Bestimmtheit des vortretenden Rechts.

**VwGH und VfGH** (Rechtssätze, „GBG § n“, abgefragt am 22. Dezember 2026):

* Nicht modelliert (Gebühren-, Agrar-, Bau-, Wasser-, Straßen-, Verfahrensrecht oder ohne Aussage zu den gerechneten Fragen): VwGH `ECLI:AT:VWGH:2008:2007050010.X03`, VwGH `ECLI:AT:VWGH:2004:2003070119.X03`, VwGH `ECLI:AT:VWGH:1998:1997070148.X03`, VwGH `ECLI:AT:VWGH:1996:1996160271.X02`, VwGH `ECLI:AT:VWGH:1996:1996160271.X03`, VwGH `ECLI:AT:VWGH:1996:1994160116.X02`.

## Spannungen

Keine dokumentierte Abweichung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Volle Rangstelle nur unmittelbar oder mit allen Zwischenberechtigten (`volle_rangstelle_oder_umfang`):** Sonst nur
  im Umfang des zurücktretenden Rechtes.
* **Bei gleichzeitiger Vorrangseinräumung mehrerer das bisher frühere (`fruehere_vor`).**

## Annahmen

* Beträge sind in Cent; der bisherige Rang ist eine Zahl (kleiner heißt früher).

## Nicht modelliert

Die ‚Beschaffenheit‘ des zurücktretenden Rechtes (§ 30 Abs 3, etwa Übernahme durch den Ersteher), der Zinsenrang im
Meistbot, die Teilvorrangseinräumung mit eigenen Beträgen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30 GBG, OGH RS0011451, RS0060557 | `vorrang_braucht_zustimmungen`, `volle_rangstelle_oder_umfang`, `fruehere_vor`

/-! @nicht-modelliert 10001941/p29/abs1: Rang nach dem Einlangen rechnet `GBG.Rangordnung.geht_vor`.
    @nicht-modelliert 10001941/p29/abs2: Gleiche Rangordnung bei gleichzeitigem Einlangen rechnet `GBG.Rangordnung.gleicherRang`.
    @nicht-modelliert 10001941/p30/abs1/satz3: Umfang und Rang der übrigen Rechte bleiben, abgebildet dadurch, dass nur das vortretende und das zurücktretende Recht betroffen sind. -/

namespace AustrianLawLean.GBG.Vorrang

open AustrianLawLean.GBG.Eintragung (Eintragungsart)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Einwilligungen zur Vorrangseinräumung (§ 30 Abs 1 Satz 2). -/
structure Einwilligungen where
  zuruecktretender : Bool
  vortretender : Bool
  eigentuemer : Bool
  /-- Der Dritte, mit dessen Recht das zurücktretende belastet ist. -/
  dritter : Bool
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Satz 1 und 2: Kann der Vorrang so eingetragen werden? Durch Einverleibung oder Vormerkung, mit Zustimmung des Zurücktretenden und Vortretenden, des Eigentümers wenn das zurücktretende Recht eine Hypothek ist, und des Dritten wenn es mit seinem Recht belastet ist.
    @key 10001941/p30/abs1/satz1
    @key 10001941/p30/abs1/satz2 -/
def vorrangEintragbar (art : Eintragungsart) (e : Einwilligungen) (zuruecktretendIstHypothek mitDrittrechtBelastet : Bool) : Bool :=
  decide (art ≠ .anmerkung) && e.zuruecktretender && e.vortretender &&
    (!zuruecktretendIstHypothek || e.eigentuemer) && (!mitDrittrechtBelastet || e.dritter)

/-- § 30 Abs 2: Erhält das vortretende Recht die volle Rangstelle? Wenn es bücherlich unmittelbar auf das zurücktretende folgt oder alle Zwischenberechtigten den Vorrang einräumen.
    @key 10001941/p30/abs2 -/
def volleRangstelle (folgtUnmittelbar alleZwischenberechtigtenStimmenZu : Bool) : Bool :=
  folgtUnmittelbar || alleZwischenberechtigtenStimmenZu

/-- § 30 Abs 2 und 3: Bis zu welchem Betrag (Cent) erhält das vortretende Recht den Rang? Mit voller Rangstelle ohne Beschränkung, sonst im Umfang des zurücktretenden.
    @key 10001941/p30/abs2
    @key 10001941/p30/abs3 -/
def betragImVorrang (vortretend zuruecktretend : Nat) (volleStelle : Bool) : Nat :=
  if volleStelle then vortretend else min vortretend zuruecktretend

/-- § 30 Abs 4: Geht das vortretende Recht dem zurücktretenden auch an seiner ursprünglichen Stelle vor? Wenn nichts anderes vereinbart ist, ja; sonst entscheidet die Vereinbarung.
    @key 10001941/p30/abs4 -/
def vorAnUrsprungsstelle (andersVereinbart : Bool) : Wertung :=
  if andersVereinbart then .offen else .ja

/-- § 30 Abs 5: Geht von zwei Rechten, die gleichzeitig an die Stelle eines anderen treten, das erste (bisheriger Rang `a`) dem zweiten (`b`) vor? Wenn nichts anderes vereinbart ist, das bisher frühere.
    @key 10001941/p30/abs5 -/
def gehtAnDerStelleVor (a b : Nat) (andersVereinbart : Bool) : Wertung :=
  if andersVereinbart then .offen else Wertung.ofBool (decide (a < b))

/-- § 30 Abs 6: Wirken spätere Änderungen von Bestand oder Umfang des zurücktretenden Rechtes auf den Rang des vortretenden? Wenn nichts anderes vereinbart ist, nein.
    @key 10001941/p30/abs6 -/
def spaetereAenderungWirkt (andersVereinbart : Bool) : Wertung :=
  if andersVereinbart then .offen else .nein

private def alleJa : Einwilligungen := ⟨true, true, true, true⟩

/-- § 30 Abs 1: Alle erforderlichen Zustimmungen, sonst nicht; bei Nicht-Hypothek ohne Eigentümer. -/
theorem vorrang_braucht_zustimmungen :
    vorrangEintragbar .einverleibung alleJa true true = true ∧ vorrangEintragbar .anmerkung alleJa false false = false ∧
      vorrangEintragbar .einverleibung { alleJa with zuruecktretender := false } false false = false ∧
      vorrangEintragbar .vormerkung { alleJa with vortretender := false } false false = false ∧
      vorrangEintragbar .einverleibung { alleJa with eigentuemer := false } true false = false ∧
      vorrangEintragbar .einverleibung { alleJa with eigentuemer := false } false false = true ∧
      vorrangEintragbar .einverleibung { alleJa with dritter := false } false true = false ∧
      vorrangEintragbar .einverleibung { alleJa with dritter := false } false false = true := by decide

/-- § 30 Abs 2 und 3: Ohne volle Stelle gedeckelt auf den Umfang des zurücktretenden Rechtes. -/
theorem volle_rangstelle_oder_umfang :
    betragImVorrang 500 300 (volleRangstelle false false) = 300 ∧ betragImVorrang 500 300 (volleRangstelle true false) = 500 ∧
      betragImVorrang 500 300 (volleRangstelle false true) = 500 ∧ betragImVorrang 200 300 false = 200 := by decide

/-- § 30 Abs 4 bis 6 mit und ohne abweichende Vereinbarung; Abs 5 an gleichem Rang. -/
theorem fruehere_vor :
    gehtAnDerStelleVor 1 2 false = .ja ∧ gehtAnDerStelleVor 2 1 false = .nein ∧ gehtAnDerStelleVor 2 2 false = .nein ∧
      gehtAnDerStelleVor 1 2 true = .offen ∧ vorAnUrsprungsstelle false = .ja ∧ vorAnUrsprungsstelle true = .offen ∧
      spaetereAenderungWirkt false = .nein ∧ spaetereAenderungWirkt true = .offen := by decide

end AustrianLawLean.GBG.Vorrang
