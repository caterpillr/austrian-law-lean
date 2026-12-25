import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WrBaumSchG.Bewilligung

/-!
# Wiener Baumschutzgesetz: Ort, Prüfdauer und nachträgliche Vorschreibung der Ersatzpflanzung (§§ 6, 7, 9a, 14)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). § 6 `LWI40016881`, § 7 `LWI40016882`,
§ 8 `LWI40005408`, § 9a `LWI40005410`, § 14 `LWI40016884`, § 19 `LWI40016886`. Frühere Fassungen (abgefragt mit Stand 1. 6. 2023):
§ 6 `LWI40005406`, § 7 `LWI40005407`, § 14 `LWI40005416`.

Zitate:
* **§ 6 Abs 3 Satz 1:** „Die Durchführung der Ersatzpflanzung obliegt grundsätzlich dem Träger der Bewilligung nach § 4, der sie
  in erster Linie auf derselben Grundfläche, wenn dies nicht möglich ist, in einem Umkreis von höchstens 300 m vom Standort des zu
  entfernenden Baumes, ist auch dies nicht möglich, im selben Bezirk auf eigenem oder fremdem Grunde vorzunehmen hat.“
* **§ 6 Abs 3 Satz 2 und 3:** „Bei einer Ersatzpflanzung auf fremdem Grunde hat der Bewilligungswerber eine Zustimmungserklärung
  des Grundeigentümers dem Magistrat vorzulegen. In diesem Fall obliegt die Durchführung der Ersatzpflanzung dem zustimmenden
  Grundeigentümer.“
* **§ 6 Abs 7:** „Wurde gemäß Abs. 4 eine Ersatzpflanzung vorgeschrieben oder gemäß Abs. 5 festgestellt, daß der Ersatzpflanzung
  nicht oder nicht voll entsprochen werden konnte und kommen nachträglich Gründe hervor, die zu einer Änderung des der
  Vorschreibung oder der Feststellung zugrunde liegenden Sachverhaltes führen, so ist der Bewilligungsbescheid (§ 5 Abs. 3 und § 6
  Abs. 4) samt Feststellung (Abs. 5) entsprechend abzuändern.“
* **§ 7 Abs 3:** „Die Pflicht zur Ersatzpflanzung gilt erst dann als erfüllt, wenn diese durch zehn Jahre hindurch keine
  Anzeichen von Schädigungen aufweist. Ist dies nicht der Fall, ist eine nochmalige Ersatzpflanzung nach den Bestimmungen des § 6
  vorzuschreiben.“
* **§ 9a:** „Erfolgt nach Zustellung des Bemessungsbescheides eine Abänderung des Bewilligungsbescheides gemäß § 6 Abs. 7, so hat
  die Behörde den Bemessungsbescheid nach Rechtskraft des Abänderungsbescheides (§ 6 Abs. 7) von Amts wegen entsprechend
  abzuändern.“
* **§ 14 Abs 1:** „Hat der Grundeigentümer (Bauberechtigte) oder mit dessen Wissen und Willen ein Dritter ohne behördliche
  Bewilligung einen Baum entfernt oder die Erhaltungspflicht nach § 2 verletzt, so ist unbeschadet der Strafbarkeit dem
  Grundeigentümer (Bauberechtigten) eine Ersatzpflanzung gemäß den §§ 6 und 7 oder eine Ausgleichsabgabe gemäß § 9
  vorzuschreiben.“
* **§ 14 Abs 3** (Auszug): „ist im Verhältnis 1:1 eine Ersatzpflanzung oder eine Ausgleichsabgabe vorzuschreiben, wobei je nach den
  örtlichen Gegebenheiten der Magistrat von der Vorschreibung der Ersatzpflanzung Abstand nehmen kann.“
* **§ 19 Abs 4:** „Das Gesetz LGBl. für Wien Nr. 19/2024 tritt mit Ausnahme der Strafbestimmungen des § 13 Abs. 1 bis 3 und Abs. 6
  bis 6b rückwirkend am 15. Jänner 2024 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS).

