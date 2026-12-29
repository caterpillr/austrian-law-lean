import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen (Datum)

/-!
# Vorarlberger Wasserversorgungsgesetz: Anschlusszwang, Anschlussrecht, Versorgungsbereich (§ 3, § 4, § 11)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Wasserversorgungsgesetz Vorarlberg (Gesetzesnummer 20000623), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente: § 3 `LVB40008801`, § 4 `LVB40008810` (Fassung LGBl. Nr. 44/2013, seit 1. Jänner 2014), § 11 `LVB40008812`
(Fassung seit 1. Jänner 2014). § 10 `LVB40043572` (Fassung LGBl. Nr. 44/2023, seit 2023; Behörde des § 10 Abs 2).
Frühere Fassung von § 4: `LVB40025468` (bis 31. Dezember 2013), verglichen (siehe „Geltungsbeginn“).

## Geltungsbeginn

§ 4 gilt in dieser Fassung seit 1. Jänner 2014. Die frühere Fassung (`LVB40025468`, 26. April 1999 bis 31. Dezember 2013)
stimmt in Abs 1, 2 und 4 wörtlich überein; in Abs 3 fehlt nur „mit Bescheid“. `anspruchAm` gilt daher ab 26. April 1999.
Für § 11 ist nur die geltende Fassung (seit 1. Jänner 2014) geprüft; die früheren (`LVB40025471`, `LVB40025472`) nicht.

## Wortlaut

**§ 4 Abs 1 Vlbg. WVG:** „Die Eigentümer von a) Gebäuden, die ganz oder teilweise Wohnzwecken dienen, b) sonstigen Bauwerken, Betrieben oder Anlagen, bei denen üblicherweise Trink- oder Nutzwasser benötigt wird, und die ganz oder überwiegend im Versorgungsbereich (§ 3) liegen, sind verpflichtet, diese an die Gemeindewasserversorgungsanlage anzuschließen.“

**§ 4 Abs 4 Vlbg. WVG:** „Soweit ein Anschlusszwang nicht besteht, sind die Eigentümer von Bauwerken, Betrieben und Anlagen berechtigt, diese an die Gemeindewasserversorgungsanlage anzuschließen“; die Bedingungen (kein Widerspruch zum planmäßigen Ausbau, keine Überforderung der Leistungsfähigkeit, keine Rechte nach § 9) stehen im selben Absatz.

**§ 3 Vlbg. WVG:** „Der Versorgungsbereich kann nur bebaute oder zur Bebauung bestimmte Grundstücke oder Grundstücksteile bis zu einer Entfernung von 100 m von der Versorgungsleitung umfassen.“

## Lesarten

* Der Anschlusszwang setzt zwei Tatsachen voraus: Wohnzwecke oder üblicher Wasserbedarf (Abs 1 lit a oder b) und ganz oder
  überwiegend im Versorgungsbereich. Beide sind Eingaben.
* § 4 Abs 2 lit a bis d sind Ausnahmen vom Zwang. Sie stehen als Eingabe (`Option Bool`, `none` = ungeklärt). Die Wertungen
  (‚Leistungsfähigkeit überfordern‘, ‚Gesundheit nicht gefährdet‘) trifft das Modell nicht.
* § 4 Abs 2 lit a befreit nur die Betriebswasserleitung der Eisenbahn. Dient das Bauwerk Wohnzwecken, hebt lit a den Zwang
  für das Haus nicht auf.
* Eine nach § 4 Abs 3 bewilligte Ausnahme (Bescheid, unverhältnismäßig hohe Kosten) hebt den Zwang auf (Eingabe).
* Anschlussrecht (Abs 4) gilt nur, „soweit ein Anschlusszwang nicht besteht“. Steht der Zwang nicht fest (`offen`), bleibt
  auch das Recht offen.
* „Bis zu einer Entfernung von 100 m“ ist eine Obergrenze: 100 m (10 000 cm) ist noch zulässig, 100 m und ein Zentimeter nicht.

## Rechtsprechung

Abfrage ‚WasserversorgungsG Vlbg 1999‘ (Lvwg): 2 Treffer, beide gelesen (Entscheidung und Rechtssatz derselben Sache; Vwgh: 0
Treffer). Sie betreffen § 6 Abs 2 lit a (Kosten für den Anschluss, nicht modelliert):

* LVwG Vorarlberg, 13. Juni 2024, LVwG-472-1/2023-R12, ECLI:AT:LVWGVO:2024:LVwG.472.1.2023.R12: »Auf die Einforderung der Kosten für die Herstellung des Anschlusses an die Gemeindeversorgungsanlage ist nicht die BAO, sondern das AVG anzuwenden.«

Zu § 4 (Anschlusszwang, Anschlussrecht) und § 3 (Versorgungsbereich) ergaben die Abfragen keine Rechtsprechung.

## Befunde

