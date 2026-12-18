import AustrianLawLean.Grundlagen.Uhrzeit

/-!
# Wiener Veranstaltungsgesetz 2020: Sperrzeiten (§ 24) und Strafrahmen (§ 43)

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Veranstaltungsgesetz 2020
(Wr. VG, Gesetzesnummer 20000607): § 24 (`LWI40017604`, ab 1. Juli 2025), § 43 (`LWI40017621`, ab 1. Juli 2026).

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

* **Die Strafdrohung folgt der Schwere:** Wer ohne Anmeldung nach § 16 (volles Verfahren) veranstaltet, riskiert bis 8 000 Euro, wer ohne
  Anmeldung im vereinfachten Verfahren nach § 17 veranstaltet, bis 4 000 Euro (`ohne_anmeldung_17_milder_als_16`).
* **Ersatzfreiheitsstrafe proportional:** In den drei oberen Stufen (12 000, 8 000, 4 000 Euro) beträgt die Ersatzfreiheitsstrafe in
  Wochen genau ein Zweitausendstel der Geldstrafe in Euro (`ersatzfreiheitsstrafe_proportional`).
* **Rauchen:** Wer als Gast raucht, riskiert höchstens 400 Euro, der Veranstalter, der nicht für das Rauchverbot sorgt, höchstens 4 000 Euro
  (`rauchen_gast_und_veranstalter`).
* **Mindeststrafe:** Für verbotene Veranstaltungen (Abs 1 Z 8) beträgt die Mindeststrafe 1 200 Euro (Abs 8), die Höchststrafe 12 000 Euro;
  die Mindeststrafe liegt unter der Höchststrafe (`mindeststrafe_unter_hoechststrafe`).
* **Sperrzeit:** Im Freien 22 Uhr, in Räumen 2 Uhr; die Grenzen sind beidseitig geprüft (`grenze_sperrzeit`). Bei den Sonderregeln des
  § 24 Abs 2 und 3 liefert das Modell einen Konflikt, wenn mehrere Ziffern gleichzeitig zutreffen (`konflikt_mehrere_ziffern`).

## Nicht modelliert

* **Lesart (Sperrzeit um Mitternacht):** „Um 24 Uhr“ wird als 0:00 Uhr gelesen; ein Ende gilt als eingehalten, wenn es, vom Tagesbeginn
  6 Uhr gezählt (keine Veranstaltung beginnt vor 6 Uhr), nicht nach der Sperrzeit liegt (`Ende.eingehalten`); der Zeitpunkt 6:00 Uhr selbst
  zählt dabei als 24 Stunden nach Beginn des Tages.
* **Lesart (Tag der Sperrzeit):** § 24 Abs 2 Z 3 und Abs 3 Z 2 knüpfen an Wochentage; das Modell nimmt den Tag, an dem die Veranstaltung beginnt (eine Veranstaltung am Freitag bis 3 Uhr morgens gilt als Freitagsveranstaltung); das Gesetz sagt es nicht.
* **Lesart (mehrere Ziffern):** Treffen mehrere Ziffern des § 24 Abs 2 oder 3 zu (zum Beispiel Silvesternacht und Volksbelustigungsort),
  sagt das Gesetz nicht, welche vorgeht; das Modell gibt `konflikt` zurück, statt eine Ziffer zu wählen. Die Sperrzeit des Gastgewerbes und die
  der Buschenschank sind nur durch Verweis (`nachBetriebsbescheid`, Ausschankende) modelliert; ihr Zahlenwert steht anderswo.
* Abweichende Sperrzeiten der Behörde (Abs 4 und 5), Tage vor dem 6-Uhr-Beginn für Spezialfälle, die Verfallsstrafen (§ 43 Abs 9),
  Freiheitsstrafe und gerichtliche Strafbarkeit beim Hütchenspiel (Abs 6 und 7), die Verantwortlichkeit der Geschäftsführerin und des
  Geschäftsführers (Abs 11), die übrigen Ziffern des § 43 und alle Tatbestände einzeln; der Inhalt der verbotenen Veranstaltungen des § 42.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 43 Wr. VG | `sperrzeit`, `hoechststrafe`, `ersatzfreiheitsstrafe_proportional`

