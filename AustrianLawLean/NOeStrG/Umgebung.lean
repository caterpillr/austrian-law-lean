import AustrianLawLean.NOeStrG.Anrainer

/-!
# NÖ Straßengesetz 1999: Schutz der Umgebung und Landesstraßenbaugebiet (§§ 10, 13a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791, Abruf am 31. Dezember 2026. Dokumentnummern:
§ 10 `LNO40014570` (seit 9. 6. 2015), § 13a `LNO40007542` (seit 1. 1. 2015, Erfassungsstichtag des RIS), § 6 `LNO40014565`.

Zitate:
* **§ 10 Abs 1:** Die Vorsorge gegen unzumutbare Beeinträchtigungen „darf durch geeignete Baumaßnahmen auf den Grundstücken Dritter
  erfolgen.“ „Voraussetzungen für diese Baumaßnahmen sind:“ „die Zustimmung des betroffenen Grundstückseigentümers“ und „die
  Sicherstellung, dass die Bauwerke entweder durch den betroffenen Grundstückseigentümer oder einen Dritten erhalten und allenfalls
  wiederhergestellt werden.“ „Wird die Zustimmung verweigert, ist der betroffene Grundstückseigentümer so zu behandeln, als wäre die
  Baumaßnahme gesetzt worden.“
* **§ 10 Abs 2:** „Ist eine Vorsorge nach Abs. 1 im Verhältnis zum erzielbaren Erfolg wirtschaftlich nicht vertretbar, dürfen
  Grundflächen eingelöst werden, wenn die Nutzung eines darauf bestehenden Gebäudes durch den zu erwartenden Verkehr unzumutbar
  beeinträchtigt wird.“ Für das Verfahren „ist die Zustimmung des Grundeigentümers erforderlich“.
* **§ 13a Abs 1:** „Auf dem von der Bewilligung nach § 12 umfassten Gebiet (Landesstraßenbaugebiet) dürfen Neu- oder Zubauten von
  Gebäuden nicht vorgenommen und Anlagen jeder Art weder errichtet noch geändert werden; ein Entschädigungsanspruch kann hieraus nicht
  abgeleitet werden. Für Ausnahmen gilt § 6 Abs. 4 zweiter bis vierter Satz sinngemäß.“
* **§ 13a Abs 2:** „Nach Ablauf von drei Jahren nach Rechtskraft der Bewilligung nach § 12 haben die betroffenen Grundeigentümer
  Anspruch auf Einlösung ihrer Grundstücke bzw. Grundstücksteile durch das Land, sofern ihnen die Zustimmung des Landes und die
  Ausnahmebewilligung der Behörde nach Abs. 1 letzter Satz nicht erteilt wurden.“

## Geltungsbeginn

§ 13a gilt in dieser Fassung seit 1. 1. 2015 (Erfassungsstichtag des RIS); für Bewilligungen, die davor rechtskräftig wurden, sagt
`einloesungsAnspruch` nichts (`none`). § 10 gilt in der Fassung seit 9. 6. 2015; die Absätze 1 und 2 sagen in der früheren Fassung
(`LNO40007536`, ab 1. 1. 2015) dasselbe. Die Funktionen mit Stichtag sagen vor dem 1. 1. 2015 nichts; `verboten` und `zustimmungspflicht` haben keinen Stichtag.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH und LVwG, Normen „LStG NÖ 1999 §10“ und „§13a“): je keine Rechtssätze; die Entscheidungstexte sind
nicht durchsucht. Die Befunde stützen sich auf den Wortlaut.

## Befunde

* **Wer ein Lärmschutzfenster ablehnt, steht so, als wäre es eingebaut (`noe_verweigerung_wie_gesetzt`):** § 10 Abs 1 letzter Satz, für
  Landesstraßen und eine Maßnahme, die sonst hätte gesetzt werden dürfen (Lesart).
