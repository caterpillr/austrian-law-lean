import AustrianLawLean.WrGarG.Stellplatzverpflichtung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
/-!
# Wiener Garagengesetz 2008: Umbau, Raumwidmung, Aufrechnung und Stellplatzregulativ (§§ 48, 50, 50a Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, § 48 `LWI40016501`, § 50 `LWI40016502`, § 50a `LWI40016507` (LGBl. Nr. 37/2023, in Kraft seit
14. Dezember 2023).

Zitate:
* **§ 48 Abs 2:** „und dabei den Umfang der Stellplatzverpflichtung gemäß § 50 auf bis zu 10 % verringern oder auf bis zu 110% erhöhen“
* **§ 48 Abs 3:** „Eine Reduktion der Stellplatzverpflichtung auf weniger als 50 % ist nur zulässig, wenn dies aufgrund der besonders guten Erschließung mit öffentlichen Verkehrsmitteln im Sinne der Z 1 oder aufgrund der speziellen, im Flächenwidmungs- und im Bebauungsplan festgelegten Nutzungen gerechtfertigt ist.“
* **§ 48 Abs 3:** „Eine besonders gute Erschließung mit öffentlichen Verkehrsmitteln liegt jedenfalls vor, wenn die Annahme gerechtfertigt ist, dass die Gehentfernung von den von der Regelung betroffenen Liegenschaften zu den nächsten verfügbaren Stationen der öffentlichen Verkehrsmittel nicht mehr als 300 m betragen wird.“
* **§ 48 Abs 4a:** „wenn Pflichtstellplätze innerhalb eines Zeitraumes von zehn Jahren vor der Stellung des Antrags mehr als fünf Jahre tatsächlich nicht für das Einstellen von Kraftfahrzeugen verwendet wurden“
* **§ 50 Abs 1 Z 1:** „Bei einem Zu- oder Umbau oder bei Änderungen der Raumwidmung ist für jede der rechtmäßig bestehenden Wohnungen eine Wohnnutzfläche von 100 m² zu berechnen und diese Gesamtfläche der neu geschaffenen Wohnnutzfläche gegenüber zu stellen;“
* **§ 50 Abs 5:** „Stellplätze sind insoweit zu schaffen, als die Gegenüberstellung dieser Zahlen für die neue Raumwidmung beziehungsweise Raumeinteilung eine zusätzliche Stellplatzverpflichtung ergibt.“
* **§ 50 Abs 6:** „dürfen sie gegeneinander aufgerechnet werden.“
* **§ 50a Abs 3:** „so geht diese Festsetzung dem Prozentsatz gemäß Abs. 2 vor.“
* **§ 50a Abs 4:** „so ergibt sich die Stellplatzverpflichtung aus dem Mittelwert der jeweiligen Prozentsätze gemäß Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Prozentsätze sind als Bruch `Anteil` geführt (Zähler in Prozent, Nenner für den Mittelwert). Die Rundung eines
Bruchteils lässt der Text offen, daher Spannen wie in `WrGarG.Stellplatzverpflichtung`.

**Übergang:** Art. V Abs 6 LGBl. Nr. 37/2023: ‚Art. III Z 13 (betreffend § 48 Abs. 2) berührt bestehende
Stellplatzregulative nicht.‘ (Wortlaut nach dem Landesgesetzblatt.)

## Geltungsbeginn

14. Dezember 2023 (LGBl. Nr. 37/2023). Für einen Stichtag davor gibt `widmungsZusatzAm` `none` (die übrigen Funktionen rechnen die
geltende Regel); anhängige
Verfahren bleiben nach Art. V Abs 1 LGBl. Nr. 37/2023 beim alten Recht (Eingabe `anhaengig`).

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Norm ‚GaragenG Wr 2008 §48‘ (VwGH 4, LVwG Wien 2 Treffer) und die Wörter
‚Stellplatzverpflichtung Raumwidmung Aufrechnung Guthaben‘ (VwGH 1, LVwG 2). **VwGH 28. 5. 2013, 2012/05/0016** sagt,
dass auch eine Änderung der Raumwidmung oder Raumeinteilung die Stellplatzpflicht auslösen kann; **LVwG Wien 27. 1. 2025,
VGW-111/077/13686/2024** (ECLI:AT:LVWGWI:2025:VGW.111.077.13686.2024) verneint im Anlassfall ein Guthaben zum
Aufrechnen nach der früheren Fassung. Zur Rundung bei den Zonen, zum Mittelwert (§ 50a Abs 4) und zu § 48 Abs 4a wurde
in den gesehenen Treffern nichts gefunden.

