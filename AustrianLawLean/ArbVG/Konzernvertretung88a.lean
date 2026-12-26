import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Konzernvertretung (§§ 88a und 88b ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 88a
(`NOR12097059`), § 88b (`NOR40188840`), § 169 (`NOR12112274`), § 170 (`NOR40222272`). Vorfassung (historisch, bis 31. Dezember 2016): § 88b (`NOR12097060`).

Zitate:
* **§ 88a Abs 1 Satz 1 ArbVG:** „In einem Konzern im Sinne des § 15 des Aktiengesetzes 1965 oder des § 115 des Gesetzes über Gesellschaften mit beschränkter Haftung, in dem in mehr als einem Unternehmen Betriebsräte bestehen, kann eine Konzernvertretung zur Vertretung der gemeinsamen Interessen der in diesem Konzern beschäftigten Arbeitnehmer errichtet werden.“
* **§ 88a Abs 1 Satz 2 ArbVG:** „Die Konzernvertretung wird mit Zustimmung von mindestens zwei Dritteln der Zentralbetriebsräte errichtet, die zusammen mehr als die Hälfte der im Konzern beschäftigten Arbeitnehmer repräsentieren.“
* **§ 88a Abs 1 Satz 3 ArbVG:** „Bei der Ermittlung der Zahl der im Konzern beschäftigten Arbeitnehmer sind jeweils die Zahlen der bei den letzten Zentralbetriebsratswahlen im Unternehmen beschäftigten Arbeitnehmer (§ 80) zugrunde zu legen.“
* **§ 88a Abs 2 ArbVG:** „Die Versammlung der Zentralbetriebsratsvorsitzenden im Konzern hat durch Beschluß festzustellen, daß die gemäß Abs. 1 erforderliche Zustimmung zur Errichtung der Konzernvertretung erteilt wurde.“
* **§ 88a Abs 6 Satz 1 ArbVG:** „Die Konzernvertretung besteht aus je zwei Delegierten und der erforderlichen Zahl von Ersatzdelegierten jedes im Konzern errichteten Zentralbetriebsrates, sofern er nicht mehr als 500 Arbeitnehmer vertritt.“
* **§ 88a Abs 6 Satz 2 ArbVG:** „Die Zahl der Delegierten erhöht sich für je weitere 500 von einem Zentralbetriebsrat vertretene Arbeitnehmer um jeweils einen Delegierten.“
* **§ 88a Abs 6 Satz 3 ArbVG:** „Bruchteile von 500 werden für voll gerechnet.“
* **§ 88a Abs 6 Satz 5 ArbVG:** „Die Entsendungsberechtigung liegt innerhalb des Zentralbetriebsrates bei der jeweils nach dem d’Hondtschen System an die Reihe kommenden wahlwerbenden Gruppe.“
* **§ 88a Abs 7 Satz 1 ArbVG:** „Kommen während der Tätigkeitsdauer der Konzernvertretung neue Unternehmen in den Konzern, so sind die dort errichteten Zentralbetriebsräte berechtigt, die entsprechende Zahl von Delegierten in die Konzernvertretung zu entsenden.“
* **§ 88a Abs 7 Satz 2 ArbVG:** „Scheiden während der Tätigkeitsdauer Unternehmen aus dem Konzern aus, so endet die Mitgliedschaft der aus diesen Unternehmen entsendeten Delegierten.“
* **§ 88a Abs 8 ArbVG:** „Ist in einem Konzernunternehmen ein Zentralbetriebsrat nicht zu errichten, so nimmt der Betriebsausschuß oder dessen Vorsitzender die Aufgaben nach Abs. 1 bis 7 wahr; besteht kein Betriebsausschuß, so nimmt der Betriebsrat oder dessen Vorsitzender die Aufgaben nach Abs. 1 bis 7 wahr.“
* **§ 88a Abs 10 ArbVG:** „Bestehen in einem Konzern im Sinne des § 15 des Aktiengesetzes 1965 oder des § 115 des Gesetzes über Gesellschaften mit beschränkter Haftung Teilkonzerne, so nehmen aus den Teilkonzernen die in diesen errichteten Konzernvertretungen an der Errichtung der Konzernvertretung unter sinngemäßer Anwendung der Abs. 1 bis 7 und 9 teil.“
* **§ 88b Abs 2 Satz 1 ArbVG:** „Die Delegierten haben aus ihrer Mitte mit einfacher Mehrheit der abgegebenen Stimmen einen Vorsitzenden und einen oder mehrere Stellvertreter zu wählen.“
* **§ 88b Abs 2 Satz 2 ArbVG:** „Die Wahl ist gültig, wenn zumindest die Hälfte der Delegierten (§ 88a Abs. 6) anwesend ist.“
* **§ 88b Abs 3 Satz 2 ArbVG:** „Er hat mindestens einmal im Jahr die Konzernvertretung zu einer Sitzung einzuberufen; darüber hinaus auch, wenn dies von mindestens einem Viertel der Delegierten verlangt wird.“
* **§ 88b Abs 4 Satz 1 ArbVG:** „Die Konzernvertretung kann mit Mehrheit von zwei Dritteln ihrer Delegierten eine Geschäftsordnung beschließen.“
* **§ 88b Abs 5 Satz 1 ArbVG:** „Die Tätigkeitsdauer der Konzernvertretung beträgt fünf Jahre.“
* **§ 88b Abs 5 Z 3 ArbVG:** „durch die Funktionsunfähigkeit von so vielen Zentralbetriebsräten (Betriebsausschüssen, Betriebsräten), daß nicht mehr mehr als die Hälfte der Arbeitnehmer im Konzern repräsentiert ist,“
* **§ 88b Abs 5 Z 4 ArbVG:** „wenn dies die Konzernvertretung mit einer Mehrheit von zwei Dritteln ihrer Delegierten beschließt oder“
* **§ 88b Abs 5 Z 5 ArbVG:** „wenn das Gericht die Errichtung oder den Beschluß gemäß § 88a Abs. 4 für ungültig erklärt; die Klage ist spätestens einen Monat nach Konstituierung der Konzernvertretung einzubringen.“
* **§ 88b Abs 6 Satz 1 ArbVG:** „Die Mitgliedschaft zur Konzernvertretung beginnt mit der Bekanntgabe des Delegierungsbeschlusses (Abs. 7 und § 88a Abs. 6); sie erlischt, wenn“
* **§ 88b Abs 6 Z 2 ArbVG:** „die Mitgliedschaft zum Zentralbetriebsrat (Betriebsrat) erlischt,“
* **§ 88b Abs 7 Satz 1 ArbVG:** „Spätestens drei Monate vor Ablauf der Tätigkeitsdauer hat eine vom Vorsitzenden einzuberufende Versammlung der Zentralbetriebsratsvorsitzenden die Zahl der jeweiligen Delegierten und Ersatzdelegierten (§ 88a Abs. 6) für die nächste Tätigkeitsdauer mit Beschluß zu bestimmen.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“
* **§ 170 Abs 1 ArbVG:** „Die Tätigkeitsdauer von Organen der betrieblichen Interessenvertretung nach diesem Gesetz sowie der Behindertenvertrauenspersonen nach § 22a BEinstG, die im Zeitraum von 16. März 2020 bis 31. Oktober 2020 endet, verlängert sich bis zur Konstituierung eines entsprechenden Organs der betrieblichen Interessenvertretung, das nach dem 31. Oktober 2020 unter Einhaltung der dafür vorgesehenen Fristen gewählt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz): zu § 88a drei Rechtssätze, zu § 88b keiner unter dieser Norm.

