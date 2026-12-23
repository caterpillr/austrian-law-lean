import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.WrVG.Geltung

/-!
# Wiener Veranstaltungsgesetz 2020: Sperrzeiten (§ 24) und Strafrahmen (§ 43)

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Veranstaltungsgesetz 2020
(Wr. VG, Gesetzesnummer 20000607): § 24 (`LWI40017604`, ab 1. Juli 2025), § 43 (`LWI40017621`, ab 1. Juli 2026),
§ 35 Abs 4 (`LWI40014328`). Geltungsbeginn siehe `WrVG.Geltung`: Die Sperrzeit wird erst ab dem 1. Juli 2025 gerechnet (Silvester im
Freien früher bis 1 Uhr), die Strafrahmen ab dem 1. Dezember 2020. Auf Straßenkunst ist § 24 nicht anzuwenden (§ 35 Abs 4).

Zitate:
* **§ 24 Abs 1 Wr. VG:** „Veranstaltungen dürfen nicht vor 6 Uhr beginnen und müssen im Freien oder in Zelten um 22 Uhr und in
  Räumlichkeiten um 2 Uhr beendet sein (Sperrzeiten).“
* **§ 24 Abs 2 Wr. VG:** „Für Veranstaltungen in Räumlichkeiten ist abweichend von Abs. 1 folgende Sperrzeit einzuhalten: 1.
  Veranstaltungen, die in gewerblichen Betriebsanlagen zur Ausübung des Gastgewerbes stattfinden, mit der für diesen Betrieb jeweils
  gesetzlich oder bescheidmäßig festgesetzten Sperrzeit; 2. Veranstaltungen, die in einem Buschenschankbetrieb stattfinden, mit dem für
  diese Betriebe verordneten Ende der Ausschankzeit (täglich 24 Uhr, am 24.12. 14 Uhr und am 31.12. ohne Sperrzeit); 3. Betrieb von
  Unterhaltungsspielapparaten an den Wochentagen Montag bis Freitag um 3 Uhr und Samstag, Sonntag und Feiertag um 4 Uhr in einem
  Gewerbebetrieb oder einem anderen befugten Betrieb, für die gesetzlich keine bestimmten Öffnungszeiten festgesetzt sind, oder in
  einem Volksbelustigungsort (§ 36); 4. in der Nacht von Silvester auf Neujahr entfällt die Sperrzeit.“
* **§ 24 Abs 3 Wr. VG:** „Für Veranstaltungen im Freien ist abweichend von Abs. 1 folgende Sperrzeit einzuhalten: 1. Veranstaltungen,
  die in gewerblichen Betriebsanlagen zur Ausübung des Gastgewerbes stattfinden, mit der für diesen Betrieb jeweils gesetzlich oder
  bescheidmäßig festgesetzten Sperrzeit; 2. Musikalische Darbietungen in traditioneller Art durch anwesende Musikerinnen und Musiker,
  die im Rahmen von Buschenschank- oder Gastgewerbebetrieben in einem Heurigengebiet stattfinden (§ 4 Abs. 4 Wiener
  Buschenschankgesetz, LGBl. für Wien Nr. 4/1976, in der geltenden Fassung), um 23 Uhr, an Freitagen und Samstagen um 23 Uhr 30; 3.
  Veranstaltungen in Volksbelustigungsorten (§ 36) um 1 Uhr; 4. in der Nacht von Silvester auf Neujahr um 2 Uhr.“
* **§ 43 Abs 1 bis 4 Wr. VG (Strafdrohungen; Abs 1 Z 8 lautet „eine verbotene Veranstaltung gemäß § 42 Z 1 bis Z 4 durchführt oder für diese wirbt“):** „(1) Eine Verwaltungsübertretung begeht und ist mit Geldstrafe bis zu 12 000 Euro, im
  Nichteinbringungsfall mit Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen, wer als Veranstalterin bzw. Veranstalter 1. eine
  durch die Behörde untersagte Veranstaltung durchführt; 2. den behördlich bewilligten oder nach § 22 Abs. 3 gesetzlich zulässigen
  Fassungsraum einer Veranstaltungsstätte überschreitet; 3. die behördlich bewilligten oder in § 23 vorgesehenen Lärmgrenzwerte
  überschreitet; […] (2) Eine Verwaltungsübertretung begeht und ist mit Geldstrafe bis zu 8 000 Euro, im Nichteinbringungsfall mit
  Ersatzfreiheitsstrafe bis zu vier Wochen zu bestrafen, wer 1. es entgegen der Verpflichtung gemäß § 7 Abs. 1 unterlässt, eine
  veranstaltungsrechtliche Geschäftsführerin bzw. einen veranstaltungsrechtlichen Geschäftsführer zu bestellen; […] 6. als
  Veranstalterin bzw. Veranstalter eine anmeldepflichtige Veranstaltung ohne die erforderliche rechtswirksame Anmeldung nach § 16
  durchführt; […] 14. als Veranstalterin bzw. Veranstalter die gemäß § 24 gesetzlich oder behördlich festgelegte Sperrzeit nicht einhält;
  […] (3) Eine Verwaltungsübertretung begeht und ist mit Geldstrafe bis zu 4 000 Euro, im Nichteinbringungsfall mit Ersatzfreiheitsstrafe
  bis zu zwei Wochen zu bestrafen, wer 1. als Veranstalterin bzw. Veranstalter eine Veranstaltung gemäß § 5 Z 1 oder Z 4 ohne
  entsprechende Anzeige an die Behörde durchführt; […] 5. als Veranstalterin bzw. Veranstalter eine anmeldepflichtige Veranstaltung ohne
  die erforderliche rechtswirksame Anmeldung nach § 17 durchführt; […] 7. als Veranstalterin bzw. Veranstalter nicht dafür Sorge trägt,
  dass in den für Besucherinnen bzw. Besucher zugänglichen Räumlichkeiten von Veranstaltungsstätten nicht geraucht wird; […] (4) Eine
  Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 400 Euro, im Nichteinbringungsfall mit Ersatzfreiheitsstrafe bis zu
  einem Tag und 12 Stunden zu bestrafen, wer 1. entgegen § 22 Abs. 6 in den für Besucherinnen bzw. Besucher zugänglichen Räumlichkeiten
  von Veranstaltungsstätten raucht;“
