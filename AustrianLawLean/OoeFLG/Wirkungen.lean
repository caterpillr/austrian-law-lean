import AustrianLawLean.Flurverfassung.Belastungen

/-!
# Oö. Flurverfassungs-Landesgesetz 1979: Wirkungen des Verfahrens, Agrargemeinschaften, Teilung und Regulierung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Flurverfassungs-Landesgesetz 1979 (Gesetzesnummer 10000163), Gesamtfassung abgerufen am 26. Dezember 2026,
CC BY 4.0. Fassung: § 4 `LOO12001971`, § 5 `LOO12001972`, § 6 `LOO40001755`, § 23 `LOO12001991`, § 24 `LOO12001992`, § 36 `LOO40001760`,
§ 37 `LOO40001761`, § 38 `LOO12002006`, § 42 `LOO12002010`, § 68 `LOO12002036`.

Wortlaut (Auszug):

* § 36 Abs 1: „Die Veräußerung, Belastung oder Teilung agrargemeinschaftlicher Grundstücke bedarf der Genehmigung der Agrarbehörde. Keine
  Genehmigung ist erforderlich für die Veräußerung oder Teilung von Grundstücken oder Trennstücken, deren Flächenausmaß 2.000 m² nicht
  übersteigt.“
* § 36 Abs 2: „darf diese nur versagt werden, wenn durch die angestrebte Veräußerung, Belastung oder Teilung die Nutzungen aus den
  Anteilsrechten geschmälert würden“.
* § 42 Abs 3: „Der Antrag auf Spezialteilung gemäß § 40 Abs. 3 lit. a kann nur von mehr als der Hälfte der Mitglieder der Agrargemeinschaft
  gestellt werden.“
* § 68 Abs 3: „wenn mindestens ein Viertel der gemeinschaftlich Nutzungsberechtigten den Antrag stellt.“

Zu § 105 (`LOO40014282`) gehört § 22 Abs 1 VStG (`NOR40147707`).

## Geltungsbeginn

RIS „ab“: §§ 4, 5, 23, 24, 38, 42, 68 seit 13. September 1979; §§ 6, 36, 37 seit 1. September 2001. Jede Funktion mit Stichtag gibt davor `none`. Die
Bausteine ohne Datum (`versagen`, `versagenErlaubt`, `absonderungZuErteilen`, `wirtschaftlicheGruendeBeispiel`, `walzendeZuErteilen`)
rechnen nur die gelesene Fassung. Frühere Fassungen der §§ 6, 36 und 37 sind nicht verglichen.

## Lesarten

* **Stichtag (Lesart):** der Tag des Vorhabens, des Geschäfts oder der Antragstellung.
* **Verfügungsvorbehalt (§ 6 Abs 1):** Die Beschränkungen gelten nur, soweit die Verordnung nach § 3 sie anordnet („soweit dies … erforderlich
  ist, anzuordnen“), nur auf einbezogenen land- oder forstwirtschaftlichen Grundstücken und von der Einleitung bis zur Rechtskraft des
  Zusammenlegungsplans. Die Verordnung wird als Eingabe `angeordnet` genommen.
* **Flächenschwelle (§ 36 Abs 1):** „nicht übersteigt“: 2000 m² selbst sind genehmigungsfrei. Die Ausnahme nennt Veräußerung und Teilung,
  nicht die Belastung; anders als § 50 Abs 1 K-FLG fragt sie nicht, ob das Grundstück bebaut ist.
* **Versagung (§ 36 Abs 2):** „darf diese nur versagt werden, wenn“ ist eine notwendige Bedingung: Sind die Nutzungen nicht geschmälert, ist die
  Genehmigung nicht zu versagen. Stimmen die Organe (ohne Satzung: alle Mitglieder) zu, ist sie zu erteilen. Sind
  die Nutzungen geschmälert und fehlt die Zustimmung, sagt der Satz nicht, dass versagt werden darf, daher `offen` (wie beim
  burgenländischen ‚nur dann versagt werden‘, `BgldFLG.Wirkungen.versagungWegenErwerbPreis`).
