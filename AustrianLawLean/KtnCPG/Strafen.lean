import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.KtnCPG.Bewilligung

/-!
# Kärntner Campingplatzgesetz (K-CPG): Verwaltungsübertretungen, Sperren, Polizeimitwirkung, Übergang 2020 (§§ 15, 17 K-CPG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0 (Gesetzesnummer `10000040`). Dokumentnummern: § 15
`LKT40014866` (seit 1. August 2020), § 17 `LKT40014867`, Art II LGBl Nr 68/2020 in Anl 1 `LKT40015698`. Frühere Fassungen von § 15:
`LKT40006661` (1. Oktober 2011) und `LKT40009224` (1. Jänner 2016): Strafrahmen ebenfalls bis 2.500 Euro, lit a ohne Abstellplätze.

Zitate:
* **§ 15 Abs 1 (Schluss):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis
  2.500 Euro zu bestrafen.“
* **§ 15 Abs 2 Satz 1:** „Ohne Bewilligung gemäß § 1 Abs. 1 betriebene Campingplätze oder ohne Anzeige gemäß § 1 Abs. 5 betriebene
  Abstellplätze für motorisierte mobile Unterkünfte sind von der Bezirksverwaltungsbehörde zu sperren.“
* **§ 15 Abs 2 Satz 2:** „Der Campingplatz ist ferner bis zur Behebung der Anstände zu sperren, wenn der Inhaber der Bewilligung oder
  der Verantwortliche dreimal wegen Übertretung des § 12 Abs. 3 bestraft wurde.“
* **§ 17 Abs 3:** „Abs. 1 und 2 gelten nicht für Abstellplätze für motorisierte mobile Unterkünfte im Sinne des § 1 Abs. 5.“
* **Art II Abs 2 LGBl Nr 68/2020:** „Zum Zeitpunkt des Inkrafttretens dieses Gesetzes bestehende Abstellplätze für motorisierte mobile
  Unterkünfte im Sinne des Art. I Z 3 sind innerhalb von drei Monaten nach dem Inkrafttreten dieses Gesetzes bei der
  Bezirksverwaltungsbehörde anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 15 in der heutigen Fassung gilt seit 1. August 2020; das Modell kennt auch die Fassungen ab 1. Oktober 2011 (ohne Abstellplätze).
Für frühere Taten sagt es nichts. Für die Verjährung gilt § 31 Abs 1 VStG mit einer Jahresfrist seit 1. Juli 2013; für frühere Taten
rechnet das Modell sie nicht.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Norm ‚CampingplatzG Krnt 1970‘, VwGH, 18 Rechtssätze).

* VwGH 2011/06/0159, ECLI:AT:VWGH:2011:2011060159.X01: Ein Parkplatz für Mobilheime, dessen Verweildauer durch ein Campierverbot
  begrenzt ist und dem die typische Ausstattung fehlt, ist kein Campingplatz; »Da aber die Qualifikation einer Grundfläche als
  Campingplatz Voraussetzung für eine Sperre gemäß § 15 Abs. 2 erster Satz Krnt CampingplatzG 1970 ist, erfolgte demgemäß die Sperre
  zu Unrecht.« (Eingabe `einordnung` von `sperreOhneErlaubnis`).

## Befunde

* **Ein Abstellplatz ist erst seit 1. August 2020 strafbar (`abstellplatz_stichtag`):** Vorher nennt lit a nur den Campingplatz ohne
  Bewilligung.
* **Drei Strafen wegen § 12 Abs 3 sperren (`sperre_dreimal`):** § 15 nennt keinen Zeitraum, in dem die Strafen liegen müssen; ob getilgte Strafen zählen, prüft
  das Modell nicht (Eingabe: die Zahl der zählenden Bestrafungen).
* **Die Polizei hilft beim Campingplatz, nicht beim Abstellplatz (`polizei`):** § 17 Abs 3.
* **Der alte Abstellplatz (`altbestand_grenze`):** Drei Monate nach dem 1. August 2020 ist Sonntag, 1. November 2020
  (Allerheiligen); ob eine Anzeige am 2. November genügt, lässt das Modell offen.

