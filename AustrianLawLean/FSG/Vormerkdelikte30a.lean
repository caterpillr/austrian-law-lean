import AustrianLawLean.FSG.Vormerksystem

/-!
# Welche Delikte vorgemerkt werden (§ 30a FSG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. FSG (Gesetzesnummer `10012723`): § 30a (`NOR40277414`).

Zitate:
* **§ 30a Abs 1 FSG, Sätze 2 bis 4:** „Die Vormerkung ist auch dann einzutragen, wenn das in Abs. 2 genannte
  Delikt den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung verwirklicht.
  Für die Vornahme der Eintragung ist die Rechtskraft des gerichtlichen oder des Verwaltungsstrafverfahrens
  abzuwarten. Die Eintragung der Vormerkung ist von der das Verwaltungsstrafverfahren führenden Behörde, im
  Fall einer gerichtlichen Verurteilung von der Behörde des Hauptwohnsitzes vorzunehmen und gilt ab dem
  Zeitpunkt der Deliktsetzung.“
* **§ 30a Abs 2 FSG:** „4. Übertretungen des § 9 Abs. 2 oder § 38 Abs. 4 dritter Satz StVO, wenn
  Fußgänger, die Schutzwege vorschriftsmäßig benützen, gefährdet werden; 5. Übertretungen des § 18 Abs. 1
  StVO, sofern die Übertretung mit technischen Messgeräten festgestellt wurde und der zeitliche
  Sicherheitsabstand 0,2 Sekunden oder mehr aber weniger als 0,4 Sekunden betragen hat;“
  „8. Übertretungen des § 46 Abs. 4 lit. d StVO unter Verwendung mehrspuriger Kraftfahrzeuge, wenn damit
  eine Behinderung von Einsatzfahrzeugen, Fahrzeugen des Straßendienstes, der Straßenaufsicht oder des
  Pannendienstes verbunden ist; 8a. Übertretungen des § 46 Abs. 6 letzter Halbsatz StVO 1960 unter
  Verwendung von mehrspurigen Kraftfahrzeugen; wenn jedoch damit eine Behinderung von Einsatzfahrzeugen,
  Fahrzeugen des Straßendienstes, der Straßenaufsicht oder des Pannendienstes verbunden ist, dann auch
  unter Verwendung von einspurigen Kraftfahrzeugen;“
  „12. Übertretungen des § 102 Abs. 1 KFG 1967 oder des § 13 Abs. 2 Z 3 Gefahrgutbeförderungsgesetz,
  BGBl. I Nr. 145/1998 idF BGBl. I Nr. 63/2007, wenn ein Fahrzeug gelenkt oder ein Anhänger gezogen wird,
  dessen technischer Zustand oder dessen nicht entsprechend gesicherte Beladung eine Gefährdung der
  Verkehrssicherheit darstellt, sofern die technischen Mängel oder die nicht entsprechend gesicherte
  Beladung dem Lenker vor Fahrtantritt auffallen hätten müssen;“
* **§ 30a Abs 4 Sätze 3 und 4 FSG:** „Wurde eine Entziehung gemäß § 7 Abs. 3 Z 14 oder 15 ausgesprochen oder
  die Entziehungsdauer gemäß § 25 Abs. 3 zweiter Satz verlängert, so sind die dieser Entziehung zugrunde
  liegenden Vormerkungen künftig nicht mehr zu berücksichtigen. Wurde die Entziehung der Lenkberechtigung
  wegen einer der in § 7 Abs. 3 genannten bestimmten Tatsache ausgesprochen, so sind später eingetragene
  Vormerkungen aufgrund von Delikten, die vor dem Zeitpunkt der Entziehung der Lenkberechtigung begangen
  wurden, hinsichtlich der Rechtsfolgen des § 25 Abs. 3 zweiter Satz oder hinsichtlich der sonstigen
  Entziehungsdauer nicht mehr zu berücksichtigen.“
* **§ 30a Abs 5 FSG:** „Wenn sich ergibt, dass eine Vormerkung gemäß Abs. 1 zu Unrecht erfolgte, so ist
  diese Eintragung unverzüglich zu löschen.“

Die Ziffer 3 ist aufgehoben (BGBl. I Nr. 43/2013).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VfGH G4/08** (25. September 2008, `ECLI:AT:VFGH:2008:G4.2008`): Die Vormerkung wegen der
  Kindersicherung (§ 30a Abs 2 Z 13) ist nicht gleichheitswidrig.