## Befunde

* **Ein kleiner Zuwachs kann einen ganzen Stellplatz auslösen (`widmung_runden_je_seite`):** § 50 Abs 5 rechnet bisherige
  und neue Widmung gesondert und rundet jede ab. 199 m² zu 201 m² Büro (2 m² mehr) verlangen einen zusätzlichen
  Stellplatz, 101 m² zu 199 m² (98 m² mehr) keinen.
* **Beim Umbau eines Wohnhauses zählt jede Wohnung im Bestand mit 100 m² (`wohnUmbau_als_differenz`):** Die Fläche des
  Bestands ist deshalb keine Eingabe; es zählt die Zahl der Wohnungen.
* **Der Mittelwert des § 50a Abs 4 ist nicht nach Fläche gewichtet:** Lesart des Modells nach
  dem Wortlaut „Mittelwert der jeweiligen Prozentsätze“. Die drei Zonen ergeben 250/3 vH.
* **Fehlende Beilagen sind kein Nein (`erloeschen_ohne_beilagen_nie_nein`):** Die Beilagen nach § 48 Abs 4a Satz 2 sind
  nicht Teil der Voraussetzungen; fehlen sie, gibt das Modell `offen` (Verbesserungsauftrag, § 13 Abs 3 AVG).
* **Die Aufrechnung mindert die Pflicht nur (`widmung_aufrechnung_nie_mehr`):** Nach dem Wortlaut „dürfen“ ist sie ein Recht; ob
  davon Gebrauch gemacht wird, ist Eingabe.

## Nicht modelliert

* Was ‚neu geschaffene Wohnnutzfläche‘ ist (nur der Zuwachs oder der ganze Zustand nach dem Umbau): Die Funktion nimmt die
  Fläche, die der Aufrufer so nennt.
* **§ 48 Abs 3 Z 1 bis 7** (die Gesichtspunkte der Festsetzung) und die Gültigkeit eines Regulativs im Übrigen (Verordnungsprüfung).
* **§ 48 Abs 4** (Offenstehen ab der Fertigstellungsanzeige), Abs 6 (Anzeige), der Inhalt der Beilagen zum Antrag nach
  Abs 4a und die Zustimmung als solche (nur ob sie angeschlossen ist).

-/
-- Modultabelle: §§ 48 Abs 2, 3 und 4a, 50 Abs 1 Z 1, 5 und 6, 50a Abs 3 und 4 Wiener Garagengesetz 2008 | `widmung_runden_je_seite`, `mittelwert_zwischen`, `vorzeitiges_erloeschen_grenze`

namespace AustrianLawLean.WrGarG.Aenderung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.WrGarG.Stellplatzverpflichtung

/-! ## Zu- und Umbau (§ 50 Abs 1 Z 1 zweiter Satz, Abs 5, Abs 6) -/

/-- § 50 Abs 1 Z 1: Die Wohnungen im Bestand zählen mit je 100 m²; Stellplätze sind nur für die zusätzliche Verpflichtung
zu schaffen. `neuM2` ist die neu geschaffene Wohnnutzfläche in m². -/
def wohnUmbau (bestandsWohnungen neuM2 : Nat) : Nat := regelbedarf neuM2 - bestandsWohnungen

/-- § 50 Abs 5: die zusätzliche Verpflichtung ist der Überschuss der Zahl für die neue über die Zahl für die bisherige
Widmung. -/
def widmungsZusatz (bisher neu : Nat) : Nat := neu - bisher

/-- § 50 Abs 5 und Abs 6: rechnerisches Guthaben, wenn die neue Widmung weniger verlangt. -/
def widmungsGuthaben (bisher neu : Nat) : Nat := bisher - neu

/-- § 50 Abs 6: Die Verpflichtung und das Guthaben eines einheitlichen Bauvorhabens „dürfen“ gegeneinander aufgerechnet
werden. `waehlt` ist, ob der Bauwerber davon Gebrauch macht. Nicht einheitliches Vorhaben: keine Aufrechnung. -/
def aufrechnen (einheitlich waehlt : Bool) (pflicht guthaben : Nat) : Nat :=
  if einheitlich && waehlt then pflicht - guthaben else pflicht