* **Schweigen öffnet nach sechs Wochen den Weg zur Behörde (`noe_13a_schweigen_weg_zur_behoerde`):** Anders als bei Bauten an bestehenden Landesstraßen
  (§ 13b Abs 2: Zustimmung gilt nach sechs Wochen als erteilt) öffnet im Baugebiet das Schweigen des Landes nur den Weg zur Behörde.
  § 13a Abs 1 verweist auf § 6 Abs 4 Satz 2 bis 4. Dessen fünfter Satz (Ausnahmen für früher anhängige Verfahren und
  Flurverfassung) ist nicht mitverwiesen.
* **Einlösung erst nach drei Jahren (`noe_einloesung_drei_jahre`):** Am dritten Jahrestag der Rechtskraft besteht der Anspruch noch nicht,
  am Tag danach schon. Lesart: Der Zeitablauf wird nicht verschoben.
* **Nur eine Zustimmung oder nur eine Ausnahmebewilligung:** Der Wortlaut nennt beide („die Zustimmung des Landes und die
  Ausnahmebewilligung“); wurde nur eine erteilt, sagt das Modell `offen`.
* **Wer nie um eine Ausnahme ersucht hat,** dem sagt das Modell `offen`: Der Wortlaut verlangt kein Ersuchen, „nicht erteilt“ kann aber
  eines voraussetzen (Lesart).

## Nicht modelliert

* @nicht-modelliert 20000791/p10/abs3: Kosten gehören nicht zur Straßenbaulast und stehen gesondert im Voranschlag (Haushaltsrecht).
* @nicht-modelliert 20000791/p10/abs4: Verordnungsermächtigung.
* @nicht-modelliert 20000791/p13a/abs2/satz2: Sinngemäße Anwendung des § 11 Abs 3 bis 6 (Bescheid der Landesregierung,
  Entschädigung, Gericht binnen drei Monaten, Grundbuch) auf die Einlösung. Die Fristen dieser Absätze sind für die Enteignung in
  `NOeStrG.Enteignung` gerechnet; die Übertragung auf die Einlösung ist hier nicht verknüpft.
* Die Ausnahmebewilligung der Behörde selbst (§ 6 Abs 4 Satz 3) und die Beseitigung (§ 6 Abs 5, § 13a nennt sie nicht).
* § 26 Abs 4 und 5 (als bewilligt geltende Vorhaben aus dem UVP-Übergangsrecht).
-/

-- Modultabelle: §§ 10, 13a NÖ StraßenG 1999 (Lärmschutzmaßnahmen auf fremdem Grund, Einlösung, Landesstraßenbaugebiet) | `noe_verweigerung_wie_gesetzt`, `noe_13a_schweigen_weg_zur_behoerde`, `noe_einloesung_drei_jahre`

namespace AustrianLawLean.NOeStrG.Umgebung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.NOeStrG (Anrainer.Vorhaben)

/-- Vor diesem Tag sagt das Modul nichts (Erfassungsstichtag des RIS). -/
def geltungAb : Datum := ⟨2015, 1, 1⟩

/-! ## Baumaßnahmen auf fremdem Grund (§ 10 Abs 1) -/

/-- Eine Baumaßnahme zum Schutz der Umgebung, etwa ein Lärmschutzfenster. -/
structure Massnahme where
  /-- Geht es um eine Landesstraße (bestehend oder Straßenbauvorhaben des Landes)? Für Gemeindestraßen sagt § 10 nichts. -/
  landesstrasse : Bool
  /-- Drohen unzumutbare Beeinträchtigungen von Personen, die sich nicht nur vorübergehend dort aufhalten, oder von Sachen? -/
  unzumutbar : Wertung
  geeignet : Wertung
  /-- Hat der betroffene Grundstückseigentümer zugestimmt? -/
  zustimmung : Bool
  /-- Ist die Erhaltung und Wiederherstellung sichergestellt? -/
  erhaltungGesichert : Wertung

/-- § 10 Abs 1: Darf die Maßnahme auf fremdem Grund gesetzt werden? `none`: keine Landesstraße (nicht geregelt) oder vor 2015.

    @key 20000791/p10/abs1 -/
def darfGesetztWerden (stichtag : Datum) (m : Massnahme) : Option Wertung :=
  if Datum.lt stichtag geltungAb || !m.landesstrasse then none
  else some (und m.unzumutbar (und m.geeignet (und (ofBool m.zustimmung) m.erhaltungGesichert)))