* **VfGH B1744/06** (25. September 2008, `ECLI:AT:VFGH:2008:B1744.2006`): »Eine Einstellung des
  Strafverfahrens schließt eine Vormerkung im Führerscheinregister gemäß §30a Abs1 FührerscheinG aus. Eine
  bereits erfolgte Eintragung im Führerscheinregister ist daher gemäß §30a Abs5 FührerscheinG zu löschen.«
  (`loeschungNoetig`).
* **VwGH 2009/11/0087** (15. September 2009, `ECLI:AT:VWGH:2009:2009110087.X01`) betraf die damals geltende
  Fassung der Z 12, die nur das gelenkte Fahrzeug erfasste; die geltende Fassung nennt auch den gezogenen
  Anhänger.

## Befunde

* Vorgemerkt wird erst nach rechtskräftiger Bestrafung (`fsg_vormerkung_erst_nach_rechtskraft`).
* Ein Abstand von genau 0,2 Sekunden zählt, von genau 0,4 Sekunden nicht (`fsg_abstand_grenzen`).

## Nicht modelliert

* Ob die zugrunde liegende Übertretung begangen wurde (Eingabe), der Hinweis im Strafbescheid:
  @nicht-modelliert 10012723/p30a/abs1/satz5: Informationspflicht ohne eigene Rechtsfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30a Abs 1, 2, 4 und 5 FSG (Vormerkdelikte, Eintragung, Löschung) | `fsg_abstand_grenzen`, `fsg_vormerkung_erst_nach_rechtskraft`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Vormerkdelikte30a

open AustrianLawLean.Grundlagen (Datum)

/-- Die Ziffern des § 30a Abs 2 (ohne die aufgehobene Z 3), in ihrer Reihenfolge. -/
inductive Ziffer where
  | z1 | z2 | z4 | z5 | z6 | z7 | z8 | z8a | z9 | z10 | z11 | z12 | z13
  deriving DecidableEq, Repr

/-- Eine begangene Übertretung mit den Umständen, von denen die Vormerkung abhängt. -/
inductive Delikt where
  /-- Z 1: § 14 Abs 8 FSG (0,5 Promille). -/
  | alkohol148
  /-- Z 2: § 20 Abs 4 FSG (0,1 Promille in den Klassen C und D). -/
  | alkohol204
  /-- Z 4: Schutzweg (§ 9 Abs 2 oder § 38 Abs 4 dritter Satz StVO). -/
  | schutzweg (fussgaengerGefaehrdet : Bool)
  /-- Z 5: Sicherheitsabstand (§ 18 Abs 1 StVO), in Millisekunden. -/
  | abstand (technischGemessen : Bool) (millisekunden : Nat)
  /-- Z 6: Vorrangverletzung mit Haltzeichen (§ 19 Abs 7 und 4, § 52 lit c Z 24 StVO). -/
  | vorrang (haltZeichenMissachtet andereGenoetigt : Bool)
  /-- Z 7: Rotlicht (§ 38 Abs 5 StVO). -/
  | rotlicht (andereGenoetigt : Bool)
  /-- Z 8: Pannenstreifen und ähnliches (§ 46 Abs 4 lit d StVO). -/
  | pannenstreifen (mehrspurig einsatzfahrzeugeBehindert : Bool)
  /-- Z 8a: Rettungsgasse (§ 46 Abs 6 letzter Halbsatz StVO). -/
  | rettungsgasse (mehrspurig einsatzfahrzeugeBehindert : Bool)
  /-- Z 9: § 52 lit a Z 7e StVO. -/
  | verbot7e (imTunnel : Bool)
  /-- Z 10: Gefahrgut im Autobahntunnel (BGBl II Nr 395/2001). -/
  | gefahrgutTunnel
  /-- Z 11: Eisenbahnkreuzung (§ 96 Abs 1 Z 5 und 6, § 99 Abs 1 Z 1 bis 5 EisbKrV 2012). -/
  | eisenbahnkreuzung
  /-- Z 12: technischer Zustand oder Beladung eines gelenkten Fahrzeugs oder gezogenen Anhängers. -/
  | technikOderLadung (gefaehrdetVerkehrssicherheit vorFahrtantrittErkennbar : Bool)
  /-- Z 13: Kindersicherung (§ 106 Abs 5 und 6 KFG). -/
  | kindersicherung
  deriving DecidableEq, Repr

/-- Die Ziffer, unter die die Übertretung fällt, wenn ihre Voraussetzungen vorliegen. -/
def Delikt.ziffer : Delikt → Ziffer
  | .alkohol148 => .z1
  | .alkohol204 => .z2
  | .schutzweg _ => .z4
  | .abstand _ _ => .z5
  | .vorrang _ _ => .z6
  | .rotlicht _ => .z7
  | .pannenstreifen _ _ => .z8
  | .rettungsgasse _ _ => .z8a
  | .verbot7e _ => .z9
  | .gefahrgutTunnel => .z10
  | .eisenbahnkreuzung => .z11
  | .technikOderLadung _ _ => .z12
  | .kindersicherung => .z13