* `grenze_100m`: Der Abstand von 100 m ist noch eingehalten, 100 m und ein Zentimeter nicht. Ob ein Grundstück überhaupt
  in den Versorgungsbereich darf (bebaut oder zur Bebauung bestimmt, Verordnung), prüft die Funktion nicht.
* `kein_recht_neben_zwang`: Solange der Zwang besteht, ist das Ergebnis `zwang`, nie `recht` (für jede Eingabe).
* `recht_ohne_zwang`: Zum Beispiel außerhalb des Versorgungsbereichs, ohne nötige Rechte nach § 9, entsteht das Anschlussrecht.

## Nicht modelliert

* § 4 Abs 3: nur die bewilligte Ausnahme ist Eingabe; die Voraussetzungen der Bewilligung werden nicht geprüft.
* § 4 Abs 2 lit a: die Grenze „nicht gefährden kann“ ist eine Wertung.
* § 5 (Mitteilung und Bescheid, Änderungen): nicht modelliert.
* § 6 (Wasserleitungsordnung, Herstellung nach Stand der Technik): nicht modelliert.
* § 7 (Wasserzähler), § 8 (Überwachung, Anzeigepflicht), § 9 (Benützung fremder Grundstücke: Bescheid, Entschädigung,
  Enteignung), § 9a (Information über den Wasserpreis, Pflicht der Gemeinden): nicht modelliert.
* § 10 Abs 3 (Gesellschaft mit beschränkter Haftung): nicht modelliert.
* § 11 (Strafen): nur der Höchstbetrag 7 000 Euro (Abs 3, Fassung LGBl. Nr. 58/2001 und 44/2013), siehe Konstante
  `hoechststrafeEuro`; die einzelnen Übertretungen (Abs 1 lit a bis k) sind nicht modelliert.
* § 12 (unmittelbare Befehls- und Zwangsgewalt), § 13 (Übergang von Rechten und Pflichten): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 4, 11 Vlbg. WVG | `feststehende_ausnahme_wirkt`, `eisenbahn_nicht_fuer_wohnhaus`

namespace AustrianLawLean.VbgWVG.Anschluss

/-- Ergebnis des Anschlusszwangs nach § 4 Abs 1. `keinZwang`: Tatbestand fehlt oder eine Ausnahme steht fest.
    `offen`: Tatbestand erfüllt, eine Ausnahme ist ungeklärt. -/
inductive Zwang where
  | zwang
  | keinZwang
  | offen
  deriving DecidableEq, Repr

/-- Anspruch auf Anschluss: Zwang, Recht nach § 4 Abs 4, keiner oder ungeklärt. -/
inductive Anspruch where
  | zwang
  | recht
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Bauwerk, Betrieb oder einer Anlage. -/
structure Bauwerk where
  /-- § 4 Abs 1 lit a: ganz oder teilweise Wohnzwecken. -/
  wohnzwecke : Bool
  /-- § 4 Abs 1 lit b: sonstige Bauwerke, Betriebe, Anlagen mit üblichem Trink- oder Nutzwasserbedarf. -/
  sonstigerWasserbedarf : Bool
  /-- § 4 Abs 1: ganz oder überwiegend im Versorgungsbereich (§ 3). -/
  imVersorgungsbereich : Bool
  /-- § 4 Abs 2 lit a: Betriebswasserleitungen öffentlicher Eisenbahnen, Benutzung gesundheitlich unbedenklich. -/
  eisenbahn : Option Bool
  /-- § 4 Abs 3: eine Ausnahme vom Anschlusszwang ist mit Bescheid bewilligt. -/
  ausnahmeBewilligt : Bool
  /-- § 4 Abs 2 lit b: Anschluss würde die Leistungsfähigkeit überfordern. -/
  leistungsUeberfordert : Option Bool
  /-- § 4 Abs 2 lit c: die Weiterbenutzung einer bestehenden eigenen Anlage gefährdet die Gesundheit nicht (`some true` nur,
      wenn die Anlage schon besteht; ein erst geplanter Brunnen befreit nicht). -/
  eigeneAnlageUnbedenklich : Option Bool
  /-- § 4 Abs 2 lit d: vorübergehender Zweck, ohne Anschlussvorschreibung durch die Behörde. -/
  voruebergehend : Option Bool
  /-- § 4 Abs 4: Interesse am planmäßigen Ausbau widerspricht dem Anschluss. -/
  ausbauWiderspricht : Option Bool
  /-- § 4 Abs 4: Anschluss übersteigt die Leistungsfähigkeit. -/
  leistungUebersteigt : Option Bool
  /-- § 4 Abs 4 und § 9: Einräumung von Rechten nach § 9 ist erforderlich. -/
  rechteNoetig : Option Bool

/-- Kleene-Und. -/
def und3 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- Kleene-Nicht. -/
def not3 : Option Bool → Option Bool
  | some b => some (!b)
  | none => none

/-- § 4 Abs 2 lit a bis d: die Ausnahmen vom Zwang (lit a nicht für Bauwerke mit Wohnzwecken). -/
def ausnahmen (b : Bauwerk) : List (Option Bool) :=
  [if b.wohnzwecke then some false else b.eisenbahn, b.leistungsUeberfordert, b.eigeneAnlageUnbedenklich, b.voruebergehend]