/-- § 10 Abs 1 letzter Satz: Ist der Eigentümer zu behandeln, als wäre die Maßnahme gesetzt worden? Nur, wenn er die Zustimmung
    verweigert hat. Das Feld `zustimmung` wird hier nicht gelesen. Lesart: Die übrigen Voraussetzungen der Maßnahme (unzumutbare Beeinträchtigung, Eignung, gesicherte Erhaltung)
    müssen vorliegen. `none`: keine Landesstraße oder vor 2015.

    @key 20000791/p10/abs1 -/
def wieGesetztZuBehandeln (stichtag : Datum) (m : Massnahme) (verweigert : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungAb || !m.landesstrasse then none
  else some (und (ofBool verweigert) (und m.unzumutbar (und m.geeignet m.erhaltungGesichert)))

/-! ## Einlösung statt Maßnahme (§ 10 Abs 2) -/

/-- § 10 Abs 2: Dürfen Grundflächen eingelöst werden? Es braucht die Unvertretbarkeit, die unzumutbare Beeinträchtigung der
    Gebäudenutzung und die Zustimmung des Grundeigentümers. Abs 2 knüpft an die Vorsorge nach Abs 1 an; `none`: keine Landesstraße
    (nicht geregelt) oder vor 2015.

    @key 20000791/p10/abs2 -/
def einloesungErlaubt (stichtag : Datum) (landesstrasse : Bool) (wirtschaftlichNichtVertretbar gebaeudenutzungUnzumutbar : Wertung)
    (zustimmung : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungAb || !landesstrasse then none
  else some (und wirtschaftlichNichtVertretbar (und gebaeudenutzungUnzumutbar (ofBool zustimmung)))

/-! ## Das Landesstraßenbaugebiet (§ 13a) -/

/-- Art eines Vorhabens im Baugebiet. -/
inductive Bauwerk where
  | neubauGebaeude
  | zubauGebaeude
  /-- Ein Umbau ohne Zubau; § 13a Abs 1 nennt bei Gebäuden nur Neu- und Zubauten. -/
  | umbauGebaeude
  | anlageErrichten
  | anlageAendern
  deriving DecidableEq, Repr

/-- § 13a Abs 1: Ist das Vorhaben im Baugebiet verboten? Der reine Umbau eines Gebäudes steht nicht in der Aufzählung; ob er als
    Änderung einer Anlage gilt, sagt das Modell nicht (`offen`).

    @key 20000791/p13a/abs1/satz1 -/
def verboten (imBaugebiet : Bool) : Bauwerk → Wertung
  | .umbauGebaeude => if imBaugebiet then Wertung.offen else nein
  | _ => ofBool imBaugebiet

/-- § 13a Abs 1 Satz 2 mit § 6 Abs 4 Satz 2: Muss das Land zustimmen? Dieselbe Prüfung wie im Planungsgebiet, ohne dessen
    Ausnahmen für früher anhängige Verfahren und Flurverfassung.

    @key 20000791/p13a/abs1/satz2 -/
def zustimmungspflicht (erheblichErschwert wesentlichVerteuert schutzNotwendig : Wertung) : Wertung :=
  Anrainer.pflichtZustimmung ⟨true, false, false, erheblichErschwert, wesentlichVerteuert, schutzNotwendig⟩

/-- § 13a Abs 1 Satz 2 mit § 6 Abs 4 Satz 3: Kann am Stichtag die Behörde um die Ausnahmebewilligung angerufen werden? Erst, wenn die
    Zustimmung nicht binnen sechs Wochen nach Einlangen erteilt wurde. `none`: Ersuchen oder Stichtag vor dem 9. 6. 2015 (Beginn der
    modellierten Fassung des § 6).

    @key 20000791/p13a/abs1/satz2 -/
def behoerdeAnrufbar (r : Regel) (k : Fristkalender) (einlangen stichtag : Datum) (zustimmungErteilt : Bool) : Option Wertung :=
  if Datum.lt einlangen Anrainer.geltung6 || Datum.lt stichtag Anrainer.geltung6 then none
  else some (if zustimmungErteilt then nein
    else if stichtag.toTag ≤ (Anrainer.fristEnde r k einlangen).frueh then nein
    else if (Anrainer.fristEnde r k einlangen).spaet < stichtag.toTag then ja
    else Wertung.offen)

/-! ## Einlösungsanspruch (§ 13a Abs 2) -/

/-- Was der Grundeigentümer vom Land und der Behörde bekommen hat. -/
structure Erteilt where
  /-- Ist er Eigentümer eines Grundstücks(teils) im Landesstraßenbaugebiet? -/
  betroffen : Bool
  /-- Hat er je um Zustimmung ersucht? -/
  ersucht : Bool
  zustimmungDesLandes : Bool
  ausnahmebewilligung : Bool

/-- § 13a Abs 2: Besteht am Stichtag der Anspruch auf Einlösung? `none`: Bewilligung oder Stichtag vor 2015.

    @key 20000791/p13a/abs2/satz1 -/
def einloesungsAnspruch (rechtskraft stichtag : Datum) (e : Erteilt) : Option Wertung :=
  if Datum.lt rechtskraft geltungAb || Datum.lt stichtag geltungAb then none
  else if !e.betroffen || stichtag.toTag ≤ (Datum.plusJahre rechtskraft 3).toTag then some nein
  else some (match e.zustimmungDesLandes, e.ausnahmebewilligung with
    | true, true => nein
    | false, false => if e.ersucht then ja else Wertung.offen
    | _, _ => Wertung.offen)

/-! ## Sätze -/

/-- **Die Verweigerung wirkt wie der Einbau** (§ 10 Abs 1 letzter Satz), wenn die Maßnahme sonst hätte gesetzt werden dürfen. -/
theorem noe_verweigerung_wie_gesetzt (z : Bool) :
    wieGesetztZuBehandeln ⟨2026, 1, 1⟩ ⟨true, ja, ja, z, ja⟩ true = some ja ∧
      wieGesetztZuBehandeln ⟨2026, 1, 1⟩ ⟨true, ja, ja, z, ja⟩ false = some nein ∧
      wieGesetztZuBehandeln ⟨2026, 1, 1⟩ ⟨true, nein, ja, z, ja⟩ true = some nein ∧
      wieGesetztZuBehandeln ⟨2026, 1, 1⟩ ⟨false, ja, ja, z, ja⟩ true = none := by
  cases z <;> decide

/-- Ohne Zustimmung des Eigentümers darf auf seinem Grund nicht gebaut werden, was immer die Wertungen sagen. -/
theorem noe_ohne_zustimmung_keine_massnahme (m : Massnahme) (hl : m.landesstrasse = true) (hz : m.zustimmung = false) :
    darfGesetztWerden ⟨2026, 1, 1⟩ m = some nein := by
  rcases m with ⟨l, u, g, z, e⟩
  simp only at hl hz
  subst hl; subst hz
  cases u <;> cases g <;> cases e <;> decide

/-- An Gemeindestraßen regelt § 10 die Maßnahme nicht. -/
theorem noe_gemeindestrasse_nicht_geregelt (s : Datum) (u g e : Wertung) (z : Bool) :
    darfGesetztWerden s ⟨false, u, g, z, e⟩ = none := by
  simp [darfGesetztWerden]

example : darfGesetztWerden ⟨2026, 1, 1⟩ ⟨true, ja, ja, true, ja⟩ = some ja := by decide
example : darfGesetztWerden ⟨2026, 1, 1⟩ ⟨true, ja, ja, true, Wertung.offen⟩ = some Wertung.offen := by decide
example : darfGesetztWerden ⟨2015, 1, 1⟩ ⟨true, nein, ja, true, ja⟩ = some nein := by decide
example : darfGesetztWerden ⟨2014, 12, 31⟩ ⟨true, ja, ja, true, ja⟩ = none := by decide

/-- Eingelöst wird nie ohne Zustimmung. -/
theorem noe_einloesung_braucht_zustimmung (w g : Wertung) : einloesungErlaubt ⟨2026, 1, 1⟩ true w g false = some nein := by
  cases w <;> cases g <;> decide

example : einloesungErlaubt ⟨2026, 1, 1⟩ true ja ja true = some ja := by decide
example : einloesungErlaubt ⟨2026, 1, 1⟩ true nein ja true = some nein := by decide
example : einloesungErlaubt ⟨2026, 1, 1⟩ true ja nein true = some nein := by decide
example : einloesungErlaubt ⟨2014, 1, 1⟩ true ja ja true = none := by decide
example : einloesungErlaubt ⟨2026, 1, 1⟩ false ja ja true = none := by decide

/-- Neubau, Zubau und Anlagen sind im Baugebiet verboten, außerhalb davon nicht. -/
theorem noe_baugebiet_verbot (b : Bauwerk) (h : b ≠ .umbauGebaeude) : verboten true b = ja ∧ verboten false b = nein := by
  cases b <;> first | decide | exact absurd rfl h

example : verboten true .umbauGebaeude = Wertung.offen ∧ verboten false .umbauGebaeude = nein := by decide

-- Weder erschwert noch verteuert: zustimmen; zum Schutz notwendig: auch dann.
example : zustimmungspflicht nein nein nein = ja := by decide
example : zustimmungspflicht ja ja ja = ja := by decide
example : zustimmungspflicht ja nein nein = nein := by decide
example : zustimmungspflicht nein ja nein = nein := by decide

/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

/-- **Weg zur Behörde nach sechs Wochen Schweigen:** Ersuchen am 1. 6. 2026 ohne Antwort. Am 13. 7. 2026 (dem 42. Tag) kann die Behörde noch nicht
    angerufen werden, am 14. 7. schon. -/
theorem noe_13a_schweigen_weg_zur_behoerde :
    behoerdeAnrufbar .avg33 beispielKalender ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ false = some nein ∧
      behoerdeAnrufbar .avg33 beispielKalender ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ false = some ja := by
  decide

example : behoerdeAnrufbar .avg33 beispielKalender ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ true = some nein := by decide
example : behoerdeAnrufbar .avg33 beispielKalender ⟨2015, 6, 8⟩ ⟨2015, 8, 1⟩ false = none := by decide
example : behoerdeAnrufbar .avg33 beispielKalender ⟨2014, 6, 1⟩ ⟨2014, 8, 1⟩ false = none := by decide

/-- **Drei Jahre ab Rechtskraft:** Rechtskraft am 1. 3. 2023. Am 1. 3. 2026 besteht der Anspruch noch nicht, am 2. 3. 2026 schon. -/
theorem noe_einloesung_drei_jahre :
    einloesungsAnspruch ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨true, true, false, false⟩ = some nein ∧
      einloesungsAnspruch ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨true, true, false, false⟩ = some ja := by
  decide

-- 29. 2. 2024 plus drei Jahre ist der 28. 2. 2027.
example : einloesungsAnspruch ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ ⟨true, true, false, false⟩ = some nein := by decide
example : einloesungsAnspruch ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ ⟨true, true, false, false⟩ = some ja := by decide

/-- Haben Land und Behörde beide zugestimmt, gibt es nie einen Anspruch. -/
theorem noe_beide_erteilt_kein_anspruch (r s : Datum) (b e : Bool) (h : Datum.lt r geltungAb = false)
    (hs : Datum.lt s geltungAb = false) : einloesungsAnspruch r s ⟨b, e, true, true⟩ = some nein := by
  unfold einloesungsAnspruch
  rw [h, hs]
  cases b <;> simp

example : einloesungsAnspruch ⟨2023, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, false⟩ = some Wertung.offen := by decide
example : einloesungsAnspruch ⟨2023, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨true, false, false, false⟩ = some Wertung.offen := by decide
example : einloesungsAnspruch ⟨2023, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨false, true, false, false⟩ = some nein := by decide
example : einloesungsAnspruch ⟨2014, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, false, false⟩ = none := by decide

end AustrianLawLean.NOeStrG.Umgebung
