import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Arbeitspflicht

/-!
# Strafvollzug: Betreuung, Unterricht und Freizeit (§§ 56 bis 63 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 56 (`NOR12028215`), § 57 (`NOR12028216`), § 58 (`NOR12037105`), § 59 (`NOR12037106`), § 60 (`NOR12028219`), § 61 (`NOR12028220`), § 62 (`NOR12037107`), § 63 (`NOR12037108`).
**Ab wann:** §§ 56, 57, 61 seit 1970, § 60 seit 1. Jänner 1972, §§ 58, 59, 62, 63 seit 1. Jänner 1994. Die Funktionen zu § 56 und § 57 haben keinen Stichtag (Wortlaut unverändert seit 1970). Alle anderen rechnen ab dem 1. Jänner 1994, weil sie auf § 58 Abs 2 (Verhältnisse der Anstalt), § 62 oder § 63 in der heutigen Fassung aufbauen, deren frühere Fassungen nicht gelesen sind; die beiden Funktionen allein zu § 60 Abs 2 (Zurückhalten, Abnahme der Zeitung) rechnen ab dem 1. Jänner 1972. Davor keine Antwort.

Zitate:
* **§ 56 StVG:**
  * § 56 Abs 1 Satz 1: „Bei der Durchführung aller Maßnahmen des Strafvollzuges ist eine erzieherische Einwirkung auf die Strafgefangenen anzustreben.“
  * § 56 Abs 1 Satz 2: „Außerdem sollen die Strafgefangenen in Einzel- und Gruppenaussprachen sowie auf andere geeignete Weise noch besonders erzieherisch betreut werden.“
  * § 56 Abs 2: „In Anstalten, in denen dies im Hinblick auf die durchschnittliche Zahl der dort angehaltenen Strafgefangenen und die durchschnittliche Dauer ihrer Strafzeit den Grundsätzen einer sparsamen, wirtschaftlichen und zweckmäßigen Verwaltung nicht widerspricht, sind Strafgefangene, bei denen dies zur Erreichung des erzieherischen Zweckes der Freiheitsstrafe (§ 20 Abs. 1) zweckmäßig erscheint, auch psychohygienisch und psychotherapeutisch zu betreuen.“
* **§ 57 StVG:**
  * § 57 Abs 1 Satz 1: „In Anstalten, in denen dies im Hinblick auf die durchschnittliche Zahl der dort angehaltenen Strafgefangenen und die durchschnittliche Dauer ihrer Strafzeit mit den Grundsätzen einer sparsamen, wirtschaftlichen und zweckmäßigen Verwaltung vereinbar ist, ist Vorsorge dafür zu treffen, daß Strafgefangene, denen die Kenntnisse und Fertigkeiten mangeln, deren Vermittlung Aufgabe der Volksschulen ist, den erforderlichen Unterricht erhalten können.“
  * § 57 Abs 1 Satz 2: „Unter den gleichen Voraussetzungen sind in den Anstalten für geeignete Strafgefangene regelmäßige Fortbildungskurse abzuhalten.“
  * § 57 Abs 2 Satz 1: „Die Strafgefangenen dürfen an Fernlehrgängen teilnehmen.“
  * § 57 Abs 2 Satz 2: „Sie dürfen hiefür auch Gelder verwenden, die ihnen sonst im Strafvollzuge nicht zur Verfügung stehen.“
  * § 57 Abs 2 Satz 3: „Im Falle eines Mißbrauches ist die weitere Teilnahme an dem Lehrgang zu untersagen.“
  * § 57 Abs 3: „Der Unterricht und die mit der Teilnahme an Fernlehrgängen verbundenen Tätigkeiten sind in der arbeitsfreien Zeit vorzunehmen.“