* **RS0051098** (`ECLI:AT:OGH0002:1994:RS0051098`, 8ObA224/94; 1995-01-26): »Bei der klaren Unterscheidung im Arbeitsverfassungsgesetz zwischen Unternehmen und Konzern besteht keine Veranlassung, für den Bereich des ArbVG diesen Begriff einen vom Handelsrecht bzw Gesellschaftsrecht abweichenden Begriffsinhalt zu geben, um die Interessenvertretungsaufgabe des Betriebsrates gemäß § 39 ArbVG rechtlich durchzusetzen.« Einordnung: stützt, dass `KvKonzern.konzern` nach § 15 AktG oder § 115 GmbHG zu beurteilen ist (Wertung des Aufrufers).
* **RS0051087** (`ECLI:AT:OGH0002:1995:RS0051087`, 8ObA338/94; 1995-01-26): »Bei den im ArbVG gebrauchten Begriffen Betrieb - Unternehmen - Konzern handelt es sich um eine Typenreihe, bei der eine typologische Zuordnung vorzunehmen ist. Bei einer solchen Typenreihe gibt es Überschneidungen, die Begriffe bestehen jedoch nebeneinander.« Einordnung: nur zur Abgrenzung, keine Rechenfolge.

## Spannungen

## Befunde

* **Zwei Schwellen nebeneinander (`arbvg_kvErrichtung_grenzen`):** Es braucht zwei Drittel der Zentralbetriebsräte und mehr als die
  Hälfte der im Konzern Beschäftigten; keine der beiden genügt allein. Beschäftigte zählen auch dann mit, wenn ihr Unternehmen
  keinem zustimmenden Zentralbetriebsrat zugehört.
