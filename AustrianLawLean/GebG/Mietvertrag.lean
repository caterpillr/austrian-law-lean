import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Gebühr für Bestandverträge (§ 33 Tarifpost 5 GebG 1957)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Gebührengesetz 1957, § 33
(`NOR40273691`, gilt bis 31. Dezember 2027), Gesetzesnummer 10003882. Die Fassung ab 1. Jänner 2028
(`NOR40273692`, mit `--datum 2028-01-01` abgefragt) ändert nur die Form der Anmeldung (elektronisch
statt amtlicher Vordruck, Abs 5 Z 3) und der Abrechnung bei Tarifpost 17; Tarifpost 5 bleibt in
Gebührensatz, Bewertung und Befreiungen gleich.

Zitate (Tarifpost 5, mit Auslassungen):
* **Abs 1:** „Bestandverträge (§§ 1090 ff. ABGB) und sonstige Verträge, wodurch jemand den Gebrauch
  einer unverbrauchbaren Sache auf eine gewisse Zeit und gegen einen bestimmten Preis erhält, nach dem
  Wert 1. im allgemeinen 1 v.H.; 2. beim Jagdpachtvertrag 2 v.H.“
* **Abs 2:** „Einmalige oder wiederkehrende Leistungen, die für die Überlassung des Gebrauches vereinbart
  werden, zählen auch dann zum Wert, wenn sie unter vertraglich bestimmten Voraussetzungen auf andere
  Leistungen angerechnet werden können.“
* **Abs 3:** „Bei unbestimmter Vertragsdauer sind die wiederkehrenden Leistungen mit dem Dreifachen des
  Jahreswertes zu bewerten, bei bestimmter Vertragsdauer mit dem dieser Vertragsdauer entsprechend
  vervielfachten Jahreswert, höchstens jedoch dem Achtzehnfachen des Jahreswertes. Ist die
  Vertragsdauer bestimmt, aber der Vorbehalt des Rechtes einer früheren Aufkündigung gemacht, so bleibt
  dieser Vorbehalt für die Gebührenermittlung außer Betracht.“
* **Abs 4:** „Gebührenfrei sind 1. Verträge über die Miete von Wohnräumen; 2. Urheberrechtliche und
  leistungsschutzrechtliche Nutzungsverträge sowie Patent-, Marken- und Musterlizenzverträge; 3.
  Bestandverträge, bei denen der für die Gebührenbemessung maßgebliche Wert 150 Euro nicht übersteigt;
  4. Aufforderungsschreiben, mit denen die Entrichtung eines Erhaltungsbeitrages gemäß § 45 MRG
  begehrt wird.“
* **Abs 5 Z 1:** „Die Hundertsatzgebühr ist vom Bestandgeber, der im Inland einen Wohnsitz, den
  gewöhnlichen Aufenthalt, seine Geschäftsleitung oder seinen Sitz hat oder eine inländische
  Betriebsstätte unterhält, selbst zu berechnen und bis zum 15. Tag (Fälligkeitstag) des dem Entstehen
  der Gebührenschuld zweitfolgenden Monats an das Finanzamt Österreich zu entrichten“
* **Abs 5 Z 4:** „Rechtsanwälte, Notare, Wirtschaftstreuhänder sowie Immobilienmakler und
  Immobilienverwalter im Sinne der Bestimmungen der Gewerbeordnung 1994, BGBl. Nr. 194, in der jeweils
  geltenden Fassung, (Parteienvertreter) […] sind befugt, innerhalb der in der Z 1 angeführten Frist die
  Gebühr für Rechtsgeschäfte gemäß § 33 Tarifpost 5 als Bevollmächtigte des Bestandgebers selbst zu
  berechnen und bis zum 15. Tag (Fälligkeitstag) des auf den Kalendermonat, in dem die Selbstberechnung
  erfolgt, zweitfolgenden Monats an das Finanzamt Österreich zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GebG §33 TP5" --gericht Vwgh` (485 Treffer, gelesen die ersten zehn) und
