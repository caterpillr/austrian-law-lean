import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Kärntner Aufzugsgesetz (K-AG): Mängel, Sperre, Befreiung, Wärter und Strafen (§§ 8 bis 12, 16, 18)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, Fassung vom 25. Dezember 2026 (Gesetzesnummer 20000019), CC BY 4.0. § 8 (`LKT40009165`),
§ 10 (`LKT40009166`) und § 16 (`LKT40009167`), gültig ab 1. Jänner 2014; § 9 (`LKT40006522`), § 11b (`LKT40006512`), § 12
(`LKT40006525`), gültig ab 1. Juli 2011; § 18 (`LKT40006531`).

Zitate (wörtlich):
* **§ 8 Abs 1:** „Die Beauftragung und der Wechsel des Aufzugsprüfers sind im Aufzugsbuch (Anlagenbuch) zu vermerken und
  innerhalb eines Monats der Behörde anzuzeigen.“
* **§ 8 Abs 5:** „Die Behörde kann eine außerordentliche Überprüfung einer überwachungsbedürftigen Hebeanlage auf Kosten des
  Betreibers anordnen, wenn dies aus Gründen der Sicherheit von Personen erforderlich ist.“
* **§ 9 Abs 2:** „Nach fruchtlosem Ablauf der Frist hat der Aufzugsprüfer unbeschadet seiner weiteren Überprüfungspflicht die
  Behörde schriftlich davon zu verständigen.“
* **§ 10 Abs 3:** „Sofern keine Gefahr für das Leben oder die Gesundheit von Menschen besteht, kann unter Einräumung einer
  einmaligen Frist zur Behebung der Mängel von der sofortigen Verhängung einer Sperre abgesehen werden.“
* **§ 11b Abs 2:** „Die Zeit von der Notrufabgabe bis zum Eintreffen des Hebeanlagenwärters oder der befugten Person des
  Betreuungsunternehmens beim Aufzug oder bei der Hebeeinrichtung für Personen darf 30 Minuten nicht überschreiten.“
* **§ 12 Abs 1:** „Zum Hebeanlagenwärter dürfen vom Betreiber nur Personen bestellt werden, die mindestens 18 Jahre alt,
  körperlich, geistig und fachlich geeignet sowie verläßlich sind.“
* **§ 16 Abs 4:** „Eine Ersatzfreiheitsstrafe für den Fall der Uneinbringlichkeit der verhängten Geldstrafe ist nicht
  festzusetzen.“
* **§ 18 Abs 2:** „sind binnen zehn Jahren ab Inkrafttreten dieses Gesetzes mit einer Fahrkorbtür auszustatten.“

## Annahmen und Lesarten

1. **Fristen.** Ob die Monatsfrist des § 8 Abs 1, die Frist des Aufzugsprüfers nach § 9 Abs 2 und die Zehnjahresfrist des § 18
   Abs 2 an einem freien Tag weiterlaufen, ordnet das K-AG nicht an: Zwischen dem rechnerischen und dem verschobenen Ende ist
   das Ergebnis `offen`.
2. **Stichtag.** Gelesen ist die Rechtslage ab dem 1. Jänner 2014. Für frühere Vorfälle geben die Funktionen `offen` oder
   `none` (die Frist des § 18 Abs 2 gehört zum Stammgesetz und hat ihr eigenes Datum). Die früheren Fassungen (2000 bis
   2013) sind nur für § 10 und § 16 in der Fassung 2011 verglichen: § 10 Abs 2 sagte dort ‚mit Bescheid zu untersagen‘, § 16
   enthielt eine Subsidiaritätsklausel gegenüber dem gerichtlichen Strafrecht.
3. **Zehnjahresfrist.** Das Stammgesetz trat mit dem 1. August 2000 in Kraft (§ 19 Abs 1); zehn Jahre danach ist der
   1. August 2010 (Sonntag), Lesart nach § 902 Abs 2 ABGB.
4. **Gefahr im Verzug und Sicherheit** sind Wertungen (Eingabe). Gleiches gilt für „keine Gefahr für das Leben“ in Abs 3.
5. **Sperre und Untersagung.** § 10 Abs 3 erlaubt nur das Absehen von der „sofortigen Verhängung einer Sperre“; dass die
   Untersagung des Betriebs nach Abs 2 davon unberührt bleibt, ist Lesart (Wortlaut „zu untersagen“).