/-- Ist die Übertretung ein Vormerkdelikt nach § 30a Abs 2 FSG? Die Liste ist abschließend.
@key 10012723/p30a/abs2/satz1
@key 10012723/p30a/abs2/z1
@key 10012723/p30a/abs2/z2
@key 10012723/p30a/abs2/z4
@key 10012723/p30a/abs2/z5
@key 10012723/p30a/abs2/z6
@key 10012723/p30a/abs2/z7
@key 10012723/p30a/abs2/z8
@key 10012723/p30a/abs2/z8a
@key 10012723/p30a/abs2/z9
@key 10012723/p30a/abs2/z10
@key 10012723/p30a/abs2/z11
@key 10012723/p30a/abs2/z12
@key 10012723/p30a/abs2/z13 -/
def istVormerkdelikt : Delikt → Bool
  | .schutzweg gefaehrdet => gefaehrdet
  | .abstand gemessen ms => gemessen && decide (200 ≤ ms) && decide (ms < 400)
  | .vorrang halt genoetigt => halt && genoetigt
  | .rotlicht genoetigt => genoetigt
  | .pannenstreifen mehrspurig behindert => mehrspurig && behindert
  | .rettungsgasse mehrspurig behindert => mehrspurig || behindert
  | .verbot7e imTunnel => imTunnel
  | .technikOderLadung gefaehrdet erkennbar => gefaehrdet && erkennbar
  | .alkohol148 | .alkohol204 | .gefahrgutTunnel | .eisenbahnkreuzung | .kindersicherung => true

/-- 0,2 Sekunden zählen, 0,4 Sekunden nicht; ohne technisches Messgerät keine Vormerkung; in der
    Rettungsgasse genügt ein mehrspuriges Fahrzeug, ein einspuriges nur mit Behinderung. -/
theorem fsg_abstand_grenzen :
    istVormerkdelikt (.abstand true 199) = false ∧ istVormerkdelikt (.abstand true 200) = true ∧
    istVormerkdelikt (.abstand true 399) = true ∧ istVormerkdelikt (.abstand true 400) = false ∧
    istVormerkdelikt (.abstand false 300) = false ∧
    istVormerkdelikt (.rettungsgasse true false) = true ∧
    istVormerkdelikt (.rettungsgasse false false) = false ∧
    istVormerkdelikt (.rettungsgasse false true) = true ∧
    istVormerkdelikt (.pannenstreifen true false) = false := by decide

/-! ## Eintragung und Löschung (§ 30a Abs 1 und 5) -/

/-- Stand des Strafverfahrens wegen der Übertretung. -/
inductive Verfahrensstand where
  /-- Noch nicht rechtskräftig. -/
  | anhaengig
  /-- Rechtskräftig bestraft oder verurteilt. -/
  | rechtskraeftigBestraft
  /-- Eingestellt. -/
  | eingestellt
  deriving DecidableEq, Repr

/-- Wer einträgt. -/
inductive Behoerde where
  | verwaltungsstrafbehoerde
  | hauptwohnsitzbehoerde
  deriving DecidableEq, Repr

/-- Eintragung: ab wann sie gilt und wer sie vornimmt. -/
structure Eintragung where
  giltAb : Datum
  behoerde : Behoerde
  deriving DecidableEq, Repr

/-- Die Eintragung der Vormerkung: nur für ein Vormerkdelikt und erst nach rechtskräftiger Bestrafung; sie
    gilt ab dem Tag der Tat, auch wenn die Tat vor Gericht gehört (dann trägt die Behörde des
    Hauptwohnsitzes ein).
@key 10012723/p30a/abs1/satz1
@key 10012723/p30a/abs1/satz2
@key 10012723/p30a/abs1/satz3
@key 10012723/p30a/abs1/satz4 -/
def eintragung (d : Delikt) (stand : Verfahrensstand) (vorGericht : Bool) (tattag : Datum) :
    Option Eintragung :=
  if istVormerkdelikt d && stand == .rechtskraeftigBestraft then
    some ⟨tattag, if vorGericht then .hauptwohnsitzbehoerde else .verwaltungsstrafbehoerde⟩
  else none