**Annahmen (Lesarten):** (1) Lit a bis g sind eine Liste von Tatbeständen; die Tatsachen dazu sind Eingaben, das Verschulden
(§ 5 VStG) wird nicht geprüft. (2) Die Dreimonatsfrist zählt ab dem 1. August 2020 (Inkrafttreten; „an dem der Kundmachung folgenden
Tag“, abgeleitet aus dem Fassungsdatum der §§ 5a und 15); ob sie auf den nächsten Werktag rückt, ist offen.

## Nicht modelliert

§ 17 Abs 1 lit a und b (Vorbeugungsmaßnahmen, Maßnahmen für das Verfahren) und Abs 2 (Hilfeleistung auf Ersuchen) sind nur als
„mitwirkungspflichtig“ geführt; die Strafbemessung (§ 19 VStG), Ersatzfreiheitsstrafe (§ 16 VStG), Kumulation (§ 22 VStG) und
Tilgung; die Übergangsregeln des Art VI LGBl Nr 48/2021 (anhängige Verfahren am 1. Juni 2021, Berufungen).
-/

-- Modultabelle: §§ 15, 17 K-CPG, Art II LGBl Nr 68/2020, VwGH 2011/06/0159 | `abstellplatz_stichtag`, `sperre_dreimal`, `polizei`, `altbestand_grenze`, `verjaehrung_beispiele`

namespace AustrianLawLean.KtnCPG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende argKalender Regel)

/-! ## Tatbestände (§ 15 Abs 1) -/

/-- § 15 Abs 1 lit a bis g. -/
inductive Tat where
  /-- lit a: Campingplatz für `gaeste` Campinggäste ohne Bewilligung errichtet -/
  | errichtetOhneBewilligung (gaeste : Nat)
  /-- lit a: Abstellplatz vor Anzeige in Betrieb genommen (Tattag: Inbetriebnahme; ein am 1. August 2020 schon betriebener Platz
      wurde nicht neu in Betrieb genommen) -/
  | abstellplatzOhneAnzeige
  /-- lit b: Gäste über die Höchstzahl aufgenommen (`gaeste` statt höchstens `hoechstzahl`) -/
  | ueberHoechstzahl (gaeste hoechstzahl : Nat)
  /-- lit c: als Verantwortlicher Aufstellen auf gesperrter Fläche zugelassen -/
  | gesperrteFlaeche
  /-- lit d: Fertigstellung nicht oder nicht unverzüglich angezeigt -/
  | fertigstellungNichtAngezeigt
  /-- lit e: als Verantwortlicher §§ 12 oder 13 zuwidergehandelt -/
  | betriebspflichtVerletzt
  /-- lit f: Überprüfung nach § 11 Abs 3 oder § 14 Abs 1 behindert -/
  | pruefungBehindert
  /-- lit g: offenes Holzfeuer außerhalb der dafür ausgestatteten Anlagen -/
  | holzfeuer (inAusgestatteterAnlage : Bool)
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Ist die Handlung am Tattag strafbar? `none` vor dem 1. Oktober 2011. -/
def strafbar (tattag : Datum) : Tat → Option Bool
  | t =>
    if Datum.lt tattag ⟨2011, 10, 1⟩ then none
    else some <| match t with
      | .abstellplatzOhneAnzeige => !Datum.lt tattag ⟨2020, 8, 1⟩
      | .ueberHoechstzahl g h => decide (h < g)
      | .holzfeuer drin => !drin
      | .errichtetOhneBewilligung g => Bewilligung.bewilligungspflichtig g
      | _ => true

theorem abstellplatz_stichtag :
    strafbar ⟨2020, 7, 31⟩ .abstellplatzOhneAnzeige = some false ∧
      strafbar ⟨2020, 8, 1⟩ .abstellplatzOhneAnzeige = some true ∧
      strafbar ⟨2011, 9, 30⟩ (.errichtetOhneBewilligung 20) = none ∧
      strafbar ⟨2011, 10, 1⟩ (.errichtetOhneBewilligung 20) = some true := by
  decide