6. **Anwendungsbereich** ist vorausgesetzt: überwachungsbedürftige Hebeanlage nach § 1, keine Ausnahme des § 1 Abs 5 (unter anderem keine
   Anlage in einer gewerblichen Betriebsanlage, § 1 Abs 5 lit a). Für
   Treppenschrägaufzüge in nicht allgemein zugänglichen Bereichen gelten die §§ 8, 9 Abs 2, 11b und 12 nach § 1 Abs 4 nicht.
   Befreiung und Kommunikation (§ 11b) betreffen nur Aufzüge und Hebeeinrichtungen für Personen.

**Gerichtliche Strafbarkeit.** `hoechststrafeEuro` und `versuchStrafbar` setzen voraus, dass die Tat nicht gerichtlich strafbar ist
(§ 22 Abs 1 VStG).

## Geltungsbeginn

§§ 8, 10 und 16 in der gelesenen Fassung gelten ab 1. Jänner 2014, §§ 9, 11b und 12 ab 1. Juli 2011; das Modell rechnet ab dem
1. Jänner 2014. Rechtskräftige Bewilligungen nach dem Aufzugsgesetz 1977 bleiben nach § 18 Abs 1 unberührt. Art. VI Abs 2 der
Novelle LGBl. Nr. 48/2021 (anhängige Verfahren laufen nach altem Recht weiter) betrifft Verfahren, nicht diese Pflichten.

Jede Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs (`stichtag`, sonst ihre eigene Tagesangabe) und gibt vor dem
ersten Tag der gelesenen Fassung `offen` oder `none`; die Frist des § 18 Abs 2 K-AG (bis 2010) gehört zum Stammgesetz.

## Rechtsprechung

Abfragen im RIS (Lvwg, Entscheidungstexte, ‚Aufzugsgesetz UND Kärnten‘): 14 Treffer. Sie betreffen Bauverfahren und nennen das
Aufzugsgesetz nur in der Überschrift des Novellengesetzes LGBl. Nr. 48/2021; zu §§ 8 bis 12, 16 und 18 K-AG wurde nichts
gefunden. VwGH (Suchworte ‚Aufzug UND Sperre‘): kein Treffer.

## Befunde

* Die außerordentliche Überprüfung ist in Kärnten ein ‚kann‘ (`ausserordentlich`), die Kosten trägt der Betreiber.
* Ohne Mangel gibt es keinen Untersagungsgrund (`kein_grund_ohne_mangel`), und nach einer Untersagung genügt die Bestätigung
  des Prüfers nicht (`wiederinbetriebnahme_braucht_aufhebung`). Für eine Geldstrafe ist keine Ersatzfreiheitsstrafe festzusetzen
  (§ 16 Abs 4).

## Nicht modelliert

* §§ 1 bis 7 (Geltungsbereich, Begriffe, Vor- und Abnahmeprüfung, wesentliche Änderung).
* § 9 Abs 1 (Behebungsbestätigung), Abs 2 Satz 3 (wesentliche Änderung), Abs 3 (Auftrag der Behörde).
* § 11a (Betriebskontrolle; Intervalle nach der HBV 2009 des Bundes), § 12 Abs 2 bis 5, § 13 bis § 15, § 15b.
* § 16 Abs 2 lit b bis f im Einzelnen (nur die Stufe ist modelliert) und Abs 5 (Widmung der Strafgelder), § 31 VStG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8 bis 12, 16, 18 Kärntner Aufzugsgesetz (Mängelfrist, Sperre, Befreiung, Strafen) | `untersagungsgrund`, `kein_grund_ohne_mangel`, `wiederinbetriebnahme_braucht_aufhebung`

namespace AustrianLawLean.KtnAG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Datum

/-- Beginn des gemeinsamen Rechnungszeitraums (Lesart 2). -/
def fassungAb : Datum := ⟨2014, 1, 1⟩

/-! ## Anzeige des Aufzugsprüfers (§ 8 Abs 1) -/

/-- § 8 Abs 1 Satz 2: ist die Anzeige der Beauftragung oder des Wechsels am Tag `anzeige` binnen eines Monats ab `beauftragt`
    erfolgt? `offen` vor der Fassung und zwischen rechnerischem und verschobenem Ende. -/
def anzeigeRechtzeitig (beauftragt anzeige : Datum) : Wertung :=
  if beauftragt.lt fassungAb then .offen
  else rechtzeitigMitOderOhneVerschiebung (beauftragt.plusMonate 1) anzeige

example : anzeigeRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ = .nein := by decide +kernel
/-- Ende am Samstag, 13. Februar 2027: der Montag ist offen. -/
example : anzeigeRechtzeitig ⟨2027, 1, 13⟩ ⟨2027, 2, 15⟩ = .offen := by decide +kernel
example : anzeigeRechtzeitig ⟨2013, 1, 13⟩ ⟨2013, 1, 14⟩ = .offen := by decide +kernel

/-! ## Außerordentliche Überprüfung (§ 8 Abs 5) -/

/-- Ergebnis des § 8 Abs 5: eine Befugnis der Behörde, keine Pflicht. -/
inductive Anordnung where
  /-- „kann … anordnen“, Kosten beim Betreiber. -/
  | darfAufKostenBetreiber
  /-- Keine Befugnis: die Überprüfung ist aus Sicherheitsgründen nicht erforderlich. -/
  | keineBefugnis
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 5: außerordentliche Überprüfung, wenn aus Gründen der Sicherheit von Personen erforderlich (`erforderlich` ist eine
    Wertung). -/
def ausserordentlich (stichtag : Datum) (erforderlich : Wertung) : Anordnung :=
  if stichtag.lt fassungAb then .offen
  else (match erforderlich with
  | .ja => .darfAufKostenBetreiber
  | .nein => .keineBefugnis
  | .offen => .offen)

example : ausserordentlich ⟨2027, 1, 1⟩ .ja = .darfAufKostenBetreiber := by decide
example : ausserordentlich ⟨2027, 1, 1⟩ .nein = .keineBefugnis := by decide
example : ausserordentlich ⟨2027, 1, 1⟩ .offen = .offen := by decide

/-! ## Mängel (§ 9 Abs 2) -/

/-- § 9 Abs 2 Satz 2: muss der Aufzugsprüfer am Tag `heute` die Behörde verständigen? `fristEnde` ist die von ihm festgesetzte
    Frist, `behoben` der Tag der Behebung (falls behoben). Ist die Frist „fruchtlos“ abgelaufen, bleibt die Verständigungspflicht
    auch bei späterer Behebung (Lesart). -/
def verstaendigungspflicht (fristEnde heute : Datum) (behoben : Option Datum) : Wertung :=
  if fristEnde.lt fassungAb then .offen
  else match behoben with
    | some d => (rechtzeitigMitOderOhneVerschiebung fristEnde d).nicht
    | none => (rechtzeitigMitOderOhneVerschiebung fristEnde heute).nicht

example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ none = .nein := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ none = .ja := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 3, 10⟩) = .nein := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 4, 2⟩) = .ja := by decide +kernel
/-- Frist endet am Samstag, 13. März 2027: am Montag offen, ab Dienstag besteht die Pflicht. -/
example : verstaendigungspflicht ⟨2027, 3, 13⟩ ⟨2027, 3, 15⟩ none = .offen := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 13⟩ ⟨2027, 3, 16⟩ none = .ja := by decide +kernel

/-! ## Außerbetriebnahme und Sperre (§ 10 Abs 1) -/

/-- § 10 Abs 1 lit a und b: Betreiber, Wärter und Betreuungsunternehmen müssen die Anlage sofort außer Betrieb nehmen, wenn sie
    das Fehlen der Betriebssicherheit erkennen oder der Aufzugsprüfer sie davon in Kenntnis setzt. -/