namespace AustrianLawLean.WrVG.Betrieb

open Grundlagen

/-! ## Sperrzeit (§ 24) -/

/-- Wo findet die Veranstaltung statt (§ 24 Abs 1)? -/
inductive Ort where
  /-- im Freien oder in Zelten -/
  | freiesOderZelt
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
  deriving DecidableEq, Repr

/-- Der Tag, an dem die Veranstaltung beginnt (Lesart: der Tag des Beginns entscheidet, nicht der des Endes; das Gesetz sagt es nicht). Die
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
  /-- keine Sperrzeit (Abs 2 Z 2 am 31. 12., Z 4) -/
  | keine
  /-- die für den Betrieb gesetzlich oder bescheidmäßig festgesetzte Sperrzeit (Abs 2 Z 1, Abs 3 Z 1); ihr Wert steht nicht im Wr. VG -/
  | nachBetriebsbescheid
  /-- mehrere Ziffern treffen zu; das Gesetz sagt nicht, welche vorgeht (Lesart, siehe Dateikopf) -/
  | konflikt
  deriving DecidableEq, Repr

/-- Anzahl der zutreffenden Sonderfälle für den Ort. In Räumen zählt die Silvesternacht neben der Buschenschank nicht doppelt, denn
    Abs 2 Z 2 sagt für den 31. 12. selbst „ohne Sperrzeit“. -/
def Sonderfaelle.anzahl (o : Ort) (s : Sonderfaelle) : Nat :=
  match o with
  | .raeume => (if s.gastgewerbe then 1 else 0) + (if s.buschenschank then 1 else 0) + (if s.spielapparate then 1 else 0) +
      (if s.silvesternacht && !s.buschenschank then 1 else 0)
  | .freiesOderZelt => (if s.gastgewerbe then 1 else 0) + (if s.heurigenmusik then 1 else 0) +
      (if s.volksbelustigungsort then 1 else 0) + (if s.silvesternacht then 1 else 0)

/-- **§ 24 Abs 1 bis 3:** Die Sperrzeit am Tag `t` für den Ort `o`: ohne Sonderfall 22 Uhr (im Freien) oder 2 Uhr (in Räumen); mit genau
    einem Sonderfall dessen Regel; mit mehreren `konflikt`. -/
def sperrzeit (o : Ort) (s : Sonderfaelle) (t : Tagesart) : Ende :=
  if 2 ≤ Sonderfaelle.anzahl o s then .konflikt
  else match o with
    | .raeume =>
      if s.gastgewerbe then .nachBetriebsbescheid
      else if s.buschenschank then
        (if s.silvesternacht then .keine
         else if t.heiligerAbend then .um (Uhrzeit.um 14 0) else .um (Uhrzeit.um 0 0))
      else if s.spielapparate then
        (if t.samstag || t.sonntagOderFeiertag then .um (Uhrzeit.um 4 0) else .um (Uhrzeit.um 3 0))
      else if s.silvesternacht then .keine
      else .um (Uhrzeit.um 2 0)
    | .freiesOderZelt =>
      if s.gastgewerbe then .nachBetriebsbescheid
      else if s.heurigenmusik then
        (if t.freitag || t.samstag then .um (Uhrzeit.um 23 30) else .um (Uhrzeit.um 23 0))
      else if s.volksbelustigungsort then .um (Uhrzeit.um 1 0)
      else if s.silvesternacht then .um (Uhrzeit.um 2 0)
      else .um (Uhrzeit.um 22 0)