## Geltungsbeginn

Die geltende Fassung der §§ 6, 7 und 14 ist rückwirkend am 15. 1. 2024 in Kraft getreten (§ 19 Abs 4). Die konsolidierten
Vorfassungen reichen im RIS bis zum 1. 1. 2014 zurück. Für frühere Tage geben die datumsabhängigen Funktionen `none` oder `offen`.
Vor dem 15. 1. 2024 galt: Ersatzbäume mit 8 bis 15 cm Stammumfang, kein § 6 Abs 2a, kein Pflanzen „im selben Bezirk“ durch den
Träger, Prüfdauer fünf statt zehn Jahre, kein § 14 Abs 3.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BaumschutzG Wr"` bei `Vwgh` (76 Treffer, Rechtssätze gelesen), `Vfgh` (4), `Lvwg`
(43, nur gezählt, nicht gelesen), `Justiz` (0).

* VwGH 14. 12. 2009, 2009/10/0187, ECLI:AT:VWGH:2009:2009100187.X03: Nach den Erläuterungen (Beilage Nr. 15/1998) steht dem
  Einzelnen kein Rechtsanspruch auf die Abänderung nach § 6 Abs 7 zu.
* VwGH 21. 6. 2007, 2003/10/0283, ECLI:AT:VWGH:2007:2003100283.X03: »Die Zurücknahme der Bewilligung der Entfernung von Bäumen darf nicht ohne diesbezüglichen Antrag erfolgen.« § 6 Abs 7 hat nur die Änderung des Ausspruchs über die Ersatzpflanzung im Auge.
* VwGH 28. 1. 1977, 0561/76, ECLI:AT:VWGH:1977:1976000561.X02, und 12. 12. 1986, 84/17/0106, ECLI:AT:VWGH:1986:1984170106.X02: In den Fällen
  des § 14 Abs 1 prüft die Abgabenbehörde selbst, ob und in welchem Ausmaß eine Ersatzpflanzung erforderlich und möglich wäre.
* VwGH 2. 5. 1988, 86/10/0195, ECLI:AT:VWGH:1988:1986100195.X01: »mit Wissen und Willen« begründet keine gesetzliche Vermutung zum
  Nachteil des Grundeigentümers.
* VfGH 21. 6. 1996, B2528/94, ECLI:AT:VFGH:1996:B2528.1994: § 14 Abs 1 gilt nur, wo das Gesetz eine baumschutzbehördliche
  Bewilligung verlangt; eine eisenbahnrechtliche Bewilligung, die das Fällen zwingend einschließt, deckt das Entfernen mit ab.

## Befunde

* **Die Prüfdauer alter Ersatzpflanzungen ist offen (`alte_pflanzung_zwischen_fuenf_und_zehn`):** Für eine Pflanzung zwischen
  2014 und dem 14. 1. 2024 nannte das Gesetz fünf Jahre, die geltende Fassung nennt zehn. Das Übergangsrecht ordnet nichts an.
  War die Pflanzung schon vor dem 15. 1. 2024 fünf Jahre ohne Anzeichen, bleibt sie erfüllt (*Lesart*). Sonst gilt, wo fünf
  und zehn Jahre dasselbe ergeben, dieses Ergebnis, andernfalls `offen`.
* **Kein Nachweis des Nichtwissens (`dritter_wissen_offen`, ausgewiesen):** Steht nicht fest, ob der Eigentümer vom Fällen durch einen Dritten
  wusste und es wollte, ist die Vorschreibung `offen`; das Modell vermutet weder das eine noch das andere.
* **Der Kreis von 300 m ist eine Grenze (`baum_umkreis_grenze`)**, und er ist erst die zweite Stufe (`vorrang_grundflaeche`).

**Annahmen und Lesarten:**
* *Lesart (§ 6 Abs 3):* Die drei Stufen (selbe Grundfläche, 300 m, Bezirk) sind eine Rangfolge; solange offen ist, ob eine frühere
  Stufe möglich ist, bleibt auch die spätere offen.