* **§ 58 StVG:**
  * § 58 Abs 1 Satz 1: „Die Strafgefangenen sind zu einer sinnvollen Verwendung ihrer Freizeit anzuhalten und dabei erforderlichenfalls anzuleiten.“
  * § 58 Abs 1 Satz 2: „Zu diesem Zweck ist ihnen insbesondere Gelegenheit zum Lesen, zur Teilnahme am Empfang von Rundfunksendungen (Hörfunk und Fernsehen), zu sportlicher Betätigung oder, unbeschadet des § 30 Abs. 2, zu Gesellschaftsspielen zu geben.“
  * § 58 Abs 2: „Soweit es unter Berücksichtigung der Verhältnisse der Anstalt ohne Beeinträchtigung des Dienstes und der Sicherheit und Ordnung möglich ist, sind die Strafgefangenen berechtigt, sich eigene Bücher und Zeitschriften zu verschaffen (§ 60), in der Freizeit zu arbeiten (§ 61), schriftliche Aufzeichnungen zu führen (§ 62) sowie zu zeichnen und zu malen (§ 63) und an Veranstaltungen teilzunehmen (§ 65).“
* **§ 59 StVG:**
  * § 59 Satz 1: „In jeder Anstalt zum Vollzug von Freiheitsstrafen ist eine Bücherei einzurichten, aus der die Strafgefangenen Bücher und Zeitschriften entlehnen können.“
  * § 59 Satz 2: „Bei der Ausstattung der Büchereien ist auf den Standard öffentlicher Büchereien Bedacht zu nehmen.“
* **§ 60 StVG:**
  * § 60 Abs 1 Satz 1: „Die Strafgefangenen dürfen sich zum Zwecke ihrer Fortbildung oder Unterhaltung auf eigene Kosten Bücher beschaffen und eine Zeitung oder Zeitschrift halten, soweit davon keine Gefährdung der Sicherheit und Ordnung in der Anstalt oder des erzieherischen Zwecks der Strafe zu befürchten ist.“
  * § 60 Abs 1 Satz 2: „Für die Beschaffung von Büchern, die ihrer Fortbildung dienen, dürfen Strafgefangene auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“
  * § 60 Abs 2 Satz 1: „Zeitungen und Zeitschriften sind ausschließlich durch Vermittlung der Anstalt zu beziehen.“
  * § 60 Abs 2 Satz 2: „Die Anstalt hat Einzelnummern oder Teile derselben, von denen eine Gefährdung der im Abs. 1 bezeichneten Art zu besorgen ist, zurückzuhalten oder in einer dem Gebote der Wirtschaftlichkeit entsprechenden Weise unkenntlich zu machen.“
  * § 60 Abs 2 Satz 3: „Zeitungen, die Strafgefangenen eingehändigt worden sind, sind ihnen wenigstens eine Woche hindurch zu belassen und sodann wieder abzunehmen; mit der Abnahme gehen sie in das Eigentum des Bundes über.“
* **§ 61 StVG:**
  * § 61 Satz 1: „Die Strafgefangenen dürfen in der Freizeit in ihren Hafträumen Arbeiten der im § 45 Abs. 2 zweiter Satz bezeichneten Art für Rechnung des Bundes (§ 51) verrichten oder für wohltätige Zwecke arbeiten.“
  * § 61 Satz 2: „Ebenso dürfen sie für sich und ihre Angehörigen Gegenstände anfertigen, die zum persönlichen Gebrauch bestimmt sind.“
  * § 61 Satz 3: „Arbeiten, durch die die Sicherheit und Ordnung in der Anstalt gefährdet oder Mitgefangene belästigt würden, sind verboten.“
* **§ 62 StVG:**
  * § 62 Satz 1: „Die Strafgefangenen dürfen in der Freizeit persönliche Aufzeichungen führen.“
  * § 62 Satz 2: „Ist auf Grund bestimmter Tatsachen ein Mißbrauch zu befürchten, so kann der Anstaltsleiter oder ein von ihm damit besonders beauftragter Strafvollzugsbediensteter Einsicht in diese Aufzeichnungen nehmen; bestätigt sich dabei eine solche Befürchtung, so sind die Aufzeichnungen dem Strafgefangenen abzunehmen.“
  * § 62 Satz 3: „In diesem Falle sind sie zu den Personalakten zu nehmen und dem Strafgefangenen bei seiner Entlassung auszuhändigen, soweit nicht zu befürchten ist, daß der Entlassene davon zum Zwecke der Begehung einer gerichtlich strafbaren Handlung Gebrauch machen werde.“