/-- Minuten seit Tagesbeginn 6 Uhr (keine Veranstaltung beginnt vor 6 Uhr); der Zeitpunkt 6:00 Uhr selbst zählt als 24 Stunden danach. -/
def minutenSeitSechs (u : Uhrzeit) : Nat :=
  if (u.minute + 1440 - 360) % 1440 = 0 then 1440 else (u.minute + 1440 - 360) % 1440

/-- **§ 24 Abs 1:** Zulässiger Beginn: nicht vor 6 Uhr. -/
def beginnZulaessig (u : Uhrzeit) : Bool := decide (360 ≤ u.minute)

/-- **Satz-Definition:** Das Ende `ende` der Veranstaltung hält die Sperrzeit ein: Bei einer festen Uhrzeit liegt es (vom Tagesbeginn 6 Uhr
    gezählt) nicht nach ihr; ohne Sperrzeit immer; bei `nachBetriebsbescheid` und `konflikt` steht es nicht fest (`none`). -/
def Ende.eingehalten (e : Ende) (tatsaechlich : Uhrzeit) : Option Bool :=
  match e with
  | .um u => some (decide (minutenSeitSechs tatsaechlich ≤ minutenSeitSechs u))
  | .keine => some true
  | .nachBetriebsbescheid => none
  | .konflikt => none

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
def hoechststrafe : Verstoss → Strafrahmen
  | .untersagteVeranstaltung | .fassungsraumUeberschritten | .laermgrenzwertUeberschritten | .verboteneVeranstaltung => ⟨12000, 1008⟩
  | .geschaeftsfuehrerNichtBestellt | .ohneAnmeldungVoll | .sperrzeitMissachtet => ⟨8000, 672⟩
  | .ohneAnzeige | .ohneAnmeldungVereinfacht | .rauchverbotNichtDurchgesetzt => ⟨4000, 336⟩
  | .besucherRaucht => ⟨400, 36⟩

/-- **§ 43 Abs 8:** Mindeststrafe in Euro, soweit das Gesetz eine nennt (nur für Abs 1 Z 8: 1 200 Euro). -/
def mindeststrafe : Verstoss → Option Nat
  | .verboteneVeranstaltung => some 1200
  | _ => none

/-! ## Sätze -/

/-- **Satz (Abs 2 Z 6 gegen Abs 3 Z 5):** Das Unterlassen der Anmeldung im vollen Verfahren ist höher bedroht als das im vereinfachten, in Geld und in
    Ersatzfreiheitsstrafe. -/
theorem ohne_anmeldung_17_milder_als_16 :
    (hoechststrafe .ohneAnmeldungVereinfacht).geldstrafeEuro < (hoechststrafe .ohneAnmeldungVoll).geldstrafeEuro ∧
    (hoechststrafe .ohneAnmeldungVereinfacht).ersatzfreiheitsstrafeStunden < (hoechststrafe .ohneAnmeldungVoll).ersatzfreiheitsstrafeStunden := by
  decide

/-- **Satz (Abs 1 bis 3):** In den drei oberen Stufen ist die Ersatzfreiheitsstrafe in Wochen (je 168 Stunden) genau ein Zweitausendstel der
    Geldstrafe in Euro: für jede Übertretung außer dem Rauchen als Gast. -/
theorem ersatzfreiheitsstrafe_proportional (v : Verstoss) (h : v ≠ .besucherRaucht) :
    (hoechststrafe v).ersatzfreiheitsstrafeStunden * 2000 = (hoechststrafe v).geldstrafeEuro * 168 := by
  cases v <;> simp_all [hoechststrafe]

/-- **Satz (Rauchen):** Der Veranstalter, der nicht für das Rauchverbot sorgt, ist höher bedroht als der rauchende Gast. -/
theorem rauchen_gast_und_veranstalter :
    (hoechststrafe .besucherRaucht).geldstrafeEuro = 400 ∧ (hoechststrafe .rauchverbotNichtDurchgesetzt).geldstrafeEuro = 4000 ∧
    (hoechststrafe .besucherRaucht).geldstrafeEuro < (hoechststrafe .rauchverbotNichtDurchgesetzt).geldstrafeEuro := by
  decide