* *Lesart (§ 7 Abs 3, Fristende):* wie in `Bewilligung.ersatzStand` (erfüllt ab dem Tag nach dem Jahrestag); ein Anzeichen am
  Jahrestag zählt noch.
* *Lesart (Übergang):* Die Prüfdauer richtet sich bei Pflanzungen ab dem 15. 1. 2024 nach der geltenden Fassung.

## Nicht modelliert

* `vorrang` und `nachtrag` gelten **je einzelnem Ersatzbaum**. Kann nur ein Teil der Bäume gepflanzt werden (§ 6 Abs 5: „in
  welchem Ausmaß der Ersatzpflanzung nicht entsprochen werden kann“), rechnet man jeden Baum für sich: für die pflanzbaren die
  Ersatzpflanzung, für die übrigen die Abgabe. Die Zahl je Stufe teilt das Modell nicht auf.
* § 6 Abs 4 (Inhalt der Vorschreibung: Art, Standort, Pläne, begleitende Maßnahmen), § 7 Abs 1 (Anzeige und Nachweis der Pflanzung,
  Strafe in `WrBaumSchG.Verfahren`), § 8 Abs 1 (ob die Umpflanzung ohne nachteiligen Einfluss möglich ist).
* Wie viele Ersatzbäume § 14 verlangt, wenn kein Bewilligungsgrund feststeht: Das Gesetz verweist auf §§ 6 und 7, sagt aber nicht,
  ob die Staffel oder 1:1 gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 9a, 14 Wiener Baumschutzgesetz | `alte_pflanzung_zwischen_fuenf_und_zehn`, `neue_pflanzung_grenze`, `nachtrag_faelle`

namespace AustrianLawLean.WrBaumSchG.Ersatz

open Grundlagen.Wertung Grundlagen

/-- Ab diesem Tag gilt die Fassung LGBl. Nr. 19/2024 (§ 19 Abs 4). -/
def neufassung : Datum := ⟨2024, 1, 15⟩

/-- Erster Tag, für den konsolidierte Fassungen im RIS vorliegen. -/
def belegtAb : Datum := ⟨2014, 1, 1⟩

/-! ## § 6 Abs 2: Größe des Ersatzbaums -/

/-- § 6 Abs 2 Satz 1: Stammumfang des Ersatzbaums in cm (von, bis) nach der am Stichtag geltenden Fassung: 16 bis 18 cm ab dem
    15. 1. 2024, davor 8 bis 15 cm (`LWI40005406`); vor 2014 `none`. -/
def ersatzbaumUmfang (stichtag : Datum) : Option (Nat × Nat) :=
  if Datum.lt stichtag belegtAb then none
  else if Datum.lt stichtag neufassung then some (8, 15)
  else some (16, 18)

/-- Hat ein Baum mit `umfangCm` die Regelgröße des § 6 Abs 2 Satz 1? (Der größere Baum des Abs 2a ist nicht die Regelgröße.)
    `none`: nicht belegt. -/
def istRegelgroesse (stichtag : Datum) (umfangCm : Nat) : Option Bool :=
  (ersatzbaumUmfang stichtag).map fun (von, bis_) => decide (von ≤ umfangCm) && decide (umfangCm ≤ bis_)

/-- Befund: Ein Ersatzbaum mit 15 cm genügte bis zum 14. 1. 2024, seit dem 15. 1. 2024 genügt er nicht mehr; 16 und 18 cm passen
    heute, 19 cm liegt über dem genannten Bereich. -/
theorem ersatzbaum_grenze :
    istRegelgroesse ⟨2024, 1, 14⟩ 15 = some true ∧ istRegelgroesse ⟨2024, 1, 15⟩ 15 = some false ∧
    istRegelgroesse ⟨2026, 5, 1⟩ 16 = some true ∧ istRegelgroesse ⟨2026, 5, 1⟩ 18 = some true ∧
    istRegelgroesse ⟨2026, 5, 1⟩ 19 = some false ∧ istRegelgroesse ⟨2013, 12, 31⟩ 10 = none := by
  decide