* **Delegierte je Zentralbetriebsrat (`arbvg_kvDelegierte_grenzen`):** Zwei bis 500 Arbeitnehmer, ab dem 501. drei; Bruchteile von 500
  zählen voll.
* **Frühjahr 2020 verlängert (`arbvg_kvEnde_fruehjahr2020`):** Lief die Tätigkeitsdauer zwischen 16. März und 31. Oktober 2020 ab,
  lief sie bis zur Konstituierung eines danach gewählten Organs weiter.

**Annahmen:** Wird ein Betriebsausschuss oder Betriebsrat nach § 88a Abs 8 an Stelle eines Zentralbetriebsrates tätig, steht er in
der Liste wie ein Zentralbetriebsrat. Die Zahl der im Konzern Beschäftigten ist Eingabe (§ 88a Abs 1 letzter Satz: Zahlen der
letzten Zentralbetriebsratswahlen). Die Tätigkeitsdauer wird ab der Konstituierung in Jahren gezählt (§ 61 Abs 1 zweiter Satz mit
dem Beginn nach Ablauf der früheren Dauer nicht gerechnet). Ob eine Verordnung den Endtermin 31. Oktober 2020 verlängert hat
(§ 272 Abs 34), wurde nicht geprüft: Für Abläufe bis 31. Dezember 2020 danach ist das Ergebnis offen. Die Frist des § 88b Abs 7
ist rückwärts ohne Verschiebung an freien Tagen gerechnet (Lesart; die Gegenlesart verschiebt). Allgemeine COVID-Regeln für
Klagefristen im Frühjahr 2020 (§ 88b Abs 5 Z 5) wurden nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p170/abs2: Hemmung der Fristen der §§ 105 Abs 4 und 107 bis 30. April 2020; betrifft Kündigungs- und Entlassungsanfechtung.
* @nicht-modelliert p170/abs3: Betriebsvereinbarungen zur Corona-Kurzarbeit (§ 97 Abs 1 Z 13).
* @nicht-modelliert p170/abs4: Sinngemäße Geltung für Land- und Forstarbeiter.
* @nicht-modelliert p88a/abs3/satz1: Einberufung der Versammlung der Zentralbetriebsratsvorsitzenden durch einen Vorsitzenden; Verfahrensschritt.
* @nicht-modelliert p88a/abs3/satz2: Leitung der Versammlung; Organisation.
* @nicht-modelliert p88a/abs4/satz1: Feststellung der Delegiertenzahl durch Beschluß; das Ergebnis rechnet `kvDelegierte`, der Beschluss selbst ist Verfahrensschritt.
* @nicht-modelliert p88a/abs4/satz2: Bekanntgabe der Delegierten bis zu einem vom Einberufer festgesetzten Termin; der Termin ist frei festzusetzen.
* @nicht-modelliert p88a/abs5: schriftliches Verfahren zulässig; Erlaubnis ohne Voraussetzung.
* @nicht-modelliert p88a/abs6/satz4: Verweis auf die Zählweise des Abs 1 (Eingabe der Arbeitnehmerzahlen).
* @nicht-modelliert p88a/abs6/satz6: angemessene Vertretung der Gruppen ‚soll‘ bedacht werden; Ordnungsgebot ohne Rechtsfolge.
* @nicht-modelliert p88a/abs7/satz3: nachträglich fehlerhafte Berücksichtigung von Unternehmen; Verweis auf die Folge des Satzes 2, deren Eintritt ist eine Tatsachenfrage.
* @nicht-modelliert p88a/abs9: Auflösung sinngemäß nach Abs 1 bis 3 und 5; dieselben Mehrheiten wie bei der Errichtung (`kvErrichtbar` mit den Zustimmungen zur Auflösung).
* @nicht-modelliert p88b/abs1: Einladung zur konstituierenden Sitzung; Verfahrensschritt.
* @nicht-modelliert p88b/abs3/satz1: Vertretung nach außen durch den Vorsitzenden; Organisation.
* @nicht-modelliert p88b/abs4/satz2: Einleitungssatz zur Aufzählung der Regelungsgegenstände der Geschäftsordnung.
* @nicht-modelliert p88b/abs4/z1: Möglicher Inhalt der Geschäftsordnung (Leitungsausschuss, Präsidium).
* @nicht-modelliert p88b/abs4/z2: Möglicher Inhalt der Geschäftsordnung (selbständige Beschlussfassung).
* @nicht-modelliert p88b/abs4/z3: Möglicher Inhalt der Geschäftsordnung (Vertretungsmacht).
* @nicht-modelliert p88b/abs4/z4: Möglicher Inhalt der Geschäftsordnung (Beiziehung mit beratender Stimme).
* @nicht-modelliert p88b/abs5/satz2: Verweis auf § 61 Abs 1 zweiter Satz und Abs 2 (Beginn der Tätigkeitsdauer, Fortführung der Geschäfte); Wahlrechtsmodul `ArbVG.Wahlrecht`.
* @nicht-modelliert p88b/abs7/satz2: Verweis auf das schriftliche Verfahren des § 88a Abs 5.
* @nicht-modelliert p88b/abs7/satz3: Einberufung zur konstituierenden Sitzung; Verfahrensschritt.
* @nicht-modelliert p88b/abs8: schriftliche Mitteilung an die Unternehmen; Ordnungsvorschrift ohne Rechtsfolge im Text.
* @nicht-modelliert p88b/abs9: Verweis auf §§ 62a, 65 Abs 1, 68 und 72; Inhalte beim Betriebsrat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 88a, 88b ArbVG, OGH RS0051098 | `arbvg_kvErrichtung_grenzen`, `arbvg_kvDelegierte_grenzen`, `arbvg_kvBeendigung_faelle`, `arbvg_kvKlage_frist`, `arbvg_kvEnde_fruehjahr2020`