`ris.py judikatur "GebG §33 TP5 Abs4" --gericht Vwgh` (18 Treffer, gelesen die ersten vier).
* **VwGH Ro 2025/16/0004** (15. Dezember 2025, `ECLI:AT:VWGH:2025:RO2025160004.J09`): „Auf unbestimmte Zeit
  abgeschlossene Bestandverträge, bei denen aber zunächst für eine bestimmte Zeit ein beiderseitiger
  Kündigungsverzicht vereinbart wurde, sind für die Zeit des Kündigungsverzichtes als Verträge mit
  bestimmter Dauer und für anschließende unbestimmte Zeit als solche von unbestimmter Vertragsdauer zu
  vergebühren“. Das Modell setzt das als `Dauer.bestimmtDannUnbestimmt` um.
* **VwGH Ro 2025/16/0003** (15. Dezember 2025, `ECLI:AT:VWGH:2025:RO2025160003.J01`, Stammrechtssatz wie
  Ro 2025/16/0004 RS 5): Bei einer Kombination der bestimmten Vertragsdauer von mehr als 18 Jahren mit
  einer daran anschließenden unbestimmten Vertragsdauer „im 18-fachen des Jahreswertes insgesamt
  keine Höchstbemessungsgrundlage“; die Gebühr sei „vom 18-fachen Jahreswert für die bestimmte
  Vertragsdauer vermehrt um den 3-fachen Jahreswert für die unbestimmte Vertragsdauer zu bemessen“.
* **VwGH Ra 2023/16/0059** (19. März 2026, `ECLI:AT:VWGH:2026:RA2023160059.L07`): Bei einem Mietvertrag
  auf 10 Jahre mit einmaliger Option des Mieters auf Verlängerung um weitere 10 Jahre sei die Option
  eine Potestativbedingung, „die nach § 26 GebG als unbedingt zu behandeln ist“; es liege „aus
  gebührenrechtlicher Sicht grundsätzlich ein Bestandvertrag mit einer bestimmten Dauer von 20 Jahren
  vor“. Das Modell bildet das mit `dauerMitOption` ab (Lesart des Rechtssatzes für diesen Sachverhalt,
  keine allgemeine Regel).
* **VwGH Ro 2024/16/0004** (14. Mai 2024, `ECLI:AT:VWGH:2024:RO2024160004.J03`): Für die Befreiung der
  Wohnräume (Abs 4 Z 1) sei „die sachliche Bestimmung des Bestandobjektes“ maßgeblich; „die bloß
  theoretische Nutzbarkeit eines Bestandobjekts (auch) als Wohnraum“ genüge nicht. Das Modell nimmt
  dies als Eingabe `Vertragsart.wohnraum` (Einordnung des Objekts nicht modelliert).

## Befunde

* **Wohnraummiete ist gebührenfrei (`wohnraum_immer_befreit`):** Für Verträge über die Miete von
  Wohnräumen fällt in keinem Fall Gebühr an, gleich wie hoch das Entgelt ist und wie lange der Vertrag
  läuft (Abs 4 Z 1; die Befreiung stammt nach der Rechtsprechung aus der Novelle BGBl. I Nr. 147/2017,
  siehe `Ro 2024/16/0004`).
* **Unbestimmte Dauer: dreifacher Jahreswert (`unbestimmt_dreifacher_jahreswert`):** Bei unbestimmter
  Dauer ist die Bemessungsgrundlage das Dreifache des Jahreswertes, nie mehr (Abs 3 Satz 1); das ist
  die Höchstgrenze bei unbestimmter Dauer (nicht der 18-fache Wert, den Abs 3 nur für bestimmte Dauer nennt).
