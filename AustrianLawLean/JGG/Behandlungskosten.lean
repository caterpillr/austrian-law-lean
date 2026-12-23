import AustrianLawLean.JGG.Geltung

/-!
# Kosten von Behandlung und Aufenthalt bei Weisungen (§ 46 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 46 (`NOR40177409`).

Als frühere Fassungen gelesen (historisch): § 46 `NOR40093039`.

Zitate:
* **§ 46 JGG 1988** (`NOR40177409`):
  * § 46 Abs 1 Satz 1: „Ist einem Rechtsbrecher oder einem Beschuldigten die Weisung erteilt worden, sich einer Entwöhnungsbehandlung, einer psychotherapeutischen oder einer medizinischen Behandlung zu unterziehen (§ 51 Abs. 3 StGB, § 173 Abs. 5 Z 9 StPO) oder in einer sozialtherapeutischen Wohneinrichtung, mit der der Bundesminister für Justiz Verträge abgeschlossen hat, Aufenthalt zu nehmen (§ 51 Abs. 2 StGB, § 173 Abs. 5 Z 4 StPO), oder hat sich ein Rechtsbrecher oder Beschuldigter ausdrücklich bereit erklärt, während der Probezeit entsprechende Pflichten zu erfüllen (§ 203 Abs. 2 StPO) und hat weder er noch ein anderer für ihn Anspruch auf entsprechende Leistungen aus einer gesetzlichen Krankenversicherung oder einer Krankenfürsorgeeinrichtung eines öffentlichrechtlichen Dienstgebers, so hat die Kosten der Behandlung oder des Aufenthaltes der Bund zu übernehmen.“
  * § 46 Abs 1 Satz 2: „Der Höhe nach übernimmt der Bund die Kosten jedoch grundsätzlich nur bis zu dem Ausmaß, in dem die Versicherungsanstalt öffentlicher Bediensteter für die Kosten aufkäme, wenn der Beschuldigte in der Krankenversicherung öffentlich Bediensteter versichert wäre; einen Behandlungsbeitrag (§ 63 Abs. 4 des Beamten-Kranken- und Unfallversicherungsgesetzes, BGBl. Nr. 200/1967) hat er nicht zu erbringen.“
  * § 46 Abs 1 Satz 3: „Die vom Bund zu übernehmenden Kosten hat das Gericht mit Beschluss zu bestimmen und anzuweisen, das die Weisung erteilt oder das Verfahren vorläufig eingestellt hat, oder – im Fall eines vorläufigen Rücktritts der Staatsanwaltschaft von der Verfolgung – das Gericht, das für das Ermittlungsverfahren zuständig gewesen wäre.“
  * § 46 Abs 1 Satz 4: „Eine Kostenübernahme zumindest dem Grunde nach kann bereits bei der Entscheidung über die kostenauslösende Maßnahme getroffen werden.“
  * § 46 Abs 2 Satz 1: „Der Bundesminister für Justiz kann mit gemeinnützigen therapeutischen Einrichtungen oder Vereinigungen über die Höhe der nach Abs. 1 vom Bund zu übernehmenden Kosten Verträge nach bürgerlichem Recht abschließen.“
  * § 46 Abs 2 Satz 2: „Die Vereinbarung von verbindlichen Pauschalbeträgen ist zulässig.“
  * § 46 Abs 2 Satz 3: „Der Bundesminister für Justiz kann die Grundsätze der Pauschalierung mit Verordnung festlegen.“
  * § 46 Abs 2 Satz 4: „Dabei ist insbesondere das Betreuungsangebot der Einrichtung oder Vereinigung zu berücksichtigen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 23. Dezember 2026 in den Entscheidungstexten (Justiz, VfGH, VwGH) nach ‚§ N JGG‘ gesucht: die Treffer zu §§ 45 und 46a enthalten die Kostenfragen; § 46 wurde nicht gesondert im Volltext gesucht. Unter der Norm (Justiz): zwei Rechtssätze.

* **OLG Wien 21Bs282/26p** (August 2026): Für junge Erwachsene kommt es bei § 46 auf das Alter bei der Erteilung der Weisung an, nicht auf das Alter bei der Tat; wer dann schon 21 ist, fällt nicht darunter. Das Gericht vermerkt, dass ein Teil der Literatur das anders sieht. Das Modell lässt den Fall ‚Tat vor 21, Weisung ab 21‘ offen (`Geltung.verfahrensbestimmungFuerJunge`).
* **OGH 13Os87/05a**: § 46 ist § 179a Abs 2 StVG und § 41 SMG (früher § 21 SGG) annähernd gleich nachgebildet.
* **OGH RS0087064** (14Os24/89, zu § 21 SGG, mit Hinweis auf § 46 JGG 1988): Die Verweisung auf den Tarif der Versicherungsanstalt begrenzt nur die Höhe (»ziffernmäßige Höhe der Gebührensätze der BVA«), nicht den Grund der Übernahme. Das trägt die Lesart von § 46 Abs 1 Satz 2 als Höchstbetrag (`hoehe46`).
* **OGH RS0086995** (11Os84/88): betrifft den nachträglichen Strafausspruch, nicht § 46; nicht eingeordnet.


## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Abs 1 Satz 2 übernimmt die Kosten ‚grundsätzlich‘ nur bis zum Tarif der Versicherungsanstalt öffentlicher Bediensteter; wann darüber hinaus, sagt der Text nicht.
* § 179a Abs 2 StVG (bedingt Entlassene) verlangt fast dasselbe wie § 46 und kennt ebenfalls keinen Behandlungsbeitrag; § 41 SMG verlangt stattdessen grundsätzlich einen Pauschalkostenbeitrag. Kein Vergleich im Modell.

## Annahmen

* Gerechnet ab 1. Juli 2012 (§ 63 Abs 11: rückwirkend). Persönlicher Bereich: Jugendliche und nach § 46a Abs 2 junge Erwachsene.

## Nicht modelliert

* Die Fassungen vor dem 1. Juli 2012 (`NOR40093039`); Verträge und Pauschalierungsverordnung (Abs 2); ob eine Leistung der Krankenversicherung im Einzelfall besteht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 JGG 1988, § 51 StGB, §§ 173, 203 StPO, OGH RS0087064 | `jggBehandlung_faelle`

namespace AustrianLawLean.JGG.Behandlungskosten

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/- @nicht-modelliert p46/abs2/satz1: Vertragsabschlussbefugnis des Bundesministers ohne Voraussetzung im Einzelfall. -/
/- @nicht-modelliert p46/abs2/satz2: Zulässigkeit von Pauschalbeträgen; eine Vertragsgestaltung. -/
/- @nicht-modelliert p46/abs2/satz3: Verordnungsermächtigung. -/
/- @nicht-modelliert p46/abs2/satz4: Berücksichtigungsgebot für die Verordnung. -/

/-- Woraus die Pflicht zur Behandlung oder zum Aufenthalt folgt (Abs 1 Satz 1). -/
inductive Anlass46 where
  /-- Weisung zu Entwöhnungs-, psychotherapeutischer oder medizinischer Behandlung (§ 51 Abs 3 StGB, § 173 Abs 5 Z 9 StPO). -/
  | weisungBehandlung
  /-- Weisung zum Aufenthalt in einer sozialtherapeutischen Wohneinrichtung mit Bundesvertrag (§ 51 Abs 2 StGB, § 173 Abs 5 Z 4 StPO). -/
  | weisungWohneinrichtung (mitVertragDesBundes : Bool)
  /-- Ausdrückliche Bereitschaft, während der Probezeit solche Pflichten zu erfüllen (§ 203 Abs 2 StPO). -/
  | bereitschaftserklaerung
  | anderes
  deriving DecidableEq, Repr

/-- Trägt der Anlass eine Kostenübernahme? -/
def anlassTraegt46 : Anlass46 → Bool
  | .weisungBehandlung => true
  | .weisungWohneinrichtung v => v
  | .bereitschaftserklaerung => true
  | .anderes => false

/-- § 46 Abs 1 Satz 1: Hat der Bund die Kosten zu übernehmen? Anlass, und weder die Person noch ein anderer für sie hat Anspruch auf solche Leistungen aus gesetzlicher Krankenversicherung oder Krankenfürsorgeeinrichtung. `none`: vor dem 1. Juli 2012.
    @key p46/abs1/satz1 -/