theorem tat_grenzen :
    strafbar ⟨2026, 7, 1⟩ (.ueberHoechstzahl 50 50) = some false ∧
      strafbar ⟨2026, 7, 1⟩ (.ueberHoechstzahl 51 50) = some true ∧
      strafbar ⟨2026, 7, 1⟩ (.errichtetOhneBewilligung 10) = some false ∧
      strafbar ⟨2026, 7, 1⟩ (.errichtetOhneBewilligung 11) = some true ∧
      strafbar ⟨2026, 7, 1⟩ (.holzfeuer true) = some false ∧ strafbar ⟨2026, 7, 1⟩ (.holzfeuer false) = some true ∧
      strafbar ⟨2026, 7, 1⟩ .gesperrteFlaeche = some true ∧ strafbar ⟨2026, 7, 1⟩ .fertigstellungNichtAngezeigt = some true ∧
      strafbar ⟨2026, 7, 1⟩ .betriebspflichtVerletzt = some true ∧ strafbar ⟨2026, 7, 1⟩ .pruefungBehindert = some true := by
  decide

/-- § 15 Abs 1: höchste Geldstrafe in Euro; `none` vor dem 1. Oktober 2011. -/
def hoechststrafe (tattag : Datum) : Option Nat :=
  if Datum.lt tattag ⟨2011, 10, 1⟩ then none else some 2500

theorem hoechststrafe_fassungen :
    hoechststrafe ⟨2019, 5, 1⟩ = some 2500 ∧ hoechststrafe ⟨2026, 5, 1⟩ = some 2500 ∧ hoechststrafe ⟨2011, 9, 30⟩ = none := by
  decide

/-! ## Verjährung (§ 31 VStG) -/

/-- § 31 Abs 1 und 2 VStG für eine Tat nach § 15: `none` für Taten vor dem 1. Juli 2013 (Frist damals nicht modelliert). Der Tattag
    ist der Tag, an dem das strafbare Verhalten aufgehört hat. -/
def verjaehrung (beendet : Datum) (verfolgungshandlungen : List Nat) (nichtEingerechnet erlassen : Nat) :
    Option VStG.Verjaehrung.Ausgang :=
  if Datum.lt beendet ⟨2013, 7, 1⟩ then none
  else some (VStG.Verjaehrung.pruefe (some (argKalender .offen).toKalender) { abgeschlossen := beendet } nichtEingerechnet
    verfolgungshandlungen erlassen)

theorem verjaehrung_beispiele :
    verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2025, 3, 4⟩)] 0 (Datum.toTag ⟨2025, 6, 2⟩) = some .nichtVerjaehrt ∧
      verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2025, 3, 5⟩)] 0 (Datum.toTag ⟨2025, 6, 2⟩) = some .verfolgungsverjaehrt ∧
      verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2025, 3, 4⟩)] 0 (Datum.toTag ⟨2027, 3, 5⟩) = some .strafbarkeitsverjaehrt ∧
      verjaehrung ⟨2013, 6, 30⟩ [] 0 0 = none := by
  decide +kernel

/-! ## Sperren (§ 15 Abs 2) -/

/-- Die zwei Arten von Plätzen. -/
inductive Platzart where
  /-- Campingplatz -/
  | campingplatz
  /-- Abstellplatz für motorisierte mobile Unterkünfte -/
  | abstellplatz
  deriving DecidableEq, Repr

/-- § 15 Abs 2 Satz 1: Sperre eines ohne Bewilligung bzw. Anzeige betriebenen Platzes. `einordnung` ist die Vorfrage, ob die Fläche
    ein Campingplatz (VwGH 2011/06/0159) bzw. ein Abstellplatz nach § 1 Abs 6 ist. `erlaubtOderNichtPflichtig`: bewilligt bzw.
    angezeigt, oder gar nicht bewilligungs- oder anzeigepflichtig. `altbestand`: Abstellplatz, der am 1. August 2020 schon bestand;
    bis zum Ende der Anzeigefrist nach Art II Abs 2 (rechnerisch 1. November 2020, ein Sonntag; am 2. November
    offen) ist das Ergebnis nicht fest. `none` vor dem 1. Oktober 2011. -/