* **Bestimmte Dauer: nie über das 18-fache (`bestimmt_hoechstens_18_jahreswerte`):** Das Entgelt der
  bestimmten Dauer wird hochgerechnet, aber höchstens mit dem Achtzehnfachen des Jahreswertes
  angesetzt, und ein längerer Vertrag ist nie billiger (`bestimmt_laenger_nie_billiger`).
* **Unter drei Jahren billiger als unbefristet (`kurz_bestimmt_billiger_als_unbestimmt`,
  `lang_bestimmt_nie_billiger_als_unbestimmt`):** Ein befristeter Vertrag mit weniger als 36 Monaten
  hat eine kleinere Bemessungsgrundlage als ein unbefristeter mit demselben Entgelt, ab 36 Monaten
  eine mindestens ebenso große.
* **Der Deckel gilt nicht für die Kombination (`kombination_ueber_deckel`):** Bei bestimmter Dauer von
  mehr als 18 Jahren mit anschließender unbestimmter Dauer überschreitet die Bemessungsgrundlage das
  18-fache des Jahreswertes (Rechtssatz Ro 2025/16/0003).
* **Fälligkeit (`faelligkeit_tag_15`):** Die Gebühr ist am 15. des zweitfolgenden Monats nach dem
  Entstehen der Gebührenschuld fällig; rechnet ein Parteienvertreter später selbst, verschiebt sich die
  Fälligkeit nach hinten (`beispiel_faelligkeit`), aber nur, wenn er innerhalb der Frist des
  Abs 5 Z 1 selbst berechnet (sonst `none`: das Gesetz regelt es hier nicht).
* **Beispiel Geschäftslokal (`beispiel_geschaeftslokal`):** Monatsmiete 1 500 Euro auf fünf Jahre
  bestimmt: Bemessungsgrundlage 90 000 Euro, Gebühr 900 Euro; unbefristet 54 000 Euro und 540 Euro; der
  Wohnungsmietvertrag derselben Höhe: 0 Euro.

**Annahmen:** Das Entgelt wird als gleichbleibendes Monatsentgelt in Cent einschließlich aller
Nebenleistungen gegeben (Abs 2); die Gebühr rundet das Modell auf ganze Cent ab (das Gesetz sagt es in
Tarifpost 5 nicht). Gebührenschuldner und Entstehen der Gebührenschuld (§§ 16, 28 GebG) sind
Eingabe.

## Nicht modelliert

* Entstehen der Gebührenschuld (§ 16 GebG: im Allgemeinen mit der Unterzeichnung der Urkunde),
  Gebührenschuldner (§ 28), Gebührenanzeige (§ 31), Gebührenpflicht ohne Urkunde (§ 15), Rechtsfolgen
  unterbliebener Selbstberechnung (Gebührenerhöhung, § 9 Abs 1 GebG), Verordnung nach Abs 5 Z 2
  (Durchschnittssätze und Ausnahmen), Abs 5 Z 3, 5, 6 (Anmeldung, laufende Rechtsgeschäfte,
  Selbstberechnung durch Bestandnehmer).
* Gemischte Verträge (Wohnraum und Geschäftsraum in einem Vertrag, Wohnung mit Garage); Pachtverträge
  im Einzelnen (der VwGH sagt, die Befreiung gelte nur für Miete von Wohnraum, `Ro 2024/16/0004`);
  Wertsicherung und veränderliche Entgelte, Bewertung nach § 15 BewG bei schwankendem Entgelt
  (`Ro 2025/16/0004`: Abs 3 geht vor); Umsatzsteuer im Entgelt; Betriebskosten als Entgelt.
* Die Abgrenzung bestimmter und unbestimmter Dauer im Einzelnen (Gewicht und Wahrscheinlichkeit der
  Kündigungsgründe, VwGH Ra 2023/16/0059 RS 1 bis 5): Eingabe `Dauer`.