* **§ 63 StVG:**
  * § 63: „Die Strafgefangenen sind berechtigt, in der Freizeit in angemessenem Umfang zu zeichnen, zu malen oder sich sonst bildnerisch zu betätigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen: Justiz § 60 1, sonst keine; VwGH § 56 3, § 57 8, § 58 10, § 60 9, § 62 1; VfGH § 58 1, § 60 7, § 62 1.

* **§ 58, VfGH B569/80:** § 58 Abs 1 ist ausreichend bestimmt; kein eigenes Radio.
* **§ 57 und § 58, VwGH 1579/70 und 85/01/0031:** Kein Recht auf eigenes Radio; kein Anspruch auf Programmwünsche.
* **§ 57 Abs 2, VwGH 1849/79:** Die Bewilligung eines Fernlehrgangs hängt davon ab, ob alle Tätigkeiten nach §§ 61 bis 65 gebilligt werden können (ältere Rechtslage).
* **§ 60 Abs 1, OGH RS0088380:** »ein Abonnementbezug durch Vermittlung der Anstalt fällt stets unter § 60 Abs 1 StVG.«
* **§ 60 und § 24 Abs 3 Z 3, VwGH 2005/06/0345** (`ECLI:AT:VWGH:2006:2005060345.X00`, Volltext gelesen): Wer ein Abspielgerät benützen darf, dem kann ein Anspruch auf bestimmte Filme nicht von vornherein abgesprochen werden: Ein Recht auf Anschaffung und Betrachten eines bestimmten DVD-Films »generell zu verneinen, ist unzutreffend« (`ECLI:AT:VWGH:2006:2005060345.X00`). Geprüft wird im Einzelfall unter Beachtung der Zwecke des § 20 und sinngemäß nach den Grundsätzen des § 60.
* **§ 60 Abs 1 und § 20, VwGH 2010/06/0065** (`ECLI:AT:VWGH:2010:2010060065.X00`, Volltext gelesen): Der Anspruch ist nicht uneingeschränkt; »die Ausfolgung von Filmen, die diesem erzieherischen Zweck zuwiderlaufen, nicht statthaft ist« (`ECLI:AT:VWGH:2010:2010060065.X00`). Filme selbst rechnet das Modul nicht.
* **§ 60 Abs 1, VwGH 84/12/0029:** Kein Recht auf pornografische Hefte aus § 60 Abs 1.
* **§ 60 Abs 1, VwGH 1505/71:** Frühere Rechtslage: Bücher nur vom Hausgeld; heute nennt Abs 1 Satz 2 auch andere Gelder.
* **§ 60 Abs 2, VwGH 99/20/0389 und 99/20/0247:** Der erste Satz gilt auch in der Untersuchungshaft und ist verfassungsrechtlich unbedenklich.
* **§ 62, VwGH 1580/70:** Kein Recht auf eine Schreibmaschine.
* **§ 60 Abs 2, VfGH B2272/98:** Zeitungen dürfen auf eigene Kosten erworben werden, aber nur durch Vermittlung der Anstalt.

## Spannungen

**Wortlautfragen:**
* § 58 Abs 2 macht die Rechte nach §§ 60 bis 63 von den Verhältnissen der Anstalt abhängig; die Funktionen nehmen das als Eingabe.
* § 60 Abs 2 Satz 3: ‚wenigstens eine Woche hindurch‘; der siebte Tag ist offen.
* § 62 Satz 1 lautet im RIS ‚Aufzeichungen‘ (Schreibweise).
* § 62 Satz 2: Art 8 EMRK nur als Hinweis.

## Befunde

* **Zeitungen nur über die Anstalt und höchstens eine, Bücher auch sonst und ohne Zahlengrenze (`stvgLesenGrenzen`).**
* **Aufzeichnungen: Einsicht nur bei bestimmten Tatsachen, Abnahme nach Bestätigung, Aushändigung bei der Entlassung außer bei befürchteter Straftat (`stvgAufzeichnungenGrenzen`).**

**Annahmen:** ‚in angemessenem Umfang‘ ist Wertung. Die Freizeit ist eine Eingabe (nicht aus Tageszeiten berechnet). **Lesart zu § 61:** Satz 1 nennt den Haftraum, Satz 2 beginnt mit ‚Ebenso‘ und nennt ihn nicht; das Modell verlangt den Haftraum und die Freizeit auch für Gegenstände zum persönlichen Gebrauch. Die Gegenlesart ließe solche Arbeiten auch außerhalb des Haftraums zu (`stvgFreizeitarbeitGrenzen`).