/-! ## § 6 Abs 3, 5 und 6: Wo gepflanzt wird -/

/-- Auf welcher Stufe der Träger der Bewilligung zu pflanzen hat. -/
inductive Ort where
  /-- Auf derselben Grundfläche. -/
  | grundflaeche
  /-- Im Umkreis von höchstens 300 m. -/
  | umkreis
  /-- Im selben Bezirk (seit 15. 1. 2024). -/
  | bezirk
  /-- Der Träger kann nicht pflanzen: Feststellung nach Abs 5, Abs 6. -/
  | keiner
  /-- Es steht nicht fest, welche Stufe gilt. -/
  | offen
  /-- Stichtag vor 2014: nicht belegt. -/
  | nichtBelegt
  deriving DecidableEq, Repr

/-- § 6 Abs 3 Satz 1: Liegt ein Standort mit diesem Abstand vom entfernten Baum im Umkreis von höchstens 300 m? -/
def imUmkreis (abstandMeter : Nat) : Bool := decide (abstandMeter ≤ 300)

/-- § 6 Abs 3 Satz 1: Die Rangfolge „in erster Linie auf derselben Grundfläche, wenn dies nicht möglich ist, in einem Umkreis von
    höchstens 300 m“, ab dem 15. 1. 2024 „ist auch dies nicht möglich, im selben Bezirk“. Gerechnet wird **ein einzelner
    Ersatzbaum**: Die Eingaben sagen, ob er auf der jeweiligen Stufe gepflanzt werden kann. -/
def vorrang (stichtag : Datum) (grundflaeche umkreis bezirk : Wertung) : Ort :=
  if Datum.lt stichtag belegtAb then .nichtBelegt
  else match grundflaeche with
  | .ja => .grundflaeche
  | .offen => .offen
  | .nein => match umkreis with
    | .ja => .umkreis
    | .offen => .offen
    | .nein =>
      if Datum.lt stichtag neufassung then .keiner
      else match bezirk with
        | .ja => .bezirk
        | .offen => .offen
        | .nein => .keiner

/-- Ausgewiesen (entfaltet die Definition): Kann auf derselben Grundfläche gepflanzt werden, kommt es auf die weiteren Stufen nicht an, auch wenn sie offen sind. -/
theorem vorrang_grundflaeche (s : Datum) (hs : Datum.lt s belegtAb = false) (u b : Wertung) :
    vorrang s .ja u b = .grundflaeche := by
  simp [vorrang, hs]

/-- Befund: Die Stufe „Bezirk“ gibt es erst seit dem 15. 1. 2024: Scheiden Grundfläche und Umkreis aus, hieß es davor, dass der
    Träger nicht pflanzen kann. -/
theorem vorrang_bezirk_erst_neu :
    vorrang ⟨2023, 6, 1⟩ .nein .nein .ja = .keiner ∧ vorrang ⟨2024, 1, 15⟩ .nein .nein .ja = .bezirk ∧
    vorrang ⟨2026, 6, 1⟩ .nein .nein .nein = .keiner ∧ vorrang ⟨2026, 6, 1⟩ .nein .ja .nein = .umkreis ∧
    vorrang ⟨2026, 6, 1⟩ .offen .ja .ja = .offen ∧ vorrang ⟨2026, 6, 1⟩ .nein .nein .offen = .offen ∧
    vorrang ⟨2013, 1, 1⟩ .ja .ja .ja = .nichtBelegt := by
  decide

/-- Befund: 300 m liegen noch im Umkreis, 301 m nicht. -/
theorem baum_umkreis_grenze : imUmkreis 300 = true ∧ imUmkreis 301 = false := by decide

