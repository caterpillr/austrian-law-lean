import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Tiroler Aufzugs- und Hebeanlagengesetz 2012: Mängel, Sperre, Befreiung, Wärter und Strafen (§§ 9 bis 12, 14, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Fassung vom 25. Dezember 2026 (Gesetzesnummer 20000528), CC BY 4.0. § 9 (`LTI40034403`),
§ 10 (`LTI40034404`), § 11 (`LTI40034405`), § 12 (`LTI40034406`), § 14 (`LTI40034408`), gültig ab 22. Dezember 2012; § 20
(`LTI40039731`), gültig ab 1. Mai 2017.

Zitate (wörtlich):
* **§ 9 Abs 2:** „Die Zeit von der Abgabe des Notrufs bis zum Eintreffen des Hebeanlagenwärters bzw. der befugten Person des
  Betreuungsunternehmens beim Aufzug bzw. bei der Hebeeinrichtung darf 30 Minuten nicht überschreiten.“
* **§ 10 Abs 5:** „Werden bei dieser Überprüfung Mängel festgestellt, so hat der Betreiber die Kosten der außerordentlichen
  Überprüfung zu tragen.“
* **§ 11 Abs 2:** „Nach fruchtlosem Ablauf der Frist hat der Hebeanlagenprüfer, unbeschadet seiner weiteren
  Überprüfungspflicht, die Behörde schriftlich davon zu verständigen.“
* **§ 12 Abs 3:** „einer Hebeanlage, die ohne Beauftragung eines Hebeanlagenwärters oder eines Betreuungsunternehmens betrieben
  wird, mit Bescheid zu untersagen“.
* **§ 14 Abs 1:** „Zu Hebeanlagenwärtern dürfen nur Personen bestellt werden, die mindestens 18 Jahre alt, körperlich, geistig
  und fachlich geeignet sowie verlässlich sind.“
* **§ 20 Abs 3:** „Der Versuch ist strafbar.“

## Annahmen und Lesarten

1. **Fristen.** Ob die Monatsfrist des § 10 Abs 1 und die Frist des Prüfers nach § 11 Abs 2 an einem freien Tag weiterlaufen,
   ordnet das Gesetz nicht an: dazwischen `offen`.
2. **Stichtag.** Gelesen ist die Rechtslage ab dem 22. Dezember 2012. Für frühere
   Vorfälle geben die Funktionen `offen` oder `none`; § 20 in der Fassung bis
   30. April 2017 nannte dieselben Beträge mit einer Subsidiaritätsklausel gegenüber den Gerichtsdelikten (im Modell nicht
   unterschieden).
3. **Gefahr im Verzug** ist eine Wertung.
4. **Ersatzfreiheitsstrafe.** § 20 sagt darüber nichts; es gilt das VStG (nicht modelliert).

5. **Anwendungsbereich** ist vorausgesetzt: Hebeanlage nach § 1 Abs 1, keine Ausnahme des § 1 Abs 2 (unter anderem keine
   Anlage in einer gewerblichen Betriebsanlage, lit a, und kein Hubtisch nur für Güter, lit k). Befreiung und
   Kommunikation (§ 9) betreffen Aufzüge und Hebeeinrichtungen für Personen.

**Gerichtliche Strafbarkeit.** `hoechststrafeEuro` und `versuchStrafbar` setzen voraus, dass die Tat nicht gerichtlich strafbar ist
(§ 22 Abs 1 VStG).

## Geltungsbeginn

Das Gesetz trat mit Ablauf des Tages der Kundmachung in Kraft (§ 24 Abs 1) und löste das Tiroler Aufzugsgesetz 1998 ab.
Rechtskräftige Bewilligungen und Prüfzeugnisse danach bleiben nach § 23 Abs 1 unberührt; bestellte Wärter und Betreuungs-
personen gelten als Hebeanlagenwärter (§ 23 Abs 3).

Jede Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs (`stichtag`, sonst ihre eigene Tagesangabe) und gibt vor dem
ersten Tag der gelesenen Fassung `offen` oder `none`.

## Rechtsprechung

LVwG Tirol 31. Jänner 2018, LVwG-2018/22/0068-4 (ECLI:AT:LVWGTI:2018:LVwG.2018.22.0068.4): Der Betrieb eines
Personenaufzugs wurde nach § 12 Abs 3 lit b und Abs 4 bis zur Behebung der Mängel mit der Risikostufe »hoch« aus einer
sicherheitstechnischen Überprüfung untersagt; Wiederbetrieb erst nach Prüfung, Bestätigung an die Behörde und Aufhebung der
Sperre. Abfragen im RIS (Lvwg, Entscheidungstexte, ‚Hebeanlagenprüfer‘: 1 Treffer, dieser; VwGH ‚Aufzug UND Sperre‘:
keiner).

## Befunde

* Kärnten legt die Kosten der außerordentlichen Überprüfung dem Betreiber auf; Tirol ordnet das nur für den Fall festgestellter
  Mängel an und schweigt sonst (`ausserordentlich_kosten`).
* Der Betrieb ohne Wärter oder Betreuungsunternehmen ist ein eigener Untersagungsgrund (lit e, `untersagungsgrund`).

## Nicht modelliert

* §§ 1 bis 7 (Geltungsbereich, Begriffe, Bau, Vor- und Abnahmeprüfung, Betreuungspflicht, Buch), § 8 (Betriebskontrollen;
  Umfang und Intervalle nach der HBV 2009 des Bundes).
* § 10 Abs 4 Satz 3, Abs 6 und 7, § 11 Abs 3 (Auftrag der Behörde), § 13 (Mitteilung von Unfällen), §§ 15, 16, 19, 21, 22.
* § 20 Abs 2 lit a bis e im Einzelnen (nur die Stufe ist modelliert), § 31 VStG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9 bis 12, 14, 20 Tiroler Aufzugs- und Hebeanlagengesetz 2012 (Mängelfrist, Sperre, Befreiung, Strafen) | `untersagungsgrund`, `ausserordentlich_kosten`, `hoechststrafeEuro`

namespace AustrianLawLean.TirAufzHG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Datum

/-- Inkrafttreten der §§ 9 bis 14 und des § 20 (Ablauf des Kundmachungstages). -/
def fassungAb : Datum := ⟨2012, 12, 22⟩

/-! ## Befreiung und Wärter (§§ 9, 14) -/

/-- § 9 Abs 1 und 2: unverzüglich befreien (Wertung), höchstens 30 Minuten bis zum Eintreffen. -/
def befreiungRechtzeitig (stichtag : Datum) (minutenBisEintreffen : Nat) (unverzueglich : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if 30 < minutenBisEintreffen then .nein else unverzueglich)

example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 30 .ja = .ja := by decide
example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 31 .ja = .nein := by decide
example : befreiungRechtzeitig ⟨2027, 1, 1⟩ 5 .offen = .offen := by decide

/-- § 9 Abs 3: muss die Zweiweg-Kommunikation gegeben sein? Bei bestehenden Anlagen ohne CE-Kennzeichnung erst nach
    sicherheitstechnischer Überprüfung und Nachrüstung nach § 17. -/
def kommunikationspflicht (stichtag : Datum) (bestehendOhneCE nachgeruestet : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (!bestehendOhneCE || nachgeruestet)

example : kommunikationspflicht ⟨2027, 1, 1⟩ false false = some true := by decide
example : kommunikationspflicht ⟨2027, 1, 1⟩ true false = some false := by decide
example : kommunikationspflicht ⟨2027, 1, 1⟩ true true = some true := by decide

/-- § 14 Abs 1: Mindestalter 18 Jahre und Eignung und Verlässlichkeit (Wertung). -/
def waerterBestellbar (geburt tag : Datum) (geeignetUndVerlaesslich : Wertung) : Wertung :=
  if tag.lt fassungAb then .offen
  else ((Wertung.ofBool (vollendetAmAnfang geburt tag 18)).und geeignetUndVerlaesslich)

example : waerterBestellbar ⟨2009, 5, 20⟩ ⟨2027, 5, 20⟩ .ja = .ja := by decide +kernel
example : waerterBestellbar ⟨2009, 5, 20⟩ ⟨2027, 5, 19⟩ .ja = .nein := by decide +kernel
example : waerterBestellbar ⟨2009, 5, 20⟩ ⟨2027, 5, 20⟩ .offen = .offen := by decide +kernel

/-! ## Regelmäßige und außerordentliche Überprüfung (§ 10) -/

/-- § 10 Abs 1 Satz 2: Anzeige der Beauftragung oder des Wechsels des Prüfers binnen eines Monats. -/
def anzeigeRechtzeitig (beauftragt anzeige : Datum) : Wertung :=
  if beauftragt.lt fassungAb then .offen
  else rechtzeitigMitOderOhneVerschiebung (beauftragt.plusMonate 1) anzeige

example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel
/-- Ende am Sonntag, 14. März 2027: am Montag offen. -/
example : anzeigeRechtzeitig ⟨2027, 2, 14⟩ ⟨2027, 3, 15⟩ = .offen := by decide +kernel
example : anzeigeRechtzeitig ⟨2012, 2, 14⟩ ⟨2012, 3, 15⟩ = .offen := by decide +kernel

/-- Ergebnis des § 10 Abs 5. -/
inductive Anordnung where
  /-- Die Behörde ‚kann‘ mit Bescheid anordnen; wer die Kosten trägt, entscheidet sich nach dem Ergebnis. -/
  | darfAnordnen
  | keineBefugnis
  | offen
  deriving DecidableEq, Repr

/-- § 10 Abs 5 Satz 1: Anordnung aus Gründen der Sicherheit von Personen, der Energieeffizienz oder des Lärmschutzes. -/
def ausserordentlich (stichtag : Datum) (sicherheit energie laerm : Wertung) : Anordnung :=
  if stichtag.lt fassungAb then .offen
  else (match (sicherheit.oder energie).oder laerm with
  | .ja => .darfAnordnen
  | .nein => .keineBefugnis
  | .offen => .offen)

/-- Jeder der drei Gründe genügt allein. -/
theorem sicherheit_allein_genuegt (s : Datum) (hs : s.lt fassungAb = false)
    (e l : Wertung) : ausserordentlich s .ja e l = .darfAnordnen := by
  cases e <;> cases l <;> simp [ausserordentlich, hs, Wertung.oder]

example : ausserordentlich ⟨2027, 1, 1⟩ .ja .nein .nein = .darfAnordnen := sicherheit_allein_genuegt ⟨2027, 1, 1⟩ (by decide) .nein .nein
example : ausserordentlich ⟨2027, 1, 1⟩ .nein .ja .nein = .darfAnordnen := by decide
example : ausserordentlich ⟨2027, 1, 1⟩ .nein .nein .ja = .darfAnordnen := by decide
example : ausserordentlich ⟨2027, 1, 1⟩ .nein .nein .nein = .keineBefugnis := by decide
example : ausserordentlich ⟨2027, 1, 1⟩ .nein .offen .nein = .offen := by decide

/-- § 10 Abs 5 Satz 2: die Kosten der außerordentlichen Überprüfung trägt der Betreiber, wenn Mängel festgestellt werden. Ohne
    Mängel ordnet Satz 2 nichts an (`offen`, **nicht** „nein“: der Text schweigt, wer dann zahlt). -/
def betreiberTraegtKosten (stichtag : Datum) (maengelFestgestellt : Bool) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if maengelFestgestellt then .ja else .offen)

/-- Die Kostenfolge des Satzes 2 hängt an den Mängeln. -/
theorem ausserordentlich_kosten (s : Datum) (hs : s.lt fassungAb = false)
    : betreiberTraegtKosten s true = .ja ∧ betreiberTraegtKosten s false ≠ .ja := by
  simp [betreiberTraegtKosten, hs]

/-! ## Mängel (§ 11 Abs 2) -/

/-- § 11 Abs 2 Satz 2: muss der Prüfer die Behörde verständigen? Nach fruchtlosem Ablauf bleibt die Pflicht (Lesart). -/
def verstaendigungspflicht (fristEnde heute : Datum) (behoben : Option Datum) : Wertung :=
  if fristEnde.lt fassungAb then .offen
  else match behoben with
    | some d => (rechtzeitigMitOderOhneVerschiebung fristEnde d).nicht
    | none => (rechtzeitigMitOderOhneVerschiebung fristEnde heute).nicht

example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ none = .nein := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ none = .ja := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 15⟩ ⟨2027, 5, 1⟩ (some ⟨2027, 3, 1⟩) = .nein := by decide +kernel
example : verstaendigungspflicht ⟨2027, 3, 13⟩ ⟨2027, 3, 15⟩ none = .offen := by decide +kernel

/-! ## Sperre (§ 12) -/

/-- § 12 Abs 1: sofort außer Betrieb, wenn erkannt oder vom Hebeanlagenprüfer mitgeteilt. -/
def ausserBetriebZuNehmen (stichtag : Datum) (erkannt vomPrueferMitgeteilt : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (erkannt || vomPrueferMitgeteilt)

example : ausserBetriebZuNehmen ⟨2027, 1, 1⟩ false false = some false := by decide
example : ausserBetriebZuNehmen ⟨2027, 1, 1⟩ true false = some true := by decide
example : ausserBetriebZuNehmen ⟨2027, 1, 1⟩ false true = some true := by decide

/-- § 12 Abs 2 Satz 1: der Prüfer sperrt, wenn seine Mitteilung nicht befolgt wird **und** Gefahr im Verzug ist. -/
def prueferSperrt (stichtag : Datum) (vomPrueferMitgeteilt sofortAusserBetrieb : Bool) (gefahrImVerzug : Wertung) :
    Wertung :=
  if stichtag.lt fassungAb then .offen
  else ((Wertung.ofBool (vomPrueferMitgeteilt && !sofortAusserBetrieb)).und gefahrImVerzug)

example : prueferSperrt ⟨2027, 1, 1⟩ true false .ja = .ja := by decide
example : prueferSperrt ⟨2027, 1, 1⟩ true true .ja = .nein := by decide
example : prueferSperrt ⟨2027, 1, 1⟩ true false .offen = .offen := by decide

/-- § 12 Abs 3 lit a bis e. `personenanlage` ist Aufzug oder Hebeeinrichtung für Personen (nur lit c und d). -/
structure Zustand where
  /-- lit a: nicht vorschriftsmäßig überprüft. -/
  nichtUeberprueft : Bool
  /-- lit b: Betriebssicherheit nicht mehr gegeben. -/
  nichtBetriebssicher : Bool
  personenanlage : Bool
  /-- lit c: sicherheitstechnische Prüfung nach § 17 nicht fristgerecht. -/
  pruefungVersaeumt : Bool
  /-- lit d: Maßnahmen nicht fristgerecht. -/
  massnahmenVersaeumt : Bool
  /-- lit e: die Anlage wird betrieben, ohne dass ein Wärter oder ein Betreuungsunternehmen beauftragt ist. -/
  ohneBetreuung : Bool
  deriving DecidableEq, Repr

/-- Ein Grund des § 12 Abs 3 liegt vor; die Behörde hat dann mit Bescheid zu untersagen. -/
def untersagungsgrund (stichtag : Datum) (z : Zustand) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (z.nichtUeberprueft || z.nichtBetriebssicher || (z.personenanlage && (z.pruefungVersaeumt || z.massnahmenVersaeumt))
    || z.ohneBetreuung)

/-- Ohne Betreuung wird immer untersagt, für jede Anlage (lit e gilt nicht nur für Personenanlagen). -/
theorem ohne_betreuung_untersagt (s : Datum) (hs : s.lt fassungAb = false)
    (z : Zustand) (h : z.ohneBetreuung = true) : untersagungsgrund s z = some true := by
  simp [untersagungsgrund, hs, h]

example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, false, false, false, true⟩ = some true :=
  ohne_betreuung_untersagt ⟨2027, 1, 1⟩ (by decide) ⟨false, false, false, false, false, true⟩ rfl
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, true, false, false, false⟩ = some false := by decide
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨true, false, false, false, false, false⟩ = some true := by decide
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, true, false, false, false, false⟩ = some true := by decide
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, true, true, false, false⟩ = some true := by decide
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, true, false, true, false⟩ = some true := by decide
/-- lit c und d gelten nicht für Anlagen ohne Personenbeförderung. -/
example : untersagungsgrund ⟨2027, 1, 1⟩ ⟨false, false, false, true, true, false⟩ = some false := by decide

/-- § 12 Abs 4 Satz 2: Wiederbetrieb erst mit Bestätigung des Prüfers an die Behörde und Aufhebung. -/
def wiederbetriebNachUntersagung (stichtag : Datum) (bestaetigungVorgelegt aufgehoben : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (bestaetigungVorgelegt && aufgehoben)

example : wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true true = some true := by decide
example : wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ true false = some false := by decide
example : wiederbetriebNachUntersagung ⟨2027, 1, 1⟩ false true = some false := by decide

/-- § 12 Abs 2 Satz 2: nach dem Außerbetriebnehmen erst nach Behebung der Mängel wieder betreiben; hat der Prüfer die Maßnahmen
    veranlasst, außerdem nur nach seiner vorherigen Prüfung. -/
def wiederbetriebNachAusserBetrieb (stichtag : Datum) (maengelBehoben prueferVeranlasst prueferGeprueft : Bool) :
    Option Bool :=
  if stichtag.lt fassungAb then none
  else some (maengelBehoben && (!prueferVeranlasst || prueferGeprueft))

example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ true false false = some true := by decide
example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ true true false = some false := by decide
example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ true true true = some true := by decide
example : wiederbetriebNachAusserBetrieb ⟨2027, 1, 1⟩ false false true = some false := by decide

/-! ## Strafen (§ 20) -/

/-- § 20 Abs 1 (schwere Gruppe) und Abs 2 (übrige). -/
inductive Uebertretung where
  /-- Abs 1 lit a bis e. -/
  | abs1
  /-- Abs 2 lit a bis e. -/
  | abs2
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro zum Tattag; `none` vor `fassungAb`. -/
def hoechststrafeEuro (tattag : Datum) (u : Uebertretung) : Option Nat :=
  if tattag.lt fassungAb then none
  else some (match u with
    | .abs1 => 15000
    | .abs2 => 7500)

example : hoechststrafeEuro ⟨2027, 1, 1⟩ .abs1 = some 15000 := by decide
example : hoechststrafeEuro ⟨2027, 1, 1⟩ .abs2 = some 7500 := by decide
example : hoechststrafeEuro ⟨2012, 12, 21⟩ .abs1 = none := by decide

/-- § 20 Abs 3: der Versuch ist strafbar. -/
def versuchStrafbar (tattag : Datum) : Option Bool :=
  if tattag.lt fassungAb then none else some true

example : versuchStrafbar ⟨2027, 1, 1⟩ = some true := by decide
example : versuchStrafbar ⟨2012, 12, 21⟩ = none := by decide

/-! ## Vor der gelesenen Fassung: kein Ergebnis -/

example : befreiungRechtzeitig ⟨2012, 12, 21⟩ 31 .ja = .offen := by decide
example : kommunikationspflicht ⟨2012, 12, 21⟩ false false = none := by decide
example : waerterBestellbar ⟨1990, 1, 1⟩ ⟨2012, 12, 21⟩ .ja = .offen := by decide
example : ausserordentlich ⟨2012, 12, 21⟩ .ja .nein .nein = .offen := by decide
example : betreiberTraegtKosten ⟨2012, 12, 21⟩ true = .offen := by decide
example : ausserBetriebZuNehmen ⟨2012, 12, 21⟩ true true = none := by decide
example : prueferSperrt ⟨2012, 12, 21⟩ true false .ja = .offen := by decide
example : untersagungsgrund ⟨2012, 12, 21⟩ ⟨true, false, false, false, false, false⟩ = none := by decide
example : wiederbetriebNachUntersagung ⟨2012, 12, 21⟩ true true = none := by decide
example : wiederbetriebNachAusserBetrieb ⟨2012, 12, 21⟩ true false false = none := by decide

end AustrianLawLean.TirAufzHG.Betrieb