namespace AustrianLawLean.ArbVG.Konzernvertretung88a

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.AVG.Fristen (Kalender fristEndeMonate kalender2026 tagNr)
open AustrianLawLean.NRWO.Mandatsverteilung (dhondtListe)

/-- Konzern, für den eine Konzernvertretung in Betracht kommt. -/
structure KvKonzern where
  /-- Konzern iSd § 15 AktG oder § 115 GmbHG. -/
  konzern : Wertung := offen
  /-- Zahl der Unternehmen mit Betriebsräten. -/
  unternehmenMitBr : Nat

/-- **§ 88a Abs 1 Satz 1:** Kann eine Konzernvertretung errichtet werden? Konzern und Betriebsräte in mehr als einem Unternehmen.
    „Kann“: ob errichtet wird, entscheiden die Zentralbetriebsräte.
    @key 10008329/p88a/abs1/satz1 -/
def kvVoraussetzungen (k : KvKonzern) : Wertung := und k.konzern (ofBool (2 ≤ k.unternehmenMitBr))

/-- Ein Zentralbetriebsrat (oder an seiner Stelle Betriebsausschuss oder Betriebsrat, § 88a Abs 8).
    @key 10008329/p88a/abs8 -/
structure KvZbr where
  /-- Von ihm vertretene Arbeitnehmer (Zahl der letzten Zentralbetriebsratswahl). -/
  vertreten : Nat
  /-- Er hat zugestimmt. -/
  zugestimmt : Bool

/-- **§ 88a Abs 1 Satz 2 und 3:** Zustimmung von mindestens zwei Dritteln der Zentralbetriebsräte, die zusammen mehr als die Hälfte
    der im Konzern beschäftigten Arbeitnehmer repräsentieren.
    @key 10008329/p88a/abs1/satz2
    @key 10008329/p88a/abs1/satz3 -/
def kvZustimmungReicht (zbr : List KvZbr) (beschaeftigte : Nat) : Bool :=
  let dafuer := zbr.filter (·.zugestimmt)
  2 * zbr.length ≤ 3 * dafuer.length && beschaeftigte < 2 * (dafuer.map (·.vertreten)).sum

/-- **§ 88a Abs 1 und 2:** Errichtet, wenn die Zustimmung reicht und die Versammlung der Zentralbetriebsratsvorsitzenden das
    durch Beschluss festgestellt hat.
    @key 10008329/p88a/abs2 -/
def kvErrichtet (k : KvKonzern) (zbr : List KvZbr) (beschaeftigte : Nat) (festgestellt : Bool) : Wertung :=
  und (kvVoraussetzungen k) (ofBool (kvZustimmungReicht zbr beschaeftigte && festgestellt))

