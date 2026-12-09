import AustrianLawLean.PartG.Valorisierung

/-!
# Wahlwerbungsaufwendungen: Obergrenze und Staffel der Geldbuße (§ 4 Abs 1, § 12 Abs 4 PartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteiengesetz 2012 (PartG), BGBl. I Nr. 56/2012, § 4 (`NOR40270451`), § 12
(`NOR40245752`), § 2 Z 4 (`NOR40279744`). Eine Abfrage mit `--datum 2030-01-01` liefert für alle drei Bestimmungen dieselben Dokumentnummern; eine kundgemachte künftige
Fassung gibt es nicht. Die Euro-Beträge (7 Millionen und 15 000 Euro im Gesetzestext) nimmt das Modul aus `PartG.Valorisierung` (2026: 9 234 680 Euro und 19 795 Euro).

Zitate:
* **§ 4 Abs 1 PartG:** „Jede politische Partei darf für die Wahlwerbung zwischen dem Stichtag der Wahl zum Nationalrat oder zum Europäischen Parlament und dem Wahltag maximal 7 Millionen Euro (Anm 1) aufwenden. Wird derselbe Wahlvorschlag von zwei oder mehreren politischen Parteien unterstützt, so gilt die Höchstsumme für die zusammengerechneten Aufwendungen dieser Parteien. In die Höchstsumme sind auch die Aufwendungen im Sinne des § 2 Z 4 von nahestehenden Organisationen, Personenkomitees sowie einzelner Wahlwerber, die auf einem von der politischen Partei eingebrachten Wahlvorschlag kandidiert haben, einzurechnen, wobei Aufwendungen eines Wahlwerbers für auf seine Person abgestimmte Wahlwerbung bis zu einem Betrag von 15 000 Euro (Anm 1) außer Betracht zu bleiben haben.“
* **§ 2 Z 4 PartG:** „Wahlwerbungsaufwendungen“: sämtliche über den gewöhnlichen Betrieb hinausgehenden, spezifisch für die Wahlauseinandersetzung getätigten Aufwendungen einer politischen Partei oder einer wahlwerbenden Partei, die keine politische Partei ist, ab dem Stichtag der Wahl zum Nationalrat oder zum Europäischen Parlament bis zum Wahltag, unabhängig von Rechnungsdatum und Zahlungstermin“.
* **§ 12 Abs 4 PartG:** „Für den Fall der Überschreitung des in § 4 geregelten Höchstbetrags für Wahlwerbungsaufwendungen um bis zu 10 vH ist eine Geldbuße von bis zu 25 vH des Überschreitungsbetrages über die politische Partei zu verhängen. Geht die Überschreitung über die Grenze von 10 vH hinaus, so ist eine zusätzliche Geldbuße von bis zu 75 vH dieses zweiten Überschreitungsbetrages zu verhängen. Geht die Überschreitung über die Grenze von 25 vH hinaus, so ist eine weitere Geldbuße von bis zu 150 vH dieses dritten Überschreitungsbetrages zu verhängen. Geht die Überschreitung über die Grenze von 50 vH hinaus, so ist zusätzlich noch eine Geldbuße von bis zu 200 vH des vierten Überschreitungsbetrages zu verhängen. Mehrere politische Parteien (§ 4 Abs. 1 Satz 2) haften solidarisch.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PartG 2012 §4" --gericht Vwgh` (kein Treffer) und `ris.py judikatur "PartG 2012 §12" --gericht Vwgh` (zwei Treffer, beide zu § 12 Abs 1 in der Fassung vor 2023 und zu Spenden, nicht zur Staffel) sowie `--gericht Bvwg` und `--gericht Vfgh` (keine Treffer). Zur Frage, was „dieses zweiten Überschreitungsbetrages“ bedeutet,
wurde keine Rechtsprechung gefunden.
* **VwGH Ro 2023/03/0029** (ECLI:AT:VWGH:2023:RO2023030029.J10, zu § 10 Abs 7 in der Fassung vor 2023, heute § 12 Abs 3): „Das Verfahren zur Verhängung einer Geldbuße nach dem PartG 2012 ist nicht als Strafverfahren zu qualifizieren. Die Verhängung einer Geldbuße setzt auch kein Verschulden voraus“. Das Modell gibt die Höchstgrenze der Geldbuße ohne Schuldprüfung an; dass dieselbe Auslegung für die Staffel des heutigen § 12 Abs 4 gilt, ist Anwendung, nicht Rechtssatz.