def bundUebernimmt46 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (anlass : Anlass46) (anspruchSozialversicherung : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl154_2015_para46 tag then none
  else some (Jgg.aus (jugendOderJunge .p46 alterBeiTat alterBeiHandlung tag)
    (Wertung.und (Wertung.ofBool (anlassTraegt46 anlass)) (Wertung.nicht anspruchSozialversicherung)))

/-- Von den Kosten übernimmt der Bund sicher diesen Teil; ein Rest über dem Tarif ist offen. -/
structure Uebernahme46 where
  sicher : Nat
  offenerRest : Nat
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 2: Höhe. Bis zum Tarif der Versicherungsanstalt öffentlicher Bediensteter sicher, darüber offen (‚grundsätzlich‘); der Behandlungsbeitrag nach § 63 Abs 4 B-KUVG wird nicht abgezogen. Beträge in Cent.
    @key p46/abs1/satz2 -/
def hoehe46 (tag : Datum) (kosten tarif : Nat) : Option Uebernahme46 :=
  if !gilt .bgbl154_2015_para46 tag then none else some ⟨min kosten tarif, kosten - tarif⟩

/-- Wer in welchem Stand des Verfahrens entscheidet (Abs 1 Satz 3). -/
inductive Verfahrensstand46 where
  | weisungErteiltOderVerfahrenVorlaeufigEingestellt
  | vorlaeufigerRuecktrittDerStaatsanwaltschaft
  | sonstiger
  deriving DecidableEq, Repr

/-- Das Gericht, das die Kosten bestimmt. -/
inductive Gericht46 where
  | dasDieWeisungErteilteOderEinstellte
  | zustaendigFuerErmittlungsverfahren
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 3: Welches Gericht hat mit Beschluss zu bestimmen und anzuweisen?
    @key p46/abs1/satz3 -/
def zustaendig46 (tag : Datum) (s : Verfahrensstand46) : Option Gericht46 :=
  if !gilt .bgbl154_2015_para46 tag then none
  else some (match s with
    | .weisungErteiltOderVerfahrenVorlaeufigEingestellt => .dasDieWeisungErteilteOderEinstellte
    | .vorlaeufigerRuecktrittDerStaatsanwaltschaft => .zustaendigFuerErmittlungsverfahren
    | .sonstiger => .nichtGenannt)

/-- § 46 Abs 1 Satz 4: Darf die Übernahme dem Grunde nach schon bei der Entscheidung über die kostenauslösende Maßnahme getroffen werden? (‚kann‘); `tag` vor dem 1. Juli 2012: keine Antwort; außerhalb dieser Entscheidung sagt der Satz nichts (`offen`).
    @key p46/abs1/satz4 -/
def dem46Grunde (tag : Datum) (beiEntscheidungUeberMassnahme : Bool) : Option Wertung :=
  if !gilt .bgbl154_2015_para46 tag then none else some (if beiEntscheidungUeberMassnahme then .ja else .offen)

/-- **Sätze (§ 46):** Ohne Anlass oder mit Versicherungsanspruch keine Pflicht; über dem Tarif offen; Grenztag 1. Juli 2012. -/
theorem jggBehandlung_faelle :
    bundUebernimmt46 17 (some 17) ⟨2024, 1, 1⟩ .weisungBehandlung .nein = some (.geregelt .ja) ∧
    bundUebernimmt46 17 (some 17) ⟨2024, 1, 1⟩ .weisungBehandlung .ja = some (.geregelt .nein) ∧
    bundUebernimmt46 17 (some 17) ⟨2024, 1, 1⟩ (.weisungWohneinrichtung false) .nein = some (.geregelt .nein) ∧
    bundUebernimmt46 17 (some 17) ⟨2024, 1, 1⟩ (.weisungWohneinrichtung true) .nein = some (.geregelt .ja) ∧
    bundUebernimmt46 19 (some 19) ⟨2024, 1, 1⟩ .bereitschaftserklaerung .offen = some (.geregelt .offen) ∧
    bundUebernimmt46 17 (some 17) ⟨2024, 1, 1⟩ .anderes .nein = some (.geregelt .nein) ∧
    bundUebernimmt46 17 (some 17) ⟨2012, 6, 30⟩ .weisungBehandlung .nein = none ∧
    hoehe46 ⟨2012, 7, 1⟩ 500 700 = some ⟨500, 0⟩ ∧ hoehe46 ⟨2024, 1, 1⟩ 700 700 = some ⟨700, 0⟩ ∧ hoehe46 ⟨2024, 1, 1⟩ 900 700 = some ⟨700, 200⟩ ∧
    zustaendig46 ⟨2024, 1, 1⟩ .weisungErteiltOderVerfahrenVorlaeufigEingestellt = some .dasDieWeisungErteilteOderEinstellte ∧
    zustaendig46 ⟨2024, 1, 1⟩ .vorlaeufigerRuecktrittDerStaatsanwaltschaft = some .zustaendigFuerErmittlungsverfahren ∧
    zustaendig46 ⟨2024, 1, 1⟩ .sonstiger = some .nichtGenannt ∧
    dem46Grunde ⟨2024, 1, 1⟩ true = some .ja ∧ dem46Grunde ⟨2024, 1, 1⟩ false = some .offen := by
  decide

end AustrianLawLean.JGG.Behandlungskosten
