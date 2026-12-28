import AustrianLawLean.KFG.Fahrzeugarten

/-!
# Gurte, Scheibenwischer, Reifen, Abschleppöse und andere Ausrüstung (§§ 4, 7 bis 10, 12, 13, 21, 23, 25, 26 und 26a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 4 (`NOR40279580`), § 7 (`NOR40030457`), § 8 (`NOR12147139`), § 9 (`NOR12147140`), § 10 (`NOR12147141`), § 12 (`NOR40030459`), § 13 (`NOR40089367`), § 21 (`NOR12147152`), § 23 (`NOR40069709`), § 25 (`NOR12147156`), § 26 (`NOR40030498`), § 26a (`NOR40277004`). Maße und Gewichte stehen in `KFG.MasseUndGewichte`, Bremsen in `KFG.Bremsen`, Licht in `KFG.Leuchten`.

* **Gurte:** Autos, Lkw und Busse brauchen für jeden Sitz einen Gurt. Ausgenommen sind Stadtbusse mit Stehplätzen, Feuerwehr und Bundesheer, außerdem Längsbänke und manche Notsitze. Für ältere Fahrzeuge gelten Ausnahmen (§ 132), vor allem bei erster Zulassung vor 1968.
* **Kopfstützen:** verlangt für die äußeren Vordersitze, wenn dort ein Gurt sein muss.
* **Abschleppöse:** Das Auto braucht vorne und hinten eine, Lkw und größere Busse nur vorne.
* **Diebstahlschutz:** Auto, Motorrad und Moped brauchen etwas, das Unbefugte am Wegfahren hindert.
* **Scheibenwischer** braucht jedes mehrspurige Fahrzeug mit hoher Windschutzscheibe. Wascher und Schutz gegen Beschlagen braucht es erst über 25 km/h.
* **Reifen:** Sie müssen betriebssicher sein. Sind mehrere schadhaft, gibt es für jeden Reifen eine eigene Strafe.
* **Seit wann:** Die hier modellierten Teile des § 4 galten auch am 29. Juli 2026 schon. Die übrigen Paragraphen gelten in dieser Fassung seit 2007 oder länger, nur § 26a ist vom 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze, VwGH / OGH / VfGH): `§4` 101 / 7 / 0 (vom VwGH waren 100 abrufbar), `§7` 11 / 3 / 4, `§8` 1 / 0 / 0, `§9` 0, `§10` 3 / 0 / 0, `§12` 3 / 1 / 0, `§13` 5 / 0 / 0, `§21` 1 / 0 / 0, `§23` 2 / 0 / 0, `§25` 0, `§26` 0 / 1 / 0, `§26a` 1 / 0 / 3, alle abrufbaren gelesen.

* **VwGH 2002/02/0200, 20. 5. 2003** (`ECLI:AT:VWGH:2003:2002020200.X02`): Bei Schäden an mehreren Reifen gibt es je Reifen eine Strafe. Mehrere Schäden am selben Reifen sind nur eine Übertretung.
* **VwGH Ra 2017/02/0175, 15. 9. 2017** (`ECLI:AT:VWGH:2017:RA2017020175.L01`): Mängel an verschiedenen Teilen des Fahrzeugs werden einzeln bestraft.
* **VwGH Ra 2019/02/0142, 18. 9. 2019** (`ECLI:AT:VWGH:2019:RA2019020142.L02`): Eine Werkstatt ist nicht die zuständige Behörde. Auf ihre Rechtsauskunft kann sich der Lenker nicht berufen.
* **VwGH Ra 2017/02/0201, 21. 9. 2018** (`ECLI:AT:VWGH:2018:RA2017020201.L02`): Ein Motorrad ist nur voll beherrschbar, wenn beide Räder den Boden berühren.
* **VwGH 1927/76, 24. 1. 1977** (`ECLI:AT:VWGH:1977:1976001927.X01`): Es zählt nicht, wie viele Scheibenwischer funktionieren, sondern ob das Blickfeld ausreicht.
* **OGH RS0065610, 20. 6. 1984** (`ECLI:AT:OGH0002:1984:RS0065610`): Autos, die vor dem 1. Jänner 1968 erstmals zugelassen wurden, sind von § 4 Abs 5 über Gurte ausgenommen. Eine spätere neue Zulassung ändert das nicht.
* **OGH RS0065630, 10. 2. 1972** (`ECLI:AT:OGH0002:1972:RS0065630`): Damals verlangte keine Vorschrift M+S-Reifen an allen Rädern. Zur heutigen Winterreifenpflicht siehe `KFG.Winterreifen`.
* **OGH RS0065835, 27. 1. 2022** (`ECLI:AT:OGH0002:1983:RS0065835`): Die Vorschrift über Fußrasten am Motorrad schützt auch den Mitfahrer und richtet sich auch an ihn.