## Nicht modelliert

* Die Veranstaltungen (§ 65) und die Bedachtnahme auf fremdsprachige Gefangene (§ 65a), spätere Pakete.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56 bis 63 StVG (Betreuung, Unterricht, Fernlehrgänge, Bücher und Zeitungen, Freizeitarbeit, Aufzeichnungen, Malen), OGH RS0088380 | `stvgBildungUndBetreuung`, `stvgLesenGrenzen`, `stvgFreizeitarbeitGrenzen`, `stvgAufzeichnungenGrenzen`

namespace AustrianLawLean.StVG.Freizeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Arbeitspflicht (Arbeitsart artNachP45Abs2Satz2)

/-- Ältester Stand des § 60 (1. Jänner 1972). -/
def standP60 : Datum := ⟨1972, 1, 1⟩
/-- Ältester gelesener Stand der §§ 58, 62 und 63 (1. Jänner 1994). -/
def standP58 : Datum := ⟨1994, 1, 1⟩

/-! ## §§ 56 und 57: Betreuung und Unterricht -/

/-- § 56 Abs 2: Psychohygienische und psychotherapeutische Betreuung, wo mit sparsamer, wirtschaftlicher und zweckmäßiger Verwaltung vereinbar und für den erzieherischen Zweck (§ 20 Abs 1) zweckmäßig.
@key p56/abs2
@nicht-modelliert p56/abs1/satz1: Ziel erzieherischer Einwirkung
@nicht-modelliert p56/abs1/satz2: Soll-Vorgabe zur Betreuung -/
def therapeutischeBetreuung (vereinbarMitVerwaltungsgrundsaetzen fuerErziehungszweckZweckmaessig : Wertung) : Folge :=
  Folge.wenn (Wertung.und vereinbarMitVerwaltungsgrundsaetzen fuerErziehungszweckZweckmaessig)

/-- Bildungsangebot nach § 57 Abs 1. -/
inductive Bildungsangebot where
  /-- Unterricht in Kenntnissen der Volksschule. -/
  | volksschulunterricht (kenntnisseFehlen : Wertung)
  /-- Fortbildungskurse für geeignete Gefangene. -/
  | fortbildungskurs (geeignet : Wertung)
  deriving DecidableEq, Repr

/-- § 57 Abs 1: Vorsorge für Unterricht und Fortbildungskurse, soweit mit den Verwaltungsgrundsätzen vereinbar.
@key p57/abs1/satz1
@key p57/abs1/satz2 -/
def bildungsangebotPflicht (vereinbarMitVerwaltungsgrundsaetzen : Wertung) : Bildungsangebot → Folge
  | .volksschulunterricht k => Folge.wenn (Wertung.und vereinbarMitVerwaltungsgrundsaetzen k)
  | .fortbildungskurs g => Folge.wenn (Wertung.und vereinbarMitVerwaltungsgrundsaetzen g)

/-- § 57 Abs 2: Fernlehrgänge dürfen besucht werden; bei Mißbrauch ist die weitere Teilnahme zu untersagen. Die Gelder regelt `StVG.BesitzUndBezug.darfAusgeben`.
@key p57/abs2/satz1
@key p57/abs2/satz3
@nicht-modelliert p57/abs3: Zeitlage in der arbeitsfreien Zeit -/
def fernlehrgangTeilnahme (missbrauch : Wertung) : Folge := Folge.wenn (Wertung.nicht missbrauch)

/-! ## § 58 Abs 2: eigene Beschäftigung -/

/-- § 58 Abs 2: Die eigenen Beschäftigungen bestehen nur, soweit es ohne Beeinträchtigung des Dienstes und der Sicherheit und Ordnung möglich ist. -/
def nachVerhaeltnissenMoeglich (tag : Datum) (dienstBeeintraechtigt sicherheitOderOrdnungBeeintraechtigt : Wertung) : Option Wertung :=
  if !seit standP58 tag then none
  else some (Wertung.nicht (Wertung.oder dienstBeeintraechtigt sicherheitOderOrdnungBeeintraechtigt))