/-- **Satz (Abs 8):** Wo das Gesetz eine Mindeststrafe nennt, liegt sie unter der Höchststrafe, und sie nennt nur die verbotene Veranstaltung. -/
theorem mindeststrafe_unter_hoechststrafe (v : Verstoss) (m : Nat) (h : mindeststrafe v = some m) :
    m ≤ (hoechststrafe v).geldstrafeEuro ∧ v = .verboteneVeranstaltung := by
  cases v <;> simp_all [mindeststrafe, hoechststrafe] <;> omega

/-- **Satz (§ 24 Abs 1):** Ohne Sonderfall ist die Sperrzeit im Freien um 22 Uhr, in Räumen um 2 Uhr, an jedem Tag. -/
theorem sperrzeit_ohne_sonderfall (t : Tagesart) (s : Sonderfaelle) (h1 : s.gastgewerbe = false) (h2 : s.buschenschank = false)
    (h3 : s.spielapparate = false) (h4 : s.heurigenmusik = false) (h5 : s.volksbelustigungsort = false)
    (h6 : s.silvesternacht = false) :
    sperrzeit .freiesOderZelt s t = .um (Uhrzeit.um 22 0) ∧ sperrzeit .raeume s t = .um (Uhrzeit.um 2 0) := by
  simp [sperrzeit, Sonderfaelle.anzahl, h1, h2, h3, h4, h5, h6]

/-! ## Grenzen beidseitig -/

/-- Ein Sonderfallmuster ohne jeden Sonderfall (Vorlage für Beispiele). -/
def ohneSonderfall : Sonderfaelle := ⟨false, false, false, false, false, false⟩

/-- § 24 Abs 1: Im Freien ist 22:00 Uhr noch rechtzeitig, 22:01 nicht; in Räumen 2:00 Uhr rechtzeitig, 2:01 nicht; ein Beginn um 5:59 ist
    unzulässig, um 6:00 zulässig. -/
theorem grenze_sperrzeit :
    (sperrzeit .freiesOderZelt ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 22 0) = some true ∧
    (sperrzeit .freiesOderZelt ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 22 1) = some false ∧
    (sperrzeit .raeume ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 2 0) = some true ∧
    (sperrzeit .raeume ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 2 1) = some false ∧
    (sperrzeit .raeume ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 6 0) = some false ∧
    (sperrzeit .raeume ohneSonderfall Tagesart.werktag).eingehalten (Uhrzeit.um 23 59) = some true ∧
    beginnZulaessig (Uhrzeit.um 5 59) = false ∧ beginnZulaessig (Uhrzeit.um 6 0) = true := by decide

/-- § 24 Abs 2 Z 3 und Abs 3 Z 2: Spielapparate werktags bis 3 Uhr, am Wochenende bis 4 Uhr; Heurigenmusik bis 23 Uhr, am Freitag und
    Samstag bis 23:30 Uhr. -/
theorem grenze_sonderfaelle :
    sperrzeit .raeume { ohneSonderfall with spielapparate := true } Tagesart.werktag = .um (Uhrzeit.um 3 0) ∧
    sperrzeit .raeume { ohneSonderfall with spielapparate := true } .feiertagOderSonntag = .um (Uhrzeit.um 4 0) ∧
    sperrzeit .freiesOderZelt { ohneSonderfall with heurigenmusik := true } Tagesart.werktag = .um (Uhrzeit.um 23 0) ∧
    sperrzeit .freiesOderZelt { ohneSonderfall with heurigenmusik := true } Tagesart.freitag' = .um (Uhrzeit.um 23 30) ∧
    sperrzeit .freiesOderZelt { ohneSonderfall with heurigenmusik := true } Tagesart.samstag' = .um (Uhrzeit.um 23 30) := by decide

/-! ## Nicht-Leerheit: jeder Ausgang jeder Entscheidung -/

