import AustrianLawLean.StVG.Freizeit
import AustrianLawLean.StVG.BesitzUndBezug
import AustrianLawLean.StVG.Geltung

/-!
# Freizeitgegenstände, Veranstaltungen und soziale Betreuung (§§ 64 bis 65a, 75 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 64 (`NOR40167989`), § 65 (`NOR40093803`), § 65a (`NOR12037110`), § 75 (`NOR40281209`).
§ 75 Abs 4 Satz 3 gilt ab 1. November 2026 (§ 181 Abs 34); gelesener Stand davor `NOR12028236` ohne diesen Satz.
**Ab wann:** `verbleib`, `gegenstaendeVerschaffen` und die übrigen Regeln ohne Stichtag folgen dem gelesenen heutigen Wortlaut (§ 64 Abs 1 und 2 und § 65a seit 1. Jänner 1994, § 181 Abs 4; § 65 seit 1. Jänner 2008, § 181 Abs 16); ältere Fassungen sind nicht modelliert.

Zitate:
* **§ 64 StVG:**
  * § 64 Abs 1 Satz 1: „Die zur Ausübung der in den §§ 62 und 63 genannten Rechte erforderlichen Gegenstände sind auf Kosten des Strafgefangenen durch die Anstalt zu beschaffen.“
  * § 64 Abs 1 Satz 2: „Hiefür dürfen Strafgefangene auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“
  * § 64 Abs 2 Satz 1: „Die Aufzeichnungen und die Erzeugnisse der bildnerischen Betätigung des Strafgefangenen sind ihm auf sein Verlangen zu belassen, soweit nicht auf Grund bestimmter Tatsachen ein Mißbrauch zu befürchten ist oder die Ordnung im Haftraum leidet.“
  * § 64 Abs 2 Satz 2: „Im übrigen sind sie unbeschadet des § 62 letzter Satz wie Verwahrnisse zu behandeln.“
  * § 64 Abs 3: „Abs. 1 und 2 gelten dem Sinne nach auch für die Gegenstände, die der Strafgefangene in Ausübung des im § 61 genannten Rechtes für sich oder seine Angehörigen anfertigt.“
* **§ 65 StVG:**
  * § 65: „In den Strafvollzugsanstalten und in den Gefangenenhäusern ist wenigstens einmal im Vierteljahr eine belehrende, künstlerische oder unterhaltende Veranstaltung abzuhalten.“
* **§ 65a StVG:**
  * § 65a: „Bei der erzieherischen Betreuung und der Beschäftigung der Strafgefangenen, insbesondere bei der Ausstattung der Büchereien, der Beschaffung von Büchern und Zeitschriften und bei der Abhaltung von Fortbildungs- und Sprachkursen sowie von Veranstaltungen, ist nach Möglichkeit auch auf die Bedürfnisse von Strafgefangenen Bedacht zu nehmen, deren Muttersprache nicht deutsch ist.“
* **§ 75 StVG:**
  * § 75 Abs 1: „Die Strafgefangenen sind anzuleiten, Beziehungen zu ihren Angehörigen zu pflegen, soweit dies ohne Beeinträchtigung des geordneten Dienstbetriebes in der Anstalt möglich und soweit zu erwarten ist, daß dies die Strafgefangenen günstig beeinflussen, ihr späteres Fortkommen fördern oder sonst für sie von Nutzen sein werde.“
  * § 75 Abs 2 Satz 1: „Die Strafgefangenen sind auch anzuleiten, für die Betreuung ihres Vermögens Vorsorge zu treffen.“
  * § 75 Abs 2 Satz 2: „Ihre darauf gerichteten Bemühungen sind auf ihr Ansuchen im Zusammenwirken mit den zuständigen Behörden und Stellen der freien Wohlfahrtspflege mit Rat und Tat zu unterstützen.“
  * § 75 Abs 3 Satz 1: „Die Strafgefangenen sind über die Möglichkeiten und Vorteile der freiwilligen Weiterversicherung und Höherversicherung in der Sozialversicherung zu belehren.“
  * § 75 Abs 3 Satz 2: „Für die Entrichtung von Beiträgen zur Sozialversicherung dürfen die Strafgefangenen auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzuge nicht zur Verfügung stehen.“
  * § 75 Abs 4 Satz 1: „Die Strafgefangenen sind erforderlichenfalls ferner anzuleiten, Vorsorge zu treffen, daß ihnen nach ihrer Entlassung Unterkunft und Arbeit zur Verfügung stehen.“
  * § 75 Abs 4 Satz 2: „Ihre darauf gerichteten Bemühungen sind auf ihr Ansuchen im Zusammenwirken mit den für die Berufsberatung und Arbeitsvermittlung zuständigen Behörden sowie den Stellen der freien Wohlfahrtspflege mit Rat und Tat zu unterstützen.“
  * § 75 Abs 4 Satz 3: „Zu diesem Zweck können die Vollzugsbehörden die erforderlichen (§ 38 DSG) oder unbedingt erforderlichen (§ 39 DSG) personenbezogenen Daten der Strafgefangenen an die genannten Behörden und Stellen übermitteln, soweit diese berechtigt sind, die Daten zu verarbeiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, VwGH (nur Rechtssätze): § 64 (2 Treffer), § 65 (1), § 75 (5). Justiz: keine Treffer. VfGH: § 75 nicht abgefragt.