/-! ## §§ 60 bis 63 -/

/-- Lesestoff. -/
inductive Lesestoff where
  | buch
  | zeitungOderZeitschrift
  deriving DecidableEq, Repr

/-- § 60 Abs 1 Satz 1 und Abs 2 Satz 1: Eigene Bücher und eine Zeitung oder Zeitschrift zur Fortbildung oder Unterhaltung auf eigene Kosten, soweit keine Gefährdung der Sicherheit und Ordnung oder des erzieherischen Zwecks zu befürchten
ist; höchstens eine Zeitung oder Zeitschrift, und Zeitungen und Zeitschriften nur durch Vermittlung der Anstalt. `haeltBereitsEine` sagt, ob schon eine Zeitung oder Zeitschrift gehalten wird; für Bücher ist die Angabe ohne Wirkung.
@key p58/abs2
@key p60/abs1/satz1
@key p60/abs2/satz1
@nicht-modelliert p58/abs1/satz1: Anhaltung zur sinnvollen Freizeit, Auftrag
@nicht-modelliert p58/abs1/satz2: Gelegenheit zu Beschäftigungen, Auftrag ohne Anspruch auf eine bestimmte (VwGH 85/01/0031)
@nicht-modelliert p59/t1/satz1: Büchereipflicht der Anstalt
@nicht-modelliert p59/t1/satz2: Ausstattungsmaßstab -/
def eigenesLesen (tag : Datum) (s : Lesestoff) (moeglich : Wertung) (aufEigeneKosten zurFortbildungOderUnterhaltung durchVermittlungDerAnstalt haeltBereitsEine : Bool)
    (gefaehrdungSicherheitOderOrdnung gefaehrdungErzieherischerZweck : Wertung) : Option Folge :=
  if !seit standP58 tag then none
  else some (Folge.wenn (Wertung.und (Wertung.und moeglich (Wertung.ofBool (aufEigeneKosten && zurFortbildungOderUnterhaltung
      && (s == .buch || (durchVermittlungDerAnstalt && !haeltBereitsEine)))))
    (Wertung.nicht (Wertung.oder gefaehrdungSicherheitOderOrdnung gefaehrdungErzieherischerZweck))))

/-- § 60 Abs 2 Satz 2: Einzelnummern oder Teile mit Gefährdung der in Abs 1 bezeichneten Art sind zurückzuhalten oder unkenntlich zu machen.
@key p60/abs2/satz2 -/
def zurueckhaltenOderUnkenntlichMachen (tag : Datum) (gefaehrdungSicherheitOderOrdnung gefaehrdungErzieherischerZweck : Wertung) : Option Folge :=
  if !seit standP60 tag then none
  else some (Folge.wenn (Wertung.oder gefaehrdungSicherheitOderOrdnung gefaehrdungErzieherischerZweck))

/-- § 60 Abs 2 Satz 3: Eingehändigte Zeitungen sind wenigstens eine Woche zu belassen und dann abzunehmen (sie gehen mit der Abnahme ins Eigentum des Bundes). Am siebten Tag offen.
@key p60/abs2/satz3 -/
def zeitungAbzunehmen (tag : Datum) (tageSeitEinhaendigung : Nat) : Option Folge :=
  if !seit standP60 tag then none
  else some (if tageSeitEinhaendigung < 7 then .ausgeschlossen else if tageSeitEinhaendigung = 7 then .offen else .besteht)

/-- § 61: Arbeiten in der Freizeit im Haftraum: der in § 45 Abs 2 Satz 2 bezeichneten Art für den Bund oder für wohltätige Zwecke, oder Gegenstände zum persönlichen Gebrauch für sich und Angehörige. -/
inductive Freizeitarbeit where
  | fuerBundOderWohltaetig (art : Arbeitsart) (wohltaetig : Bool)
  | eigenerGebrauch (fuerSichOderAngehoerige : Bool)
  deriving DecidableEq, Repr