## Befunde

* **Die Staffel ist progressiv (`rahmen_mono`, `rahmen_beispiele`):** Eine größere Überschreitung hat nie eine kleinere Höchstgrenze der Geldbuße (schwach: durch das Abrunden auf ganze Cent kann ein Cent mehr Überschreitung dieselbe Höchstgrenze ergeben), und jeder Teil kostet mehr als der davor (25, 75, 150, 200 vH). Die Höchstgrenze ist höchstens das Doppelte der Überschreitung, denn der höchste Satz ist 200 vH (`rahmen_le_doppelt`).
* **Die Bagatelle des Wahlwerbers (`angerechnet_freibetrag`):** Für jeden Wahlwerber werden die Aufwendungen für eigene, auf seine Person abgestimmte Wahlwerbung bis zum Freibetrag (2026: 19 795 Euro) nicht angerechnet; wer mehr aufwendet, dem wird nur der Mehrbetrag angerechnet.
* **Die Höchstsumme 2026 ist 9 234 680 Euro, nicht 7 Millionen (`hoechstsumme_2026_ueber_wortlaut`):** Der Gesetzestext nennt 7 Millionen Euro; maßgeblich ist der nach § 14 Abs 2 valorisierte Betrag (`PartG.Valorisierung`).

## Lesarten

* **Die Staffel ist als Teilbeträge gelesen:** „dieses zweiten Überschreitungsbetrages“ versteht das Modell als den Teil der Überschreitung zwischen 10 vH und 25 vH der Höchstsumme, den „dritten“ als den Teil zwischen 25 und 50 vH, den „vierten“ als den Teil über 50 vH. Der Wortlaut sagt nicht, worauf sich die Prozentgrenzen beziehen; das Modell bezieht sie auf die Höchstsumme des Abs 1. Rechtsprechung dazu wurde nicht gefunden. Die Grenzen rundet das Modell ab (ganze Cent).

## Nicht modelliert

* Die Zurechnung der Aufwendungen (welche sind „über den gewöhnlichen Betrieb hinaus“, § 2 Z 4): Eingabe sind die schon zugerechneten Beträge. Die solidarische Haftung mehrerer Parteien (Abs 4 letzter Satz); der Höchstbetrag gilt für die Summe (Abs 1 Satz 2), das Modell rechnet eine Summe.
* Die Höhe der tatsächlichen Geldbuße im Einzelfall („bis zu“): Ermessen des Unabhängigen Parteien-Transparenz-Senats; das Modell liefert die Höchstgrenze. Die Ausnahme für Fraktionen im Europäischen Parlament (§ 4 Abs 6).
* Die wahlwerbenden Parteien, die keine politischen Parteien sind (§ 13).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Wahlwerbung

open AustrianLawLean.PartG.Valorisierung

/-- Die Aufwendungen im Sinne des § 2 Z 4 PartG, die in die Höchstsumme des § 4 Abs 1 eingehen, in Cent. -/
structure Aufwendungen where
  /-- Aufwendungen der politischen Partei selbst (bei mehreren Parteien mit demselben Wahlvorschlag: aller zusammen). -/
  partei : Nat
  /-- Aufwendungen der nahestehenden Organisationen. -/
  nahestehende : Nat
  /-- Aufwendungen der Personenkomitees, denen kein Widerspruch entgegensteht (§ 10a Abs 1). -/
  komitees : Nat
  /-- Aufwendungen der einzelnen Wahlwerber für auf ihre Person abgestimmte Wahlwerbung, je Wahlwerber ein Betrag. -/
  wahlwerber : List Nat
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 3 PartG: Die Aufwendungen eines Wahlwerbers bleiben bis zum Freibetrag außer Betracht; angerechnet wird nur der Mehrbetrag. -/
def angerechnetWahlwerber (b : Betraege) (aufwand : Nat) : Nat := aufwand - b.freibetragWahlwerber