## Zweifel

* **Sitze quer zur Fahrtrichtung:** Die Ausnahme für Sitze, „die nicht quer zur Fahrtrichtung angeordnet sind“, meint nach dem Modell Längsbänke. Eine übliche Sitzreihe steht quer im Auto und braucht Gurte.
* **Abschleppöse:** Autos, „die nicht zum Ziehen einer Anhängelast geeignet sind“, nimmt Z 2 aus. Ob das nur die Öse hinten betrifft, sagt der Text nicht. Eine Öse hinten ist dann jedenfalls nicht verlangt. Für vorne gibt das Modell `offen` an.
* **Alte Fahrzeuge:** Ob eine Ausnahme des § 132 gilt, ist bei den Gurten eine Eingabe. Gilt eine, bleibt das Ergebnis `offen`, denn frühere Fassungen rechnet das Modell nicht. Bei den übrigen Funktionen ist § 132 nicht berücksichtigt.

## Nicht modelliert

* @nicht-modelliert 10011384/p4/abs1: Fahrzeuge müssen verkehrs- und betriebssicher gebaut sein; das prüft ein Sachverständiger.
* @nicht-modelliert 10011384/p4/abs2: Kein übermäßiger Lärm, Rauch oder Geruch, keine gefährlichen Kanten; das ist eine Wertung im Einzelfall.
* @nicht-modelliert 10011384/p4/abs2b: Eignung für handelsüblichen Kraftstoff.
* @nicht-modelliert 10011384/p4/abs3: Funkentstörung.
* @nicht-modelliert 10011384/p7/abs2: Gleitschutz darf die Fahrbahn nicht beschädigen.
* @nicht-modelliert 10011384/p7/abs3: Aufgehoben.
* @nicht-modelliert 10011384/p8: Lenkung; technische Beschaffenheit.
* @nicht-modelliert 10011384/p9/abs1/satz2: Schutz bei Handkurbeln.
* @nicht-modelliert 10011384/p10: Material der Scheiben.
* @nicht-modelliert 10011384/p12: Dämpfung von Auspuff und Motor; technische Beschaffenheit.
* @nicht-modelliert 10011384/p13/abs1: Anhängevorrichtung und Anschlüsse.
* @nicht-modelliert 10011384/p13/abs2/satz2: Wie die Sicherungsverbindung anzuschließen ist.
* @nicht-modelliert 10011384/p13/abs3/satz1: Kuppeln ohne Werkzeug.
* @nicht-modelliert 10011384/p13/abs4: Deichsel.
* @nicht-modelliert 10011384/p13/abs6: Höhe der Deichsel.
* @nicht-modelliert 10011384/p23: Spiegel müssen ausreichende Sicht geben; das ist eine technische Frage.
* @nicht-modelliert 10011384/p25: Heizung darf niemanden gefährden.
* @nicht-modelliert 10011384/p26/abs1: Lenkersitz.
* @nicht-modelliert 10011384/p26/abs2: Bauart der Sitze.
* @nicht-modelliert 10011384/p26/abs2a/satz2: Bauart der Kopfstützen.
* @nicht-modelliert 10011384/p26/abs3: Haltegriffe auf Traktoren und offenen Anhängern.
* @nicht-modelliert 10011384/p26/abs4/satz2: Haltemöglichkeit für den Mitfahrer.
* @nicht-modelliert 10011384/p26/abs5: Befestigung des Kindersitzes am Moped; ab welchem Alter ein Kind mitfahren darf, steht in `KFG.Mitfahren`.
* @nicht-modelliert 10011384/p26/abs7: Sitz für einen Bremser auf dem Anhänger.
* @nicht-modelliert 10011384/p26a: Ermächtigung für Verordnungen (vor allem die KDV 1967).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 7 bis 10, 12, 13, 21, 23, 25 bis 26a KFG: Ausrüstung (Gurte, Kopfstützen, Abschleppöse, Diebstahlschutz, Scheibenwischer, Kupplung und Sicherungsseil am Anhänger) | `gurte_ausruestung`, `abschleppoese`, `scheibenwischer`, `anhaenger_kuppeln`