* **§ 43 Abs 8 Wr. VG:** „Für Verwaltungsübertretungen nach Abs. 1 Z 8 beträgt die Mindeststrafe 1 200 €.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Wien, CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "Wr VeranstaltungsG 2020" --gericht Vwgh --text` (6 Rechtssätze, alle gelesen). Zu § 24 und
den Strafdrohungen enthält keiner einen Rechtssatz. Zum Verschulden bei der Übertretung der §§ 17 und 18 siehe VwGH Ra 2025/02/0144
(`ECLI:AT:VWGH:2025:RA2025020144.L01`, Ungehorsamsdelikt, Wortlaut in `WrVG.Verfahren`); das Modell rechnet keine Schuld.

## Befunde

* **Anmeldung:** Ohne Anmeldung nach § 16 (volles Verfahren) bis 8 000 Euro, ohne Anmeldung nach § 17 bis 4 000 Euro.
* **Rauchen:** als Gast höchstens 400 Euro, als Veranstalter, der nicht für das Rauchverbot sorgt, höchstens 4 000 Euro.
* **Sperrzeit ohne Sonderfall:** im Freien (und im Zelt) 22 Uhr, in Räumen 2 Uhr (`sperrzeit_ohne_sonderfall`, `grenze_sperrzeit`).
* **Spielapparate nach Mitternacht:** Die Sperrstunde 3 oder 4 Uhr liegt am Tag nach dem Beginn, und § 24 Abs 2 Z 3 sagt nicht, welcher
  Wochentag zählt. Stimmen beide Lesarten nicht überein (Nacht auf Samstag, Nacht auf Montag), ist ein Ende zwischen 3 und 4 Uhr offen
  (`freitagnacht_offen`, ausgewiesen).
* **Mehrere Ziffern:** Treffen mehrere Ziffern des § 24 Abs 2 oder 3 zu, gibt das Modell `konflikt`, zum Beispiel bei
  Silvester im Volksbelustigungsort (`konflikt_mehrere_ziffern`). Ausnahme: Buschenschank in der Silvesternacht hat keine Sperrzeit
  (`beispiel_sperrzeit_sonderfaelle`).

## Nicht modelliert

* **Altbestand (§ 47 Abs 9 Wr. VG; gelesen in der Gesamtfassung vom 20. 12. 2026):** Bis zu einer Verordnung nach § 36 Abs 1 gelten die in § 6
  Abs 2 Z 1 und 2 des Wiener Veranstaltungsgesetzes, LGBl. Nr. 12/1971 idF LGBl. Nr. 44/2019, genannten Gebiete als Volksbelustigungsorte.
  Ob ein Ort dazugehört, ist Eingabe; ob eine Verordnung nach § 36 Abs 1 erlassen ist, ist nicht geprüft.
* **Zelte:** § 24 Abs 1 nennt „im Freien oder in Zelten“, Abs 3 nur „im Freien“. Ob die Abweichungen des Abs 3 für Zelte gelten, ist
  offen (`zelt_offen`).
* **Lesart (Sperrzeit um Mitternacht):** ‚Um 24 Uhr‘ wird als 0:00 Uhr gelesen; ein Ende gilt als eingehalten, wenn es, vom Tagesbeginn
  6 Uhr gezählt (keine Veranstaltung beginnt vor 6 Uhr), nicht nach der Sperrzeit liegt (`Ende.eingehalten`; **vorausgesetzt**, das Ende liegt vor
  6 Uhr des auf den Beginn folgenden Tages: eingegeben wird nur die Uhrzeit, ein späteres Ende beantwortet das Modell nicht); der Zeitpunkt 6:00 Uhr selbst
  zählt dabei als 24 Stunden nach Beginn des Tages.
* **Lesart (Tag der Sperrzeit):** § 24 Abs 2 Z 3 und Abs 3 Z 2 knüpfen an Wochentage. Für Spielapparate führt das Modell beide Lesarten
  (Tag des Beginns, Kalendertag der Sperrstunde). Die Heurigenmusik endet vor Mitternacht, dort fallen beide Tage zusammen.
* **Lesart (mehrere Ziffern):** Treffen mehrere Ziffern des § 24 Abs 2 oder 3 zu (zum Beispiel Silvesternacht und Volksbelustigungsort),
  sagt das Gesetz nicht, welche vorgeht; das Modell gibt `konflikt` zurück, statt eine Ziffer zu wählen (außer bei
  Buschenschank in der Silvesternacht: keine Sperrzeit). Die Sperrzeit des Gastgewerbes und die
  der Buschenschank sind nur durch Verweis (`nachBetriebsbescheid`, Ausschankende) modelliert; ihr Zahlenwert steht anderswo.
* Abweichende Sperrzeiten der Behörde (Abs 4 und 5), Tage vor dem 6-Uhr-Beginn für Spezialfälle, die Verfallsstrafen (§ 43 Abs 9),
  Freiheitsstrafe und gerichtliche Strafbarkeit beim Hütchenspiel (Abs 6 und 7), die Verantwortlichkeit der Geschäftsführerin und des
  Geschäftsführers (Abs 11), die übrigen Ziffern des § 43 und alle Tatbestände einzeln; der Inhalt der verbotenen Veranstaltungen des § 42.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 43 Wr. VG | `sperrzeit`, `freitagnacht_offen`, `hoechststrafe`

namespace AustrianLawLean.WrVG.Betrieb

open Grundlagen

/-! ## Sperrzeit (§ 24) -/

/-- Wo findet die Veranstaltung statt (§ 24 Abs 1)? -/
inductive Ort where
  /-- im Freien -/
  | freies
  /-- in Zelten: § 24 Abs 1 nennt sie, Abs 3 (Abweichungen) nur Veranstaltungen „im Freien“ -/
  | zelt
  /-- in Räumlichkeiten -/
  | raeume
  deriving DecidableEq, Repr

/-- Die Sonderfälle, die § 24 Abs 2 und 3 nennen; jeder ist eine Tatsache. -/
structure Sonderfaelle where
  /-- Abs 2 Z 1 und Abs 3 Z 1: Veranstaltung in einer gewerblichen Betriebsanlage zur Ausübung des Gastgewerbes. -/
  gastgewerbe : Bool
  /-- Abs 2 Z 2: in einem Buschenschankbetrieb (in Räumlichkeiten). -/
  buschenschank : Bool
  /-- Abs 2 Z 3: Betrieb von Unterhaltungsspielapparaten (in Räumlichkeiten, ohne gesetzliche Öffnungszeiten, oder im Volksbelustigungsort). -/
  spielapparate : Bool
  /-- Abs 3 Z 2: musikalische Darbietung in traditioneller Art im Heurigengebiet (im Freien). -/
  heurigenmusik : Bool
  /-- Abs 3 Z 3: Veranstaltung in einem Volksbelustigungsort (im Freien). -/
  volksbelustigungsort : Bool
  /-- Abs 2 Z 4 und Abs 3 Z 4: Nacht von Silvester auf Neujahr. -/
  silvesternacht : Bool
  /-- § 35 Abs 4: Straßenkunstveranstaltung; § 24 ist nicht anzuwenden, die Zeiten regelt die Verordnung nach § 35 Abs 1. -/
  strassenkunst : Bool
  deriving DecidableEq, Repr

/-- Eigenschaften eines Kalendertags, des Tags des Beginns oder des folgenden Tags, auf den die Sperrstunde nach Mitternacht fällt. Die
    Eigenschaften sind unabhängig voneinander: Der 24. 12. oder ein Feiertag kann auch auf einen Freitag oder Samstag fallen. -/
structure Tagesart where
  /-- Freitag (Abs 3 Z 2: „an Freitagen und Samstagen“) -/
  freitag : Bool
  /-- Samstag (Abs 2 Z 3, Abs 3 Z 2) -/
  samstag : Bool
  /-- Sonntag oder Feiertag (Abs 2 Z 3) -/
  sonntagOderFeiertag : Bool
  /-- 24. Dezember (Abs 2 Z 2) -/
  heiligerAbend : Bool
  deriving DecidableEq, Repr

namespace Tagesart
/-- Montag bis Donnerstag, kein Feiertag, nicht der 24. 12. -/
def werktag : Tagesart := ⟨false, false, false, false⟩
/-- ein gewöhnlicher Freitag -/
def freitag' : Tagesart := ⟨true, false, false, false⟩
/-- ein gewöhnlicher Samstag -/
def samstag' : Tagesart := ⟨false, true, false, false⟩
/-- ein Sonntag oder Feiertag -/
def feiertagOderSonntag : Tagesart := ⟨false, false, true, false⟩
/-- der 24. Dezember an einem Montag bis Donnerstag -/
def heiligerAbendWerktag : Tagesart := ⟨false, false, false, true⟩
end Tagesart

/-- Die einzuhaltende Sperrzeit. -/
inductive Ende where
  /-- Die Veranstaltung muss zu dieser Uhrzeit beendet sein. -/
  | um (u : Uhrzeit)
  /-- Zwei Lesarten des maßgeblichen Wochentags: bis `frueh` eingehalten, nach `spaet` nicht, dazwischen offen. -/
  | zwischen (frueh spaet : Uhrzeit)
  /-- keine Sperrzeit (Abs 2 Z 2 am 31. 12., Z 4) -/
  | keine
  /-- die für den Betrieb gesetzlich oder bescheidmäßig festgesetzte Sperrzeit (Abs 2 Z 1, Abs 3 Z 1); ihr Wert steht nicht im Wr. VG -/
  | nachBetriebsbescheid
  /-- mehrere Ziffern treffen zu; das Gesetz sagt nicht, welche vorgeht (Lesart, siehe Dateikopf) -/
  | konflikt
  /-- Straßenkunst: Die Zeiten stehen in der Verordnung nach § 35 Abs 1, nicht in § 24. -/
  | nachVerordnung
  deriving DecidableEq, Repr

/-- Anzahl der zutreffenden Sonderfälle für den Ort. In Räumen zählt die Silvesternacht neben der Buschenschank nicht doppelt, denn
    Abs 2 Z 2 sagt für den 31. 12. selbst „ohne Sperrzeit“. -/
def Sonderfaelle.anzahl (o : Ort) (s : Sonderfaelle) : Nat :=
  match o with
  | .raeume => (if s.gastgewerbe then 1 else 0) + (if s.buschenschank then 1 else 0) + (if s.spielapparate then 1 else 0) +
      (if s.silvesternacht && !s.buschenschank then 1 else 0)
  | .freies | .zelt => (if s.gastgewerbe then 1 else 0) + (if s.heurigenmusik then 1 else 0) +
      (if s.volksbelustigungsort then 1 else 0) + (if s.silvesternacht then 1 else 0)

/-- **§ 24 Abs 2 Z 3:** Die Sperrstunde für Spielapparate, wenn der Tag `t` zählt: 3 Uhr Montag bis Freitag, 4 Uhr Samstag, Sonntag und
    Feiertag. -/
def spielapparateStunde (t : Tagesart) : Nat := if t.samstag || t.sonntagOderFeiertag then 4 else 3

/-- **§ 24 Abs 1 bis 3:** Die Sperrzeit für den Ort `o` bei Beginn am Tag `t`, `folge` der nächste Kalendertag (nur für Spielapparate
    von Bedeutung): ohne Sonderfall 22 Uhr (im Freien) oder 2 Uhr (in Räumen); mit genau
    einem Sonderfall dessen Regel; mit mehreren `konflikt`. -/
def sperrzeitGenannt (o : Ort) (s : Sonderfaelle) (t folge : Tagesart) : Ende :=
  if 2 ≤ Sonderfaelle.anzahl o s then .konflikt
  else match o with
    | .raeume =>
      if s.gastgewerbe then .nachBetriebsbescheid
      else if s.buschenschank then
        (if s.silvesternacht then .keine
         else if t.heiligerAbend then .um (Uhrzeit.um 14 0) else .um (Uhrzeit.um 0 0))
      else if s.spielapparate then
        (if spielapparateStunde t = spielapparateStunde folge then .um (if spielapparateStunde t = 4 then Uhrzeit.um 4 0 else Uhrzeit.um 3 0)
         else .zwischen (Uhrzeit.um 3 0) (Uhrzeit.um 4 0))
      else if s.silvesternacht then .keine
      else .um (Uhrzeit.um 2 0)
    | .freies | .zelt =>
      if s.gastgewerbe then .nachBetriebsbescheid
      else if s.heurigenmusik then
        (if t.freitag || t.samstag then .um (Uhrzeit.um 23 30) else .um (Uhrzeit.um 23 0))
      else if s.volksbelustigungsort then .um (Uhrzeit.um 1 0)
      else if s.silvesternacht then .um (Uhrzeit.um 2 0)
      else .um (Uhrzeit.um 22 0)

/-- **§ 24 Abs 1 bis 3:** Die Sperrzeit. Für Zelte gilt nach Abs 1 22 Uhr; träfe im Freien eine Abweichung des Abs 3 zu, ist offen,
    ob sie auch im Zelt gilt (Abs 3 nennt nur Veranstaltungen „im Freien“): zwischen 22 Uhr und der Zeit des Abs 3, bei nicht
    bezifferter Zeit `konflikt`. -/
def sperrzeitRegel (o : Ort) (s : Sonderfaelle) (t folge : Tagesart) : Ende :=
  if s.strassenkunst then .nachVerordnung else
  match o with
  | .zelt =>
    match sperrzeitGenannt .freies s t folge with
    | .um u => if u = Uhrzeit.um 22 0 then .um u else .zwischen (Uhrzeit.um 22 0) u
    | _ => .konflikt
  | o => sperrzeitGenannt o s t folge

/-- **§ 24 Abs 1 bis 3, § 35 Abs 4:** Die Sperrzeit für eine Veranstaltung am Tag `am`; vor dem 1. Juli 2025 keine Antwort. -/
def sperrzeit (am : Grundlagen.Datum) (o : Ort) (s : Sonderfaelle) (t folge : Tagesart) : Option Ende :=
  if Geltung.seit2025 am then some (sperrzeitRegel o s t folge) else none

/-- Minuten seit Tagesbeginn 6 Uhr (keine Veranstaltung beginnt vor 6 Uhr); der Zeitpunkt 6:00 Uhr selbst zählt als 24 Stunden danach. -/
def minutenSeitSechs (u : Uhrzeit) : Nat :=
  if (u.minute + 1440 - 360) % 1440 = 0 then 1440 else (u.minute + 1440 - 360) % 1440

/-- **§ 24 Abs 1:** Zulässiger Beginn: nicht vor 6 Uhr. -/
def beginnZulaessig (u : Uhrzeit) : Bool := decide (360 ≤ u.minute)

/-- **Satz-Definition:** Das Ende `ende` der Veranstaltung hält die Sperrzeit ein: Bei einer festen Uhrzeit liegt es (vom Tagesbeginn 6 Uhr
    gezählt) nicht nach ihr; ohne Sperrzeit immer. Vorausgesetzt ist, dass `tatsaechlich` vor 6 Uhr des auf den Beginn
    folgenden Tages liegt (nur die Uhrzeit wird eingegeben: Ein Ende am Folgetag um 7 Uhr ist hier nicht darstellbar); bei `nachBetriebsbescheid` und `konflikt`, und zwischen den beiden Uhrzeiten von `zwischen`, steht es nicht fest (`none`). -/
def Ende.eingehalten (e : Ende) (tatsaechlich : Uhrzeit) : Option Bool :=
  match e with
  | .um u => some (decide (minutenSeitSechs tatsaechlich ≤ minutenSeitSechs u))
  | .zwischen f s =>
    if minutenSeitSechs tatsaechlich ≤ minutenSeitSechs f then some true
    else if minutenSeitSechs s < minutenSeitSechs tatsaechlich then some false else none
  | .keine => some true
  | .nachBetriebsbescheid => none
  | .konflikt => none
  | .nachVerordnung => none

/-! ## Strafrahmen (§ 43) -/

/-- Ausgewählte Übertretungen des § 43 Wr. VG. -/
inductive Verstoss where
  /-- Abs 1 Z 1: eine durch die Behörde untersagte Veranstaltung durchführen -/
  | untersagteVeranstaltung
  /-- Abs 1 Z 2: Fassungsraum überschreiten -/
  | fassungsraumUeberschritten
  /-- Abs 1 Z 3: Lärmgrenzwerte überschreiten -/
  | laermgrenzwertUeberschritten
  /-- Abs 1 Z 8: verbotene Veranstaltung nach § 42 Z 1 bis 4 durchführen oder dafür werben -/
  | verboteneVeranstaltung
  /-- Abs 2 Z 1: keine veranstaltungsrechtliche Geschäftsführerin oder keinen Geschäftsführer bestellt -/
  | geschaeftsfuehrerNichtBestellt
  /-- Abs 2 Z 6: anmeldepflichtige Veranstaltung ohne Anmeldung nach § 16 -/
  | ohneAnmeldungVoll
  /-- Abs 2 Z 14: Sperrzeit nicht eingehalten -/
  | sperrzeitMissachtet
  /-- Abs 3 Z 1: Veranstaltung nach § 5 Z 1 oder Z 4 ohne Anzeige -/
  | ohneAnzeige
  /-- Abs 3 Z 5: anmeldepflichtige Veranstaltung ohne Anmeldung nach § 17 -/
  | ohneAnmeldungVereinfacht
  /-- Abs 3 Z 7: als Veranstalter nicht für das Rauchverbot gesorgt -/
  | rauchverbotNichtDurchgesetzt
  /-- Abs 4 Z 1: als Besucher in den zugänglichen Räumlichkeiten geraucht -/
  | besucherRaucht
  deriving DecidableEq, Repr

/-- Der Strafrahmen: Höchstmaß der Geldstrafe in Euro und der Ersatzfreiheitsstrafe in Stunden (eine Woche sind 168 Stunden). -/
structure Strafrahmen where
  /-- Geldstrafe bis zu so viel Euro -/
  geldstrafeEuro : Nat
  /-- Ersatzfreiheitsstrafe bis zu so vielen Stunden -/
  ersatzfreiheitsstrafeStunden : Nat
  deriving DecidableEq, Repr

/-- **§ 43 Abs 1 bis 4:** Der Strafrahmen der Übertretung: 12 000 Euro und sechs Wochen (1 008 Stunden), 8 000 Euro und vier Wochen
    (672 Stunden), 4 000 Euro und zwei Wochen (336 Stunden) oder 400 Euro und ein Tag und 12 Stunden (36 Stunden). -/
def strafrahmenRegel : Verstoss → Strafrahmen
  | .untersagteVeranstaltung | .fassungsraumUeberschritten | .laermgrenzwertUeberschritten | .verboteneVeranstaltung => ⟨12000, 1008⟩
  | .geschaeftsfuehrerNichtBestellt | .ohneAnmeldungVoll | .sperrzeitMissachtet => ⟨8000, 672⟩
  | .ohneAnzeige | .ohneAnmeldungVereinfacht | .rauchverbotNichtDurchgesetzt => ⟨4000, 336⟩
  | .besucherRaucht => ⟨400, 36⟩

/-- **§ 43 Abs 8:** Mindeststrafe in Euro, soweit das Gesetz eine nennt (nur für Abs 1 Z 8: 1 200 Euro). -/
def mindeststrafeRegel : Verstoss → Option Nat
  | .verboteneVeranstaltung => some 1200
  | _ => none

/-- **§ 43 Abs 1 bis 4:** Der Strafrahmen für eine Übertretung am Tag `am`; vor dem 1. Dezember 2020 keiner. -/
def hoechststrafe (am : Grundlagen.Datum) (v : Verstoss) : Option Strafrahmen :=
  if Geltung.seit2020 am then some (strafrahmenRegel v) else none

/-! ## Sätze -/

/-- Ausgewiesen (Vergleich eingetragener Zahlen, Abs 2 Z 6 gegen Abs 3 Z 5). -/
theorem ohne_anmeldung_17_milder_als_16 :
    (strafrahmenRegel .ohneAnmeldungVereinfacht).geldstrafeEuro < (strafrahmenRegel .ohneAnmeldungVoll).geldstrafeEuro ∧
    (strafrahmenRegel .ohneAnmeldungVereinfacht).ersatzfreiheitsstrafeStunden < (strafrahmenRegel .ohneAnmeldungVoll).ersatzfreiheitsstrafeStunden := by
  decide

/-- Ausgewiesen (Eigenschaft der Zahlenreihe, Abs 1 bis 3): In den drei oberen Stufen ist die Ersatzfreiheitsstrafe in Wochen (je 168
    Stunden) ein Zweitausendstel der Geldstrafe in Euro. -/
theorem ersatzfreiheitsstrafe_proportional (v : Verstoss) (h : v ≠ .besucherRaucht) :
    (strafrahmenRegel v).ersatzfreiheitsstrafeStunden * 2000 = (strafrahmenRegel v).geldstrafeEuro * 168 := by
  cases v <;> simp_all [strafrahmenRegel]

/-- Ausgewiesen (Vergleich eingetragener Zahlen, Rauchen). -/
theorem rauchen_gast_und_veranstalter :
    (strafrahmenRegel .besucherRaucht).geldstrafeEuro = 400 ∧ (strafrahmenRegel .rauchverbotNichtDurchgesetzt).geldstrafeEuro = 4000 ∧
    (strafrahmenRegel .besucherRaucht).geldstrafeEuro < (strafrahmenRegel .rauchverbotNichtDurchgesetzt).geldstrafeEuro := by
  decide

/-- Ausgewiesen (Abs 8): Die einzige Mindeststrafe liegt unter der Höchststrafe. -/
theorem mindeststrafe_unter_hoechststrafe_wrvg (v : Verstoss) (m : Nat) (h : mindeststrafeRegel v = some m) :
    m < (strafrahmenRegel v).geldstrafeEuro ∧ v = .verboteneVeranstaltung := by
  cases v <;> simp_all [mindeststrafeRegel, strafrahmenRegel] <;> omega

/-- **Satz (§ 24 Abs 1):** Ohne Sonderfall ist die Sperrzeit im Freien um 22 Uhr, in Räumen um 2 Uhr, an jedem Tag. -/
theorem sperrzeit_ohne_sonderfall (t folge : Tagesart) (s : Sonderfaelle) (h0 : s.strassenkunst = false) (h1 : s.gastgewerbe = false) (h2 : s.buschenschank = false)
    (h3 : s.spielapparate = false) (h4 : s.heurigenmusik = false) (h5 : s.volksbelustigungsort = false)
    (h6 : s.silvesternacht = false) :
    sperrzeitRegel .freies s t folge = .um (Uhrzeit.um 22 0) ∧ sperrzeitRegel .raeume s t folge = .um (Uhrzeit.um 2 0) := by
  simp [sperrzeitRegel, sperrzeitGenannt, Sonderfaelle.anzahl, h0, h1, h2, h3, h4, h5, h6]

/-! ## Grenzen beidseitig -/

/-- Ein Sonderfallmuster ohne jeden Sonderfall (Vorlage für Beispiele). -/
def ohneSonderfall : Sonderfaelle := ⟨false, false, false, false, false, false, false⟩

/-- § 24 Abs 1: Im Freien ist 22:00 Uhr noch rechtzeitig, 22:01 nicht; in Räumen 2:00 Uhr rechtzeitig, 2:01 nicht; ein Beginn um 5:59 ist
    unzulässig, um 6:00 zulässig. -/
theorem grenze_sperrzeit :
    (sperrzeitRegel .freies ohneSonderfall Tagesart.werktag Tagesart.werktag).eingehalten (Uhrzeit.um 22 0) = some true ∧
    (sperrzeitRegel .freies ohneSonderfall Tagesart.werktag Tagesart.werktag).eingehalten (Uhrzeit.um 22 1) = some false ∧
    (sperrzeitRegel .raeume ohneSonderfall Tagesart.werktag Tagesart.werktag).eingehalten (Uhrzeit.um 2 0) = some true ∧
    (sperrzeitRegel .raeume ohneSonderfall Tagesart.werktag Tagesart.werktag).eingehalten (Uhrzeit.um 2 1) = some false ∧
    (sperrzeitRegel .raeume ohneSonderfall Tagesart.werktag Tagesart.werktag).eingehalten (Uhrzeit.um 6 0) = some false ∧
    (sperrzeitRegel .raeume ohneSonderfall Tagesart.werktag Tagesart.werktag).eingehalten (Uhrzeit.um 23 59) = some true ∧
    beginnZulaessig (Uhrzeit.um 5 59) = false ∧ beginnZulaessig (Uhrzeit.um 6 0) = true := by decide

/-- § 24 Abs 2 Z 3 und Abs 3 Z 2: Spielapparate werktags bis 3 Uhr, am Wochenende bis 4 Uhr; Heurigenmusik bis 23 Uhr, am Freitag und
    Samstag bis 23:30 Uhr. -/
theorem grenze_sonderfaelle :
    sperrzeitRegel .raeume { ohneSonderfall with spielapparate := true } Tagesart.werktag Tagesart.werktag = .um (Uhrzeit.um 3 0) ∧
    sperrzeitRegel .raeume { ohneSonderfall with spielapparate := true } .feiertagOderSonntag .feiertagOderSonntag = .um (Uhrzeit.um 4 0) ∧
    sperrzeitRegel .freies { ohneSonderfall with heurigenmusik := true } Tagesart.werktag Tagesart.werktag = .um (Uhrzeit.um 23 0) ∧
    sperrzeitRegel .freies { ohneSonderfall with heurigenmusik := true } Tagesart.freitag' Tagesart.freitag' = .um (Uhrzeit.um 23 30) ∧
    sperrzeitRegel .freies { ohneSonderfall with heurigenmusik := true } Tagesart.samstag' Tagesart.samstag' = .um (Uhrzeit.um 23 30) := by decide

/-- **Satz (Lesarten des Wochentags):** Spielapparate, Beginn am Freitag: Um 3:00 Uhr ist das Ende rechtzeitig, um 4:01 Uhr verspätet,
    um 3:30 Uhr offen. Beginn am Samstag (folgender Tag Sonntag): 4 Uhr. Beginn an einem Sonntag vor einem Werktag: wieder offen. -/
theorem freitagnacht_offen :
    let s := { ohneSonderfall with spielapparate := true }
    sperrzeitRegel .raeume s .freitag' .samstag' = .zwischen (Uhrzeit.um 3 0) (Uhrzeit.um 4 0) ∧
    (sperrzeitRegel .raeume s .freitag' .samstag').eingehalten (Uhrzeit.um 3 0) = some true ∧
    (sperrzeitRegel .raeume s .freitag' .samstag').eingehalten (Uhrzeit.um 3 30) = none ∧
    (sperrzeitRegel .raeume s .freitag' .samstag').eingehalten (Uhrzeit.um 4 1) = some false ∧
    sperrzeitRegel .raeume s .samstag' .feiertagOderSonntag = .um (Uhrzeit.um 4 0) ∧
    sperrzeitRegel .raeume s .feiertagOderSonntag .werktag = .zwischen (Uhrzeit.um 3 0) (Uhrzeit.um 4 0) := by decide

/-- **Satz (Zelte):** Heurigenmusik im Zelt: bis 22 Uhr eingehalten, um 22:30 Uhr offen; im Freien um 22:30 Uhr eingehalten. -/
theorem zelt_offen :
    let s := { ohneSonderfall with heurigenmusik := true }
    sperrzeitRegel .zelt s .werktag .werktag = .zwischen (Uhrzeit.um 22 0) (Uhrzeit.um 23 0) ∧
    (sperrzeitRegel .zelt s .werktag .werktag).eingehalten (Uhrzeit.um 22 30) = none ∧
    (sperrzeitRegel .freies s .werktag .werktag).eingehalten (Uhrzeit.um 22 30) = some true ∧
    sperrzeitRegel .zelt ohneSonderfall .werktag .werktag = .um (Uhrzeit.um 22 0) := by decide

/-! ## Nicht-Leerheit: jeder Ausgang jeder Entscheidung -/

/-- Beispiel (§ 24 Abs 2 Z 2 und 4): Buschenschank bis 24 Uhr, am 24. 12. bis 14 Uhr; Silvesternacht in Räumen: keine Sperrzeit; im Freien
    bis 2 Uhr. -/
theorem beispiel_sperrzeit_sonderfaelle :
    sperrzeitRegel .raeume { ohneSonderfall with buschenschank := true } Tagesart.werktag Tagesart.werktag = .um (Uhrzeit.um 0 0) ∧
    sperrzeitRegel .raeume { ohneSonderfall with buschenschank := true } Tagesart.heiligerAbendWerktag Tagesart.heiligerAbendWerktag = .um (Uhrzeit.um 14 0) ∧
    sperrzeitRegel .raeume { ohneSonderfall with silvesternacht := true } Tagesart.werktag Tagesart.werktag = .keine ∧
    sperrzeitRegel .raeume { ohneSonderfall with buschenschank := true, silvesternacht := true } Tagesart.werktag Tagesart.werktag = .keine ∧
    sperrzeitRegel .freies { ohneSonderfall with silvesternacht := true } Tagesart.werktag Tagesart.werktag = .um (Uhrzeit.um 2 0) ∧
    sperrzeitRegel .freies { ohneSonderfall with volksbelustigungsort := true } Tagesart.werktag Tagesart.werktag = .um (Uhrzeit.um 1 0) ∧
    sperrzeitRegel .raeume { ohneSonderfall with gastgewerbe := true } Tagesart.werktag Tagesart.werktag = .nachBetriebsbescheid := by decide

/-- Beispiel (Tag des Beginns, unabhängige Eigenschaften): Der 24. 12. 2027 ist ein Freitag: Spielapparate (der Folgetag ist ein Feiertag)
    offen zwischen 3 und 4 Uhr, Heurigenmusik bis 23:30 Uhr (Freitag), Buschenschank bis 14 Uhr; ein Feiertag auf einem Freitag mit
    ebenso eingeordnetem Folgetag: Spielapparate bis 4 Uhr. -/
theorem beispiel_heiliger_abend_freitag :
    let hf : Tagesart := ⟨true, false, false, true⟩
    sperrzeitRegel .raeume { ohneSonderfall with spielapparate := true } hf ⟨false, true, true, false⟩ = .zwischen (Uhrzeit.um 3 0) (Uhrzeit.um 4 0) ∧
    sperrzeitRegel .freies { ohneSonderfall with heurigenmusik := true } hf hf = .um (Uhrzeit.um 23 30) ∧
    sperrzeitRegel .raeume { ohneSonderfall with buschenschank := true } hf hf = .um (Uhrzeit.um 14 0) ∧
    sperrzeitRegel .raeume { ohneSonderfall with spielapparate := true } ⟨true, false, true, false⟩ ⟨true, false, true, false⟩ = .um (Uhrzeit.um 4 0) := by decide

/-- Beispiel (Konflikt): Silvesternacht im Volksbelustigungsort im Freien: Z 3 (1 Uhr) und Z 4 (2 Uhr) treffen zu; das Modell entscheidet
    nicht. -/
theorem konflikt_mehrere_ziffern :
    sperrzeitRegel .freies { ohneSonderfall with volksbelustigungsort := true, silvesternacht := true } Tagesart.werktag Tagesart.werktag = .konflikt ∧
    Ende.eingehalten .konflikt (Uhrzeit.um 1 30) = none ∧ Ende.eingehalten .nachBetriebsbescheid (Uhrzeit.um 1 30) = none ∧
    Ende.eingehalten .keine (Uhrzeit.um 5 0) = some true := by decide

/-- Beispiel (§ 43): Die Strafrahmen der vier Stufen und die Mindeststrafe. -/
theorem beispiel_strafrahmen :
    strafrahmenRegel .untersagteVeranstaltung = ⟨12000, 1008⟩ ∧ strafrahmenRegel .ohneAnmeldungVoll = ⟨8000, 672⟩ ∧
    strafrahmenRegel .ohneAnzeige = ⟨4000, 336⟩ ∧ strafrahmenRegel .besucherRaucht = ⟨400, 36⟩ ∧
    mindeststrafeRegel .verboteneVeranstaltung = some 1200 ∧ mindeststrafeRegel .ohneAnzeige = none := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Stichtag und Straßenkunst): Vor dem 1. Juli 2025 keine Sperrzeit aus dem Modell, vor dem 1. Dezember 2020 kein Strafrahmen;
    Straßenkunst richtet sich nach der Verordnung. -/
theorem beispiel_stichtag_betrieb :
    sperrzeit ⟨2025, 6, 30⟩ .freies ohneSonderfall .werktag .werktag = none ∧
    sperrzeit ⟨2025, 7, 1⟩ .freies ohneSonderfall .werktag .werktag = some (.um (Uhrzeit.um 22 0)) ∧
    sperrzeit ⟨2027, 1, 1⟩ .freies { ohneSonderfall with strassenkunst := true } .werktag .werktag = some .nachVerordnung ∧
    hoechststrafe ⟨2020, 11, 30⟩ .ohneAnzeige = none ∧ hoechststrafe ⟨2020, 12, 1⟩ .ohneAnzeige = some ⟨4000, 336⟩ := by decide

/-! ## Die allgemeinen Sätze an Daten -/

example : (strafrahmenRegel .ohneAnzeige).ersatzfreiheitsstrafeStunden * 2000 = (strafrahmenRegel .ohneAnzeige).geldstrafeEuro * 168 :=
  ersatzfreiheitsstrafe_proportional _ (by decide)
example : 1200 < (strafrahmenRegel .verboteneVeranstaltung).geldstrafeEuro :=
  (mindeststrafe_unter_hoechststrafe_wrvg .verboteneVeranstaltung 1200 rfl).1
example : sperrzeitRegel .raeume ohneSonderfall .samstag' .feiertagOderSonntag = .um (Uhrzeit.um 2 0) :=
  (sperrzeit_ohne_sonderfall _ _ ohneSonderfall rfl rfl rfl rfl rfl rfl rfl).2

/-! ## Grenzfälle -/

/-- Zelt: Die Abweichung des Abs 3 richtet sich nach dem Tag des Beginns; bei einer nicht bezifferten Zeit `konflikt`. -/
example : sperrzeitRegel .zelt { ohneSonderfall with heurigenmusik := true } .werktag .freitag' = .zwischen (Uhrzeit.um 22 0) (Uhrzeit.um 23 0) := by
  decide
example : sperrzeitRegel .zelt { ohneSonderfall with gastgewerbe := true } .werktag .werktag = .konflikt := by decide
/-- An der oberen Grenze einer Spanne steht nichts fest; ohne Verordnung ebenso. -/
example : (Ende.zwischen (Uhrzeit.um 3 0) (Uhrzeit.um 4 0)).eingehalten (Uhrzeit.um 4 0) = none := by decide
example : Ende.nachVerordnung.eingehalten (Uhrzeit.um 12 0) = none := by decide
/-- In Räumen zählt der Tag des Beginns, nicht der folgende: Buschenschank am 24. Dezember. -/
example : sperrzeitRegel .raeume { ohneSonderfall with buschenschank := true } .heiligerAbendWerktag .werktag = .um (Uhrzeit.um 14 0) := by
  decide

end AustrianLawLean.WrVG.Betrieb