/-! ## Zonen: Regulativ und mehrere Zonen (§ 50a Abs 3 und 4, § 48 Abs 2 und 3) -/

/-- Ein Prozentsatz als Bruch: `zaehler / nenner` Prozent. -/
structure Anteil where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- § 50a Abs 4: der Mittelwert der Prozentsätze der Zonen, in denen die Liegenschaft liegt (ungewichtet, **Lesart**).
`none`, wenn keine Zone genannt ist. -/
def mittelwert (zonen : List Zone) : Option Anteil :=
  if zonen.isEmpty then none else some ⟨(zonen.map Zone.prozent).foldl (· + ·) 0, zonen.length⟩

/-- § 50a Abs 3: Eine Festsetzung im Stellplatzregulativ geht dem Prozentsatz nach Abs 2 (und dem Mittelwert nach Abs 4)
vor. `regulativ`: der festgesetzte Prozentsatz. -/
def massgeblich (regulativ : Option Nat) (zonen : List Zone) : Option Anteil :=
  match regulativ with
  | some p => some ⟨p, 1⟩
  | none => mittelwert zonen

/-- Die Zahl nach dem Prozentsatz, beide Enden (abgerundet, aufgerundet), bei `nenner > 0`. -/
def anwenden (a : Anteil) (n : Nat) : Spanne :=
  { unten := n * a.zaehler / (100 * a.nenner), oben := (n * a.zaehler + (100 * a.nenner - 1)) / (100 * a.nenner) }

/-- § 48 Abs 2: Ein Stellplatzregulativ darf den Umfang „auf bis zu 10 %“ verringern oder „auf bis zu 110%“ erhöhen. -/
def regulativRahmen (prozent : Nat) : Bool := decide (10 ≤ prozent ∧ prozent ≤ 110)

/-- Art. V Abs 6 LGBl. Nr. 37/2023: Bestehende Stellplatzregulative (`bestehend`) berührt die Neufassung des § 48 Abs 2
nicht; ihre Gültigkeit nach dem früheren Recht prüft das Modell nicht (`offen`). Sonst geprüft werden nur der Rahmen des
§ 48 Abs 2 und die Schwelle des Abs 3 letzter Satz: unter 50 vH nur bei besonders guter Erschließung (jedenfalls bei
höchstens 300 m Gehentfernung) oder bei speziellen Nutzungen. `ja` heißt: Rahmen und Schwelle sind eingehalten, nicht, dass
das Regulativ zulässig ist (die Gesichtspunkte des Abs 3 sind nicht modelliert). `gehentfernung`: erwartete Gehentfernung in
Metern; über 300 m ist die Erschließung nicht schon deshalb schlecht, daher die Wertung `erschliessung`. -/
def rahmenUndSchwelleEingehalten (bestehend : Bool) (prozent gehentfernung : Nat) (erschliessung nutzungen : Wertung) : Wertung :=
  if bestehend then .offen
  else if !regulativRahmen prozent then .nein
  else if 50 ≤ prozent then .ja
  else if gehentfernung ≤ 300 then .ja
  else Wertung.oder erschliessung nutzungen

/-! ## Vorzeitiges Erlöschen (§ 48 Abs 4a) -/

/-- § 48 Abs 4a Satz 2: die Beilagen zum Antrag. -/
structure Beilagen where
  /-- Nachweis über den Leerstand im genannten Zeitraum. -/
  leerstandsnachweis : Bool
  /-- Verkehrsgutachten zum fehlenden Stellplatzbedarf. -/
  verkehrsgutachten : Bool
  /-- Nachvollziehbare Berechnung des Umfanges der Stellplatzverpflichtung. -/
  berechnung : Bool
  /-- Nachweis der Zustimmung aller Miteigentümer des Bauwerks. -/
  zustimmung : Bool