* **Wirtschaftliche Gründe (§ 37 Abs 3):** „im besonderen gegeben, wenn“ ist ein Beispiel, keine abschließende Aufzählung; ist der
  Beispielfall nicht erfüllt, bleibt die Frage der wirtschaftlichen Gründe `offen`.
* **Köpfe (§ 42 Abs 3, § 68 Abs 3):** Miteigentümer einer Stammsitzliegenschaft zählen nach § 42 Abs 5 als ein Mitglied; der Aufrufer zählt
  sie bereits so. Bei § 68 Abs 3 sind Personen gezählt (Lesart; § 42 Abs 5 steht nur bei der Teilung).

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "FlVfLG OÖ 1979 §…" --gericht Vwgh`, Rechtssätze): § 4 (13 Treffer), § 6 (2),
§ 23 (3), § 24 (44), § 36 (0), § 37 (6), § 38 (0), § 42 (0). Für `Justiz` mit `"Ooe FlVfLG"`: 0 Treffer. §§ 5 und 68 nicht abgefragt.
Gelesen wurden die Treffer zu §§ 4, 6, 23, 24 und 37. Für das Modell:

* VwGH 89/07/0072 (5. 12. 1989) zu § 24 Abs 1: »Eine ersessene, aber im Zusammenlegungsplan nicht ausdrücklich aufrechterhaltene Dienstbarkeit erlischt mit der Rechtskraft des Zusammenlegungsplanes.«
  Ebenso VwGH 98/07/0047 (16. 9. 1999): Der Satz erfasst alle Grunddienstbarkeiten auf einem Titel des § 480 ABGB, auch die Ersitzung; sie ist
  nur aufrechtzuerhalten oder neu zu begründen, wenn das im öffentlichen Interesse oder aus wirtschaftlichen Gründen notwendig ist.
* VwGH 2009/07/0200 (10. 11. 2011, ECLI:AT:VWGH:2011:2009070200.X02) zu § 37: Die Gründe des Abs 3 sind »nur ein Beispiel«, auch andere Fälle
  können genügen (`beispiel_nicht_abschliessend`).
* VwGH 93/07/0054 (22. 6. 1993): Auf eine Ausscheidung von Amts wegen hat die Partei keinen Rechtsanspruch.

Zu den Schwellen und Mehrheiten dieses Moduls (§§ 36, 42, 68) wurde in den abgefragten Treffern keine Entscheidung gefunden (§§ 42 und 36 ohne
Treffer, § 68 nicht abgefragt).

## Befunde

* **Strafe (`ooe_flg_strafrahmen`):** nur Geldstrafe bis 1000 Euro; eine gerichtlich strafbare Tat ist nach § 22 Abs 1 VStG keine
  Verwaltungsübertretung.
* **Verkauf kleiner Grundstücke (`ooe_veraeusserung_grenze`):** Genau 2000 m² sind genehmigungsfrei, auch bebaut; die Belastung braucht die
  Genehmigung in jeder Größe.
* **Versagung nur bei Schmälerung (`ohne_schmaelerung_nie_versagen`):** Ohne Schmälerung der Nutzungen darf die Genehmigung nicht versagt werden.
* **Spezialteilung (`spezialteilung_grenze`):** Genau die Hälfte der Mitglieder genügt nicht.

## Nicht modelliert

* § 90 Abs 4 (eigene Genehmigung für Parteienübereinkommen über agrargemeinschaftliche Grundstücke).
* § 6 Abs 3 (Folgen eines Vorhabens ohne Bewilligung; dazu VwGH 2004/07/0147: keine Neubewertung wegen einer nicht bewilligten Nutzungsänderung).
* § 6 Abs 2 Satz 2 und 3 (Nichtigkeit anderer Bewilligungen, Bedingungen, Auflagen), Bergbauberechtigungen (Abs 1 Satz 2).
* § 23 Abs 1 bis 3 (Eigentumsübergang, Surrogation, Teilabfindungen), § 24 Abs 3 und 4 (Baurechte, Mitgliedschaften).
* § 37 Abs 1 und 4 (Teilung von Stammsitzliegenschaften, Verbleib des Mitgliedschaftsrechts), § 42 Abs 1, 2 und 6.
* § 68 Abs 1, 2, 4 bis 7 (wirtschaftliche Voraussetzungen, Einleitung von Amts wegen); hier nur die Schwelle des Antrags nach Abs 3.
* § 105: die Merkmale der einzelnen Tatbestände (hier nur die Liste und der Rahmen), Ersatzfreiheitsstrafe und Verjährung (VStG), die Fassungen
  vor dem 1. Jänner 2014 (etwa der Schillingbetrag vom 1. September bis 31. Dezember 2001).
-/

-- Modultabelle: §§ 4 bis 6, 23 Abs 4, 24, 36 bis 38, 42 Abs 3 und 4, 68 Abs 3, 105 Oö. FLG (Vorbehalte, Verkauf, Absonderung, Teilung) | `ooe_veraeusserung_grenze`, `ooe_flg_strafrahmen`, `spezialteilung_grenze`, `regulierung_grenze`

namespace AustrianLawLean.OoeFLG.Wirkungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Flurverfassung.Belastungen (gilt)

/-! ## §§ 4 und 5: Einbeziehung, Ausscheidung, Einstellung -/

/-- § 4 Abs 1 Oö. FLG: Weitere Grundstücke können mit Bescheid einbezogen werden, wenn es für die Ziele nach § 1 erforderlich ist. `none`
vor dem 13. September 1979. -/
def einbeziehung (stichtag : Datum) (erforderlich : Wertung) : Option Wertung :=
  if gilt ⟨1979, 9, 13⟩ stichtag then some erforderlich else none

/-- § 4 Abs 2 Oö. FLG: Grundstücke, die nicht benötigt werden, können ausgeschieden werden („können“, keine Pflicht). `none` vor dem
13. September 1979. -/
def ausscheidung (stichtag : Datum) (benoetigt : Wertung) : Option Wertung :=
  if gilt ⟨1979, 9, 13⟩ stichtag then some benoetigt.nicht else none

/-- § 5 Oö. FLG: Lassen Umstände die Ziele nicht mehr erreichen, hat die Agrarbehörde das Verfahren mit Verordnung einzustellen. `ja`
heißt: Sie muss. `none` vor dem 13. September 1979. -/
def einstellungPflicht (stichtag : Datum) (zieleUnerreichbar : Wertung) : Option Wertung :=
  if gilt ⟨1979, 9, 13⟩ stichtag then some zieleUnerreichbar else none

/-! ## § 6: Eigentumsbeschränkungen -/

/-- Die Vorhaben des § 6 Abs 1 Z 1 bis 4 und ein Rest. -/
inductive Vorhaben where
  /-- Z 1: Nutzungsänderung, die nicht dem ordnungsgemäßen Wirtschaftsbetrieb zuzurechnen ist (etwa Neuaufforstung). -/
  | nutzungsaenderung
  /-- Z 2: Errichtung, Beseitigung, wesentliche Veränderung von Bauwerken, Gräben, Einfriedungen, nicht-öffentlichen Wegen, ortsfesten
  Wasserleitungen und anderen Anlagen. -/
  | anlage
  /-- Z 3: Entfernung von Bodensubstanz. -/
  | bodenentfernung
  /-- Z 4: Beseitigung oder wesentliche Veränderung von naturnahen Strukturelementen der Flur. -/
  | strukturelement
  /-- Ein anderes Vorhaben, etwa ein Pachtvertrag. -/
  | sonstiges
  deriving Repr, DecidableEq

/-- Die Lage des Vorhabens. -/
structure Lage where
  /-- Die Verordnung nach § 3 hat die Beschränkung für die Art dieses Vorhabens angeordnet. -/
  angeordnet : Bool
  /-- Das Grundstück ist einbezogen und land- oder forstwirtschaftlich. -/
  einbezogenLandwirtschaftlich : Bool
  /-- Der Zusammenlegungsplan ist rechtskräftig. -/
  planRechtskraeftig : Bool

/-- § 6 Abs 1 Oö. FLG: Ist das Vorhaben nur mit Bewilligung der Agrarbehörde zulässig? *Annahme*: Das Vorhaben fällt nicht unter
die Ausnahme für Bergbauberechtigungen (§ 6 Abs 1 letzter Satz, nicht modelliert). `none` vor dem 1. September 2001. -/
def bewilligungNoetig (stichtag : Datum) (l : Lage) (v : Vorhaben) : Option Bool :=
  if !gilt ⟨2001, 9, 1⟩ stichtag then none
  else some (l.angeordnet && l.einbezogenLandwirtschaftlich && !l.planRechtskraeftig && v != .sonstiges)

/-- § 6 Abs 2 Satz 1 Oö. FLG: Die Bewilligung ist zu versagen, wenn zu befürchten ist, dass das Vorhaben den Erfolg beeinträchtigt. -/
def versagen (befuerchtung : Wertung) : Wertung := befuerchtung

/-! ## § 23 Abs 4, § 24: Rechte Dritter -/

/-- § 23 Abs 4 Oö. FLG: Auszahlung der Geldabfindung (gemeinsamer Baustein). `none` vor dem 13. September 1979. -/
def geldabfindungAuszahlung (stichtag : Datum) (unbestritten zustimmung : Bool) : Option Flurverfassung.Belastungen.Auszahlung :=
  if gilt ⟨1979, 9, 13⟩ stichtag then some (Flurverfassung.Belastungen.auszahlung unbestritten zustimmung) else none

/-- § 24 Abs 1 und 2 Oö. FLG: Schicksal einer Last (gemeinsamer Baustein). `none` vor dem 13. September 1979. -/
def lastSchicksal (stichtag : Datum) (art : Flurverfassung.Belastungen.Lastart) (titel480 : Bool) (notwendig : Wertung) :
    Option Flurverfassung.Belastungen.Schicksal :=
  if gilt ⟨1979, 9, 13⟩ stichtag then some (Flurverfassung.Belastungen.schicksal art titel480 notwendig) else none

/-! ## § 36: Veräußerung, Belastung, Teilung agrargemeinschaftlicher Grundstücke -/

/-- Das Geschäft. -/
inductive Geschaeft where
  | veraeusserung
  | belastung
  | teilung
  deriving Repr, DecidableEq

/-- § 36 Abs 1 Oö. FLG: Braucht das Geschäft die Genehmigung? `flaecheM2` in Quadratmetern. `none` vor dem 1. September 2001. -/
def genehmigungNoetig (stichtag : Datum) (g : Geschaeft) (flaecheM2 : Nat) : Option Bool :=
  if !gilt ⟨2001, 9, 1⟩ stichtag then none
  else some (!(g != .belastung && decide (flaecheM2 ≤ 2000)))

/-- § 36 Abs 2 Oö. FLG: Darf eine erforderliche Genehmigung versagt werden? `geschmaelert`: die Nutzungen aus den Anteilsrechten würden
geschmälert; `organeStimmenZu`: die zuständigen Organe (ohne Satzung alle Mitglieder) stimmen zu. ‚Darf nur versagt werden, wenn‘ ist eine
notwendige Bedingung: `nein` heißt, die Versagung ist ausgeschlossen; sonst ist `offen`, ob versagt werden darf. -/
def versagenErlaubt (geschmaelert : Wertung) (organeStimmenZu : Bool) : Wertung :=
  if organeStimmenZu then .nein else match geschmaelert with
    | .nein => .nein
    | _ => .offen

/-! ## § 37 Abs 2 und § 38: Anteilsrechte -/

/-- § 37 Abs 2 Oö. FLG: Die Bewilligung der Absonderung ist auf Antrag zu erteilen, wenn die Agrargemeinschaft das Anteilsrecht erwerben
soll oder die Absonderung aus wirtschaftlichen Gründen angestrebt wird und Wirtschaftsführung und Verwaltung nicht erschwert werden. Zu den
übrigen Fällen sagt der Satz nichts (`none`). -/
def absonderungZuErteilen (agrargemeinschaftErwirbt : Bool) (wirtschaftlicheGruende nichtErschwert : Wertung) : Option Wertung :=
  match (Wertung.ofBool agrargemeinschaftErwirbt).oder (wirtschaftlicheGruende.und nichtErschwert) with
  | .ja => some .ja
  | .offen => some .offen
  | .nein => none

/-- § 37 Abs 3 Oö. FLG: Das Beispiel wirtschaftlicher Gründe: die Nutzungen übersteigen den ordentlichen Bedarf und das Anteilsrecht wird von
einem Siedlungsträger erworben oder auf eine Liegenschaft übertragen, die die Nutzungen braucht. Ist es nicht erfüllt, bleibt die Frage
`offen` (Beispiel, keine abschließende Aufzählung). -/
def wirtschaftlicheGruendeBeispiel (uebersteigtBedarf siedlungstraegerOderBenoetigteLiegenschaft : Bool) : Wertung :=
  if uebersteigtBedarf && siedlungstraegerOderBenoetigteLiegenschaft then .ja else .offen

/-- § 38 Oö. FLG: Die Genehmigung der Übertragung eines walzenden Anteilsrechts ist zu erteilen, wenn die Wirtschaftsführung und
Verwaltung nicht erschwert wird. `nichtErschwert` = `ja` heißt: zu erteilen. Zum Fall der Erschwerung sagt der Satz nichts. -/
def walzendeZuErteilen (nichtErschwert : Wertung) : Option Wertung :=
  match nichtErschwert with
  | .ja => some .ja
  | .offen => some .offen
  | .nein => none

/-! ## § 42 Abs 3 und 4: Spezialteilung -/

/-- § 42 Abs 3 Oö. FLG: Der Antrag auf Spezialteilung zur Aufteilung der Gemeinschaft (§ 40 Abs 3 lit a) kann nur von mehr als der Hälfte der
Mitglieder gestellt werden. `true` heißt: die Zahl genügt. `none` vor dem 13. September 1979 oder bei unmöglichen Zahlen. -/
def spezialteilungAntrag (stichtag : Datum) (mitglieder antragsteller : Nat) : Option Bool :=
  if !gilt ⟨1979, 9, 13⟩ stichtag || decide (mitglieder < antragsteller) then none
  else some (decide (mitglieder < 2 * antragsteller))

/-- § 42 Abs 4 Oö. FLG: Der Antrag eines ausscheidenden Mitglieds (§ 40 Abs 3 lit b) braucht bei Satzung die Zustimmung des berufenen
Organs, sonst die aller übrigen Mitglieder. `uebrige` sind die übrigen Mitglieder, `zustimmende` davon die zustimmenden. `none` vor dem
13. September 1979 oder bei unmöglichen Zahlen. -/
def ausscheidungAntrag (stichtag : Datum) (satzung organStimmtZu : Bool) (uebrige zustimmende : Nat) : Option Bool :=
  if !gilt ⟨1979, 9, 13⟩ stichtag || decide (uebrige < zustimmende) then none
  else some (if satzung then organStimmtZu else zustimmende == uebrige)

/-! ## § 68 Abs 3: Regulierung auf Antrag -/

/-- § 68 Abs 3 Oö. FLG: Liegen die wirtschaftlichen Voraussetzungen vor, ist das Regulierungsverfahren über Antrag einzuleiten, wenn
mindestens ein Viertel der gemeinschaftlich Nutzungsberechtigten den Antrag stellt. `ja` heißt: Pflicht zur Einleitung. Ohne die
Voraussetzungen ist nicht einzuleiten (Abs 1, ‚unbeschadet der Bestimmungen des § 56 Abs. 2 und des § 64‘: § 56 Abs 2 verlangt selbst
die Voraussetzung des § 68 Abs 2 lit b, § 64 betrifft den Regulierungsplan im Teilungsplan). Bei weniger Antragstellern sagt der Satz nichts über Abs 4 (von Amts wegen), daher `none`.
`none` auch vor dem 13. September 1979 und bei unmöglichen Zahlen. -/
def regulierungPflicht (stichtag : Datum) (voraussetzungen : Wertung) (berechtigte antragsteller : Nat) : Option Wertung :=
  if !gilt ⟨1979, 9, 13⟩ stichtag || decide (berechtigte < antragsteller ∨ berechtigte = 0) then none
  else if berechtigte ≤ 4 * antragsteller then some voraussetzungen
  else match voraussetzungen with
    | .nein => some .nein
    | _ => none

/-! ## § 105: Übertretungen und Strafen -/

/-- § 105 Abs 1 Z 1 bis 3 Oö. FLG. -/
inductive Tatbestand where
  /-- Z 1: Maßnahmen entgegen den verordneten Eigentumsbeschränkungen ohne Bewilligung durchführen oder dulden. -/
  | beschraenkung
  /-- Z 2: bescheidmäßig ergangenen Verfügungen der Agrarbehörde zuwiderhandeln. -/
  | verfuegung
  /-- Z 3: Markierungen, Grenzzeichen oder sonstige Behelfe beschädigen, entfernen, versetzen oder verändern. -/
  | markierung
  deriving Repr, DecidableEq

/-- Ergebnis zur Strafbarkeit. -/
inductive Strafe where
  /-- Verwaltungsübertretung mit Geldstrafe bis `geldCent`. -/
  | uebertretung (geldCent : Nat)
  /-- Keine Verwaltungsübertretung: Die Tat ist gerichtlich strafbar. -/
  | gerichtlich
  deriving Repr, DecidableEq

/-- § 105 Abs 2 Oö. FLG: Geldstrafe bis 1000 Euro. § 105 sagt nichts zur gerichtlichen Strafbarkeit, daher gilt § 22 Abs 1 VStG
(`NOR40147707`): eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung. `none` vor dem 1. Jänner 2014. -/
def strafe (stichtag : Datum) (_t : Tatbestand) (gerichtlichStrafbar : Bool) : Option Strafe :=
  if !gilt ⟨2014, 1, 1⟩ stichtag then none
  else some (if gerichtlichStrafbar then .gerichtlich else .uebertretung 100000)

/-! ## Sätze und Beispiele -/

/-- 2000 m² sind genehmigungsfrei bei Veräußerung und Teilung, 2001 m² nicht; die Belastung braucht die Genehmigung. -/
theorem ooe_veraeusserung_grenze :
    genehmigungNoetig ⟨2026, 12, 26⟩ .veraeusserung 2000 = some false ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ .veraeusserung 2001 = some true ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ .teilung 2000 = some false ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ .belastung 1 = some true ∧
    genehmigungNoetig ⟨2001, 8, 31⟩ .veraeusserung 1 = none := by decide

/-- Ohne Schmälerung der Nutzungen darf die Genehmigung nie versagt werden, gleich ob die Organe zustimmen. Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem ohne_schmaelerung_nie_versagen (z : Bool) : versagenErlaubt .nein z = .nein := by
  cases z <;> rfl

/-- Die Zustimmung der Organe schließt die Versagung aus (für jede Wertung). Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem zustimmung_schliesst_versagung_aus (w : Wertung) : versagenErlaubt w true = .nein := rfl

example : versagenErlaubt .ja false = .offen ∧ versagenErlaubt .offen false = .offen ∧ versagenErlaubt .ja true = .nein := by decide

/-- Spezialteilung: genau die Hälfte genügt nicht, ein Mitglied mehr genügt. -/
theorem spezialteilung_grenze :
    spezialteilungAntrag ⟨2026, 12, 26⟩ 10 5 = some false ∧ spezialteilungAntrag ⟨2026, 12, 26⟩ 10 6 = some true ∧
    spezialteilungAntrag ⟨2026, 12, 26⟩ 3 4 = none ∧ spezialteilungAntrag ⟨1979, 9, 12⟩ 10 6 = none := by decide

/-- Regulierung: genau ein Viertel genügt; bei drei von zwölf Berechtigten Pflicht, bei zwei von zwölf sagt das Modell nichts, wenn die
Voraussetzungen vorliegen. -/
theorem regulierung_grenze :
    regulierungPflicht ⟨2026, 12, 26⟩ .ja 12 3 = some .ja ∧ regulierungPflicht ⟨2026, 12, 26⟩ .ja 12 2 = none ∧
    regulierungPflicht ⟨2026, 12, 26⟩ .nein 12 2 = some .nein ∧ regulierungPflicht ⟨2026, 12, 26⟩ .offen 12 3 = some .offen ∧
    regulierungPflicht ⟨2026, 12, 26⟩ .ja 0 0 = none := by decide

example : ausscheidungAntrag ⟨2026, 12, 26⟩ true true 9 0 = some true ∧
    ausscheidungAntrag ⟨2026, 12, 26⟩ false true 9 8 = some false ∧
    ausscheidungAntrag ⟨2026, 12, 26⟩ false false 9 9 = some true := by decide

example : absonderungZuErteilen true .nein .nein = some .ja ∧ absonderungZuErteilen false .ja .nein = none ∧
    absonderungZuErteilen false (wirtschaftlicheGruendeBeispiel true true) .ja = some .ja ∧
    absonderungZuErteilen false (wirtschaftlicheGruendeBeispiel false true) .ja = some .offen ∧
    walzendeZuErteilen .ja = some .ja ∧ walzendeZuErteilen .nein = none ∧ walzendeZuErteilen .offen = some .offen := by decide

example : bewilligungNoetig ⟨2026, 12, 26⟩ ⟨true, true, false⟩ .bodenentfernung = some true ∧
    bewilligungNoetig ⟨2026, 12, 26⟩ ⟨true, true, false⟩ .sonstiges = some false ∧
    bewilligungNoetig ⟨2026, 12, 26⟩ ⟨true, true, true⟩ .anlage = some false ∧
    bewilligungNoetig ⟨2026, 12, 26⟩ ⟨true, false, false⟩ .anlage = some false ∧
    bewilligungNoetig ⟨2026, 12, 26⟩ ⟨false, true, false⟩ .anlage = some false := by decide

example : ausscheidung ⟨2026, 12, 26⟩ .nein = some .ja ∧ einbeziehung ⟨2026, 12, 26⟩ .offen = some .offen ∧
    einstellungPflicht ⟨2026, 12, 26⟩ .ja = some .ja ∧
    geldabfindungAuszahlung ⟨2026, 12, 26⟩ true true = some .direkt ∧
    lastSchicksal ⟨2026, 12, 26⟩ .ausgedinge true .nein = some .bleibt := by decide

/-- **Rechtsprechungssatz** (VwGH 2009/07/0200, ECLI:AT:VWGH:2011:2009070200.X02): Ist der Beispielfall des § 37 Abs 3 nicht erfüllt, sind
wirtschaftliche Gründe damit nicht ausgeschlossen. Ohne Erwerb durch die Agrargemeinschaft und ohne Erschwerung bleibt die Absonderung dann
`offen`, nicht `nein`. -/
theorem beispiel_nicht_abschliessend (b s : Bool) (h : (b && s) = false) :
    absonderungZuErteilen false (wirtschaftlicheGruendeBeispiel b s) .ja = some .offen := by
  revert h; cases b <;> cases s <;> decide

/-- Eine Belastung braucht bei jeder Fläche die Genehmigung (ab der Fassung). -/
theorem belastung_jede_groesse (s : Datum) (f : Nat) (h : gilt ⟨2001, 9, 1⟩ s = true) :
    genehmigungNoetig s .belastung f = some true := by
  simp [genehmigungNoetig, h]

/-- Alle drei Tatbestände haben denselben Rahmen. Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem ooe_rahmen_gleich (s : Datum) (t u : Tatbestand) (g : Bool) : strafe s t g = strafe s u g := rfl

/-- Höchstens 1000 Euro; gerichtlich strafbar heißt keine Verwaltungsübertretung; vor 2014 keine Antwort. -/
theorem ooe_flg_strafrahmen :
    strafe ⟨2026, 12, 26⟩ .markierung false = some (.uebertretung 100000) ∧
    strafe ⟨2026, 12, 26⟩ .markierung true = some .gerichtlich ∧
    strafe ⟨2014, 1, 1⟩ .verfuegung false = some (.uebertretung 100000) ∧
    strafe ⟨2013, 12, 31⟩ .beschraenkung false = none := by decide

end AustrianLawLean.OoeFLG.Wirkungen