/-- **§ 88a Abs 6 Satz 1 bis 3:** Delegierte je Zentralbetriebsrat: zwei bis 500 Arbeitnehmer, für je weitere 500 einer mehr, Bruchteile
    von 500 voll.
    @key 10008329/p88a/abs6/satz1
    @key 10008329/p88a/abs6/satz2
    @key 10008329/p88a/abs6/satz3 -/
def kvDelegierte (vertreten : Nat) : Nat :=
  if vertreten ≤ 500 then 2 else 2 + (vertreten - 500 + 499) / 500

/-- **§ 88a Abs 6 Satz 5:** Verteilung der Delegierten eines Zentralbetriebsrates auf dessen wahlwerbende Gruppen nach d’Hondt
    (`stimmen i` = Stimmen der Gruppe `i`).
    @key 10008329/p88a/abs6/satz5 -/
def kvEntsendung (gruppen : Nat) (vertreten : Nat) (stimmen : Nat → Nat) : List Nat :=
  dhondtListe gruppen (kvDelegierte vertreten) stimmen

/-- Art einer Konzernveränderung während der Tätigkeitsdauer. -/
inductive KvAenderung where
  /-- Ein Unternehmen kommt neu in den Konzern. -/
  | neuesUnternehmen
  /-- Ein Unternehmen scheidet aus. -/
  | ausscheidendesUnternehmen

/-- **§ 88a Abs 7:** Delegierte aus dem Unternehmen: die neuen Zentralbetriebsräte dürfen entsprechend entsenden, die Mitgliedschaft
    der Delegierten ausscheidender Unternehmen endet. Ergebnis: Zahl der Delegierten aus diesem Unternehmen nach der Änderung.
    @key 10008329/p88a/abs7/satz1
    @key 10008329/p88a/abs7/satz2 -/
def kvNachAenderung (art : KvAenderung) (vertreten : Nat) (bisher : Nat) : Nat :=
  match art with
  | .neuesUnternehmen => kvDelegierte vertreten + bisher
  | .ausscheidendesUnternehmen => 0

/-- **§ 88a Abs 10:** Bei Teilkonzernen nehmen die dort errichteten Konzernvertretungen an der Errichtung teil, nicht die
    Zentralbetriebsräte dieser Teilkonzerne unmittelbar. Nimmt aus diesem Bereich eine Vertretung teil? Für einen Teilkonzern ohne
    Konzernvertretung sagt der Satz nichts (`offen`).
    @key 10008329/p88a/abs10 -/
def kvTeilnehmer (imTeilkonzern teilkonzernvertretung : Bool) : Wertung :=
  if !imTeilkonzern || teilkonzernvertretung then ja else offen

/-- **§ 88b Abs 2:** Wahl des Vorsitzenden gültig bei Anwesenheit mindestens der Hälfte der Delegierten, gewählt mit einfacher
    Mehrheit der abgegebenen Stimmen. Unmögliche Zahlen (mehr Anwesende als Delegierte, mehr Stimmen als abgegeben, mehr
    abgegeben als anwesend) geben `none`.
    @key 10008329/p88b/abs2/satz1
    @key 10008329/p88b/abs2/satz2 -/
def kvVorsitzGewaehlt (delegierte anwesend stimmen abgegeben : Nat) : Option Bool :=
  if delegierte < anwesend ∨ anwesend < abgegeben ∨ abgegeben < stimmen then none
  else some (delegierte ≤ 2 * anwesend && abgegeben < 2 * stimmen)

/-- **§ 88b Abs 3 Satz 2:** Muss der Vorsitzende einberufen? Seit dem Jahresbeginn noch keine Sitzung, oder mindestens ein Viertel
    der Delegierten verlangt es.
    @key 10008329/p88b/abs3/satz2 -/
def kvEinberufenPflicht (dieseJahrNochKeine : Bool) (verlangen delegierte : Nat) : Bool :=
  dieseJahrNochKeine || delegierte ≤ 4 * verlangen

/-- **§ 88b Abs 4 und Abs 5 Z 4:** Mehrheit von zwei Dritteln der Delegierten (Geschäftsordnung, Selbstauflösung).
    @key 10008329/p88b/abs4/satz1
    @key 10008329/p88b/abs5/z4 -/
def kvZweiDrittel (stimmen delegierte : Nat) : Bool := 2 * delegierte ≤ 3 * stimmen