/-- § 4 Abs 1 PartG: die in die Höchstsumme einzurechnenden Aufwendungen: Partei, nahestehende Organisationen, Personenkomitees und der Mehrbetrag über den Freibetrag je Wahlwerber. -/
def angerechnet (b : Betraege) (a : Aufwendungen) : Nat :=
  a.partei + a.nahestehende + a.komitees + (a.wahlwerber.map (angerechnetWahlwerber b)).sum

/-- § 4 Abs 1 Satz 1 PartG: Die Höchstsumme ist eingehalten, wenn die angerechneten Aufwendungen sie nicht übersteigen („maximal“). -/
def eingehalten (b : Betraege) (a : Aufwendungen) : Bool := decide (angerechnet b a ≤ b.wahlwerbungHoechst)

/-- Der Überschreitungsbetrag: der Teil der angerechneten Aufwendungen über der Höchstsumme (0, wenn eingehalten). -/
def ueberschreitung (b : Betraege) (a : Aufwendungen) : Nat := angerechnet b a - b.wahlwerbungHoechst

/-- Hilfsfunktion zu `rahmenGeldbusse`: Höchstgrenze der Geldbuße, wenn die Teilgrenzen bei `s10`, `s25` und `s50` (10, 25 und 50 vH der Höchstsumme) liegen und `u` überschritten ist:
    25 vH des Teils bis `s10`, 75 vH des Teils von `s10` bis `s25`, 150 vH des Teils von `s25` bis `s50`, 200 vH des Teils darüber (jeder Teil auf ganze Cent abgerundet). -/
def staffel (s10 s25 s50 u : Nat) : Nat :=
  min u s10 * 25 / 100 + (min u s25 - s10) * 75 / 100 + (min u s50 - s25) * 150 / 100 + (u - s50) * 200 / 100

/-- § 12 Abs 4 PartG: die Höchstgrenze der Geldbuße in Cent bei Überschreitung `u` der Höchstsumme `h` (Teilbeträge, siehe Lesarten im Dateikopf). Die Grenzen 10, 25 und 50 vH rechnet das Modell von `h`. -/
def rahmenGeldbusse (h u : Nat) : Nat := staffel (h * 10 / 100) (h * 25 / 100) (h * 50 / 100) u

/-- Ohne Überschreitung keine Geldbuße (Höchstgrenze 0). (ausgewiesen: entfaltet die Definition) -/
theorem rahmen_null (h : Nat) : rahmenGeldbusse h 0 = 0 := by
  simp [rahmenGeldbusse, staffel]

/-- Bis 10 vH der Höchstsumme gilt allein der Satz von 25 vH: Ist `u` höchstens 10 vH der Höchstsumme, so ist die Höchstgrenze `u * 25 / 100`. -/
theorem rahmen_erste_stufe (h u : Nat) (hu : u ≤ h * 10 / 100) : rahmenGeldbusse h u = u * 25 / 100 := by
  simp only [rahmenGeldbusse, staffel]
  have h1 : min u (h * 10 / 100) = u := by omega
  have h2 : min u (h * 25 / 100) = u := by omega
  have h3 : min u (h * 50 / 100) = u := by omega
  rw [h1, h2, h3]
  omega

/-- Die Staffel wächst mit der Überschreitung (Hilfssatz zu `rahmen_mono`). -/
theorem staffel_mono (s10 s25 s50 : Nat) {u v : Nat} (huv : u ≤ v) :
    staffel s10 s25 s50 u ≤ staffel s10 s25 s50 v := by
  simp only [staffel]
  have a1 : min u s10 * 25 / 100 ≤ min v s10 * 25 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right 25 (by omega))
  have a2 : (min u s25 - s10) * 75 / 100 ≤ (min v s25 - s10) * 75 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right 75 (Nat.sub_le_sub_right (by omega) s10))
  have a3 : (min u s50 - s25) * 150 / 100 ≤ (min v s50 - s25) * 150 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right 150 (Nat.sub_le_sub_right (by omega) s25))
  have a4 : (u - s50) * 200 / 100 ≤ (v - s50) * 200 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right 200 (Nat.sub_le_sub_right huv s50))
  omega

/-- Jeder Satz der Staffel ist höchstens 200 vH, wenn die Teilgrenzen geordnet sind (Hilfssatz zu `rahmen_le_doppelt`). -/
theorem staffel_le_doppelt (s10 s25 s50 : Nat) (h1 : s10 ≤ s25) (h2 : s25 ≤ s50) (u : Nat) :
    staffel s10 s25 s50 u ≤ 2 * u := by
  simp only [staffel]
  omega