namespace AustrianLawLean.KFG.Ausruestung

open Grundlagen.Wertung (Wertung)
open Fahrzeugarten (ohneAltausnahme)

/-! ### Gurte und Kopfstützen -/

/-- Fahrzeug, soweit die Gurtausrüstung unterscheidet. -/
inductive Gurtfahrzeug where
  /-- Auto (M1), Lieferwagen (N1) oder Spezialkraftwagen. -/
  | autoOderLieferwagen
  /-- Omnibus. `nahverkehrStehplaetze`: für Nahverkehr und stehende Fahrgäste gebaut. -/
  | omnibus (nahverkehrStehplaetze : Bool)
  /-- Lkw über 3.500 kg (N2, N3). -/
  | lkw
  /-- Dreirad-Moped, Dreirad, Leichtauto oder Quad (L2e, L5e, L6e, L7e). -/
  | dreiradOderQuad (aufbau : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- Sitz im Fahrzeug. -/
inductive Sitz where
  /-- In einer Reihe quer zur Fahrtrichtung. -/
  | sitzreihe
  /-- Nicht quer zur Fahrtrichtung, zum Beispiel eine Längsbank. -/
  | laengsbank
  /-- Notsitz für gelegentliche Benützung. `klappt`: sonst umgeklappt. `verankerung`: Befestigungspunkte für Gurte. -/
  | notsitz (klappt verankerung : Bool)
  deriving DecidableEq, Repr

/-- § 4 Abs 5: Muss dieser Sitz einen Gurt haben? `alt`: Für das Fahrzeug gilt eine Ausnahme des § 132 (Abs 2, 11 oder 21), weil es älter ist als diese Vorschrift; dann `offen`.
    * @key 10011384/p4/abs5/satz1
    * @key 10011384/p4/abs5/z1
    * @key 10011384/p4/abs5/z2
    * @key 10011384/p4/abs5/z3 -/
def gurtNoetig (f : Gurtfahrzeug) (feuerwehrOderHeer : Bool) (s : Sitz) (alt : Wertung) : Wertung :=
  ohneAltausnahme alt (Wertung.ofBool ((match f with | .autoOderLieferwagen | .lkw => true | .omnibus n => !n | .dreiradOderQuad a => a | .anderes => false) && !feuerwehrOderHeer &&
  (match s with | .sitzreihe => true | .laengsbank => false | .notsitz klappt verankerung => !klappt || verankerung)))

/-- § 26 Abs 2a Satz 1: Braucht der Sitz eine Kopfstütze? Wenn er einen Gurt haben muss, direkt hinter der Windschutzscheibe liegt und außen an der Seitenwand.
    * @key 10011384/p26/abs2a/satz1 -/
def kopfstuetzeNoetig (gurt : Wertung) (hinterWindschutzscheibe aussen : Bool) : Wertung := Wertung.und gurt (Wertung.ofBool (hinterWindschutzscheibe && aussen))

/-! ### Abschleppen, Diebstahl, Aufprall von hinten -/

/-- Fahrzeug für die Abschleppöse. -/
inductive Abschleppfahrzeug where
  /-- Bus (M2, M3) oder Lkw und Lieferwagen (N). -/
  | busOderLkw
  /-- Auto (M1). `anhaengelast`: zum Ziehen einer Anhängelast geeignet. -/
  | auto (anhaengelast : Bool)
  /-- Anderer Kraftwagen oder Motordreirad. -/
  | andererKraftwagen
  | anderes
  deriving DecidableEq, Repr

/-- § 4 Abs 5a: Wo muss man ein Abschleppseil befestigen können? Ergebnis: vorne, hinten. Beim Auto, das keine Anhängelast ziehen kann, ist nur die Öse vorne `offen`. `nurHochgehoben`: Das Fahrzeug kann nur teilweise hochgehoben abgeschleppt werden.
    * @key 10011384/p4/abs5a/satz1
    * @key 10011384/p4/abs5a/z1
    * @key 10011384/p4/abs5a/z2
    * @key 10011384/p4/abs5a/s1 -/
def abschleppoesen (f : Abschleppfahrzeug) (nurHochgehoben : Bool) : Wertung × Wertung :=
  let (vorne, hinten) : Wertung × Wertung := match f with
    | .busOderLkw => (.ja, .nein)
    | .auto a => (if a then .ja else .offen, Wertung.ofBool a)
    | .andererKraftwagen => (.ja, .ja)
    | .anderes => (.nein, .nein)
  (Wertung.und vorne (Wertung.ofBool (!nurHochgehoben)), hinten)

/-- Bauart, soweit Diebstahlschutz, Anlasser, Rückwärtsgang und Unterfahrschutz unterscheiden. -/
inductive Bauart where
  /-- Auto, Bus, Lkw und andere Kraftwagen. -/
  | kraftwagen
  | sattelzugfahrzeug
  /-- Traktor und andere Zugmaschinen. -/
  | zugmaschine (fuehrerhaus : Bool)
  | motorkarren
  | transportkarren
  | arbeitsmaschine
  | kraftrad
  deriving DecidableEq, Repr

/-- § 4 Abs 4: Muss das Fahrzeug gegen Wegfahren durch Unbefugte geschützt sein?
    * @key 10011384/p4/abs4 -/
def diebstahlschutzNoetig : Bauart → Bool
  | .zugmaschine fuehrerhaus => fuehrerhaus
  | .motorkarren | .arbeitsmaschine => false
  | _ => true

/-- § 4 Abs 2a: Braucht der Kraftwagen hinten einen Schutz gegen Unterfahren? Über 25 km/h und mehr als 1 m Überhang hinter der letzten Achse. `unvereinbar`: mit dem Zweck des Fahrzeugs unvereinbar. Für Anhänger gilt der Absatz ähnlich; das bildet die Funktion nicht ab.
    * @key 10011384/p4/abs2a -/
def unterfahrschutzNoetig (b : Bauart) (kmh ueberhangCm : Nat) (unvereinbar : Bool) : Bool := (b == .kraftwagen || b == .transportkarren) && decide (25 < kmh) && decide (100 < ueberhangCm) && !unvereinbar

/-! ### Anlasser, Rückwärtsgang, Kotflügel, Scheibenwischer -/

/-- § 9 Abs 1 Satz 1: Braucht das Fahrzeug einen Anlasser? Kraftwagen mit Verbrennungsmotor. Kleine Zugmaschinen, Transportkarren und Arbeitsmaschinen bis 1.000 cm³ nicht.
    * @key 10011384/p9/abs1/satz1 -/
def anlasserNoetig (b : Bauart) (verbrennungsmotor : Bool) (hubraum : Nat) : Bool :=
  verbrennungsmotor && (match b with | .kraftrad => false | .zugmaschine _ | .transportkarren | .arbeitsmaschine => decide (1000 < hubraum) | _ => true)

/-- § 9 Abs 2: Braucht das Fahrzeug einen Rückwärtsgang? Jeder Kraftwagen.
    * @key 10011384/p9/abs2 -/
def rueckwaertsgangNoetig (b : Bauart) : Bool := b != .kraftrad

/-- § 7 Abs 1: Sind Reifen und Kotflügel in Ordnung? Reifen (oder Gleisketten) müssen betriebssicher sein. Kotflügel sind erst über 25 km/h nötig.
    * @key 10011384/p7/abs1 -/
def raederInOrdnung (reifenBetriebssicher kotfluegel : Bool) (kmh : Nat) : Bool := reifenBetriebssicher && (kotfluegel || decide (kmh ≤ 25))

/-- § 21: Was braucht die Windschutzscheibe? Ergebnis: Scheibenwischer; Wascher und Schutz gegen Beschlagen und Vereisen. `hoheScheibe`: Der obere Rand liegt höher als die Augen des Lenkers.
    * @key 10011384/p21/t1/satz1
    * @key 10011384/p21/t1/satz2 -/
def scheibenausstattung (mehrspurig hoheScheibe : Bool) (kmh : Nat) : Bool × Bool := (mehrspurig && hoheScheibe, mehrspurig && hoheScheibe && decide (25 < kmh))

/-! ### Motorrad -/

/-- § 26 Abs 4 Satz 1: Sind die Fußrasten in Ordnung? `kabine`: geschlossenes Kraftrad. `imBeiwagen`: Sitz im Beiwagen. Am Moped genügen Tretkurbeln.
    * @key 10011384/p26/abs4/satz1 -/
def fussrastenInOrdnung (kabine imBeiwagen rastenOderTrittbrett moped tretkurbeln : Bool) : Bool := kabine || imBeiwagen || rastenOderTrittbrett || (moped && tretkurbeln)

/-- § 26 Abs 6: Darf der Beiwagen so viele Sitze haben? Höchstens zwei.
    * @key 10011384/p26/abs6 -/
def beiwagenSitzeErlaubt (sitze : Nat) : Bool := decide (sitze ≤ 2)

/-! ### Anhänger kuppeln -/

/-- § 13 Abs 3 Satz 2 bis 4: Muss die Kupplung von selbst einrasten? Bei Anhängern über 3.500 kg. Nicht bei land- oder forstwirtschaftlichen und nicht bei Omnibusanhängern, deren Deichsel spielfrei und doppelt gesichert wird.
    * @key 10011384/p13/abs3/satz2
    * @key 10011384/p13/abs3/satz3
    * @key 10011384/p13/abs3/satz4 -/
def selbsttaetigeKupplungNoetig (hoechstes : Nat) (landOderForst busanhaengerDoppeltGesichert : Bool) : Bool := decide (3500 < hoechstes) && !landOderForst && !busanhaengerDoppeltGesichert

/-- § 13 Abs 2 Satz 1: Muss man am Zugfahrzeug eine Sicherungsverbindung anschließen können? Wenn es Anhänger ziehen soll, die beim Abreißen nicht von selbst bremsen, ausgenommen Sattelanhänger. Nicht bei landwirtschaftlichen Zugmaschinen bis 25 km/h.
    * @key 10011384/p13/abs2/satz1 -/
def anschlussAmZugfahrzeugNoetig (fuerAnhaengerOhneAbreissbremse traktor25 : Bool) : Bool := fuerAnhaengerOhneAbreissbremse && !traktor25

/-- § 13 Abs 5: Braucht der Anhänger eine Sicherungsverbindung (Seil oder Kette)? Wenn er beim Abreißen nicht von selbst bremst. Nicht bei Sattelanhängern und langsamen landwirtschaftlichen Anhängern. Was das Zugfahrzeug braucht, sagt `anschlussAmZugfahrzeugNoetig`.
    * @key 10011384/p13/abs5 -/
def sicherungsverbindungNoetig (bremstBeimAbreissen sattel landwirtschaft25 : Bool) : Bool := !bremstBeimAbreissen && !sattel && !landwirtschaft25

/-- Anhänger für die Stützen. -/
inductive Stuetzanhaenger where
  | sattel
  /-- Zentralachs-, Starrdeichsel- oder Einachsanhänger. `eineHebt`: Eine Person kann die Deichsel auch voll beladen heben. -/
  | eineAchsgruppe (eineHebt : Bool)
  | nachlaeufer
  | anderer
  deriving DecidableEq, Repr

/-- § 13 Abs 7: Braucht der Anhänger Stützen gegen Kippen?
    * @key 10011384/p13/abs7 -/
def stuetzenNoetig : Stuetzanhaenger → Bool
  | .sattel => true
  | .eineAchsgruppe eineHebt => !eineHebt
  | .nachlaeufer | .anderer => false

/-! ### Sätze -/

/-- **Gurte:** im Auto, Lkw und Reisebus für jeden Sitz. Nicht im Stadtbus mit Stehplätzen, bei der Feuerwehr und auf Längsbänken. Für alte Fahrzeuge mit einer Ausnahme bleibt es offen. -/
theorem gurte_ausruestung :
    gurtNoetig .autoOderLieferwagen false .sitzreihe .nein = .ja ∧ gurtNoetig .lkw false .sitzreihe .nein = .ja ∧ gurtNoetig (.omnibus false) false .sitzreihe .nein = .ja ∧ gurtNoetig (.omnibus true) false .sitzreihe .nein = .nein ∧ gurtNoetig (.dreiradOderQuad true) false .sitzreihe .nein = .ja ∧ gurtNoetig (.dreiradOderQuad false) false .sitzreihe .nein = .nein ∧ gurtNoetig .anderes false .sitzreihe .nein = .nein ∧
    gurtNoetig .lkw true .sitzreihe .nein = .nein ∧ gurtNoetig .autoOderLieferwagen false .laengsbank .nein = .nein ∧ gurtNoetig .autoOderLieferwagen false (.notsitz true false) .nein = .nein ∧ gurtNoetig .autoOderLieferwagen false (.notsitz true true) .nein = .ja ∧ gurtNoetig .autoOderLieferwagen false (.notsitz false false) .nein = .ja ∧ gurtNoetig .autoOderLieferwagen false .sitzreihe .ja = .offen ∧ gurtNoetig .lkw false .sitzreihe .offen = .offen := by decide

/-- **Kopfstützen:** nur an den äußeren Vordersitzen verlangt, hinten nicht. -/
theorem kopfstuetzen :
    kopfstuetzeNoetig (gurtNoetig .autoOderLieferwagen false .sitzreihe .nein) true true = .ja ∧ kopfstuetzeNoetig (gurtNoetig .autoOderLieferwagen false .sitzreihe .ja) true true = .offen ∧ kopfstuetzeNoetig .ja false true = .nein ∧ kopfstuetzeNoetig .ja true false = .nein ∧ kopfstuetzeNoetig .nein true true = .nein := by decide

/-- **Abschleppöse:** am Auto vorne und hinten, an Lkw und Bus nur vorne. Beim Auto, das nichts ziehen kann, ist die vordere offen. -/
theorem abschleppoese :
    abschleppoesen (.auto true) false = (.ja, .ja) ∧ abschleppoesen (.auto false) false = (.offen, .nein) ∧ abschleppoesen (.auto false) true = (.nein, .nein) ∧ abschleppoesen .busOderLkw false = (.ja, .nein) ∧ abschleppoesen .andererKraftwagen false = (.ja, .ja) ∧ abschleppoesen (.auto true) true = (.nein, .ja) ∧ abschleppoesen .busOderLkw true = (.nein, .nein) ∧ abschleppoesen .anderes false = (.nein, .nein) := by decide

/-- **Diebstahlschutz:** Auto, Motorrad und Traktor mit Führerhaus brauchen ihn. -/
theorem diebstahlschutz :
    [Bauart.kraftwagen, .sattelzugfahrzeug, .transportkarren, .kraftrad, .zugmaschine true].all diebstahlschutzNoetig = true ∧ [Bauart.motorkarren, .arbeitsmaschine, .zugmaschine false].any diebstahlschutzNoetig = false := by decide

/-- **Schutz gegen Unterfahren:** ab mehr als 1 m Überhang und über 25 km/h, nicht bei Sattelzugfahrzeugen und Traktoren. -/
theorem unterfahrschutz :
    unterfahrschutzNoetig .kraftwagen 90 101 false = true ∧ unterfahrschutzNoetig .kraftwagen 90 100 false = false ∧ unterfahrschutzNoetig .kraftwagen 25 150 false = false ∧ unterfahrschutzNoetig .kraftwagen 26 150 false = true ∧ unterfahrschutzNoetig .kraftwagen 90 150 true = false ∧ unterfahrschutzNoetig .transportkarren 30 150 false = true ∧
    [Bauart.sattelzugfahrzeug, .zugmaschine true, .motorkarren, .arbeitsmaschine, .kraftrad].any (fun b => unterfahrschutzNoetig b 90 150 false) = false := by decide

/-- **Anlasser und Rückwärtsgang:** Jedes Auto braucht einen Rückwärtsgang, mit Verbrennungsmotor auch einen Anlasser. -/
theorem anlasser_rueckwaertsgang :
    anlasserNoetig .kraftwagen true 900 = true ∧ anlasserNoetig .kraftwagen false 0 = false ∧ anlasserNoetig (.zugmaschine true) true 1000 = false ∧ anlasserNoetig (.zugmaschine true) true 1001 = true ∧ anlasserNoetig .transportkarren true 1000 = false ∧ anlasserNoetig .arbeitsmaschine true 1000 = false ∧ anlasserNoetig .motorkarren true 900 = true ∧ anlasserNoetig .kraftrad true 1200 = false ∧
    rueckwaertsgangNoetig .kraftwagen = true ∧ rueckwaertsgangNoetig (.zugmaschine false) = true ∧ rueckwaertsgangNoetig .kraftrad = false := by decide

/-- **Scheibenwischer:** Wischer immer bei hoher Scheibe, Wascher erst über 25 km/h. Das Motorrad braucht keinen. -/
theorem scheibenwischer :
    scheibenausstattung true true 130 = (true, true) ∧ scheibenausstattung true true 25 = (true, false) ∧ scheibenausstattung true true 26 = (true, true) ∧ scheibenausstattung true false 130 = (false, false) ∧ scheibenausstattung false true 130 = (false, false) := by decide

/-- **Reifen und Kotflügel:** Unsichere Reifen sind immer verboten, Kotflügel erst über 25 km/h Pflicht. -/
theorem reifen_kotfluegel :
    raederInOrdnung true true 130 = true ∧ raederInOrdnung false true 130 = false ∧ raederInOrdnung true false 25 = true ∧ raederInOrdnung true false 26 = false ∧ raederInOrdnung false true 20 = false := by decide

/-- **Motorrad:** Fußrasten für Lenker und Mitfahrer, am Moped genügen Tretkurbeln. Ein Beiwagen hat höchstens zwei Sitze. -/
theorem motorrad_ausruestung :
    fussrastenInOrdnung false false true false false = true ∧ fussrastenInOrdnung false false false false true = false ∧ fussrastenInOrdnung false false false true true = true ∧ fussrastenInOrdnung false false false true false = false ∧ fussrastenInOrdnung true false false false false = true ∧ fussrastenInOrdnung false true false false false = true ∧
    beiwagenSitzeErlaubt 2 = true ∧ beiwagenSitzeErlaubt 3 = false := by decide

/-- **Anhänger kuppeln:** Über 3.500 kg rastet die Kupplung von selbst ein. Bremst der Anhänger beim Abreißen nicht selbst, braucht er ein Sicherungsseil, und am Auto muss man es anschließen können. -/
theorem anhaenger_kuppeln :
    selbsttaetigeKupplungNoetig 3500 false false = false ∧ selbsttaetigeKupplungNoetig 3501 false false = true ∧ selbsttaetigeKupplungNoetig 9000 true false = false ∧ selbsttaetigeKupplungNoetig 9000 false true = false ∧
    sicherungsverbindungNoetig false false false = true ∧ sicherungsverbindungNoetig true false false = false ∧ sicherungsverbindungNoetig false true false = false ∧ sicherungsverbindungNoetig false false true = false ∧
    anschlussAmZugfahrzeugNoetig true false = true ∧ anschlussAmZugfahrzeugNoetig true true = false ∧ anschlussAmZugfahrzeugNoetig false false = false ∧
    stuetzenNoetig .sattel = true ∧ stuetzenNoetig (.eineAchsgruppe false) = true ∧ stuetzenNoetig (.eineAchsgruppe true) = false ∧ stuetzenNoetig .nachlaeufer = false ∧ stuetzenNoetig .anderer = false := by decide

end AustrianLawLean.KFG.Ausruestung