/-- Antrag auf vorzeitiges Erlöschen der Verpflichtung. Die Zeit ohne Verwendung innerhalb der zehn Jahre vor dem Antrag
steht in Monaten und den darüber hinausgehenden Tagen (0 bis 30). -/
structure Erloeschensantrag where
  /-- Volle Monate ohne Verwendung für das Einstellen von Kraftfahrzeugen, innerhalb von 120 Monaten vor dem Antrag. -/
  monateUngenutzt : Nat
  /-- Die Tage über die vollen Monate hinaus. -/
  tageDarueber : Nat
  /-- Bedarf an Stellplätzen im Gebiet unter Berücksichtigung des Abs 3 Z 1 bis 3 (`.ja`: Bedarf besteht). -/
  bedarfImGebiet : Wertung
  /-- Der erforderliche Umfang nach §§ 48 und 50 „in der nach Inkrafttreten des Gesetzes LGBl. für Wien Nr. 26/2014
  geltenden Fassung“ und § 50a bleibt gewahrt (Eingabe; diese Fassung ist nicht eigens modelliert). -/
  umfangGewahrt : Bool
  /-- Die Beilagen. -/
  beilagen : Beilagen

/-- § 48 Abs 4a Satz 2: ob alle vier Beilagen angeschlossen sind. Eine Frage der Vollständigkeit des Antrags, keine
Voraussetzung des Erlöschens. -/
def antragVollstaendig (a : Erloeschensantrag) : Bool :=
  a.beilagen.leerstandsnachweis && a.beilagen.verkehrsgutachten && a.beilagen.berechnung && a.beilagen.zustimmung

/-- Die Zeit ohne Verwendung passt in die zehn Jahre vor dem Antrag (höchstens 120 Monate, Resttage höchstens 30). -/
def zeitraumMoeglich (a : Erloeschensantrag) : Bool :=
  decide (a.tageDarueber ≤ 30 ∧ (a.monateUngenutzt < 120 ∨ a.monateUngenutzt = 120 ∧ a.tageDarueber = 0))

/-- „mehr als fünf Jahre“: mehr als 60 Monate, oder 60 Monate und mindestens ein Tag. -/
def mehrAlsFuenfJahre (a : Erloeschensantrag) : Bool :=
  decide (60 < a.monateUngenutzt ∨ a.monateUngenutzt = 60 ∧ 0 < a.tageDarueber)

/-- § 48 Abs 4a Satz 1: „hat“ auszusprechen, wenn mehr als fünf Jahre nicht verwendet wurde, kein Bedarf besteht und der
Umfang nicht unterschritten wird. Fehlen Beilagen (Satz 2 nennt keine Rechtsfolge; Verbesserung nach § 13 Abs 3 AVG) oder
passt die Zeit nicht in zehn Jahre, ist die Sachentscheidung `offen`. -/
def erloeschen (a : Erloeschensantrag) : Wertung :=
  if !zeitraumMoeglich a || !antragVollstaendig a then .offen
  else if !mehrAlsFuenfJahre a || !a.umfangGewahrt then .nein
  else Wertung.nicht a.bedarfImGebiet

/-! ## Stichtag -/