/-- Beispiel (§ 24 Abs 2 Z 2 und 4): Buschenschank bis 24 Uhr, am 24. 12. bis 14 Uhr; Silvesternacht in Räumen: keine Sperrzeit; im Freien
    bis 2 Uhr. -/
theorem beispiel_sperrzeit_sonderfaelle :
    sperrzeit .raeume { ohneSonderfall with buschenschank := true } Tagesart.werktag = .um (Uhrzeit.um 0 0) ∧
    sperrzeit .raeume { ohneSonderfall with buschenschank := true } Tagesart.heiligerAbendWerktag = .um (Uhrzeit.um 14 0) ∧
    sperrzeit .raeume { ohneSonderfall with silvesternacht := true } Tagesart.werktag = .keine ∧
    sperrzeit .raeume { ohneSonderfall with buschenschank := true, silvesternacht := true } Tagesart.werktag = .keine ∧
    sperrzeit .freiesOderZelt { ohneSonderfall with silvesternacht := true } Tagesart.werktag = .um (Uhrzeit.um 2 0) ∧
    sperrzeit .freiesOderZelt { ohneSonderfall with volksbelustigungsort := true } Tagesart.werktag = .um (Uhrzeit.um 1 0) ∧
    sperrzeit .raeume { ohneSonderfall with gastgewerbe := true } Tagesart.werktag = .nachBetriebsbescheid := by decide

/-- Beispiel (Tag des Beginns, unabhängige Eigenschaften): Der 24. 12. 2027 ist ein Freitag: Spielapparate bis 3 Uhr, Heurigenmusik bis
    23:30 Uhr (Freitag), Buschenschank bis 14 Uhr; ein Feiertag auf einem Freitag: Spielapparate bis 4 Uhr. -/
theorem beispiel_heiliger_abend_freitag :
    let hf : Tagesart := ⟨true, false, false, true⟩
    sperrzeit .raeume { ohneSonderfall with spielapparate := true } hf = .um (Uhrzeit.um 3 0) ∧
    sperrzeit .freiesOderZelt { ohneSonderfall with heurigenmusik := true } hf = .um (Uhrzeit.um 23 30) ∧
    sperrzeit .raeume { ohneSonderfall with buschenschank := true } hf = .um (Uhrzeit.um 14 0) ∧
    sperrzeit .raeume { ohneSonderfall with spielapparate := true } ⟨true, false, true, false⟩ = .um (Uhrzeit.um 4 0) := by decide

/-- Beispiel (Konflikt): Silvesternacht im Volksbelustigungsort im Freien: Z 3 (1 Uhr) und Z 4 (2 Uhr) treffen zu; das Modell entscheidet
    nicht. -/
theorem konflikt_mehrere_ziffern :
    sperrzeit .freiesOderZelt { ohneSonderfall with volksbelustigungsort := true, silvesternacht := true } Tagesart.werktag = .konflikt ∧
    Ende.eingehalten .konflikt (Uhrzeit.um 1 30) = none ∧ Ende.eingehalten .nachBetriebsbescheid (Uhrzeit.um 1 30) = none ∧
    Ende.eingehalten .keine (Uhrzeit.um 5 0) = some true := by decide

/-- Beispiel (§ 43): Die Strafrahmen der vier Stufen und die Mindeststrafe. -/
theorem beispiel_strafrahmen :
    hoechststrafe .untersagteVeranstaltung = ⟨12000, 1008⟩ ∧ hoechststrafe .ohneAnmeldungVoll = ⟨8000, 672⟩ ∧
    hoechststrafe .ohneAnzeige = ⟨4000, 336⟩ ∧ hoechststrafe .besucherRaucht = ⟨400, 36⟩ ∧
    mindeststrafe .verboteneVeranstaltung = some 1200 ∧ mindeststrafe .ohneAnzeige = none := by decide

end AustrianLawLean.WrVG.Betrieb