/-- Wer die Ersatzpflanzung auszuführen hat. -/
inductive Pflichtiger where
  /-- Der Träger der Bewilligung. -/
  | traeger
  /-- Der zustimmende Grundeigentümer des fremden Grundes. -/
  | zustimmenderEigentuemer
  /-- Fremder Grund ohne Zustimmungserklärung: Dort kann nicht gepflanzt werden. -/
  | ohneZustimmungNicht
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Wer pflanzt. Seit 15. 1. 2024 geht die Durchführung auf fremdem Grund auf den zustimmenden Eigentümer über; davor
    blieb sie beim Träger (Zustimmung war auch dort vorzulegen). Vor 2014 `none`. -/
def pflichtiger (stichtag : Datum) (fremderGrund zustimmung : Bool) : Option Pflichtiger :=
  if Datum.lt stichtag belegtAb then none
  else some (if !fremderGrund then .traeger
    else if !zustimmung then .ohneZustimmungNicht
    else if Datum.lt stichtag neufassung then .traeger else .zustimmenderEigentuemer)

/-- Befund: Auf fremdem Grund mit Zustimmung pflanzt heute dessen Eigentümer, früher der Träger; auf eigenem Grund stets der Träger. -/
theorem pflichtiger_faelle :
    pflichtiger ⟨2026, 6, 1⟩ true true = some .zustimmenderEigentuemer ∧ pflichtiger ⟨2026, 6, 1⟩ false true = some .traeger ∧
    pflichtiger ⟨2026, 6, 1⟩ true false = some .ohneZustimmungNicht ∧ pflichtiger ⟨2023, 6, 1⟩ true true = some .traeger ∧
    pflichtiger ⟨2013, 6, 1⟩ true true = none := by
  decide

/-- § 6 Abs 5: Um wie viele Ersatzbäume kann der Ersatzpflanzung nicht entsprochen werden (im Bescheid auszuweisen)? -/
def nichtErfuellbar (gefordert moeglich : Nat) : Nat := gefordert - moeglich

/-- Ausgewiesen (entfaltet die Definitionen): Die Abgabe nach § 9 Abs 3 rechnet mit der Fehlzahl. -/
theorem abgabe_mit_fehlzahl (satz gefordert moeglich : Nat) :
    Bewilligung.abgabe satz gefordert moeglich = satz * nichtErfuellbar gefordert moeglich := rfl

/-! ## § 6 Abs 7 und § 9a: Abänderung -/

/-- Welcher Teil des Bescheids geändert werden soll. -/
inductive Bescheidteil where
  /-- Die Bewilligung der Entfernung selbst. -/
  | entfernung
  /-- Die vorgeschriebene Ersatzpflanzung oder die Feststellung nach Abs 5. -/
  | ersatz
  deriving DecidableEq, Repr

/-- Ergebnis nach § 6 Abs 7. -/
inductive Abaenderung where
  /-- Der Bescheid ist samt Feststellung abzuändern. -/
  | abzuaendern
  /-- Keine nachträglichen Gründe: nichts zu ändern. -/
  | keine
  /-- § 6 Abs 7 erfasst diesen Teil nicht (VwGH 2003/10/0283). -/
  | nichtNachAbs7
  /-- Es steht nicht fest, ob Gründe hervorgekommen sind. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 7 mit VwGH 2003/10/0283: `neueGruende` sagt, ob nachträglich Gründe hervorgekommen sind, die den zugrunde liegenden
    Sachverhalt ändern. Die Bewilligung der Entfernung erfasst Abs 7 nicht. -/
def abaenderung (teil : Bescheidteil) (neueGruende : Wertung) : Abaenderung :=
  match teil with
  | .entfernung => .nichtNachAbs7
  | .ersatz => match neueGruende with
    | .ja => .abzuaendern
    | .nein => .keine
    | .offen => .offen

/-- Ausgewiesen (entfaltet die Definition, die VwGH 2003/10/0283 umsetzt): Die Bewilligung der Entfernung erfasst § 6 Abs 7 nicht. -/
theorem bewilligung_nie_nach_abs7 (g : Wertung) : abaenderung .entfernung g = .nichtNachAbs7 := rfl