def sperreOhneErlaubnis (platz : Platzart) (stichtag : Datum) (einordnung : Wertung)
    (betrieben erlaubtOderNichtPflichtig altbestand : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2011, 10, 1⟩ then none
  else
    let grund := einordnung.und (Wertung.ofBool (betrieben && !erlaubtOderNichtPflichtig))
    some <| match platz with
      | .campingplatz => grund
      | .abstellplatz =>
        if Datum.lt stichtag ⟨2020, 8, 1⟩ then .nein
        else if altbestand && Datum.le stichtag ⟨2020, 11, 2⟩ then grund.und .offen
        else grund

theorem sperre_vorfrage :
    sperreOhneErlaubnis .campingplatz ⟨2026, 7, 1⟩ .ja true false false = some .ja ∧
      sperreOhneErlaubnis .campingplatz ⟨2026, 7, 1⟩ .nein true false false = some .nein ∧
      sperreOhneErlaubnis .campingplatz ⟨2026, 7, 1⟩ .offen true false false = some .offen ∧
      sperreOhneErlaubnis .campingplatz ⟨2026, 7, 1⟩ .offen false false false = some .nein ∧
      sperreOhneErlaubnis .campingplatz ⟨2026, 7, 1⟩ .ja true true false = some .nein ∧
      sperreOhneErlaubnis .campingplatz ⟨2011, 9, 30⟩ .ja true false false = none := by
  decide

theorem sperre_abstellplatz :
    sperreOhneErlaubnis .abstellplatz ⟨2026, 7, 1⟩ .ja true false false = some .ja ∧
      sperreOhneErlaubnis .abstellplatz ⟨2020, 7, 31⟩ .ja true false false = some .nein ∧
      sperreOhneErlaubnis .abstellplatz ⟨2020, 9, 1⟩ .ja true false true = some .offen ∧
      sperreOhneErlaubnis .abstellplatz ⟨2020, 11, 3⟩ .ja true false true = some .ja ∧
      sperreOhneErlaubnis .abstellplatz ⟨2020, 9, 1⟩ .ja true false false = some .ja := by
  decide

/-- § 15 Abs 2 Satz 2: dreimal wegen § 12 Abs 3 bestraft (`bestrafungen` sind die zählenden Bestrafungen); gesperrt bis zur Behebung
    der Anstände. -/
def sperreWegenWiederholung (bestrafungen : Nat) (anstaendeBehoben : Bool) : Bool :=
  decide (3 ≤ bestrafungen) && !anstaendeBehoben

theorem sperre_dreimal :
    sperreWegenWiederholung 2 false = false ∧ sperreWegenWiederholung 3 false = true ∧ sperreWegenWiederholung 4 false = true ∧
      sperreWegenWiederholung 3 true = false := by
  decide

/-! ## Mitwirkung der Bundespolizei (§ 17) -/

/-- § 17 Abs 1 bis 3: Muss die Bundespolizei mitwirken? Nach Abs 1 nur bei der Ahndung der Errichtung ohne Bewilligung (lit a). -/
def polizeiAhndung (platz : Platzart) (t : Tat) : Bool :=
  platz == .campingplatz && (match t with | .errichtetOhneBewilligung g => Bewilligung.bewilligungspflichtig g | _ => false)

theorem polizei :
    polizeiAhndung .campingplatz (.errichtetOhneBewilligung 20) = true ∧
      polizeiAhndung .abstellplatz (.errichtetOhneBewilligung 20) = false ∧
      polizeiAhndung .campingplatz (.errichtetOhneBewilligung 10) = false ∧
      polizeiAhndung .campingplatz .pruefungBehindert = false := by
  decide

/-! ## Übergang 2020 (Art II Abs 2 LGBl Nr 68/2020) -/

/-- Art II Abs 2: Wurde ein am 1. August 2020 bestehender Abstellplatz rechtzeitig angezeigt? Drei Monate: bis 1. November 2020,
    offen am 2. November (Sonntag und Feiertag am Ende). Eine Anzeige vor dem 1. August 2020 regelt der Text nicht (`offen`). -/
def altbestandAngezeigt (anzeige : Datum) : Wertung :=
  if Datum.lt anzeige ⟨2020, 8, 1⟩ then .offen else
  (Ende.aus (Datum.toTag ⟨2020, 11, 1⟩)
    (Regel.ende .avg33 (argKalender .offen) (Datum.toTag ⟨2020, 11, 1⟩)).spaet).rechtzeitig anzeige.toTag

theorem altbestand_grenze :
    altbestandAngezeigt ⟨2020, 11, 1⟩ = .ja ∧ altbestandAngezeigt ⟨2020, 11, 2⟩ = .offen ∧
      altbestandAngezeigt ⟨2020, 11, 3⟩ = .nein ∧ altbestandAngezeigt ⟨2020, 7, 31⟩ = .offen := by
  decide +kernel

end AustrianLawLean.KtnCPG.Strafen
