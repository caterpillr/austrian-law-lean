import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vor der Fahrt: Kontrolle, Kennzeichen, Papiere, Verbandzeug, Warnweste (§ 102 Abs 1, 2, 5, 10 bis 10c, § 102e KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 102 (`NOR40279609`), § 102e (`NOR40251912`).

* **Kontrolle:** Vor dem Losfahren muss sich der Lenker überzeugen, dass Auto, Anhänger und Ladung in Ordnung sind, soweit das zumutbar ist.
* **Zulassungsschein:** im Original mitführen. Statt ihm reicht in Österreich der digitale Nachweis am Handy, solange er funktioniert.
* **Verlust:** Die Bestätigung über die Verlustanzeige ersetzt den Zulassungsschein höchstens eine Woche ab dem Tag des Verlusts.
* **Immer dabei:** Verbandzeug, auch am Motorrad. Im Auto zusätzlich Pannendreieck und Warnweste.
* **Warnblinkanlage:** nur in den Fällen des Gesetzes. Verbotenes Halten macht sie nicht erlaubt.
* **Seit wann:** § 102 gilt in dieser Fassung seit 1. Oktober 2026, § 102e seit 21. April 2023. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 beim VwGH (nur Rechtssätze): `KFG 1967 §102 Abs2` 32 Treffer, `§102 Abs5` 84, `§102 Abs10` 26, `§102 Abs1` 231, davon je die 20 neuesten gelesen; `§102e` keine.

* **VwGH Ra 2018/02/0076, 15. 4. 2019** (`ECLI:AT:VWGH:2019:RA2018020076.L02`): Was man vor dem Losfahren prüfen muss, ist »das Ergebnis einer im Einzelfall vorzunehmenden Abwägung«.
* **VwGH 2003/03/0297, 25. 11. 2004** (`ECLI:AT:VWGH:2004:2003030297.X04`): Eine Kopie des Zulassungsscheins genügt nicht, auch keine beglaubigte.
* **VwGH 2006/02/0294, 9. 10. 2007** (`ECLI:AT:VWGH:2007:2006020294.X01`): Papiere nicht mitzuführen und sie nicht auszuhändigen sind zwei verschiedene Übertretungen.
* **VwGH 96/03/0079, 10. 7. 1996** (`ECLI:AT:VWGH:1996:1996030079.X01`): Mit einem Hund auf dem Schoß nimmt der Lenker seinen Platz nicht richtig ein.
* **VwGH 91/02/0105, 25. 3. 1992** (`ECLI:AT:VWGH:1992:1991020105.X05`), wiederholt in Ra 2020/02/0039 (4. 3. 2020): Wer »verbotenerweise gehalten« hat, darf auch die Alarmblinkanlage nicht einschalten.
* **VwGH 97/03/0021, 14. 5. 1997** (`ECLI:AT:VWGH:1997:1997030021.X02`): Freie Sicht und lesbare Kennzeichen sind auch während der Fahrt Pflicht, nicht nur beim Losfahren.
* **VwGH 97/03/0159, 5. 11. 1997** (`ECLI:AT:VWGH:1997:1997030159.X02`): Das Verbandzeug muss am eigenen Fahrzeug sein, auch beim Motorrad.
* **VwGH 2004/02/0214, 19. 10. 2004** (`ECLI:AT:VWGH:2004:2004020214.X01`): Abs 10 bestraft das Nichtmitführen, nicht das »Nicht-Vorweisen«. Zugänglich machen muss man die Sachen aber nach Abs 11 (93/02/0071, 24. 11. 1993: auch wenn dafür der Kofferraum auszuräumen ist).

## Zweifel

* **Eine Woche »gerechnet vom Tage des Verlustes«:** Ob der Tag des Verlusts mitzählt, ist nicht geklärt. Der siebente Tag danach ist `offen`, wie bei der Ersatztafel (`KFG.Kennzeichentafeln`).
* **Zumutbar:** Wie genau man das Auto vor jeder Fahrt ansehen muss, sagt das Gesetz nicht. Eingabe des Modells.
* **Handy leer oder kein Netz:** § 102e behandelt Probleme mit dem Gerät des Kontrollierten wie einen fehlenden Zulassungsschein. Liegt es am Netz oder an der Polizei, ist das Ergebnis `offen`.
* **Warnweste bei Motorrädern:** Mitführen muss man sie nur bei mehrspurigen Kraftfahrzeugen. Ob ein Motorradfahrer sie an der Pannenstelle tragen muss, ist `offen`.
* **Warnblinkanlage beim kurzen Stehen in zweiter Spur:** Nach der genannten Rechtsprechung nicht erlaubt. Gefährdet das stehende Auto andere, nennt Z 3 das Einschalten aber ausdrücklich. Das Modell gibt dann `offen`.

## Nicht modelliert

* @nicht-modelliert 10011384/p102/abs5/litf: Lenkprotokoll nach dem Arbeitszeitgesetz.
* @nicht-modelliert 10011384/p102/abs5/litg: Papiere nach dem Gewerberecht.
* @nicht-modelliert 10011384/p102/abs5/lith: Papiere im Vor- und Nachlaufverkehr.
* @nicht-modelliert 10011384/p102/abs5/liti: Prüfbericht bei Bussen und Lastwagen.
* @nicht-modelliert 10011384/p102/abs5/litj: Zertifikat für XL-Aufbauten.
* @nicht-modelliert 10011384/p102/abs5/s1/satz1: Wer die Verlustbestätigung ausstellt.
* @nicht-modelliert 10011384/p102/abs10a/s1/satz3: Verordnung über die Warntafel.
* @nicht-modelliert 10011384/p102e/abs2: Einsicht in die eigenen Daten.
* @nicht-modelliert 10011384/p102e/abs3: Weitergabe der digitalen Daten an andere.
* @nicht-modelliert 10011384/p102e/abs4: Bestätigung, wenn der Zulassungsschein abgenommen wird.
* @nicht-modelliert 10011384/p102e/abs5: Speichern der Daten für höchstens zwölf Monate.
* @nicht-modelliert 10011384/p102e/abs6: Zugang für die Stammzahlenregisterbehörde.
* Führerschein mitführen: `FSG.Fuehrerschein13` (§ 14 FSG). Winterreifen: `KFG.Winterreifen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 102 Abs 1, 2, 5, 10 bis 10c, § 102e KFG: Kontrolle vor der Fahrt, lesbares Kennzeichen, Warnblinkanlage, Zulassungsschein auch digital, Verbandzeug, Pannendreieck, Warnweste, Warntafel | `zulassungsschein_kopie_reicht_nicht`, `verlustbestaetigung_eine_woche`, `ausruestung_beispiele`

namespace AustrianLawLean.KFG.VorDerFahrt

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- § 102 Abs 1 Satz 1: Ist der Lenker für einen Mangel verantwortlich? `erkennbar`: Bei einer zumutbaren Kontrolle vor der Fahrt hätte er ihn bemerkt. `bemerkt`: Er kannte ihn.
    * @key 10011384/p102/abs1/satz1 -/
def lenkerVerantwortlich (mangel bemerkt : Bool) (erkennbar : Wertung) : Wertung := Wertung.und (Wertung.ofBool mangel) (Wertung.oder (Wertung.ofBool bemerkt) erkennbar)

/-- § 102 Abs 1 Satz 2: Muss ein Berufskraftfahrer den Mangel sofort und nachweisbar dem Zulassungsbesitzer melden? `grosses`: Lastwagen, Sattelzugfahrzeug, Omnibus oder Anhänger.
    * @key 10011384/p102/abs1/satz2 -/
def mangelMelden (berufskraftfahrer grosses mangel : Bool) : Bool := berufskraftfahrer && grosses && mangel

/-- § 102 Abs 2 Satz 1 und 2: Darf man mit diesem Platz und dieser Sicht fahren? `freiBeweglich`: Nichts behindert den Lenker, also auch kein Hund auf dem Schoß. `sicht`: Die Sicht reicht, die Scheiben sind also frei von Eis und Schnee, soweit nötig.
    * @key 10011384/p102/abs2/satz1 -/
def platzUndSicht (freiBeweglich : Bool) (sicht : Wertung) : Wertung := Wertung.und (Wertung.ofBool freiBeweglich) sicht

/-- § 102 Abs 2 Satz 2 und 3: Ist das Kennzeichen in Ordnung? `finster`: Dämmerung, Dunkelheit oder schlechte Witterung. `strassenlicht`: Die Straßenbeleuchtung reicht zum Ablesen.
    * @key 10011384/p102/abs2/satz2
    * @key 10011384/p102/abs2/satz3 -/
def kennzeichenInOrdnung (ganzSichtbar lesbar finster beleuchtet steht strassenlicht : Bool) : Bool :=
  ganzSichtbar && lesbar && (!finster || beleuchtet || (steht && strassenlicht))

/-- Warum jemand die Warnblinkanlage einschaltet. -/
inductive Blinkgrund where
  | panneImStehen
  /-- Schulbus steht, Schüler steigen ein oder aus. -/
  | schuelerSteigenEin
  /-- Mannschaftstransport steht, die Mannschaft steigt auf oder ab. -/
  | mannschaft
  /-- Taxilenker in persönlicher Gefahr. -/
  | taxiNotsignal
  /-- Andere vor einer Gefahr warnen, etwa am Stauende. -/
  | vorGefahrWarnen
  /-- Verboten stehen geblieben. `gefaehrdet`: Das Auto gefährdet dort andere. -/
  | verbotenHalten (gefaehrdet : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- § 102 Abs 2 Satz 4: Darf die Warnblinkanlage an sein?
    * @key 10011384/p102/abs2/satz4
    * @key 10011384/p102/abs2/z1
    * @key 10011384/p102/abs2/z2
    * @key 10011384/p102/abs2/z3 -/
def warnblinken (g : Blinkgrund) : Wertung :=
  match g with
  | .verbotenHalten gefaehrdet => if gefaehrdet then .offen else .nein
  | .anderes => .nein
  | _ => .ja

/-- Womit man die Zulassung nachweist. -/
inductive Nachweis where
  | original
  | kopie
  /-- Digitaler Nachweis am Handy. `abrufbar`: Die Polizei kann die Daten einsehen. `eigenesGeraetSchuld`: Es scheitert am Handy des Kontrollierten, etwa am leeren Akku. -/
  | digital (inOesterreich abrufbar eigenesGeraetSchuld : Bool)
  /-- Bestätigung über die Verlustanzeige. -/
  | verlustbestaetigung (verlust : Datum)
  | keiner
  deriving DecidableEq, Repr

/-- § 102 Abs 5 vorletzter Satz: Ersetzt die Bestätigung über die Verlustanzeige am Tag `heute` den Zulassungsschein? Am siebenten Tag nach dem Verlust `offen`: Ob der Tag des Verlusts mitzählt, sagt das Gesetz nicht klar.
    * @key 10011384/p102/abs5/s1/satz2 -/
def verlustbestaetigungGilt (verlust heute : Datum) : Wertung :=
  if Datum.lt heute verlust then .nein else if Datum.lt heute (verlust.plusTage 7) then .ja else if heute = verlust.plusTage 7 then .offen else .nein

/-- § 102 Abs 5 lit b, § 102e Abs 1: Genügt dieser Nachweis? `hofnah`: Zugmaschine, Motorkarren oder selbstfahrende Arbeitsmaschine höchstens 10 km vom Standort; dann braucht man nichts mitzuführen. Für den Anhänger gilt dasselbe wie für das Auto.
    * @key 10011384/p102/abs5/satz1
    * @key 10011384/p102/abs5/litb
    * @key 10011384/p102/abs5/s1/satz3
    * @key 10011384/p102e/abs1/satz1
    * @key 10011384/p102e/abs1/satz2 -/
def nachweisGenuegt (n : Nachweis) (hofnah : Bool) (heute : Datum) : Wertung :=
  if hofnah then .ja else
  match n with
  | .original => .ja
  | .kopie | .keiner => .nein
  | .digital inOesterreich abrufbar eigenesGeraetSchuld => if !inOesterreich then .nein else if abrufbar then .ja else if eigenesGeraetSchuld then .nein else .offen
  | .verlustbestaetigung v => verlustbestaetigungGilt v heute

/-- Besondere Fahrten, für die es weitere Papiere braucht. -/
inductive Fahrt where
  | gewoehnlich
  | probefahrt
  | ueberstellungsfahrt
  /-- Eine Bewilligung ist nötig, etwa für einen Sondertransport oder das Ziehen eines nicht zugelassenen Anhängers. -/
  | mitBewilligung
  deriving DecidableEq, Repr

inductive Papier where
  | zulassungsschein
  /-- Beiblätter zum Zulassungsschein, wenn sie bei der Genehmigung oder Zulassung vorgeschrieben wurden. -/
  | beiblaetter
  /-- Dazu kann eine Bescheinigung kommen: `KFG.Probefahrten`. -/
  | probefahrtschein
  | ueberstellungsfahrtschein
  | bewilligungsbescheid
  deriving DecidableEq, Repr

/-- § 102 Abs 5 lit b bis e: Welche Papiere zum Fahrzeug muss man mitführen? `beiblaetter`: Für das Fahrzeug sind Beiblätter vorgeschrieben. Den Führerschein verlangt § 14 FSG (`FSG.Fuehrerschein13.mitzufuehren`).
    * @key 10011384/p102/abs5/litc
    * @key 10011384/p102/abs5/litd
    * @key 10011384/p102/abs5/lite -/
def papiere (f : Fahrt) (beiblaetter hofnah : Bool) : List Papier :=
  let schein : List Papier := .zulassungsschein :: (if beiblaetter then [.beiblaetter] else [])
  if hofnah then [] else
  match f with
  | .gewoehnlich => schein
  | .probefahrt => [.probefahrtschein]
  | .ueberstellungsfahrt => [.ueberstellungsfahrtschein]
  | .mitBewilligung => schein ++ [.bewilligungsbescheid]

inductive Gegenstand where
  | verbandzeug
  /-- Pannendreieck oder eine andere geeignete Warneinrichtung. -/
  | warneinrichtung
  | warnweste
  | unterlegkeil
  deriving DecidableEq, Repr

/-- § 102 Abs 10 Satz 1 und 3: Was muss mitgeführt werden? `gesamtgewicht`: höchstes zulässiges in Kilogramm. `pkw`: Klasse M1. `schwereAnhaenger`: Zahl der Anhänger, die keine leichten sind; für jeden kommt ein Unterlegkeil dazu.
    * @key 10011384/p102/abs10/satz1
    * @key 10011384/p102/abs10/satz3 -/
def ausruestung (mehrspurig pkw : Bool) (gesamtgewicht schwereAnhaenger : Nat) : List Gegenstand :=
  [.verbandzeug] ++ (if mehrspurig then [.warneinrichtung, .warnweste] else []) ++ List.replicate ((if 3500 < gesamtgewicht ∧ pkw = false then 1 else 0) + schwereAnhaenger) .unterlegkeil

/-- § 102 Abs 10 Satz 2: Muss der Lenker die Warnweste tragen? `stelltDreieckAuf`: Er stellt nach § 89 Abs 2 StVO die Warneinrichtung auf. `autobahn`: Er ist im Fall des § 46 Abs 3 StVO auf einer Autobahn oder Autostraße außerhalb des Fahrzeugs.
    * @key 10011384/p102/abs10/satz2 -/
def westeTragen (mehrspurig stelltDreieckAuf autobahn : Bool) : Wertung :=
  if stelltDreieckAuf || autobahn then (if mehrspurig then .ja else .offen) else .nein

/-- Fahrzeuge, die hinten eine gelb-rote Warntafel brauchen können (Abs 10a Z 1 bis 5). -/
inductive Lastfahrzeug where
  | lastkraftwagen
  | sattelzugfahrzeug
  | spezialkraftwagen
  | sonderkraftfahrzeug
  /-- Selbstfahrende Arbeitsmaschine mit ihrer Bauartgeschwindigkeit in km/h. -/
  | arbeitsmaschine (kmh : Nat)
  | anderes
  deriving DecidableEq, Repr

/-- § 102 Abs 10b: Ausgenommene Fahrzeuge. -/
inductive Ausnahme where
  | oeffentlicherSicherheitsdienst
  | heer
  | feuerwehr
  | abschleppfahrzeug
  | muellabfuhr
  | ziehtBootsanhaenger
  deriving DecidableEq, Repr

/-- § 102 Abs 10a bis 10c: Muss hinten die Warntafel angebracht sein? Mit Anhänger gehört sie auf den Anhänger. `gleichwertig`: Hinten ist schon eine Warneinrichtung, Folie oder Markierung nach Abs 10c.
    * @key 10011384/p102/abs10a/satz1
    * @key 10011384/p102/abs10a/z1
    * @key 10011384/p102/abs10a/z2
    * @key 10011384/p102/abs10a/z3
    * @key 10011384/p102/abs10a/z4
    * @key 10011384/p102/abs10a/z5
    * @key 10011384/p102/abs10a/s1/satz1
    * @key 10011384/p102/abs10a/s1/satz2
    * @key 10011384/p102/abs10b/satz1
    * @key 10011384/p102/abs10b/z1
    * @key 10011384/p102/abs10b/z2
    * @key 10011384/p102/abs10b/z3
    * @key 10011384/p102/abs10b/z4
    * @key 10011384/p102/abs10b/z5
    * @key 10011384/p102/abs10b/z6
    * @key 10011384/p102/abs10c/satz1
    * @key 10011384/p102/abs10c/z1
    * @key 10011384/p102/abs10c/z2
    * @key 10011384/p102/abs10c/z3
    * @key 10011384/p102/abs10c/s1 -/
def warntafel (f : Lastfahrzeug) (gesamtgewicht : Nat) (ausnahme : Option Ausnahme) (gleichwertig : Bool) : Bool :=
  decide (3500 < gesamtgewicht) && ausnahme.isNone && !gleichwertig && match f with
    | .arbeitsmaschine kmh => decide (60 < kmh)
    | .anderes => false
    | _ => true

/-! ### Sätze -/

/-- **Mangel:** Wer ihn kannte oder bei zumutbarer Kontrolle bemerkt hätte, ist verantwortlich, sonst nicht. -/
theorem mangel_verantwortung :
    lenkerVerantwortlich true true .nein = .ja ∧ lenkerVerantwortlich true false .ja = .ja ∧ lenkerVerantwortlich true false .nein = .nein ∧ lenkerVerantwortlich true false .offen = .offen ∧ lenkerVerantwortlich false true .ja = .nein ∧
    mangelMelden true true true = true ∧ mangelMelden false true true = false ∧ mangelMelden true false true = false ∧ mangelMelden true true false = false := by decide

/-- **Sicht und Kennzeichen:** Eine vereiste Scheibe, ein Hund auf dem Schoß und ein verdecktes Kennzeichen sind verboten. Ein beleuchtetes Kennzeichen braucht es bei Dunkelheit, außer beim Stehen unter Straßenlampen. -/
theorem sicht_und_kennzeichen :
    platzUndSicht false .ja = .nein ∧ platzUndSicht true .nein = .nein ∧ platzUndSicht true .ja = .ja ∧
    kennzeichenInOrdnung true true false false false false = true ∧ kennzeichenInOrdnung false true false false false false = false ∧ kennzeichenInOrdnung true false false false false false = false ∧
    kennzeichenInOrdnung true true true false false true = false ∧ kennzeichenInOrdnung true true true true false false = true ∧ kennzeichenInOrdnung true true true false true true = true ∧ kennzeichenInOrdnung true true true false true false = false := by decide

/-- **Warnblinkanlage:** bei einer Panne und am Stauende erlaubt, beim verbotenen Halten nicht. -/
theorem warnblinken_beispiele :
    warnblinken .panneImStehen = .ja ∧ warnblinken .vorGefahrWarnen = .ja ∧ warnblinken .schuelerSteigenEin = .ja ∧ warnblinken .mannschaft = .ja ∧ warnblinken .taxiNotsignal = .ja ∧ warnblinken (.verbotenHalten false) = .nein ∧ warnblinken (.verbotenHalten true) = .offen ∧ warnblinken .anderes = .nein := by decide

/-- **Kopie reicht nicht, das Handy schon,** aber nur in Österreich und nur, wenn es funktioniert. -/
theorem zulassungsschein_kopie_reicht_nicht (t : Datum) :
    nachweisGenuegt .kopie false t = .nein ∧ nachweisGenuegt .original false t = .ja ∧ nachweisGenuegt .keiner false t = .nein ∧ nachweisGenuegt (.digital true true false) false t = .ja ∧ nachweisGenuegt (.digital true false true) false t = .nein ∧
    nachweisGenuegt (.digital true false false) false t = .offen ∧ nachweisGenuegt (.digital false true false) false t = .nein ∧ nachweisGenuegt .keiner true t = .ja := ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Eine Woche:** Bei Verlust am 1. März 2027 hilft die Bestätigung sicher bis 7. März. Der 8. März ist offen. -/
theorem verlustbestaetigung_eine_woche :
    nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 1⟩ = .ja ∧ nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 7⟩ = .ja ∧ nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 8⟩ = .offen ∧ nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 9⟩ = .nein ∧ nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 2, 28⟩ = .nein := by decide +kernel

/-- **Papiere zum Fahrzeug:** gewöhnlich nur der Zulassungsschein mit vorgeschriebenen Beiblättern, bei Probe- und Überstellungsfahrten der eigene Schein, mit dem Traktor nahe beim Hof keine. -/
theorem papiere_beispiele :
    papiere .gewoehnlich false false = [.zulassungsschein] ∧ papiere .gewoehnlich true false = [.zulassungsschein, .beiblaetter] ∧ papiere .probefahrt false false = [.probefahrtschein] ∧ papiere .ueberstellungsfahrt false false = [.ueberstellungsfahrtschein] ∧
    papiere .mitBewilligung false false = [.zulassungsschein, .bewilligungsbescheid] ∧ papiere .mitBewilligung true false = [.zulassungsschein, .beiblaetter, .bewilligungsbescheid] ∧ (∀ f b, papiere f b true = []) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun f b => rfl⟩

/-- **Ausrüstung:** Motorrad nur Verbandzeug. Auto dazu Pannendreieck und Warnweste. Lastwagen über 3,5 t und jeder schwere Anhänger dazu einen Unterlegkeil. -/
theorem ausruestung_beispiele :
    ausruestung false false 400 0 = [.verbandzeug] ∧ ausruestung true true 1900 0 = [.verbandzeug, .warneinrichtung, .warnweste] ∧ ausruestung true true 3600 0 = [.verbandzeug, .warneinrichtung, .warnweste] ∧ ausruestung true false 3500 0 = [.verbandzeug, .warneinrichtung, .warnweste] ∧
    ausruestung true false 3501 0 = [.verbandzeug, .warneinrichtung, .warnweste, .unterlegkeil] ∧ ausruestung true false 18000 1 = [.verbandzeug, .warneinrichtung, .warnweste, .unterlegkeil, .unterlegkeil] ∧ ausruestung true true 1900 1 = [.verbandzeug, .warneinrichtung, .warnweste, .unterlegkeil] := by decide

/-- **Warnweste anziehen:** beim Aufstellen des Pannendreiecks und bei einer Panne auf der Autobahn. -/
theorem warnweste_tragen :
    westeTragen true true false = .ja ∧ westeTragen true false true = .ja ∧ westeTragen true false false = .nein ∧ westeTragen false true false = .offen := by decide

/-- **Warntafel hinten:** ab mehr als 3,5 t, bei Arbeitsmaschinen nur über 60 km/h. -/
theorem warntafel_grenzen :
    warntafel .lastkraftwagen 3501 none false = true ∧ warntafel .lastkraftwagen 3500 none false = false ∧ warntafel (.arbeitsmaschine 60) 5000 none false = false ∧ warntafel (.arbeitsmaschine 61) 5000 none false = true ∧
    warntafel .anderes 5000 none false = false ∧ warntafel .sattelzugfahrzeug 5000 none true = false ∧ (∀ f g a b, warntafel f g (some a) b = false) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, fun f g a b => by simp [warntafel]⟩

end AustrianLawLean.KFG.VorDerFahrt