/-- § 9a: Ist der Bemessungsbescheid von Amts wegen zu ändern? Nur wenn der Abänderungsbescheid nach § 6 Abs 7 nach der
    Zustellung des Bemessungsbescheides erfolgte und rechtskräftig ist. Für eine Abänderung vor der Zustellung sagt § 9a nichts
    (`none`). -/
def bemessungAendern (nachZustellung abaenderungRechtskraeftig : Bool) : Option Bool :=
  if nachZustellung then some abaenderungRechtskraeftig else none

/-- Befund: Nach Zustellung und Rechtskraft ist zu ändern, vor der Rechtskraft noch nicht; vor der Zustellung regelt § 9a nichts. -/
theorem bemessung_faelle :
    bemessungAendern true true = some true ∧ bemessungAendern true false = some false ∧
    bemessungAendern false true = none := by decide

/-! ## § 7 Abs 3: Prüfdauer -/

/-- Stand der Ersatzpflanzungspflicht. -/
inductive Stand where
  /-- Die Prüfdauer läuft. -/
  | laeuft
  /-- Die Pflicht gilt als erfüllt. -/
  | erfuellt
  /-- Anzeichen von Schädigungen: nochmalige Ersatzpflanzung vorzuschreiben. -/
  | nochmalig
  /-- Fünf und zehn Jahre führen zu verschiedenen Ergebnissen und das Gesetz sagt nicht, welche Zahl gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- Stand bei einer Prüfdauer von `jahre` Jahren; `anzeichen` ist der Tag, an dem sich erstmals Schädigungen zeigten. -/
def standMit (jahre : Nat) (pflanzung heute : Datum) (anzeichen : Option Datum) : Stand :=
  let ende := pflanzung.plusJahre jahre
  if anzeichen.any (fun a => Datum.le a ende && Datum.le a heute) then .nochmalig
  else if Datum.lt ende heute then .erfuellt
  else .laeuft

/-- § 7 Abs 3: Stand am Tag `heute`. Pflanzungen ab dem 15. 1. 2024: zehn Jahre. Pflanzungen von 2014 bis 14. 1. 2024: damals
    fünf, heute zehn Jahre, ohne Übergangsregel. Für einen Stichtag vor dem 15. 1. 2024 gelten die fünf Jahre. War die Pflicht vor dem 15. 1. 2024 nach fünf Jahren schon erfüllt, bleibt sie es
    (*Lesart*); sonst gilt, wo beide Zahlen dasselbe ergeben, das, andernfalls `offen`. Vor 2014 `none`. -/
def standAm (pflanzung heute : Datum) (anzeichen : Option Datum) : Option Stand :=
  if Datum.lt pflanzung belegtAb then none
  else if Datum.lt pflanzung neufassung then
    if Datum.lt heute neufassung then some (standMit 5 pflanzung heute anzeichen) else
    let alt := standMit 5 pflanzung heute anzeichen
    let neu := standMit 10 pflanzung heute anzeichen
    let schonErfuellt := standMit 5 pflanzung neufassung anzeichen = .erfuellt ∧ Datum.le neufassung heute = true
    some (if alt = neu then alt else if schonErfuellt then .erfuellt else .offen)
  else some (standMit 10 pflanzung heute anzeichen)

/-- Befund: Zeigt eine Pflanzung aus 2020 nach sieben Jahren Schäden, hängt alles an der Zahl: `offen`. Vor Ablauf von fünf
    Jahren ist auch bei ihr eine nochmalige Pflanzung vorzuschreiben. -/
theorem alte_pflanzung_zwischen_fuenf_und_zehn :
    standAm ⟨2020, 4, 1⟩ ⟨2027, 5, 1⟩ (some ⟨2027, 4, 1⟩) = some .offen ∧
    standAm ⟨2020, 4, 1⟩ ⟨2027, 5, 1⟩ (some ⟨2024, 4, 1⟩) = some .nochmalig ∧
    standAm ⟨2020, 4, 1⟩ ⟨2024, 4, 1⟩ none = some .laeuft ∧
    standAm ⟨2020, 4, 1⟩ ⟨2025, 4, 2⟩ none = some .offen ∧
    standAm ⟨2020, 4, 1⟩ ⟨2030, 4, 2⟩ none = some .erfuellt ∧
    standAm ⟨2017, 4, 1⟩ ⟨2026, 1, 1⟩ none = some .erfuellt := by
  decide