* **§ 64 Abs 1, VwGH 97/20/0597:** Büromaterial ist nicht von vornherein ausgeschlossen, soweit mit den Haftzwecken vereinbar und Sicherheit und Ordnung nicht entgegenstehen (zu einem Untersuchungshäftling).
* **§ 64 Abs 2, VwGH 1186/69:** betrifft die Zeit vor dem Inkrafttreten des StVG.
* **§ 75 Abs 2, VwGH 95/20/0542:** kein Recht Dritter auf Besuche im Weg einer Ausführung.
* **§§ 64 Abs 1, 92 Abs 3, VfGH B104/76** (`ECLI:AT:VFGH:1976:B104.1976`): Es ist eine »denkmöglich« (`ECLI:AT:VFGH:1976:B104.1976`) Rechtsauffassung, dass Postgebühren auch aus Eigengeld bezahlt werden dürfen, die Rücklage wegen ihrer Zweckbindung aber nicht; entschieden ist das nicht.
* **§ 65, VwGH 97/20/0742:** betrifft die Vergünstigungen des § 24 Abs 3, nicht die Veranstaltungen.

## Spannungen

**Wortlautfragen:**
* § 64 Abs 3: ‚Abs. 1 und 2 gelten dem Sinne nach‘ für selbst angefertigte Gegenstände; wie weit Abs 1 (Beschaffung) für sie passt, ist offen.
* § 75 Abs 1: Die Liste ‚günstig beeinflussen, ihr späteres Fortkommen fördern oder sonst für sie von Nutzen‘ ist als Alternativen gelesen.

## Befunde

* **Kein Anspruch ohne Missbrauchsprüfung (`stvgFreizeitgegenstandGrenzen`):** Aufzeichnungen und Werke werden nur auf Verlangen und nur ohne befürchteten Missbrauch belassen.

**Annahmen:** ‚Missbrauch zu befürchten‘ und ‚Ordnung im Haftraum leidet‘ sind Wertungen der Anstalt und hier Eingaben. Bestimmte Tatsachen für den Missbrauch sind in der Wertung enthalten.

## Nicht modelliert

* @nicht-modelliert p65a/t1/satz1: Rücksicht ‚nach Möglichkeit‘ auf Gefangene, deren Muttersprache nicht Deutsch ist; Programmsatz ohne bestimmbare Folge
* @nicht-modelliert p75/abs2/satz2: Unterstützung auf Ansuchen; einzige Voraussetzung ist das Ansuchen, nichts zu berechnen
* @nicht-modelliert p75/abs4/satz2: Unterstützung auf Ansuchen; einzige Voraussetzung ist das Ansuchen, nichts zu berechnen
* @nicht-modelliert p75/abs3/satz1: Belehrungsauftrag ohne Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64, 65, 75 StVG (Gegenstände für die Freizeit, Veranstaltungen, soziale Betreuung), VwGH 97/20/0597 | `stvgFreizeitgegenstandGrenzen`, `stvgSozialeBetreuungGrenzen`

namespace AustrianLawLean.StVG.FreizeitGegenstaende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.BesitzUndBezug (Geldquelle)

/-! ## § 64: Gegenstände -/

/-- Ob die Anstalt beschaffen muss und wer dann zahlt. -/
inductive Beschaffung where
  /-- Die Anstalt beschafft, der Gefangene trägt die Kosten. -/
  | anstaltAufKostenDesGefangenen
  /-- Die Gegenstände sind für diese Rechte nicht erforderlich: § 64 Abs 1 gibt keine Beschaffungspflicht. -/
  | keinePflichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 1 Satz 1: Die zur Ausübung der Rechte nach §§ 62 und 63 (Aufzeichnungen, Malen) erforderlichen Gegenstände sind durch die Anstalt auf Kosten des Gefangenen zu beschaffen; die Kostentragung ist Rechtsfolge.