/-- § 61: Darf in der Freizeit im Haftraum gearbeitet werden? Verboten sind Arbeiten, die die Sicherheit und Ordnung gefährden oder Mitgefangene belästigen.
@key p61/t1/satz1
@key p61/t1/satz2
@key p61/t1/satz3 -/
def arbeitInDerFreizeit (tag : Datum) (moeglich : Wertung) (imHaftraum inDerFreizeit : Bool) (a : Freizeitarbeit)
    (gefaehrdetSicherheitOderOrdnung belaestigtMitgefangene : Wertung) : Option Folge :=
  if !seit standP58 tag then none
  else
  let art : Bool := match a with
    | .fuerBundOderWohltaetig x w => w || artNachP45Abs2Satz2 x
    | .eigenerGebrauch e => e
  some (Folge.wenn (Wertung.und (Wertung.und moeglich (Wertung.ofBool (imHaftraum && inDerFreizeit && art)))
    (Wertung.nicht (Wertung.oder gefaehrdetSicherheitOderOrdnung belaestigtMitgefangene))))

/-- § 62 Satz 1: Persönliche Aufzeichnungen in der Freizeit.
@key p62/t1/satz1 -/
def aufzeichnungenFuehren (tag : Datum) (moeglich : Wertung) (inDerFreizeit : Bool) : Option Folge :=
  if !seit standP58 tag then none
  else some (Folge.wenn (Wertung.und moeglich (Wertung.ofBool inDerFreizeit)))

/-- § 62 Satz 2 erster Halbsatz: Einsicht kann nehmen, wenn auf Grund bestimmter Tatsachen ein Mißbrauch zu befürchten ist, der Anstaltsleiter oder ein besonders beauftragter Bediensteter. -/
def einsichtZulaessig (tag : Datum) (bestimmteTatsachenFuerMissbrauch : Wertung) (anstaltsleiter besondersBeauftragt : Bool) : Option Folge :=
  if !seit standP58 tag then none
  else some <| Folge.nurWenn (Wertung.und bestimmteTatsachenFuerMissbrauch (Wertung.ofBool (anstaltsleiter || besondersBeauftragt)))

/-- § 62 Satz 2 zweiter Halbsatz: Bestätigt sich die Befürchtung bei der Einsicht, sind die Aufzeichnungen abzunehmen.
@key p62/t1/satz2 -/
def aufzeichnungenAbzunehmen (tag : Datum) (einsichtGenommen : Bool) (befuerchtungBestaetigt : Wertung) : Option Folge :=
  if !seit standP58 tag then none
  else some <| Folge.wenn (Wertung.und (Wertung.ofBool einsichtGenommen) befuerchtungBestaetigt)

/-- § 62 Satz 3: Abgenommene Aufzeichnungen (zu den Personalakten) sind bei der Entlassung auszuhändigen, soweit nicht eine Verwendung zu einer gerichtlich strafbaren Handlung zu befürchten ist.
@key p62/t1/satz3 -/
def beiEntlassungAuszuhaendigen (tag : Datum) (abgenommen : Bool) (strafbareVerwendungZuBefuerchten : Wertung) : Option Folge :=
  if !seit standP58 tag then none
  else some <| if abgenommen then Folge.wenn (Wertung.nicht strafbareVerwendungZuBefuerchten) else .nichtGeregelt

/-- § 63: Zeichnen, Malen oder sonst bildnerisch betätigen, in der Freizeit, in angemessenem Umfang.
@key p63/t1 -/
def bildnerischBetaetigen (tag : Datum) (moeglich : Wertung) (inDerFreizeit : Bool) (angemessenerUmfang : Wertung) : Option Folge :=
  if !seit standP58 tag then none
  else some <| Folge.wenn (Wertung.und (Wertung.und moeglich (Wertung.ofBool inDerFreizeit)) angemessenerUmfang)

/-! ## Sätze -/