* Abs 4 Z 4 (Aufforderungsschreiben nach § 45 MRG, kein Bestandvertrag), Tarifpost 7 Abs 2 Z 3
  (Bürgschaft zu gebührenfreiem Mietvertrag, nur im Fall genannt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GebG.Mietvertrag

open Grundlagen

/-- Art des Bestandvertrags für die Gebührenbefreiung (Abs 1 und 4). -/
inductive Vertragsart where
  /-- Miete von Wohnräumen (Abs 4 Z 1, gebührenfrei; sachliche Bestimmung des Objekts). -/
  | wohnraum
  /-- Sonstiger Bestandvertrag, etwa Geschäftslokal, Garage, Grundstück (Abs 1 Z 1: 1 v.H.). -/
  | sonstig
  /-- Jagdpachtvertrag (Abs 1 Z 2: 2 v.H.). -/
  | jagdpacht
  /-- Urheber- und leistungsschutzrechtliche Nutzungsverträge, Patent-, Marken-, Musterlizenz
      (Abs 4 Z 2, gebührenfrei). -/
  | lizenz
  deriving DecidableEq, Repr

/-- Vertragsdauer im Sinn des Abs 3 (Eingabe, die Abgrenzung ist Rechtsfrage). Dauer in Monaten. -/
inductive Dauer where
  /-- Unbestimmte Vertragsdauer (Abs 3 Satz 1 erster Fall). -/
  | unbestimmt
  /-- Bestimmte Vertragsdauer in Monaten (Abs 3 Satz 1 zweiter Fall); ein Vorbehalt früherer
      Aufkündigung ändert nichts (Satz 2). -/
  | bestimmt (monate : Nat)
  /-- Bestimmte Dauer in Monaten, danach unbestimmt (etwa beiderseitiger Kündigungsverzicht, dann
      Fortsetzung auf unbestimmte Zeit; VwGH Ro 2025/16/0004 RS 9). -/
  | bestimmtDannUnbestimmt (monate : Nat)
  deriving DecidableEq, Repr

/-- Vertrag auf bestimmte Dauer mit einmaliger Verlängerungsoption des Mieters: die Option wird nach
    VwGH Ra 2023/16/0059 (Potestativbedingung, § 26 GebG) als unbedingt behandelt, die Dauer ist
    Basis plus Option (Lesart des Rechtssatzes für diesen Sachverhalt). -/
def dauerMitOption (basisMonate optionMonate : Nat) : Dauer :=
  .bestimmt (basisMonate + optionMonate)

/-- Bemessungsgrundlage in Cent (Abs 2 und 3): das gleichbleibende Monatsentgelt `monatlich` (Cent)
    zählt für die Dauer, der Jahreswert ist das Zwölffache. Bestimmte Dauer: hochgerechnet, höchstens
    das Achtzehnfache des Jahreswertes. Unbestimmte Dauer: Dreifaches des Jahreswertes. Kombination:
    der Deckel nur für den bestimmten Teil, dazu das Dreifache (VwGH Ro 2025/16/0003, 0004).
    `einmalig`: einmalige Leistungen (Abs 2). -/
def wert (d : Dauer) (monatlich einmalig : Nat) : Nat :=
  let jahreswert := 12 * monatlich
  match d with
  | .unbestimmt => 3 * jahreswert + einmalig
  | .bestimmt m => min (monatlich * m) (18 * jahreswert) + einmalig
  | .bestimmtDannUnbestimmt m => min (monatlich * m) (18 * jahreswert) + 3 * jahreswert + einmalig

/-- Gebührenfreiheit nach Abs 4 Z 1 bis 3. -/
inductive Befreiungsgrund where
  | wohnraum
  | lizenz
  | kleinbetrag
  deriving DecidableEq, Repr

/-- Ergebnis: befreit (mit Grund) oder Gebühr in Cent. -/
inductive Ergebnis where
  | befreit (grund : Befreiungsgrund)
  | gebuehr (cent : Nat)
  deriving DecidableEq, Repr

/-- Gebührensatz in vH nach Abs 1: 1 im Allgemeinen, 2 bei Jagdpacht; `none` bei den von Abs 4 Z 1
    und 2 erfassten Arten (dort befreit, kein Satz). -/
def satz : Vertragsart → Option Nat
  | .sonstig => some 1
  | .jagdpacht => some 2
  | .wohnraum | .lizenz => none

/-- 150 Euro in Cent (Abs 4 Z 3). -/
def kleinbetragGrenzeCent : Nat := 15000

/-- Gebühr nach § 33 TP 5 Abs 1 bis 4 GebG; Hundertsatzgebühr, abgerundet auf ganze Cent (Annahme). -/
def gebuehr (art : Vertragsart) (d : Dauer) (monatlich einmalig : Nat) : Ergebnis :=
  match art with
  | .wohnraum => .befreit .wohnraum
  | .lizenz => .befreit .lizenz
  | .sonstig | .jagdpacht =>
    if wert d monatlich einmalig ≤ kleinbetragGrenzeCent then .befreit .kleinbetrag
    else .gebuehr (wert d monatlich einmalig * ((satz art).getD 0) / 100)

/-- Abs 5 Z 1: Wer berechnet? Nur der Bestandgeber mit Inlandsbezug. `none` heißt: von Z 1 nicht
    erfasst (Bestandgeber ohne Wohnsitz, Sitz oder Betriebsstätte im Inland), nicht „keine Gebühr“. -/
def selbstberechnungPflicht (inlandsbezug : Bool) : Option Bool :=
  if inlandsbezug then some true else none

/-- Monate zu einem Datum addieren (der Tag bleibt). -/
def addMonate (d : Datum) (n : Nat) : Datum :=
  { jahr := d.jahr + (d.monat - 1 + n) / 12, monat := (d.monat - 1 + n) % 12 + 1, tag := d.tag }

/-- Abs 5 Z 1: Fälligkeitstag ist der 15. Tag des dem Entstehen der Gebührenschuld zweitfolgenden
    Monats. -/
def faelligkeit (entstehung : Datum) : Datum :=
  { addMonate entstehung 2 with tag := 15 }

/-- Abs 5 Z 4: Der Parteienvertreter ist befugt, innerhalb der Frist der Z 1 selbst zu berechnen. Die
    Fälligkeit ist der 15. des zweitfolgenden Monats nach dem Monat der Selbstberechnung. Die Frist der
    Z 1 endet am Fälligkeitstag (15.), eine Selbstberechnung am 16. des Fälligkeitsmonats ist zu spät.
    Erfolgt die Selbstberechnung nach der Frist der Z 1, regelt die Bestimmung die Befugnis nicht
    (`none`). -/
def faelligkeitParteienvertreter (entstehung selbstberechnung : Datum) : Option Datum :=
  let f := faelligkeit entstehung
  if selbstberechnung.jahr < f.jahr ∨
      (selbstberechnung.jahr = f.jahr ∧
        (selbstberechnung.monat < f.monat ∨
          (selbstberechnung.monat = f.monat ∧ selbstberechnung.tag ≤ f.tag))) then
    some (faelligkeit selbstberechnung)
  else none

/-! ### Sätze -/

/-- **Befund:** Wohnraummiete ist immer gebührenfrei (Abs 4 Z 1). -/
theorem wohnraum_immer_befreit (d : Dauer) (m e : Nat) :
    gebuehr .wohnraum d m e = .befreit .wohnraum := rfl

/-- **Befund:** Bei unbestimmter Dauer ist die Bemessungsgrundlage das Dreifache des Jahreswertes
    (ohne einmalige Leistungen); das ist die Höchstgrenze bei unbestimmter Dauer (Abs 3 Satz 1). -/
theorem unbestimmt_dreifacher_jahreswert (m : Nat) : wert .unbestimmt m 0 = 3 * (12 * m) := by
  simp [wert]

/-- **Befund:** Bei bestimmter Dauer überschreitet die Bemessungsgrundlage (ohne einmalige Leistungen)
    nie das Achtzehnfache des Jahreswertes. -/
theorem bestimmt_hoechstens_18_jahreswerte (n m : Nat) : wert (.bestimmt n) m 0 ≤ 18 * (12 * m) := by
  simp only [wert, Nat.add_zero]
  exact Nat.min_le_right _ _

/-- **Befund:** Ein längerer Vertrag auf bestimmte Dauer ist nie billiger. -/
theorem bestimmt_laenger_nie_billiger {n n' : Nat} (h : n ≤ n') (m e : Nat) :
    wert (.bestimmt n) m e ≤ wert (.bestimmt n') m e := by
  simp only [wert]
  have : m * n ≤ m * n' := Nat.mul_le_mul_left _ h
  omega

/-- **Befund:** Mehr Entgelt, nie weniger Bemessungsgrundlage. -/
theorem wert_monoton_entgelt (d : Dauer) {m m' : Nat} (h : m ≤ m') (e : Nat) :
    wert d m e ≤ wert d m' e := by
  cases d with
  | unbestimmt => simp only [wert]; omega
  | bestimmt n =>
    simp only [wert]
    have : m * n ≤ m' * n := Nat.mul_le_mul_right _ h
    rw [Nat.mul_comm m n, Nat.mul_comm m' n] at *
    omega
  | bestimmtDannUnbestimmt n =>
    simp only [wert]
    have : m * n ≤ m' * n := Nat.mul_le_mul_right _ h
    rw [Nat.mul_comm m n, Nat.mul_comm m' n] at *
    omega

/-- **Befund:** Ein Vertrag auf bestimmte Dauer unter 36 Monaten hat bei positivem Entgelt eine
    kleinere Bemessungsgrundlage als ein unbefristeter. -/
theorem kurz_bestimmt_billiger_als_unbestimmt {n : Nat} (h : n < 36) {m : Nat} (hm : 0 < m) (e : Nat) :
    wert (.bestimmt n) m e < wert .unbestimmt m e := by
  simp only [wert]
  have : m * n < m * 36 := Nat.mul_lt_mul_of_pos_left h hm
  omega

/-- **Befund:** Ab 36 Monaten bestimmter Dauer ist die Bemessungsgrundlage mindestens so groß wie bei
    unbestimmter Dauer (der Deckel von 18 Jahreswerten liegt über dem Dreifachen). -/
theorem lang_bestimmt_nie_billiger_als_unbestimmt {n : Nat} (h : 36 ≤ n) (m e : Nat) :
    wert .unbestimmt m e ≤ wert (.bestimmt n) m e := by
  simp only [wert]
  have : m * 36 ≤ m * n := Nat.mul_le_mul_left _ h
  omega

/-- **Befund (Rechtssatz Ro 2025/16/0003):** Bei bestimmter Dauer von mindestens 18 Jahren (216 Monate)
    mit anschließender unbestimmter Dauer überschreitet die Bemessungsgrundlage bei positivem Entgelt
    das 18-fache des Jahreswertes. -/
theorem kombination_ueber_deckel {n : Nat} (h : 216 ≤ n) {m : Nat} (hm : 0 < m) :
    18 * (12 * m) < wert (.bestimmtDannUnbestimmt n) m 0 := by
  simp only [wert]
  have : m * 216 ≤ m * n := Nat.mul_le_mul_left _ h
  omega

/-- **Befund:** Der Fälligkeitstag ist immer der 15. -/
theorem faelligkeit_tag_15 (d : Datum) : (faelligkeit d).tag = 15 := rfl

/-- **Befund:** Rechnet der Parteienvertreter am Tag des Entstehens selbst, ist die Fälligkeit
    dieselbe wie beim Bestandgeber. -/
theorem parteienvertreter_gleich_monat (d : Datum) (h : 0 < d.monat) (h' : d.monat ≤ 12) (ht : 0 < d.tag) :
    faelligkeitParteienvertreter d d = some (faelligkeit d) := by
  obtain ⟨j, m, t⟩ := d
  simp only at h h' ht
  simp [faelligkeitParteienvertreter, faelligkeit, addMonate]
  omega

/-! ### Beispiele -/

/-- Geschäftslokal: Monatsmiete 1 500 Euro, fünf Jahre bestimmt: 900 Euro; unbefristet 540 Euro;
    Wohnung: befreit; Jagdpacht (2 v.H.) mit 1 000 Euro im Monat auf 5 Jahre: 1 200 Euro. -/
theorem beispiel_geschaeftslokal :
    wert (.bestimmt 60) 150000 0 = 9000000 ∧
    gebuehr .sonstig (.bestimmt 60) 150000 0 = .gebuehr 90000 ∧
    gebuehr .sonstig .unbestimmt 150000 0 = .gebuehr 54000 ∧
    gebuehr .wohnraum (.bestimmt 60) 150000 0 = .befreit .wohnraum ∧
    gebuehr .jagdpacht (.bestimmt 60) 100000 0 = .gebuehr 120000 := by
  decide

/-- Alle Ausgänge der Gebührenermittlung: Lizenz befreit, Kleinbetrag befreit (Bemessungsgrundlage 149,76 Euro bleibt
    frei, 150,12 Euro nicht), Wohnraum befreit, Gebühr. -/
theorem beispiel_ausgaenge :
    gebuehr .lizenz .unbestimmt 1000000 0 = .befreit .lizenz ∧
    gebuehr .sonstig .unbestimmt 417 0 = .gebuehr 150 ∧
    wert .unbestimmt 417 0 = 15012 ∧
    gebuehr .sonstig .unbestimmt 416 0 = .befreit .kleinbetrag ∧
    wert .unbestimmt 416 0 = 14976 ∧
    gebuehr .sonstig (.bestimmtDannUnbestimmt 240) 100000 0 = .gebuehr 252000 := by
  decide

/-- Bemessung bei Option: 10 Jahre plus Option 10 Jahre sind wie 20 Jahre bestimmt, mit Deckel von 18
    Jahreswerten. -/
example : wert (dauerMitOption 120 120) 100000 0 = 21600000 ∧ wert (.bestimmt 240) 100000 0 = 21600000 := by
  decide

/-- Fälligkeit: Vertrag am 20. November 2026 unterzeichnet: fällig am 15. Jänner 2027. Ein
    Parteienvertreter, der im Dezember 2026 rechnet, zahlt bis 15. Februar 2027; im Februar 2027
    (nach der Frist) regelt das Gesetz es nicht. -/
theorem beispiel_faelligkeit :
    faelligkeit ⟨2026, 11, 20⟩ = ⟨2027, 1, 15⟩ ∧
    faelligkeitParteienvertreter ⟨2026, 11, 20⟩ ⟨2026, 12, 20⟩ = some ⟨2027, 2, 15⟩ ∧
    faelligkeitParteienvertreter ⟨2026, 11, 20⟩ ⟨2027, 2, 1⟩ = none ∧
    faelligkeitParteienvertreter ⟨2026, 11, 20⟩ ⟨2027, 1, 15⟩ = some ⟨2027, 3, 15⟩ ∧
    faelligkeitParteienvertreter ⟨2026, 11, 20⟩ ⟨2027, 1, 16⟩ = none ∧
    faelligkeit ⟨2026, 12, 31⟩ = ⟨2027, 2, 15⟩ := by
  decide

/-- Abs 5 Z 1: nur Bestandgeber mit Inlandsbezug ist erfasst. -/
example : selbstberechnungPflicht true = some true ∧ selbstberechnungPflicht false = none := by decide

end AustrianLawLean.GebG.Mietvertrag