/-- Tätigkeitsdauer in Jahren: fünf, für Organe mit Konstituierung bis 31. Dezember 2016 vier.
    @key 10008329/p88b/abs5/satz1 -/
def kvDauerJahre (konstituiert : Datum) : Nat := if konstituiert.lt ⟨2017, 1, 1⟩ then 4 else 5

/-- Folge des § 170 Abs 1 für eine Tätigkeitsdauer, die an einem Tag abläuft. -/
inductive Ablauf2020 where
  /-- Keine Verlängerung: Ablauf am regulären Tag. -/
  | regulaer (tag : Datum)
  /-- Verlängert bis zur Konstituierung des nach dem 31. Oktober 2020 gewählten Organs. -/
  | verlaengert
  /-- Ablauf nach dem 31. Oktober bis Ende 2020: Verlängerung des Endtermins durch Verordnung nicht geprüft. -/
  | offenerEndtermin
  deriving DecidableEq

/-- **§ 170 Abs 1:** Verlängerung, wenn der reguläre Ablauf zwischen 16. März und 31. Oktober 2020 liegt.
    @key 10008329/p170/abs1 -/
def fortdauer2020 (regulaer : Datum) : Ablauf2020 :=
  if (⟨2020, 3, 16⟩ : Datum).le regulaer && regulaer.le ⟨2020, 10, 31⟩ then .verlaengert
  else if (⟨2020, 10, 31⟩ : Datum).lt regulaer && regulaer.le ⟨2020, 12, 31⟩ then .offenerEndtermin
  else .regulaer regulaer

/-- **§ 88b Abs 5 Satz 1 mit § 170 Abs 1:** Ende der Tätigkeitsdauer der Konzernvertretung (Zeitablauf, keine Verschiebung). -/
def kvTaetigkeitsEnde (konstituiert : Datum) : Ablauf2020 := fortdauer2020 (konstituiert.plusJahre (kvDauerJahre konstituiert))

/-- Gründe, die die Tätigkeit vorzeitig beenden (§ 88b Abs 5 Z 1 bis 5). -/
inductive KvEnde where
  /-- Auflösung des Konzerns. -/
  | konzernAufgeloest
  /-- Auflösungsbeschluss der Zentralbetriebsräte nach § 88a Abs 9. -/
  | aufloesungsbeschluss
  /-- Funktionsunfähigkeit so vieler Zentralbetriebsräte, dass nur noch `repraesentiert` von `beschaeftigte` vertreten sind. -/
  | funktionsunfaehig (repraesentiert beschaeftigte : Nat)
  /-- Beschluss der Konzernvertretung selbst. -/
  | eigenerBeschluss (stimmen delegierte : Nat)
  /-- Gerichtliche Ungültigerklärung der Errichtung oder des Beschlusses nach § 88a Abs 4. -/
  | gericht

/-- **§ 88b Abs 5 Satz 3 mit Z 1 bis 5:** Beendet dieser Grund die Tätigkeit?
    @key 10008329/p88b/abs5/satz3
    @key 10008329/p88b/abs5/z1
    @key 10008329/p88b/abs5/z2
    @key 10008329/p88b/abs5/z3
    @key 10008329/p88b/abs5/z4
    @key 10008329/p88b/abs5/z5 -/
def kvBeendet : KvEnde → Bool
  | .konzernAufgeloest => true
  | .aufloesungsbeschluss => true
  | .funktionsunfaehig r b => !(b < 2 * r)
  | .eigenerBeschluss s d => kvZweiDrittel s d
  | .gericht => true

/-- **§ 88b Abs 5 Z 5:** Letzter Tag für die Klage: ein Monat nach Konstituierung (§§ 32, 33 AVG, § 169 ArbVG).
    @key 10008329/p169/t1 -/
def kvKlageEnde (k : Kalender) (konstituiert : Datum) : Nat := fristEndeMonate k konstituiert 1

/-- **§ 88b Abs 6:** Erlischt die Mitgliedschaft? Ende der Tätigkeitsdauer, Erlöschen der Mitgliedschaft zum Zentralbetriebsrat,
    Rücktritt oder Abberufung.
    @key 10008329/p88b/abs6/satz1
    @key 10008329/p88b/abs6/z1
    @key 10008329/p88b/abs6/z2
    @key 10008329/p88b/abs6/z3 -/