/-- Befund: Am Stichtag vor dem 15. 1. 2024 zählen fünf Jahre, auch wenn später ein Schaden auftritt. -/
theorem stichtag_vor_neufassung :
    standAm ⟨2015, 4, 1⟩ ⟨2023, 6, 1⟩ none = some .erfuellt ∧
    standAm ⟨2015, 4, 1⟩ ⟨2023, 6, 1⟩ (some ⟨2022, 1, 1⟩) = some .erfuellt ∧
    standAm ⟨2020, 4, 1⟩ ⟨2024, 1, 14⟩ none = some .laeuft := by
  decide

/-- Befund: Die Grenze der zehn Jahre bei einer Pflanzung nach neuem Recht: Ein Anzeichen am zehnten Jahrestag zählt, am Tag
    danach nicht mehr. -/
theorem neue_pflanzung_grenze :
    standAm ⟨2025, 3, 1⟩ ⟨2035, 6, 1⟩ (some ⟨2035, 3, 1⟩) = some .nochmalig ∧
    standAm ⟨2025, 3, 1⟩ ⟨2035, 6, 1⟩ (some ⟨2035, 3, 2⟩) = some .erfuellt ∧
    standAm ⟨2013, 3, 1⟩ ⟨2035, 6, 1⟩ none = none := by
  decide

/-! ## § 14: Nachträgliche Vorschreibung -/

/-- Wer den Baum entfernt oder die Erhaltungspflicht verletzt hat. -/
inductive Taeter where
  /-- Der Grundeigentümer (Bauberechtigte) selbst. -/
  | eigentuemer
  /-- Ein Dritter; die Wertung sagt, ob es mit Wissen und Willen des Eigentümers geschah. -/
  | dritter (wissenUndWillen : Wertung)
  deriving DecidableEq, Repr

/-- § 14 Abs 1 mit VfGH B2528/94: Ist dem Eigentümer (Abs 2: sinngemäß dem Nutzungsberechtigten, der dann als `eigentuemer`
    eingegeben wird) eine Ersatzpflanzung oder Ausgleichsabgabe vorzuschreiben? `bewilligungspflichtig` sagt, ob das Gesetz für das
    Entfernen eine baumschutzbehördliche Bewilligung verlangt; `mitBewilligung`, ob sie vorlag. Nur für die Entfernung oder
    Pflichtverletzung, die ohne Bewilligung geschah. `nein` heißt nur: nicht nach Abs 1; für Entfernungen nach Pflanzenschutzrecht
    siehe `nachPflanzenschutz` (Abs 3). -/
def vorzuschreiben (bewilligungspflichtig mitBewilligung : Bool) (t : Taeter) : Wertung :=
  if !bewilligungspflichtig || mitBewilligung then .nein
  else match t with
  | .eigentuemer => .ja
  | .dritter w => w

/-- Ausgewiesen (entfaltet die Definition): Die Vorschreibung trifft den Eigentümer auch für eigenes Handeln; wird die Frage von Wissen und Willen nicht
    geklärt, bleibt sie `offen`. -/
theorem dritter_wissen_offen :
    vorzuschreiben true false (.dritter .offen) = .offen ∧ vorzuschreiben true false (.dritter .nein) = .nein ∧
    vorzuschreiben true false (.dritter .ja) = .ja ∧ vorzuschreiben true false .eigentuemer = .ja ∧
    vorzuschreiben false false .eigentuemer = .nein ∧ vorzuschreiben true true .eigentuemer = .nein := by
  decide

