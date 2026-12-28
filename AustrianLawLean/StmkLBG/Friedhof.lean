import AustrianLawLean.StmkLBG.Grab

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Friedhofsordnung und Aufbahrungshalle (StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024, Fassung vom
28. Dezember 2026, CC BY 4.0. Fassung: § 36 (`LST40000237`), § 37 (`LST40000238`), § 39 (`LST40000240`), § 40
(`LST40035728`; bis 26. Februar 2026 `LST40000241`).

**§ 36 Abs 1** (Auszug): „Die Bewilligung ist zu erteilen, wenn die im Abs. 3, erster Satz, angeführten Voraussetzungen
erfüllt sind und keine sanitätspolizeilichen Bedenken bestehen.“

**§ 36 Abs 2:** „Für den Friedhof einer Gemeinde ist die Friedhofsordnung mit Verordnung der Gemeinde zu erlassen.“

**§ 37** (Auszug): „Die Friedhofsordnung für einen von einer gesetzlich anerkannten Kirche oder Religionsgesellschaft
betriebenen Friedhof darf keine Bestimmung enthalten, die die Bestattung von Leichen Andersgläubiger ausschließt, wenn es
sich um die Beisetzung in einem Familiengrab handelt oder wenn sich am Sterbeort kein Friedhof der Kirche oder der
Religionsgesellschaft der/des Verstorbenen und kein Gemeindefriedhof befindet.“

**§ 39:** „Die Bestimmungen der §§ 36, 37 und 38 sind sinngemäß auch auf andere Bestattungsanlagen anzuwenden.“

**§ 40 Abs 2** Satz 2: „Diese Verpflichtung entfällt, wenn die Nutzung einer den Voraussetzungen des Abs. 3
entsprechenden in der Gemeinde bereits bestehenden Einrichtung sichergestellt ist.“

**§ 40 Abs 4** Satz 1 (seit 27. Februar 2026): „Die Errichtung einer Aufbahrungshalle oder Leichenkammer ist unbeschadet
sonstiger gesetzlicher Erfordernisse der Bezirksverwaltungsbehörde anzuzeigen.“ Davor (`LST40000241`): „Die Errichtung
einer Aufbahrungshalle oder Leichenkammer bedarf unbeschadet sonstiger gesetzlicher Erfordernisse der Bewilligung durch
die Bezirksverwaltungsbehörde.“

## Geltungsbeginn

Das Gesetz gilt seit 17. September 2010 (§ 46); § 40 Abs 4 gilt in der Anzeigefassung seit 27. Februar 2026 (§ 46a
Abs 5). Jede Funktion sagt für Tage vor dem Gesetz nichts (`none`). § 40 Abs 4: ein vor dem 27. Februar 2026 gestelltes,
noch offenes Bewilligungsverfahren regelt das Gesetz nicht eigens (§ 45 Abs 2 gilt für die Novelle 2010); `verfahrenHalle`
fragt nach dem Tag der Errichtung bzw. Einbringung und lässt anhängige Verfahren außer Betracht.

Übergangsrecht (§ 45): Bestehende Rechte und Bewilligungen bleiben aufrecht, die Betriebsführung unterliegt diesem Gesetz
(Abs 1); beim Inkrafttreten anhängige Verfahren nach § 36 Abs 1 und § 40 Abs 4 sind nach altem Recht zu Ende zu führen
(Abs 2). Diese Altverfahren rechnet das Modell nicht.

## Lesarten

* § 36 Abs 1 Satz 2: ‚Voraussetzungen‘ des Abs 3 Satz 1 sind die dort aufgezählten Regelungsinhalte; die Klammer mit den
  Gräberarten ist beispielhaft (‚etc.‘).
* § 37: Sind die Bedingungen nicht erfüllt, verbietet § 37 einen Ausschluss nicht; ob er sonst zulässig ist, sagt er nicht.
* § 39: ‚sinngemäß‘; was nicht passt (etwa Familiengrab ohne Gräber), lässt das Modell als `offen`.
* § 40 Abs 1: ‚möglichst nahe‘ ist nicht modelliert.

## Befunde

* **Seit 27. Februar 2026 braucht eine neue Aufbahrungshalle nach diesem Gesetz nur noch eine Anzeige; sonstige gesetzliche
  Erfordernisse bleiben (`halle_anzeige_statt_bewilligung`).**
* **Fehlt am Sterbeort sowohl ein Friedhof der eigenen Kirche als auch ein Gemeindefriedhof, darf ein konfessioneller
  Friedhof Andersgläubige nicht ausschließen (`kein_ausschluss_ohne_alternative`, ausgewiesen).**

## Rechtsprechung

Zu diesen Bestimmungen keine einschlägige Entscheidung gefunden: Wortsuche am 28. Dezember 2026 bei VwGH und LVwG nach
‚Leichenbestattungsgesetz‘ (ab 2014 zwei Treffer, beide LVwG Tirol; zur Norm Stmk keine).

## Nicht modelliert

* § 36 Abs 3 Satz 2 (freiwillige Inhalte), § 41 (Genehmigungsfiktion, siehe `StmkLBG.Grab`), § 38 (Verzeichnis, siehe
  `StmkLBG.Grab`).
* § 37 Satz 2 (würdiger Platz).
* § 40 Abs 3 Satz 1 und 2 (Gestaltung und Größe der Aufbahrungshalle bzw. Leichenkammer; Zahl ‚ortsüblich‘).

@nicht-modelliert 20000024/p36/abs3/satz2: freiwillige Inhalte der Friedhofsordnung
@nicht-modelliert 20000024/p40/abs1/satz2: Lage nahe der Bestattungsanlage, unbestimmt
@nicht-modelliert 20000024/p40/abs3/satz1: Gestaltung der Aufbahrungshalle, unbestimmt
@nicht-modelliert 20000024/p40/abs3/satz2: Beschaffenheit der Leichenkammer, unbestimmt
-/

-- Modultabelle: §§ 36, 37, 39, 40 StLBG (Steiermark) | `halle_anzeige_statt_bewilligung`, `ordnung_bewilligung_nur_mit_inhalt`, `kein_ausschluss_ohne_alternative` (ausgewiesen)

namespace AustrianLawLean.StmkLBG.Friedhof

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkLBG.Grab (ab inKraft inKraft2026)

/-! ## § 36: Friedhofsordnung -/

/-- § 36 Abs 3 Satz 1: die verlangten Regelungsinhalte. -/
structure Inhalt where
  friedhofsareal : Bool
  abfallbeseitigung : Bool
  graeber : Bool
  benuetzungsrechte : Bool
  wiederbelegungsturnus : Bool
  verhalten : Bool
  verwaltung : Bool
  deriving DecidableEq, Repr

/-- § 36 Abs 3 Satz 1: Enthält die Ordnung alles Verlangte?
@key 20000024/p36/abs3/satz1 -/
def Inhalt.vollstaendig (i : Inhalt) : Bool :=
  i.friedhofsareal && i.abfallbeseitigung && i.graeber && i.benuetzungsrechte && i.wiederbelegungsturnus && i.verhalten &&
    i.verwaltung

/-- Wie die Ordnung erlassen wird. -/
inductive Erlass where
  /-- Gemeindefriedhof: Verordnung der Gemeinde, keine Bewilligung. -/
  | gemeindeVerordnung
  /-- Sonst: Bewilligung durch die Bezirksverwaltungsbehörde. -/
  | bewilligungBezirksbehoerde
  deriving DecidableEq, Repr

/-- § 36 Abs 1 Satz 1 und Abs 2.
@key 20000024/p36/abs1/satz1
@key 20000024/p36/abs2 -/
def erlass (stichtag : Datum) (gemeindefriedhof : Bool) : Option Erlass :=
  ab inKraft stichtag (if gemeindefriedhof then .gemeindeVerordnung else .bewilligungBezirksbehoerde)

/-- § 36 Abs 1 Satz 2: Ist die Bewilligung zu erteilen? `bedenkenFrei`: keine sanitätspolizeilichen Bedenken. Für
Gemeindefriedhöfe gibt es keine Bewilligung (`none`).
@key 20000024/p36/abs1/satz2 -/
def bewilligungZuErteilen (stichtag : Datum) (gemeindefriedhof : Bool) (i : Inhalt) (bedenkenFrei : Wertung) : Option Wertung :=
  if gemeindefriedhof then none
  else ab inKraft stichtag (Wertung.und (Wertung.ofBool i.vollstaendig) bedenkenFrei)

/-- § 36 Abs 4: Ist die Friedhofsordnung richtig kundgemacht? Anschlag am Haupteingang und an der Aufbahrungshalle oder
Leichenkammer und Auflage zur Einsicht.
@key 20000024/p36/abs4 -/
def kundgemacht (stichtag : Datum) (amHaupteingang anAufbahrung aufgelegt : Bool) : Option Bool :=
  ab inKraft stichtag (amHaupteingang && anAufbahrung && aufgelegt)

/-! ## § 37: konfessionelle Friedhöfe -/

/-- § 37 Satz 1: Verbietet § 37 diesen Ausschluss? Er gilt nur für den Friedhof einer gesetzlich anerkannten Kirche oder
Religionsgesellschaft und den Ausschluss Andersgläubiger (sonst `none`). `familiengrab`: es geht um die Beisetzung in einem
Familiengrab; `eigenerFriedhofAmSterbeort`: am Sterbeort gibt es einen Friedhof der Kirche oder Religionsgesellschaft der
verstorbenen Person; `gemeindefriedhofAmSterbeort`: dort gibt es einen Gemeindefriedhof. `false` heißt nur: § 37 verbietet
nicht.
@key 20000024/p37 -/
def ausschlussVerboten (stichtag : Datum) (konfessionell andersglaeubig familiengrab eigenerFriedhofAmSterbeort
    gemeindefriedhofAmSterbeort : Bool) : Option Bool :=
  if konfessionell && andersglaeubig then
    ab inKraft stichtag (familiengrab || (!eigenerFriedhofAmSterbeort && !gemeindefriedhofAmSterbeort))
  else none

/-! ## § 39: andere Bestattungsanlagen -/

/-- § 39: Gelten §§ 36 bis 38 sinngemäß für diese Anlage? `passend`: die Vorschrift passt auf die Anlage (Wertung).
@key 20000024/p39 -/
def sinngemaess (stichtag : Datum) (andereBestattungsanlage : Bool) (passend : Wertung) : Option Wertung :=
  if andereBestattungsanlage then ab inKraft stichtag passend else none

/-! ## § 40: Aufbahrungshalle -/

/-- § 40 Abs 1 Satz 1 und Abs 2: Muss der Rechtsträger eine Halle oder Leichenkammer errichten und erhalten? Die
Verpflichtung entfällt, wenn die Nutzung einer entsprechenden Einrichtung in der Gemeinde sichergestellt ist.
@key 20000024/p40/abs1/satz1
@key 20000024/p40/abs2 -/
def errichtungspflicht (stichtag : Datum) (friedhofOderFeuerbestattung nutzungSichergestellt : Bool) : Option Bool :=
  ab inKraft stichtag (friedhofOderFeuerbestattung && !nutzungSichergestellt)

/-- § 40 Abs 3 Satz 3 und 4: Muss die Gemeinde selbst einen Obduktionsraum vorsehen?
@key 20000024/p40/abs3/satz3
@key 20000024/p40/abs3/satz4 -/
def obduktionsraumVorzusehen (stichtag : Datum) (andererRaumVertraglichGesichert : Bool) : Option Bool :=
  ab inKraft stichtag (!andererRaumVertraglichGesichert)

/-- Was für die Errichtung einer Halle bei der Bezirksverwaltungsbehörde nötig ist. -/
inductive Verfahren where
  | bewilligung
  | anzeige
  deriving DecidableEq, Repr

/-- § 40 Abs 4: `obduktionsraum`: der Obduktionsraum; dessen Genehmigung regelt Abs 4 Satz 2 nicht (`none`).
@key 20000024/p40/abs4 -/
def verfahrenHalle (stichtag : Datum) (obduktionsraum : Bool) : Option Verfahren :=
  if obduktionsraum then none
  else ab inKraft stichtag (if Datum.lt stichtag inKraft2026 then .bewilligung else .anzeige)

/-! ## Sätze -/

/-- **Satz:** Der Bewilligungsvorbehalt endet mit 27. Februar 2026. -/
theorem halle_anzeige_statt_bewilligung :
    verfahrenHalle ⟨2026, 2, 26⟩ false = some .bewilligung ∧ verfahrenHalle ⟨2026, 2, 27⟩ false = some .anzeige ∧
    verfahrenHalle ⟨2010, 9, 17⟩ false = some .bewilligung ∧ verfahrenHalle ⟨2010, 9, 16⟩ false = none := by decide

/-- **Satz:** Fehlt ein verlangter Inhalt, ist die Ordnung nicht zu bewilligen, gleich ob Bedenken bestehen. -/
theorem ordnung_bewilligung_nur_mit_inhalt (i : Inhalt) (w : Wertung) (h : i.vollstaendig = false) :
    bewilligungZuErteilen ⟨2026, 3, 1⟩ false i w = some .nein := by
  have hk : Datum.le inKraft ⟨2026, 3, 1⟩ = true := by decide
  unfold bewilligungZuErteilen ab
  rw [ite_eq_right (by decide), ite_eq_left hk, h]
  cases w <;> rfl

/-- **Satz (ausgewiesen):** Ohne eigenen und ohne Gemeindefriedhof am Sterbeort ist ein Ausschluss verboten. -/
theorem kein_ausschluss_ohne_alternative (familiengrab : Bool) :
    ausschlussVerboten ⟨2026, 3, 1⟩ true true familiengrab false false = some true := by cases familiengrab <;> decide

/-- Eine Friedhofsordnung ohne Regel zur Abfallbeseitigung. -/
def ohneAbfall : Inhalt := ⟨true, false, true, true, true, true, true⟩

example : bewilligungZuErteilen ⟨2026, 3, 1⟩ false ohneAbfall .ja = some .nein :=
  ordnung_bewilligung_nur_mit_inhalt ohneAbfall .ja (by decide)

/-! ## Beispiele -/

example : bewilligungZuErteilen ⟨2026, 3, 1⟩ false ⟨true, true, true, true, true, true, true⟩ .ja = some .ja ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ false ⟨true, true, true, true, true, true, true⟩ .nein = some .nein ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ true ⟨true, true, true, true, true, true, true⟩ .ja = none := by decide
example : Inhalt.vollstaendig ⟨true, true, true, true, true, true, true⟩ = true ∧
    Inhalt.vollstaendig ⟨false, true, true, true, true, true, true⟩ = false ∧
    Inhalt.vollstaendig ⟨true, true, false, true, true, true, true⟩ = false ∧
    Inhalt.vollstaendig ⟨true, true, true, false, true, true, true⟩ = false ∧
    Inhalt.vollstaendig ⟨true, true, true, true, false, true, true⟩ = false ∧
    Inhalt.vollstaendig ⟨true, true, true, true, true, false, true⟩ = false ∧
    Inhalt.vollstaendig ⟨true, true, true, true, true, true, false⟩ = false := by decide
example : erlass ⟨2026, 3, 1⟩ true = some .gemeindeVerordnung ∧ erlass ⟨2026, 3, 1⟩ false = some .bewilligungBezirksbehoerde := by
  decide
example : kundgemacht ⟨2026, 3, 1⟩ true true true = some true ∧ kundgemacht ⟨2026, 3, 1⟩ false true true = some false ∧
    kundgemacht ⟨2026, 3, 1⟩ true false true = some false ∧ kundgemacht ⟨2026, 3, 1⟩ true true false = some false := by decide
example : ausschlussVerboten ⟨2026, 3, 1⟩ true true true true true = some true ∧
    ausschlussVerboten ⟨2026, 3, 1⟩ true true false true false = some false ∧
    ausschlussVerboten ⟨2026, 3, 1⟩ true true false false true = some false := by decide
example : sinngemaess ⟨2026, 3, 1⟩ true .ja = some .ja ∧ sinngemaess ⟨2026, 3, 1⟩ true .offen = some .offen ∧
    sinngemaess ⟨2026, 3, 1⟩ false .ja = none := by decide
example : errichtungspflicht ⟨2026, 3, 1⟩ true false = some true ∧ errichtungspflicht ⟨2026, 3, 1⟩ true true = some false ∧
    errichtungspflicht ⟨2026, 3, 1⟩ false false = some false := by decide
example : obduktionsraumVorzusehen ⟨2026, 3, 1⟩ false = some true ∧ obduktionsraumVorzusehen ⟨2026, 3, 1⟩ true = some false := by
  decide
example : verfahrenHalle ⟨2026, 3, 1⟩ true = none := by decide

example : ausschlussVerboten ⟨2026, 3, 1⟩ false true true false false = none ∧
    ausschlussVerboten ⟨2026, 3, 1⟩ true false true false false = none := by decide

end AustrianLawLean.StmkLBG.Friedhof