def kvMitgliedschaftErloschen (dauerBeendet zbrMitgliedschaftErloschen ruecktrittOderAbberufung : Bool) : Bool :=
  dauerBeendet || zbrMitgliedschaftErloschen || ruecktrittOderAbberufung

/-- **§ 88b Abs 7 Satz 1:** Die Versammlung bestimmt spätestens drei Monate vor Ablauf der Tätigkeitsdauer die Delegiertenzahl:
    letzter Tag dafür, gezählt drei Monate vor dem Ende (Rückwärtsfrist; ohne Verschiebung an freien Tagen, Lesart).
    @key 10008329/p88b/abs7/satz1 -/
def kvVorbereitungSpaetestens (ablauf : Datum) : Datum := monateZurueck ablauf 3

/-! ## Grenzfälle -/

/-- **Satz (§ 88a Abs 1):** Zwei Zentralbetriebsräte in einem Unternehmen genügen nicht; zwei Unternehmen mit Betriebsrat schon. -/
theorem arbvg_kvVoraussetzungen_faelle :
    kvVoraussetzungen ⟨ja, 2⟩ = ja ∧ kvVoraussetzungen ⟨ja, 1⟩ = nein ∧ kvVoraussetzungen ⟨offen, 2⟩ = offen ∧
    kvVoraussetzungen ⟨nein, 5⟩ = nein := by decide

/-- **Satz (§ 88a Abs 1 Satz 2):** Zwei von drei Zentralbetriebsräten mit 501 von 1 000 Beschäftigten genügen; 500 genügen nicht; einer
    mit 900 genügt nicht. -/
theorem arbvg_kvErrichtung_grenzen :
    kvZustimmungReicht [⟨300, true⟩, ⟨201, true⟩, ⟨400, false⟩] 1000 = true ∧
    kvZustimmungReicht [⟨300, true⟩, ⟨200, true⟩, ⟨400, false⟩] 1000 = false ∧
    kvZustimmungReicht [⟨900, true⟩, ⟨50, false⟩, ⟨50, false⟩] 1000 = false ∧
    kvZustimmungReicht [⟨300, true⟩, ⟨300, true⟩, ⟨100, false⟩] 1000 = true ∧
    kvErrichtet ⟨ja, 2⟩ [⟨300, true⟩, ⟨300, true⟩, ⟨100, false⟩] 1000 false = nein := by decide

/-- **Satz (§ 88a Abs 6):** 500 Arbeitnehmer zwei Delegierte, 501 drei, 1 000 drei, 1 001 vier. -/
theorem arbvg_kvDelegierte_grenzen :
    kvDelegierte 1 = 2 ∧ kvDelegierte 500 = 2 ∧ kvDelegierte 501 = 3 ∧ kvDelegierte 1000 = 3 ∧ kvDelegierte 1001 = 4 := by decide

/-- **Satz (Entsendung nach d’Hondt):** Bei drei Delegierten und 60 zu 40 Stimmen erhält die erste Gruppe zwei. -/
theorem arbvg_kvEntsendung_beispiel :
    kvEntsendung 2 501 (fun i => if i = 0 then 60 else 40) = [2, 1] := by decide +kernel

/-- **Satz (§ 88a Abs 7, 10):** Neue Unternehmen bringen ihre Delegierten dazu, ausscheidende verlieren sie; im Teilkonzern mit
    Konzernvertretung nimmt diese teil, ohne sie ist offen. -/
theorem arbvg_kvAenderung_faelle :
    kvNachAenderung .neuesUnternehmen 501 0 = 3 ∧ kvNachAenderung .ausscheidendesUnternehmen 501 3 = 0 ∧
    kvTeilnehmer true false = offen ∧ kvTeilnehmer true true = ja ∧ kvTeilnehmer false false = ja := by decide

/-- **Satz (§ 88b Abs 2 und 3):** Die Hälfte anwesend genügt; bei Stimmengleichheit ist niemand gewählt; ein Viertel verlangt die
    Sitzung. -/
theorem arbvg_kvVorsitz_grenzen :
    kvVorsitzGewaehlt 10 5 3 5 = some true ∧ kvVorsitzGewaehlt 10 4 3 4 = some false ∧
    kvVorsitzGewaehlt 10 6 3 6 = some false ∧ kvVorsitzGewaehlt 10 20 30 5 = none ∧ kvVorsitzGewaehlt 10 11 3 5 = none ∧
    kvVorsitzGewaehlt 10 5 3 6 = none ∧ kvVorsitzGewaehlt 10 6 4 3 = none ∧
    kvEinberufenPflicht false 3 12 = true ∧ kvEinberufenPflicht false 2 12 = false ∧ kvEinberufenPflicht true 0 12 = true := by decide