/-- Die Höchstgrenze wächst schwach mit der Überschreitung: Eine größere Überschreitung hat nie eine kleinere Höchstgrenze der Geldbuße. -/
theorem rahmen_mono (h : Nat) {u v : Nat} (huv : u ≤ v) : rahmenGeldbusse h u ≤ rahmenGeldbusse h v :=
  staffel_mono _ _ _ huv

/-- Jeder Satz der Staffel ist höchstens 200 vH: Die Höchstgrenze der Geldbuße übersteigt nie das Doppelte des Überschreitungsbetrages (`≤`, nicht „unter“). -/
theorem rahmen_le_doppelt (h u : Nat) : rahmenGeldbusse h u ≤ 2 * u :=
  staffel_le_doppelt _ _ _ (by omega) (by omega) u

/-- Ein Wahlwerber, der weniger als den Freibetrag aufwendet, erhöht die angerechneten Aufwendungen nicht; wer mehr aufwendet, dem wird nur der Mehrbetrag angerechnet. (ausgewiesen: entfaltet die Definition) -/
theorem angerechnet_freibetrag (b : Betraege) (x : Nat) :
    (x ≤ b.freibetragWahlwerber → angerechnetWahlwerber b x = 0) ∧
    (b.freibetragWahlwerber < x → angerechnetWahlwerber b x = x - b.freibetragWahlwerber) := by
  constructor <;> intro h <;> simp [angerechnetWahlwerber] <;> omega

/-- Die Höchstsumme des Jahres 2026 ist 9 234 680 Euro und liegt über den 7 Millionen Euro des Gesetzestextes. (ausgewiesen: Vergleich der Tabellenwerte) -/
theorem hoechstsumme_2026_ueber_wortlaut :
    betraege2026.wahlwerbungHoechst = 923468000 ∧ wortlaut.wahlwerbungHoechst < betraege2026.wahlwerbungHoechst := by
  decide

/-! ## Beispiele (Beträge 2026; Aufwendungen fiktiv) -/

/-- Eine Partei gibt 9 000 000 Euro aus, die nahestehenden Organisationen 100 000 Euro, die Komitees 50 000 Euro; zwei Wahlwerber je 10 000 und 30 000 Euro. Angerechnet: 9 000 000 + 100 000 + 50 000 + 0 + 10 205 = 9 160 205 Euro,
    unter der Höchstsumme (9 234 680 Euro). Mit 200 000 Euro Aufwand eines weiteren Wahlwerbers (angerechnet 180 205 Euro) ist die Höchstsumme überschritten. -/
theorem angerechnet_beispiele :
    angerechnet betraege2026 { partei := 900000000, nahestehende := 10000000, komitees := 5000000, wahlwerber := [1000000, 3000000] } = 916020500 ∧
    eingehalten betraege2026 { partei := 900000000, nahestehende := 10000000, komitees := 5000000, wahlwerber := [1000000, 3000000] } = true ∧
    eingehalten betraege2026 { partei := 900000000, nahestehende := 10000000, komitees := 5000000, wahlwerber := [1000000, 3000000, 20000000] } = false := by
  decide

/-- Staffel an Beispielen mit der Höchstsumme 2026 (9 234 680 Euro): Eine Überschreitung um 765 320 Euro (unter 10 vH, die Grenze liegt bei 923 468 Euro) hat die Höchstgrenze 25 vH, also 191 330 Euro. Eine Überschreitung um
    5 000 000 Euro reicht in alle vier Stufen: 25 vH von 923 468 Euro, 75 vH von 1 385 202 Euro, 150 vH von 2 308 670 Euro, 200 vH von 382 660 Euro; Summe 5 498 093,50 Euro (Höchstgrenze, auf ganze Cent). -/
theorem rahmen_beispiele :
    rahmenGeldbusse 923468000 76532000 = 19133000 ∧
    rahmenGeldbusse 923468000 500000000 = 549809350 ∧
    rahmenGeldbusse 923468000 0 = 0 := by
  decide

end AustrianLawLean.PartG.Wahlwerbung