/-- §§ 56, 57, 58: Vorsorge nur mit beiden Merkmalen; Mißbrauch beendet den Fernlehrgang; die Verhältnisse der Anstalt. -/
theorem stvgBildungUndBetreuung :
    therapeutischeBetreuung .ja .ja = .besteht ∧ therapeutischeBetreuung .nein .ja = .ausgeschlossen ∧ therapeutischeBetreuung .ja .nein = .ausgeschlossen
      ∧ bildungsangebotPflicht .ja (.volksschulunterricht .ja) = .besteht ∧ bildungsangebotPflicht .ja (.volksschulunterricht .nein) = .ausgeschlossen
      ∧ bildungsangebotPflicht .nein (.fortbildungskurs .ja) = .ausgeschlossen ∧ bildungsangebotPflicht .ja (.fortbildungskurs .offen) = .offen
      ∧ fernlehrgangTeilnahme .ja = .ausgeschlossen ∧ fernlehrgangTeilnahme .nein = .besteht
      ∧ nachVerhaeltnissenMoeglich ⟨2026, 11, 1⟩ .nein .nein = some .ja ∧ nachVerhaeltnissenMoeglich ⟨2026, 11, 1⟩ .ja .nein = some .nein
      ∧ nachVerhaeltnissenMoeglich ⟨2026, 11, 1⟩ .nein .ja = some .nein := by decide

/-- § 60: Zeitungen nur durch die Anstalt und nur eine, Bücher auch sonst und auch neben der Zeitung; Gefährdung schließt aus; die Woche beidseitig. -/
theorem stvgLesenGrenzen :
    eigenesLesen ⟨2026, 11, 1⟩ .buch .ja true true false false .nein .nein = some .besteht
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .buch .ja true true false true .nein .nein = some .besteht
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .zeitungOderZeitschrift .ja true true false false .nein .nein = some .ausgeschlossen
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .zeitungOderZeitschrift .ja true true true false .nein .nein = some .besteht
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .zeitungOderZeitschrift .ja true true true true .nein .nein = some .ausgeschlossen
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .buch .ja false true true false .nein .nein = some .ausgeschlossen
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .buch .ja true false true false .nein .nein = some .ausgeschlossen
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .buch .ja true true true false .ja .nein = some .ausgeschlossen
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .buch .ja true true true false .nein .ja = some .ausgeschlossen
      ∧ eigenesLesen ⟨2026, 11, 1⟩ .buch .nein true true true false .nein .nein = some .ausgeschlossen
      ∧ zurueckhaltenOderUnkenntlichMachen ⟨2026, 11, 1⟩ .nein .ja = some .besteht ∧ zurueckhaltenOderUnkenntlichMachen ⟨2026, 11, 1⟩ .ja .nein = some .besteht
      ∧ zurueckhaltenOderUnkenntlichMachen ⟨2026, 11, 1⟩ .nein .nein = some .ausgeschlossen
      ∧ zeitungAbzunehmen ⟨2026, 11, 1⟩ 6 = some .ausgeschlossen ∧ zeitungAbzunehmen ⟨2026, 11, 1⟩ 7 = some .offen ∧ zeitungAbzunehmen ⟨2026, 11, 1⟩ 8 = some .besteht := by decide

/-- § 61: Art, Ort, Zeit und Verbot. -/
theorem stvgFreizeitarbeitGrenzen :
    arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.fuerBundOderWohltaetig .gemeinnuetzig false) .nein .nein = some .besteht
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.fuerBundOderWohltaetig .anstaltsbetrieb false) .nein .nein = some .ausgeschlossen
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.fuerBundOderWohltaetig .andere true) .nein .nein = some .besteht
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.eigenerGebrauch true) .nein .nein = some .besteht
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.eigenerGebrauch false) .nein .nein = some .ausgeschlossen
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja false true (.eigenerGebrauch true) .nein .nein = some .ausgeschlossen
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true false (.eigenerGebrauch true) .nein .nein = some .ausgeschlossen
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.eigenerGebrauch true) .ja .nein = some .ausgeschlossen
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .ja true true (.eigenerGebrauch true) .nein .ja = some .ausgeschlossen
      ∧ arbeitInDerFreizeit ⟨2026, 11, 1⟩ .nein true true (.eigenerGebrauch true) .nein .nein = some .ausgeschlossen := by decide