def ausserBetriebZuNehmen (stichtag : Datum) (erkannt vomPrueferMitgeteilt : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (erkannt || vomPrueferMitgeteilt)

example : ausserBetriebZuNehmen ⟨2027, 1, 1⟩ false false = some false := by decide
example : ausserBetriebZuNehmen ⟨2027, 1, 1⟩ false true = some true := by decide
example : ausserBetriebZuNehmen ⟨2027, 1, 1⟩ true false = some true := by decide

/-- § 10 Abs 1 Satz 2: muss der Aufzugsprüfer selbst sperren? Nur im Fall der lit b (Mitteilung), wenn die Anlage nicht sofort
    außer Betrieb genommen wurde **und** Gefahr im Verzug ist. -/
def prueferSperrt (stichtag : Datum) (vomPrueferMitgeteilt sofortAusserBetrieb : Bool) (gefahrImVerzug : Wertung) :
    Wertung :=
  if stichtag.lt fassungAb then .offen
  else ((Wertung.ofBool (vomPrueferMitgeteilt && !sofortAusserBetrieb)).und gefahrImVerzug)

example : prueferSperrt ⟨2027, 1, 1⟩ true false .ja = .ja := by decide
example : prueferSperrt ⟨2027, 1, 1⟩ true true .ja = .nein := by decide
example : prueferSperrt ⟨2027, 1, 1⟩ false false .ja = .nein := by decide
example : prueferSperrt ⟨2027, 1, 1⟩ true false .offen = .offen := by decide

/-- § 10 Abs 1 Satz 3: Wiederinbetriebnahme nach dem Außerbetriebnehmen nur nach Behebung; hat der Aufzugsprüfer die Maßnahmen
    veranlasst, außerdem nur nach seiner vorherigen Prüfung. -/
def wiederbetriebNachAusserBetrieb (stichtag : Datum) (maengelBehoben prueferVeranlasst prueferGeprueft : Bool) :
    Option Bool :=
  if stichtag.lt fassungAb then none
  else some (maengelBehoben && (!prueferVeranlasst || prueferGeprueft))

example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ true false false = some true := by decide
example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ true true false = some false := by decide
example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ true true true = some true := by decide
example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ false false true = some false := by decide

/-! ## Untersagung durch die Behörde (§ 10 Abs 2 und 3) -/

/-- § 10 Abs 2 lit a bis c: Gründe, den Betrieb zu untersagen (lit c: nur Aufzug oder Hebeeinrichtung für Personen). -/
structure Zustand where
  /-- lit a: nicht vorschriftsmäßig geprüft. -/
  nichtGeprueft : Bool
  /-- lit b: Betriebssicherheit nicht mehr gegeben. -/
  nichtBetriebssicher : Bool
  /-- lit c: Aufzug oder Hebeeinrichtung für Personen. -/
  personenanlage : Bool
  /-- lit c: nicht sicherheitstechnisch geprüft oder Abhilfemaßnahmen nicht fristgerecht. -/
  sicherheitspruefungVersaeumt : Bool
  deriving DecidableEq, Repr

/-- Ein Grund des § 10 Abs 2 liegt vor. -/
def untersagungsgrund (stichtag : Datum) (z : Zustand) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (z.nichtGeprueft || z.nichtBetriebssicher || (z.personenanlage && z.sicherheitspruefungVersaeumt))

/-- Kein Untersagungsgrund ohne Mangel: eine geprüfte, sichere Anlage ohne versäumte Sicherheitsprüfung wird nicht untersagt. -/
theorem kein_grund_ohne_mangel (s : Datum) (hs : s.lt fassungAb = false) (p : Bool) :
    untersagungsgrund s ⟨false, false, p, false⟩ = some false := by
  cases p <;> simp [untersagungsgrund, hs]

example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, true, false⟩ = some false := kein_grund_ohne_mangel ⟨2027, 1, 1⟩ (by decide) true
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨true, false, false, false⟩ = some true := by decide
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, true, false, false⟩ = some true := by decide
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, true, true⟩ = some true := by decide
/-- lit c gilt nicht für Güteraufzüge und andere Anlagen ohne Personenbeförderung. -/
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, false, true⟩ = some false := by decide

/-- § 10 Abs 3: darf die Behörde von der sofortigen Verhängung einer Sperre absehen? Nur wenn keine Gefahr für Leben oder
    Gesundheit besteht **und** sie eine einmalige Frist einräumt. -/
def absehenVonSofortigerSperre (stichtag : Datum) (gefahrFuerLeben : Wertung) (einmaligeFrist : Bool) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (gefahrFuerLeben.nicht.und (Wertung.ofBool einmaligeFrist))

example : absehenVonSofortigerSperre ⟨2027, 1, 1⟩ .nein true = .ja := by decide
example : absehenVonSofortigerSperre ⟨2027, 1, 1⟩ .ja true = .nein := by decide
example : absehenVonSofortigerSperre ⟨2027, 1, 1⟩ .nein false = .nein := by decide
example : absehenVonSofortigerSperre ⟨2027, 1, 1⟩ .offen true = .offen := by decide

/-- § 10 Abs 2 letzter Satz: nach Untersagung oder Sperre darf erst wieder betrieben werden, wenn die Bestätigung eines
    Aufzugsprüfers nach § 5 vorliegt **und** die Behörde die Maßnahme aufgehoben hat. -/
def wiederbetriebNachUntersagung (stichtag : Datum) (bestaetigungVorgelegt aufgehoben : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (bestaetigungVorgelegt && aufgehoben)

/-- Ohne Aufhebung durch die Behörde kein Betrieb, auch mit Prüferbestätigung. -/
theorem wiederinbetriebnahme_braucht_aufhebung (s : Datum) (hs : s.lt fassungAb = false)
    (b : Bool) : wiederbetriebNachUntersagung s b false = some false := by
  cases b <;> simp [wiederbetriebNachUntersagung, hs]

example : wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true false = some false := wiederinbetriebnahme_braucht_aufhebung ⟨2027, 1, 1⟩ (by decide) true
example : wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true true = some true := by decide
example : wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ false true = some false := by decide

/-! ## Befreiung und Wärter (§ 11b, § 12 Abs 1) -/

/-- § 11b Abs 1 und 2: unverzüglich befreien (Wertung), höchstens 30 Minuten bis zum Eintreffen. Wer später kommt, verletzt
    die Pflicht in jedem Fall. -/
def befreiungRechtzeitig (stichtag : Datum) (minutenBisEintreffen : Nat) (unverzueglich : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if 30 < minutenBisEintreffen then .nein else unverzueglich)

example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 30 .ja = .ja := by decide
example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 31 .ja = .nein := by decide
example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 10 .offen = .offen := by decide

/-- § 11b Abs 3: muss die Zweiweg-Kommunikation gegeben sein? Bei bestehenden Aufzügen ohne CE-Kennzeichnung, vor dem
    Inkrafttreten der ASV 1996 in Verkehr gebracht, erst nach sicherheitstechnischer Prüfung und Nachrüstung, „unvorgreiflich
    einer vorhergehenden Änderung gemäß § 15b“. Was ein Umbau nach § 15b daran ändert, sagt der Vorbehalt nicht (`offen`). -/
def kommunikationspflicht (stichtag : Datum) (ohneCEVorAsv1996 nachgeruestet geaendertNach15b : Bool) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if !ohneCEVorAsv1996 || nachgeruestet then .ja
  else if geaendertNach15b then .offen else .nein)

example : kommunikationspflicht ⟨2027, 1, 1⟩ false false false = .ja := by decide
example : kommunikationspflicht ⟨2027, 1, 1⟩ true false false = .nein := by decide
example : kommunikationspflicht ⟨2027, 1, 1⟩ true false true = .offen := by decide
example : kommunikationspflicht ⟨2027, 1, 1⟩ true true false = .ja := by decide

/-- § 12 Abs 1: darf die Person zum Hebeanlagenwärter bestellt werden? Mindestens 18 Jahre alt (§ 903 ABGB: mit Beginn des
    Geburtstags) und geeignet und verlässlich (Wertung). -/
def waerterBestellbar (geburt tag : Datum) (geeignetUndVerlaesslich : Wertung) : Wertung :=
  if tag.lt fassungAb then .offen
  else ((Wertung.ofBool (vollendetAmAnfang geburt tag 18)).und geeignetUndVerlaesslich)

example : waerterBestellbar ⟨2009, 3, 10⟩ ⟨2027, 3, 10⟩ .ja = .ja := by decide +kernel
example : waerterBestellbar ⟨2009, 3, 10⟩ ⟨2027, 3, 9⟩ .ja = .nein := by decide +kernel
example : waerterBestellbar ⟨2009, 3, 10⟩ ⟨2027, 3, 10⟩ .offen = .offen := by decide +kernel

/-! ## Strafen (§ 16) -/

/-- § 16 Abs 1 lit a bis e (schwere Gruppe) und Abs 2 lit a bis f (übrige). -/
inductive Uebertretung where
  /-- Abs 1: Betrieb ohne Abnahmeprüfzeugnis, Verstoß gegen § 6 Abs 4, § 9 Abs 1, § 15b, § 18 Abs 2 oder Auftrag, Betrieb trotz
      fehlender Sicherheit, verfrühter Wiederbetrieb, Betrieb trotz Untersagung oder Sperre. -/
  | abs1
  /-- Abs 2: Verfahrens- und Betreuungspflichten. -/
  | abs2
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro (§ 16 Abs 1 und 2) zum Tattag; `none` vor `fassungAb`. -/
def hoechststrafeEuro (tattag : Datum) (u : Uebertretung) : Option Nat :=
  if tattag.lt fassungAb then none
  else some (match u with
    | .abs1 => 15000
    | .abs2 => 7500)

/-- § 16 Abs 4: Tage Ersatzfreiheitsstrafe: nie. -/
def ersatzfreiheitsstrafeTage (tattag : Datum) (_u : Uebertretung) : Option Nat :=
  if tattag.lt fassungAb then none else some 0

/-- § 16 Abs 4: für keine Übertretung wird eine Ersatzfreiheitsstrafe festgesetzt (ausgewiesen: entfaltet die Definition). -/
theorem kag_keine_ersatzfreiheitsstrafe (t : Datum) (u : Uebertretung) (n : Nat)
    (h : ersatzfreiheitsstrafeTage t u = some n) : n = 0 := by
  unfold ersatzfreiheitsstrafeTage at h
  split at h
  · cases h
  · cases h; rfl

example : hoechststrafeEuro ⟨2027, 1, 1⟩ .abs1 = some 15000 := by decide
example : hoechststrafeEuro ⟨2027, 1, 1⟩ .abs2 = some 7500 := by decide
example : hoechststrafeEuro ⟨2013, 12, 31⟩ .abs1 = none := by decide
example : ∀ n, ersatzfreiheitsstrafeTage ⟨2027, 1, 1⟩ .abs1 = some n → n = 0 :=
  kag_keine_ersatzfreiheitsstrafe ⟨2027, 1, 1⟩ .abs1
example : ersatzfreiheitsstrafeTage ⟨2027, 1, 1⟩ .abs2 = some 0 := by decide

/-- § 16 Abs 3: der Versuch ist strafbar. -/
def versuchStrafbar (tattag : Datum) : Option Bool :=
  if tattag.lt fassungAb then none else some true

example : versuchStrafbar ⟨2027, 1, 1⟩ = some true := by decide
example : versuchStrafbar ⟨2010, 1, 1⟩ = none := by decide

/-! ## Fahrkorbtür (§ 18 Abs 2) -/

/-- § 18 Abs 2: Aufzüge im Sinn des § 2 lit. a Z 1 (Personenbeförderung) mit rechtskräftiger Bewilligung beim Inkrafttreten
    (1. August 2000), ohne eingebaute oder vorgesehene Fahrkorbtür, waren binnen zehn Jahren nachzurüsten. War die Tür am Tag
    `eingebaut` rechtzeitig eingebaut? `offen`, wenn der Aufzug nicht erfasst ist (`erfasst = false`: kein Urteil). -/
def fahrkorbtuerRechtzeitig (erfasst : Bool) (eingebaut : Datum) : Wertung :=
  if !erfasst then .offen else rechtzeitigMitOderOhneVerschiebung ⟨2010, 8, 1⟩ eingebaut

example : fahrkorbtuerRechtzeitig true ⟨2010, 7, 30⟩ = .ja := by decide +kernel
/-- Sonntag, 1. August 2010: am Montag offen, am Dienstag zu spät. -/
example : fahrkorbtuerRechtzeitig true ⟨2010, 8, 2⟩ = .offen := by decide +kernel
example : fahrkorbtuerRechtzeitig true ⟨2010, 8, 3⟩ = .nein := by decide +kernel

example : fahrkorbtuerRechtzeitig false ⟨2020, 1, 1⟩ = .offen := by decide

/-! ## Vor der gelesenen Fassung: kein Ergebnis -/

example : ausserordentlich ⟨2013, 12, 31⟩ .ja = .offen := by decide
example : ausserBetriebZuNehmen ⟨2013, 12, 31⟩ true true = none := by decide
example : prueferSperrt ⟨2013, 12, 31⟩ true false .ja = .offen := by decide
example : wiederbetriebNachAusserBetrieb ⟨2013, 12, 31⟩ true false false = none := by decide
example : untersagungsgrund ⟨2013, 12, 31⟩ ⟨true, false, false, false⟩ = none := by decide
example : absehenVonSofortigerSperre ⟨2013, 12, 31⟩ .nein true = .offen := by decide
example : wiederbetriebNachUntersagung ⟨2013, 12, 31⟩ true true = none := by decide
example : befreiungRechtzeitig ⟨2013, 12, 31⟩ 31 .ja = .offen := by decide
example : kommunikationspflicht ⟨2013, 12, 31⟩ false false false = .offen := by decide
example : waerterBestellbar ⟨1990, 1, 1⟩ ⟨2013, 12, 31⟩ .ja = .offen := by decide

end AustrianLawLean.KtnAG.Betrieb