/-- **Satz (§ 88b Abs 5):** Genau die Hälfte repräsentiert beendet die Tätigkeit, mehr als die Hälfte nicht; acht von zwölf Delegierten
    sind zwei Drittel. -/
theorem arbvg_kvBeendigung_faelle :
    kvBeendet (.funktionsunfaehig 500 1000) = true ∧ kvBeendet (.funktionsunfaehig 501 1000) = false ∧
    kvBeendet (.eigenerBeschluss 8 12) = true ∧ kvBeendet (.eigenerBeschluss 7 12) = false ∧
    kvBeendet .gericht = true ∧ kvBeendet .konzernAufgeloest = true ∧ kvBeendet .aufloesungsbeschluss = true := by decide

/-- **Satz (Dauer, Mitgliedschaft):** Fünf Jahre, vor 2017 vier; jeder der drei Gründe beendet die Mitgliedschaft. -/
theorem arbvg_kvDauer_grenzen :
    kvDauerJahre ⟨2016, 12, 31⟩ = 4 ∧ kvDauerJahre ⟨2017, 1, 1⟩ = 5 ∧ kvMitgliedschaftErloschen false true false = true ∧
    kvMitgliedschaftErloschen false false false = false := by decide

/-- **Satz (§ 170 Abs 1):** Konstituiert am 1. Juni 2016 (vier Jahre) lief die Konzernvertretung weiter; 15. März 2020 nicht, 16. März
    und 31. Oktober schon, danach bis Jahresende offen, 2021 regulär. -/
theorem arbvg_kvEnde_fruehjahr2020 :
    kvTaetigkeitsEnde ⟨2016, 6, 1⟩ = .verlaengert ∧ fortdauer2020 ⟨2020, 3, 15⟩ = .regulaer ⟨2020, 3, 15⟩ ∧
    fortdauer2020 ⟨2020, 3, 16⟩ = .verlaengert ∧ fortdauer2020 ⟨2020, 10, 31⟩ = .verlaengert ∧
    fortdauer2020 ⟨2020, 11, 1⟩ = .offenerEndtermin ∧ fortdauer2020 ⟨2020, 12, 31⟩ = .offenerEndtermin ∧
    fortdauer2020 ⟨2021, 1, 1⟩ = .regulaer ⟨2021, 1, 1⟩ ∧ kvTaetigkeitsEnde ⟨2024, 2, 29⟩ = .regulaer ⟨2029, 2, 28⟩ := by
  decide +kernel

/-- **Satz (§ 88b Abs 7):** Läuft die Tätigkeit am 31. Mai 2027 ab, ist der letzte Tag der 28. Februar 2027. -/
theorem arbvg_kvVorbereitung_beispiel :
    kvVorbereitungSpaetestens ⟨2027, 5, 31⟩ = ⟨2027, 2, 28⟩ := by decide +kernel

/-- **Satz (§ 88b Abs 5 Z 5 mit § 169):** Konstituiert am 10. April 2026: letzter Tag der Klage ist Montag, 11. Mai 2026 (der 10. ist
    Sonntag). -/
theorem arbvg_kvKlage_frist :
    kvKlageEnde kalender2026 ⟨2026, 4, 10⟩ = tagNr 2026 5 11 := by decide +kernel

/-- **Satz (§ 88a Abs 1, 7 und § 88b Abs 3):** Zwei von vier Zentralbetriebsräten sind keine zwei Drittel; neue Delegierte kommen zu
    den bisherigen; zwei von zehn Delegierten sind kein Viertel. -/
theorem arbvg_kvSchwellen_weitere :
    kvZustimmungReicht [⟨400, true⟩, ⟨400, true⟩, ⟨50, false⟩, ⟨50, false⟩] 900 = false ∧
    kvNachAenderung .neuesUnternehmen 501 2 = 5 ∧ kvEinberufenPflicht false 2 10 = false := by decide

/-- **Satz (§ 88b Abs 2):** Alle Delegierten anwesend und alle Stimmen für eine Person sind möglich. -/
theorem arbvg_kvVorsitz_alle_stimmen :
    kvVorsitzGewaehlt 10 10 6 10 = some true ∧ kvVorsitzGewaehlt 10 5 5 5 = some true := by decide

end AustrianLawLean.ArbVG.Konzernvertretung88a