/-- §§ 62, 63: Einsicht nur mit Tatsachen und Befugnis; Aushändigung außer bei befürchteter Straftat. -/
theorem stvgAufzeichnungenGrenzen :
    aufzeichnungenFuehren ⟨2026, 11, 1⟩ .ja true = some .besteht ∧ aufzeichnungenFuehren ⟨2026, 11, 1⟩ .ja false = some .ausgeschlossen
      ∧ aufzeichnungenFuehren ⟨2026, 11, 1⟩ .nein true = some .ausgeschlossen
      ∧ einsichtZulaessig ⟨2026, 11, 1⟩ .ja true false = some .nichtAusgeschlossen ∧ einsichtZulaessig ⟨2026, 11, 1⟩ .ja false true = some .nichtAusgeschlossen
      ∧ einsichtZulaessig ⟨2026, 11, 1⟩ .ja false false = some .ausgeschlossen ∧ einsichtZulaessig ⟨2026, 11, 1⟩ .nein true true = some .ausgeschlossen
      ∧ aufzeichnungenAbzunehmen ⟨2026, 11, 1⟩ true .ja = some .besteht ∧ aufzeichnungenAbzunehmen ⟨2026, 11, 1⟩ false .ja = some .ausgeschlossen
      ∧ beiEntlassungAuszuhaendigen ⟨2026, 11, 1⟩ true .nein = some .besteht ∧ beiEntlassungAuszuhaendigen ⟨2026, 11, 1⟩ true .ja = some .ausgeschlossen
      ∧ beiEntlassungAuszuhaendigen ⟨2026, 11, 1⟩ false .nein = some .nichtGeregelt
      ∧ bildnerischBetaetigen ⟨2026, 11, 1⟩ .ja true .ja = some .besteht ∧ bildnerischBetaetigen ⟨2026, 11, 1⟩ .ja true .nein = some .ausgeschlossen
      ∧ bildnerischBetaetigen ⟨2026, 11, 1⟩ .ja false .ja = some .ausgeschlossen ∧ bildnerischBetaetigen ⟨2026, 11, 1⟩ .nein true .ja = some .ausgeschlossen := by decide

/-- Grenztage 1. Jänner 1972 (§ 60 Abs 2) und 1. Jänner 1994 (§§ 58, 60 Abs 1, 61 bis 63). -/
theorem stvgFreizeitStichtage :
    zurueckhaltenOderUnkenntlichMachen ⟨1972, 1, 1⟩ .nein .ja = some .besteht ∧ zurueckhaltenOderUnkenntlichMachen ⟨1971, 12, 31⟩ .nein .ja = none
      ∧ zeitungAbzunehmen ⟨1972, 1, 1⟩ 8 = some .besteht ∧ zeitungAbzunehmen ⟨1971, 12, 31⟩ 8 = none
      ∧ nachVerhaeltnissenMoeglich ⟨1994, 1, 1⟩ .nein .nein = some .ja ∧ nachVerhaeltnissenMoeglich ⟨1993, 12, 31⟩ .nein .nein = none
      ∧ eigenesLesen ⟨1994, 1, 1⟩ .buch .ja true true false false .nein .nein = some .besteht
      ∧ eigenesLesen ⟨1993, 12, 31⟩ .buch .ja true true false false .nein .nein = none
      ∧ arbeitInDerFreizeit ⟨1994, 1, 1⟩ .ja true true (.eigenerGebrauch true) .nein .nein = some .besteht
      ∧ arbeitInDerFreizeit ⟨1993, 12, 31⟩ .ja true true (.eigenerGebrauch true) .nein .nein = none
      ∧ aufzeichnungenFuehren ⟨1994, 1, 1⟩ .ja true = some .besteht ∧ aufzeichnungenFuehren ⟨1993, 12, 31⟩ .ja true = none
      ∧ einsichtZulaessig ⟨1994, 1, 1⟩ .ja true false = some .nichtAusgeschlossen ∧ einsichtZulaessig ⟨1993, 12, 31⟩ .ja true false = none
      ∧ aufzeichnungenAbzunehmen ⟨1994, 1, 1⟩ true .ja = some .besteht ∧ aufzeichnungenAbzunehmen ⟨1993, 12, 31⟩ true .ja = none
      ∧ beiEntlassungAuszuhaendigen ⟨1994, 1, 1⟩ true .nein = some .besteht ∧ beiEntlassungAuszuhaendigen ⟨1993, 12, 31⟩ true .nein = none
      ∧ bildnerischBetaetigen ⟨1994, 1, 1⟩ .ja true .ja = some .besteht ∧ bildnerischBetaetigen ⟨1993, 12, 31⟩ .ja true .ja = none := by
  decide

end AustrianLawLean.StVG.Freizeit