@key p64/abs1/satz1 -/
def gegenstaendeVerschaffen (erforderlichFuerAufzeichnungenOderMalen : Wertung) : Beschaffung :=
  match erforderlichFuerAufzeichnungenOderMalen with
  | .ja => .anstaltAufKostenDesGefangenen
  | .nein => .keinePflichtNachAbs1
  | .offen => .offen

/-- Was mit den Aufzeichnungen oder Werken geschieht. -/
inductive Verbleib where
  /-- Sie werden dem Gefangenen belassen. -/
  | belassen
  /-- Sie sind wie Verwahrnisse (§ 41) zu behandeln. -/
  | wieVerwahrnisse
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 2 und, dem Sinne nach, Abs 3 (in Ausübung des § 61 angefertigte Gegenstände): Aufzeichnungen und Werke werden auf Verlangen belassen, soweit nicht auf Grund bestimmter Tatsachen ein Mißbrauch zu befürchten ist und die Ordnung im Haftraum nicht leidet, sonst sind sie wie Verwahrnisse zu behandeln. Die Abnahme nach § 62 bleibt unberührt und ist in `StVG.Freizeit.aufzeichnungenAbzunehmen` geregelt.
@key p64/abs2/satz1
@key p64/abs2/satz2
@key p64/abs3 -/
def verbleib (verlangt : Bool) (missbrauchZuBefuerchten ordnungImHaftraumLeidet : Wertung) : Verbleib :=
  match (Wertung.und (Wertung.ofBool verlangt)
      (Wertung.und (Wertung.nicht missbrauchZuBefuerchten) (Wertung.nicht ordnungImHaftraumLeidet))) with
  | .ja => .belassen
  | .nein => .wieVerwahrnisse
  | .offen => .offen

/-! ## § 65: Veranstaltungen -/

/-- § 65: Wenigstens einmal im Vierteljahr ist in den Strafvollzugsanstalten und den gerichtlichen Gefangenenhäusern eine Veranstaltung abzuhalten; die Anzahl im Vierteljahr ist Eingabe.
@key p65/t1 -/
def veranstaltungspflichtVerletzt (anzahlImVierteljahr : Nat) : Bool := anzahlImVierteljahr < 1

/-! ## § 75: soziale Betreuung -/

/-- § 75 Abs 1: Anleitung zur Pflege der Beziehungen zu Angehörigen, soweit ohne Beeinträchtigung des Dienstbetriebs möglich und ein Nutzen zu erwarten ist.
@key p75/abs1 -/
def anleitungBeziehungen (ohneBeeintraechtigungDesDienstbetriebsMoeglich guenstigerEinfluss fortkommenGefoerdert sonstNuetzlich : Wertung) : Folge :=
  Folge.wenn (Wertung.und ohneBeeintraechtigungDesDienstbetriebsMoeglich
    (Wertung.oder guenstigerEinfluss (Wertung.oder fortkommenGefoerdert sonstNuetzlich)))

/-- Gegenstand der Bemühungen. -/
inductive Vorsorge where
  /-- § 75 Abs 2: Betreuung des Vermögens. -/
  | vermoegen
  /-- § 75 Abs 4: Unterkunft und Arbeit nach der Entlassung. -/
  | unterkunftUndArbeit
  deriving DecidableEq, Repr

/-- § 75 Abs 2 Satz 1 und Abs 4 Satz 1: Anleitung zur Vorsorge; nach Abs 4 nur ‚erforderlichenfalls‘.
@key p75/abs2/satz1
@key p75/abs4/satz1 -/
def anleitungVorsorge (erforderlich : Wertung) : Vorsorge → Folge
  | .vermoegen => .besteht
  | .unterkunftUndArbeit => Folge.wenn erforderlich

/-- Die Erlaubnisse der §§ 64 Abs 1 Satz 2, 70, 73 Abs 3, 75 Abs 3 Satz 2 und 92 Abs 3 Satz 1, auch Gelder zu verwenden, die sonst nicht für Leistungen im Strafvollzug zur Verfügung stehen (Gegenstände für die Freizeit, anderer Arzt, Zahnbehandlung, Sozialversicherungsbeiträge, Postgebühren):
Hausgeld und Eigengeld dürfen verwendet werden, die Rücklage nicht. Die Antwort kommt aus `StVG.BesitzUndBezug.darfAusgeben` (Zweck `andererGesetzlicherFall`), damit die Frage nur an einer Stelle gerechnet ist; für Anschaffungen zum Fortkommen gibt § 54a Abs 3 einen eigenen Weg, der nicht gerechnet ist. Vor dem 18. Juni 2009 keine Antwort.
@key p64/abs1/satz2
@key p73/abs3
@key p75/abs3/satz2
@key p92/abs3/satz1 -/
def darfGelderVerwenden (tag : Datum) (q : Geldquelle) : Option Folge :=
  AustrianLawLean.StVG.BesitzUndBezug.darfAusgeben tag true .andererGesetzlicherFall q