/-- Ohne Rechtskraft und bei Einstellung keine Eintragung; nach Bestrafung gilt sie ab dem Tattag. -/
theorem fsg_vormerkung_erst_nach_rechtskraft :
    eintragung .alkohol148 .anhaengig false ⟨2027, 3, 1⟩ = none ∧
    eintragung .alkohol148 .eingestellt false ⟨2027, 3, 1⟩ = none ∧
    eintragung .alkohol148 .rechtskraeftigBestraft false ⟨2027, 3, 1⟩
      = some ⟨⟨2027, 3, 1⟩, .verwaltungsstrafbehoerde⟩ ∧
    eintragung .kindersicherung .rechtskraeftigBestraft true ⟨2027, 3, 1⟩
      = some ⟨⟨2027, 3, 1⟩, .hauptwohnsitzbehoerde⟩ := by decide

/-- § 30a Abs 5: Eine vorhandene Eintragung ist zu löschen, wenn sie zu Unrecht erfolgte, also wenn kein
    Vormerkdelikt vorliegt oder das Verfahren nicht zu einer Bestrafung geführt hat (VfGH B1744/06 für
    die Einstellung).
@key 10012723/p30a/abs5 -/
def loeschungNoetig (d : Delikt) (stand : Verfahrensstand) : Bool :=
  !(istVormerkdelikt d && stand == .rechtskraeftigBestraft)

/-- Nach Einstellung oder ohne Gefährdung am Schutzweg ist eine Eintragung zu löschen, nach Bestrafung
    für ein Vormerkdelikt nicht. -/
theorem fsg_loeschung :
    loeschungNoetig .alkohol148 .eingestellt = true ∧
    loeschungNoetig (.schutzweg false) .rechtskraeftigBestraft = true ∧
    loeschungNoetig .alkohol148 .rechtskraeftigBestraft = false := by decide

/-! ## Welche Vormerkungen noch zählen (§ 30a Abs 4 Sätze 3 und 4) -/

/-- Zählt eine Vormerkung noch für eine spätere Entziehungsdauer? Nein, wenn sie schon einer Entziehung
    nach § 7 Abs 3 Z 14 oder 15 oder einer Verlängerung nach § 25 Abs 3 zweiter Satz zugrunde lag (Satz 3),
    und nein, wenn sie nach einer Entziehung eingetragen wurde, das Delikt aber davor begangen war
    (Satz 4). `entzogenAm` ist der Tag dieser früheren Entziehung.
@key 10012723/p30a/abs4/satz3
@key 10012723/p30a/abs4/satz4 -/
def zaehltFuerEntziehungsdauer (tat eingetragen : Datum) (schonVerwertet : Bool)
    (entzogenAm : Option Datum) : Bool :=
  !schonVerwertet && !(match entzogenAm with
    | some e => tat.lt e && e.lt eingetragen
    | none => false)

/-- Eine Vormerkung, die nach der Entziehung für eine Tat davor eingetragen wird, zählt für die Dauer
    nicht mehr. -/
theorem fsg_spaet_eingetragen :
    zaehltFuerEntziehungsdauer ⟨2027, 1, 1⟩ ⟨2027, 8, 1⟩ false (some ⟨2027, 5, 1⟩) = false ∧
    zaehltFuerEntziehungsdauer ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ false (some ⟨2027, 5, 1⟩) = true ∧
    zaehltFuerEntziehungsdauer ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ false (some ⟨2027, 5, 1⟩) = true ∧
    zaehltFuerEntziehungsdauer ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ true none = false := by decide

/-- Jede Bedingung zählt für sich: Fehlt eine, ist es kein Vormerkdelikt. -/
theorem fsg_jede_bedingung :
    istVormerkdelikt (.vorrang true true) = true ∧ istVormerkdelikt (.vorrang true false) = false ∧
    istVormerkdelikt (.vorrang false true) = false ∧
    istVormerkdelikt (.technikOderLadung true true) = true ∧
    istVormerkdelikt (.technikOderLadung true false) = false ∧
    istVormerkdelikt (.technikOderLadung false true) = false ∧
    istVormerkdelikt (.schutzweg true) = true ∧ istVormerkdelikt (.schutzweg false) = false ∧
    istVormerkdelikt (.rotlicht true) = true ∧ istVormerkdelikt (.rotlicht false) = false ∧
    istVormerkdelikt (.verbot7e true) = true ∧ istVormerkdelikt (.verbot7e false) = false ∧
    istVormerkdelikt (.pannenstreifen true true) = true ∧
    istVormerkdelikt (.pannenstreifen false true) = false ∧
    zaehltFuerEntziehungsdauer ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ false none = true := by decide

end AustrianLawLean.FSG.Vormerkdelikte30a