/-- Die Zahl der zusätzlich zu schaffenden Stellplätze bei Widmungsänderung (§ 50 Abs 5, vor Zone und Ausgleich) am Stichtag; `none` vor dem
14. Dezember 2023 oder bei damals anhängigem Verfahren. -/
def widmungsZusatzAm (stichtag : Datum) (anhaengig : Bool) (bisher neu : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 12, 14⟩ || anhaengig then none else some (widmungsZusatz bisher neu)

/-! ## Sätze -/

/-- § 50 Abs 1 Z 1 lässt sich auch als Rest rechnen: die abgerundete Zahl der neuen Fläche minus den Wohnungen ist die
abgerundete Zahl der Fläche, die über die 100 m² je Wohnung hinausgeht. -/
theorem wohnUmbau_als_differenz (w m2 : Nat) : wohnUmbau w m2 = regelbedarf (m2 - 100 * w) := by
  simp only [wohnUmbau, regelbedarf]
  omega

/-- Eine Wohnung im Bestand mehr verlangt nie einen Stellplatz mehr. -/
theorem wohnUmbau_antiton (a b m2 : Nat) (h : a ≤ b) : wohnUmbau b m2 ≤ wohnUmbau a m2 := by
  simp only [wohnUmbau]
  omega

/-- Zusatz und Guthaben der Widmungsänderung können nicht beide positiv sein. -/
theorem zusatz_oder_guthaben (bisher neu : Nat) : widmungsZusatz bisher neu = 0 ∨ widmungsGuthaben bisher neu = 0 := by
  simp only [widmungsZusatz, widmungsGuthaben]
  omega

/-- Jede Seite wird für sich abgerundet: 2 m² mehr lösen einen Stellplatz aus, 98 m² mehr keinen. -/
theorem widmung_runden_je_seite :
    widmungsZusatz (regelbedarf 199) (regelbedarf 201) = 1 ∧ widmungsZusatz (regelbedarf 101) (regelbedarf 199) = 0 := by
  decide

/-- Die Aufrechnung verringert die Pflicht nie unter null und nie über die Pflicht hinaus. -/
theorem widmung_aufrechnung_nie_mehr (e w : Bool) (p g : Nat) : aufrechnen e w p g ≤ p := by
  unfold aufrechnen
  split <;> omega

/-- Zwei Widmungsänderungen in einem einheitlichen Vorhaben: eine verlangt drei, die andere gibt zwei als Guthaben. -/
theorem aufrechnung_beispiel :
    aufrechnen true true 3 2 = 1 ∧ aufrechnen true false 3 2 = 3 ∧ aufrechnen false true 3 2 = 3 := by
  decide

/-- Eine Liegenschaft in nur einer Zone: der Mittelwert ist deren Prozentsatz. -/
theorem mittelwert_eine_zone (z : Zone) : mittelwert [z] = some ⟨z.prozent, 1⟩ := by
  cases z <;> decide

/-- Der Mittelwert liegt zwischen 70 und 100 vH (als Bruch verglichen). -/
theorem mittelwert_zwischen (a b : Zone) (m : Anteil) (h : mittelwert [a, b] = some m) :
    70 * m.nenner ≤ m.zaehler ∧ m.zaehler ≤ 100 * m.nenner := by
  cases a <;> cases b <;> simp [mittelwert, Zone.prozent] at h <;> subst h <;> simp

/-- Ausgewiesen (Rechenbeispiel zur Definition): Alle drei Zonen: 250 vH in drei Teilen, also 83 ⅓ vH. -/
theorem mittelwert_drei_zonen : mittelwert [.eins, .zwei, .drei] = some ⟨250, 3⟩ := by decide

/-- Ausgewiesen (entfaltet die Definition): Das Regulativ verdrängt den Prozentsatz der Zone. -/
theorem regulativ_geht_vor (p : Nat) (zonen : List Zone) : massgeblich (some p) zonen = some ⟨p, 1⟩ := rfl

/-- Die Spanne ist nie verkehrt herum. -/
theorem anwenden_unten_le_oben (a : Anteil) (n : Nat) : (anwenden a n).unten ≤ (anwenden a n).oben := by
  simp only [anwenden]
  exact Nat.div_le_div_right (Nat.le_add_right _ _)

/-- Bei nur einer Zone rechnet `anwenden` wie `zonenUmfang` (an den Beispielzahlen 1 bis 10 in Zone 1). -/
theorem anwenden_wie_zonenUmfang_beispiele :
    (List.range 11).all (fun n => anwenden ⟨70, 1⟩ n == zonenUmfang .eins n) = true := by decide

/-- § 48 Abs 2: außerhalb von 10 bis 110 vH ist der Rahmen nicht eingehalten. -/
theorem regulativ_rahmen_grenzen :
    rahmenUndSchwelleEingehalten false 9 100 .ja .ja = .nein ∧ rahmenUndSchwelleEingehalten false 10 100 .ja .ja = .ja ∧
      rahmenUndSchwelleEingehalten false 110 900 .nein .nein = .ja ∧
      rahmenUndSchwelleEingehalten false 111 100 .ja .ja = .nein := by
  decide

/-- § 48 Abs 3: unter 50 vH genügen 300 m, darüber braucht es eine Wertung; ab 50 vH braucht es nichts. -/
theorem regulativ_unter_fuenfzig :
    rahmenUndSchwelleEingehalten false 49 300 .nein .nein = .ja ∧
      rahmenUndSchwelleEingehalten false 49 301 .nein .nein = .nein ∧
      rahmenUndSchwelleEingehalten false 49 301 .offen .nein = .offen ∧
      rahmenUndSchwelleEingehalten false 50 5000 .nein .nein = .ja := by
  decide

/-- Muster: ein vollständiger Antrag. -/
def musterAntrag : Erloeschensantrag :=
  ⟨61, 0, .nein, true, ⟨true, true, true, true⟩⟩

/-- Genau 60 Monate reichen nicht, ein Tag mehr oder 61 Monate reichen; bei Bedarf oder unterschrittenem Umfang nicht. -/
theorem vorzeitiges_erloeschen_grenze :
    erloeschen { musterAntrag with monateUngenutzt := 60 } = .nein ∧
      erloeschen { musterAntrag with monateUngenutzt := 60, tageDarueber := 1 } = .ja ∧
      erloeschen { musterAntrag with monateUngenutzt := 59, tageDarueber := 30 } = .nein ∧
      erloeschen musterAntrag = .ja ∧
      erloeschen { musterAntrag with bedarfImGebiet := .ja } = .nein ∧
      erloeschen { musterAntrag with bedarfImGebiet := .offen } = .offen ∧
      erloeschen { musterAntrag with umfangGewahrt := false } = .nein := by
  decide

/-- Unmögliche Angaben (mehr als zehn Jahre, 31 Resttage) bleiben offen. -/
theorem erloeschen_unmoeglich :
    erloeschen { musterAntrag with monateUngenutzt := 120 } = .ja ∧
      erloeschen { musterAntrag with monateUngenutzt := 119, tageDarueber := 30 } = .ja ∧
      erloeschen { musterAntrag with monateUngenutzt := 120, tageDarueber := 1 } = .offen ∧
      erloeschen { musterAntrag with monateUngenutzt := 121 } = .offen ∧
      erloeschen { musterAntrag with tageDarueber := 30 } = .ja ∧
      erloeschen { musterAntrag with tageDarueber := 31 } = .offen := by
  decide

/-- Ohne vollständige Beilagen lautet die Sachentscheidung nie `nein`, sondern `offen`. -/
theorem erloeschen_ohne_beilagen_nie_nein (a : Erloeschensantrag) (h : antragVollstaendig a = false) :
    erloeschen a = .offen := by
  unfold erloeschen
  rw [h]
  simp

/-- Jede der vier Beilagen zählt. -/
theorem antragVollstaendig_je_beilage :
    antragVollstaendig musterAntrag = true ∧
      antragVollstaendig { musterAntrag with beilagen := ⟨false, true, true, true⟩ } = false ∧
      antragVollstaendig { musterAntrag with beilagen := ⟨true, false, true, true⟩ } = false ∧
      antragVollstaendig { musterAntrag with beilagen := ⟨true, true, false, true⟩ } = false ∧
      antragVollstaendig { musterAntrag with beilagen := ⟨true, true, true, false⟩ } = false := by
  decide

/-- Ein bestehendes Regulativ wird am neuen Rahmen nicht gemessen (Art. V Abs 6 LGBl. Nr. 37/2023). -/
theorem bestehendes_regulativ_offen (p g : Nat) (e n : Wertung) :
    rahmenUndSchwelleEingehalten true p g e n = .offen := rfl

example : rahmenUndSchwelleEingehalten true 200 900 .nein .nein = .offen := by decide

/-! ## Beispiele -/

example : wohnUmbau 3 400 = 1 ∧ wohnUmbau 3 399 = 0 ∧ wohnUmbau 5 400 = 0 := by decide

/-- Zwei Wohnungen mit 150 m² im Bestand zählen als 200 m², eine Wohnung mit 40 m² als 100 m². -/
theorem umbau_wohnungen_gegen_flaeche : wohnUmbau 2 300 = 1 ∧ wohnUmbau 1 100 = 0 := by decide

example : massgeblich none [.eins, .zwei] = some ⟨150, 2⟩ ∧ anwenden ⟨150, 2⟩ 4 = ⟨3, 3⟩ ∧
    anwenden ⟨150, 2⟩ 5 = ⟨3, 4⟩ := by decide

example : widmungsZusatzAm ⟨2023, 12, 13⟩ false 1 2 = none ∧ widmungsZusatzAm ⟨2023, 12, 14⟩ false 1 2 = some 1 ∧
    widmungsZusatzAm ⟨2026, 12, 24⟩ true 1 2 = none := by decide

end AustrianLawLean.WrGarG.Aenderung