/-- § 75 Abs 4 Satz 3: Die Vollzugsbehörden können zu diesem Zweck (Unterkunft und Arbeit nach der Entlassung) die erforderlichen oder unbedingt erforderlichen Daten an die genannten Stellen übermitteln, soweit diese zur Verarbeitung berechtigt sind. Gilt ab 1. November 2026; davor enthielt § 75 keine solche Ermächtigung (`historisch` `NOR12028236`), sie ist dann nicht geregelt.
@key p75/abs4/satz3 -/
def datenUebermittlung (tag : Datum) (zuUnterkunftUndArbeit datenErforderlich empfaengerBerechtigt : Wertung) : Folge :=
  match AustrianLawLean.StVG.Geltung.fassung AustrianLawLean.StVG.Geltung.standP1 tag with
  | some .neu => Folge.nurWenn (Wertung.und zuUnterkunftUndArbeit (Wertung.und datenErforderlich empfaengerBerechtigt))
  | some .alt => .nichtGeregelt
  | none => .offen

/-! ## Grenzfälle -/

/-- § 64 und § 65: Kosten, Belassen, Veranstaltungszahl. -/
theorem stvgFreizeitgegenstandGrenzen :
    gegenstaendeVerschaffen .ja = .anstaltAufKostenDesGefangenen ∧ gegenstaendeVerschaffen .nein = .keinePflichtNachAbs1 ∧ gegenstaendeVerschaffen .offen = .offen
      ∧ verbleib true .nein .nein = .belassen ∧ verbleib false .nein .nein = .wieVerwahrnisse ∧ verbleib true .ja .nein = .wieVerwahrnisse
      ∧ verbleib true .nein .ja = .wieVerwahrnisse ∧ verbleib true .offen .nein = .offen ∧ verbleib false .offen .offen = .wieVerwahrnisse
      ∧ veranstaltungspflichtVerletzt 0 = true ∧ veranstaltungspflichtVerletzt 1 = false := by decide

/-- § 75: Anleitung, Ansuchen, Datenübermittlung an beiden Stichtagen. -/
theorem stvgSozialeBetreuungGrenzen :
    anleitungBeziehungen .ja .ja .nein .nein = .besteht ∧ anleitungBeziehungen .ja .nein .ja .nein = .besteht
      ∧ anleitungBeziehungen .ja .nein .nein .ja = .besteht ∧ anleitungBeziehungen .ja .nein .nein .nein = .ausgeschlossen
      ∧ anleitungBeziehungen .nein .ja .ja .ja = .ausgeschlossen
      ∧ anleitungVorsorge .nein .vermoegen = .besteht ∧ anleitungVorsorge .nein .unterkunftUndArbeit = .ausgeschlossen
      ∧ anleitungVorsorge .ja .unterkunftUndArbeit = .besteht
      ∧ darfGelderVerwenden ⟨2026, 12, 23⟩ .eigengeld = some .besteht
      ∧ darfGelderVerwenden ⟨2026, 12, 23⟩ .ruecklage = some .ausgeschlossen
      ∧ darfGelderVerwenden ⟨2008, 1, 1⟩ .hausgeld = none
      ∧ darfGelderVerwenden ⟨2009, 6, 17⟩ .eigengeld = none ∧ darfGelderVerwenden ⟨2009, 6, 18⟩ .eigengeld = some .besteht
      ∧ datenUebermittlung ⟨2026, 10, 31⟩ .ja .ja .ja = .nichtGeregelt ∧ datenUebermittlung ⟨2026, 11, 1⟩ .ja .ja .ja = .nichtAusgeschlossen
      ∧ datenUebermittlung ⟨2026, 11, 1⟩ .ja .ja .nein = .ausgeschlossen ∧ datenUebermittlung ⟨2026, 11, 1⟩ .nein .ja .ja = .ausgeschlossen
      ∧ datenUebermittlung ⟨2026, 11, 1⟩ .ja .nein .ja = .ausgeschlossen := by decide

end AustrianLawLean.StVG.FreizeitGegenstaende