/-- § 4 Abs 1 mit Abs 2: Tatbestand, dann feststehende Ausnahme, dann ungeklärte. -/
def zwang (b : Bauwerk) : Zwang :=
  if !((b.wohnzwecke || b.sonstigerWasserbedarf) && b.imVersorgungsbereich) then .keinZwang
  else if b.ausnahmeBewilligt || (ausnahmen b).any (· == some true) then .keinZwang
  else if (ausnahmen b).any (· == none) then .offen
  else .zwang

/-- § 4 Abs 4: Anschlussrecht, nur soweit kein Zwang besteht; drei Bedingungen kumulativ. -/
def anspruch (b : Bauwerk) : Anspruch :=
  match zwang b with
  | .zwang => .zwang
  | .offen => .offen
  | .keinZwang =>
    match und3 (und3 (not3 b.ausbauWiderspricht) (not3 b.leistungUebersteigt)) (not3 b.rechteNoetig) with
    | some true => .recht
    | some false => .keiner
    | none => .offen

/-- § 3: Die 100-m-Grenze (10 000 cm) von der Versorgungsleitung; die übrigen Voraussetzungen des Versorgungsbereichs
    prüft die Funktion nicht. -/
def innerhalbEntfernungsgrenze (entfernungCm : Nat) : Bool :=
  decide (entfernungCm ≤ 10000)

/-- § 11 Abs 3: Höchstbetrag der Geldstrafe in Euro. -/
def hoechststrafeEuro : Nat := 7000

/-- Muster: Wohnhaus im Versorgungsbereich, alle Ausnahmen verneint, kein Recht nötig. -/
def muster : Bauwerk :=
  { wohnzwecke := true, sonstigerWasserbedarf := false, imVersorgungsbereich := true,
    eisenbahn := some false, ausnahmeBewilligt := false, leistungsUeberfordert := some false,
    eigeneAnlageUnbedenklich := some false, voruebergehend := some false,
    ausbauWiderspricht := some false, leistungUebersteigt := some false, rechteNoetig := some false }

/-- Ausgewiesen: entfaltet nur die Grenze von 100 m. -/
theorem grenze_100m : innerhalbEntfernungsgrenze 10000 = true ∧ innerhalbEntfernungsgrenze 10001 = false := by
  decide

/-- Ausgewiesen (folgt unmittelbar aus `anspruch`): Besteht der Zwang, ist der Anspruch `zwang`, nicht `recht`. -/
theorem kein_recht_neben_zwang (b : Bauwerk) (h : zwang b = .zwang) : anspruch b = .zwang := by
  simp [anspruch, h]

example : anspruch muster = .zwang := kein_recht_neben_zwang muster (by decide)

theorem recht_ohne_zwang : anspruch { muster with imVersorgungsbereich := false, rechteNoetig := some false } = .recht := by
  decide

/-- Beispiel: Ist der Zwang ungeklärt, ist auch das Recht ungeklärt. -/
example : anspruch { muster with leistungsUeberfordert := none } = .offen := by decide

theorem feststehende_ausnahme_wirkt :
    zwang { muster with wohnzwecke := false, sonstigerWasserbedarf := true, eisenbahn := some true, leistungsUeberfordert := none }
      = .keinZwang := by
  decide

/-- Das Wohnhaus einer Eisenbahn bleibt trotz lit a anschlusspflichtig. -/
theorem eisenbahn_nicht_fuer_wohnhaus : zwang { muster with eisenbahn := some true } = .zwang := by
  decide

/-- Eine bewilligte Ausnahme nach § 4 Abs 3 hebt den Zwang auf. -/
theorem bewilligte_ausnahme_vbgAnschluss : zwang { muster with ausnahmeBewilligt := true } = .keinZwang := by
  decide

/-- Beispiel: Betrieb mit üblichem Bedarf außerhalb des Versorgungsbereichs: Anschlussrecht, weil Ausbau und Leistung nicht betroffen sind. -/
example : anspruch { muster with wohnzwecke := false, sonstigerWasserbedarf := true, imVersorgungsbereich := false } = .recht := by
  decide

/-- Beginn der Geltung von § 4 in der wörtlich gleichen Fassung (26. April 1999). -/
def fassungAb : Datum := ⟨1999, 4, 26⟩

/-- Anspruch auf Anschluss für einen Stichtag; vor dem 26. April 1999 ungeklärt (`offen`). -/
def anspruchAm (stichtag : Datum) (b : Bauwerk) : Anspruch :=
  if Datum.le fassungAb stichtag then anspruch b else .offen

example : anspruchAm ⟨1999, 4, 25⟩ muster = .offen := by decide
example : anspruchAm ⟨2026, 12, 29⟩ muster = .zwang := by decide

end AustrianLawLean.VbgWVG.Anschluss