/-- Was nachträglich vorzuschreiben ist. -/
inductive Nachtrag where
  /-- Eine Ersatzpflanzung. -/
  | ersatzpflanzung
  /-- Die Ausgleichsabgabe. -/
  | abgabe
  /-- Steht nicht fest. -/
  | offen
  /-- Nicht belegt (vor 2014). -/
  | nichtBelegt
  deriving DecidableEq, Repr

/-- § 14 Abs 1 mit § 6 Abs 3 und VwGH 0561/76: Die Behörde prüft selbst, ob eine Ersatzpflanzung möglich wäre; ist auf keiner
    Stufe Platz, tritt die Ausgleichsabgabe an ihre Stelle. Gerechnet je einzelnem Ersatzbaum wie `vorrang`. -/
def nachtrag (stichtag : Datum) (grundflaeche umkreis bezirk : Wertung) : Nachtrag :=
  match vorrang stichtag grundflaeche umkreis bezirk with
  | .grundflaeche | .umkreis | .bezirk => .ersatzpflanzung
  | .keiner => .abgabe
  | .offen => .offen
  | .nichtBelegt => .nichtBelegt

/-- Befund: Ohne möglichen Standort bleibt die Abgabe; mit Platz im Bezirk ist heute zu pflanzen, vor 2024 nicht. -/
theorem nachtrag_faelle :
    nachtrag ⟨2026, 6, 1⟩ .nein .nein .ja = .ersatzpflanzung ∧ nachtrag ⟨2023, 6, 1⟩ .nein .nein .ja = .abgabe ∧
    nachtrag ⟨2026, 6, 1⟩ .nein .nein .nein = .abgabe ∧ nachtrag ⟨2026, 6, 1⟩ .offen .nein .nein = .offen ∧
    nachtrag ⟨2012, 6, 1⟩ .ja .ja .ja = .nichtBelegt := by
  decide

/-- Befund: Zwei Bäume, von denen nur einer gepflanzt werden kann: für ihn die Pflanzung, für den anderen die Abgabe. -/
theorem nachtrag_je_baum :
    [Wertung.ja, Wertung.nein].map (fun g => nachtrag ⟨2026, 6, 1⟩ g .nein .nein) = [.ersatzpflanzung, .abgabe] := by
  decide

/-- Vorschreibung nach dem Entfernen wegen Pflanzenschutzrechts oder invasiver Arten (§ 14 Abs 3). -/
inductive Pflanzenschutzfolge where
  /-- 1:1 Ersatzpflanzung oder Ausgleichsabgabe; der Magistrat kann von der Ersatzpflanzung Abstand nehmen. -/
  | einsZuEins (baeume : Nat)
  /-- Vor dem 15. 1. 2024 gab es § 14 Abs 3 nicht. Für invasive Arten war damals eine Bewilligung nötig; ohne sie galt
      § 14 Abs 1 (`nachtrag`). -/
  | nichtGeregelt
  /-- Vor 2014: nicht belegt. -/
  | nichtBelegt
  deriving DecidableEq, Repr

/-- § 14 Abs 3 für `entfernt` Bäume. -/
def nachPflanzenschutz (stichtag : Datum) (entfernt : Nat) : Pflanzenschutzfolge :=
  if Datum.lt stichtag belegtAb then .nichtBelegt
  else if Datum.lt stichtag neufassung then .nichtGeregelt else .einsZuEins entfernt

/-- Befund: Bei Pflanzenschutz-Entfernungen ist seit dem 15. 1. 2024 Baum für Baum Ersatz oder Abgabe vorzuschreiben. -/
theorem baum_nachpflanzen_pflanzenschutz_faelle :
    nachPflanzenschutz ⟨2024, 1, 15⟩ 3 = .einsZuEins 3 ∧ nachPflanzenschutz ⟨2024, 1, 14⟩ 3 = .nichtGeregelt ∧
    nachPflanzenschutz ⟨2014, 1, 1⟩ 3 = .nichtGeregelt ∧ nachPflanzenschutz ⟨2013, 12, 31⟩ 3 = .nichtBelegt := by
  decide

end AustrianLawLean.WrBaumSchG.Ersatz
