import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Bewohnerversammlung, Personal, Geschenkverbot, Dokumentation (§§ 6, 7, 9, 12, 14 Abs 6)

Fassung: RIS, Landesrecht Tirol, Gesamte Rechtsvorschrift für Heim- und Pflegeleistungsgesetz, Tiroler, Fassung vom 25. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000318`, StF LGBl Nr 23/2005. Dokumentnummern: § 6 `LTI40015256`, § 7 `LTI40052266`, § 9 `LTI40052218`,
§ 12 `LTI40015262`, § 14 `LTI40051090`. Frühere Fassungen: § 7 `LTI40015257` (1. 7. 2005 bis 31. 8. 2024) und `LTI40051087`
(1. 9. 2024 bis 9. 5. 2025), § 9 `LTI40015259` (1. 7. 2005 bis 31. 8. 2024) und `LTI40051089` (1. 9. 2024 bis 5. 5. 2025), § 14 `LTI40042062` (1. 1. 2019 bis 31. 8. 2024).

Zitate (wörtlich nach dem RIS-Text):
* **§ 6 Abs 3 Satz 2 THPG:** „Der Heimträger hat die Pflege- und Therapiedokumentation nach der Beendigung des Heimaufenthaltes des betreffenden Heimbewohners für zehn Jahre aufzubewahren.“
* **§ 7 Abs 5 THPG:** „Der Heimträger hat dafür zu sorgen, dass auf Verlangen von mindestens einem Zehntel der Heimbewohner, jedoch nicht weniger als fünf Personen, eine Versammlung der Heimbewohner durchgeführt wird“
* **§ 7 Abs 5 THPG:** „Nimmt an einer solchen Versammlung mindestens ein Drittel der Heimbewohner teil, so hat der Heimträger auf Verlangen der einfachen Mehrheit der Anwesenden die Wahl eines Heimbeirates zu organisieren, der aus mindestens drei und höchstens fünf Vertretern der Heimbewohner besteht.“
* **§ 7 Abs 6 THPG:** „Sofern Freiheitsbeschränkungen in Heimen nicht aufgrund bundesgesetzlicher Vorschriften zulässig sind, darf niemand gegen seinen Willen in ein Heim verbracht oder daran gehindert werden, dieses wieder zu verlassen.“
* **§ 7 Abs 7 lit e THPG:** „Zugang zu einem Telefon, zum Rundfunk (Hörfunk und Fernsehen) und zum Internet haben“
* **§ 9 Abs 4 THPG:** „Der Heimträger hat in Heimen mit mehr als 50 Personen eine geeignete Person, die zur Ausübung des gehobenen Dienstes für Gesundheits- und Krankenpflege berechtigt ist und die erforderlichen weiteren berufsrechtlichen Qualifikationen aufweist, mit der Pflegeleitung des Heimes zu betrauen.“
* **§ 12 Satz 3 THPG:** „Ausnahmen sind nur zulässig bei Zuwendungen geringen Wertes oder bei Zuwendungen, die unter Aufnahme eines Notariatsakts für wohltätige oder gemeinnützige Zwecke gewährt werden.“
* **§ 14 Abs 6 THPG:** „Der Heimträger hat der Landesregierung die geplante Einstellung des Betriebes eines Heimes sowie einen beabsichtigten Trägerwechsel mindestens vier Monate vor dem jeweils beabsichtigten Zeitpunkt schriftlich anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) ‚Mindestens ein Zehntel, jedoch nicht weniger als fünf‘: beide Untergrenzen gelten zugleich (`versammlungZuVeranlassen`).
(2) ‚Einfache Mehrheit der Anwesenden‘: mehr Ja-Stimmen als die Hälfte der Anwesenden. Wie Enthaltungen zählen, sagt der Text
    nicht; das Modell zählt sie wie die Anwesenden, die nicht zustimmen.
(3) „Für zehn Jahre“ ab der Beendigung: Der Jahrestag ist der letzte Tag der Aufbewahrung (§ 902 Abs 2 ABGB als Lesart). An
    einem bloßen Zeitablauf wird nichts verschoben.
(4) Die Zählung „mehr als 50 Personen“ meint nach § 9 Abs 2 die Personen, für die das Heim bestimmt ist.
(5) Ob eine Zuwendung von geringem Wert ist, ist eine Wertung; einen Betrag nennt das Gesetz nicht.
(6) Die „Testierung vor Gericht“ steht dem Notariatsakt gleich (§ 12 letzter Satz); ob die Zuwendung wohltätig oder
    gemeinnützig ist, ist eine Eingabe.

## Geltungsbeginn

Das Gesetz trat am 1. Juli 2005 in Kraft (§ 53 Abs 1). § 7 Abs 7 lit e nennt Rundfunk und Internet seit der Fassung ab
1. September 2024; davor nur ‚Zugang zu einem Telefon‘. § 14 Abs 6 verlangte vor dem 1. September 2024 die Meldung der
Einstellung sechs Monate vorher und nannte den Trägerwechsel nicht; das Modell prüft diese Fassung ab 1. Jänner 2019. Die
Frist selbst rechnet `TirHPG.Anzeige` (dort nur in der heutigen Fassung).

## Rechtsprechung

Im RIS abgefragt (Lvwg und Vwgh, Entscheidungstexte und Rechtssätze: ‚THPG‘, ‚Tiroler Heim- und Pflegeleistungsgesetz‘,
Stand 25. Dezember 2026): keine Treffer zu den §§ 6, 7, 9 und 12. Nachgeholt: Justiz, Entscheidungstexte (‚THPG‘, ‚Heim- und
Pflegeleistungsgesetz‘): je ein Treffer, 1 Ob 60/23i (Pflegeregress, siehe `TirHPG.Kostenersatz`); LVwG (‚THPG‘, vier Treffer):
keiner zu §§ 6, 7, 9 oder 12 (zwei zur Aufsicht nach § 14 Abs 3, die hier nicht gerechnet ist).

## Befunde

* **Fünf Bewohner sind nötig, auch wenn ein Zehntel weniger wäre (`versammlung_fuenf_minimum`);** in großen Heimen zählt das
  Zehntel (`versammlung_zehntel`).
* **Ein Heimbeirat verlangt zwei Dinge zugleich (`beirat_braucht_beides`):** ein Drittel Teilnahme und die Mehrheit der
  Anwesenden.
* **Geschenke (`geschenk_nie_ohne_ausnahme`):** Ein Notariatsakt ohne wohltätigen oder gemeinnützigen Zweck hilft nicht
  (`notariatsakt_ohne_zweck`).

## Nicht modelliert

§ 6 Abs 1, 2 und 4 (Inhalt der Dokumentation, Verordnung), § 7 Abs 1 bis 4, Abs 7 lit a bis d und f bis j sowie Abs 8 (Pflichten
ohne Zahl oder Bedingung), § 8 (Heimanwalt), § 9 Abs 1, 3, 5 und 6, § 10 und § 11 (Verschwiegenheit, Auskunft), § 13, § 14
Abs 1 bis 3, 7 bis 9. Die Anzeige und die Untersagung stehen in `TirHPG.Anzeige`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 3, § 7 Abs 5 bis 7, § 9 Abs 2 und 4, § 12, § 14 Abs 6 THPG (Landesrecht Tirol) | `versammlung_fuenf_minimum`, `versammlung_zehntel`, `beirat_braucht_beides`, `notariatsakt_ohne_zweck`, `einstellungsfrist_neu`

namespace AustrianLawLean.TirHPG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-! ## Geltungsbeginn -/

/-- § 53 Abs 1: Vor diesem Tag galt das Gesetz nicht. -/
def giltAb : Datum := ⟨2005, 7, 1⟩

/-! ## Versammlung und Heimbeirat (§ 7 Abs 5) -/

/-- § 7 Abs 5 Satz 1: Eine Versammlung ist zu veranlassen, wenn mindestens ein Zehntel der `bewohner` und nicht weniger als fünf
    Personen (`verlangen`) sie verlangen (Annahme 1). `none`: mehr Verlangende als Bewohner gibt es nicht. -/
def versammlungNoetig (bewohner verlangen : Nat) : Option Bool :=
  if bewohner < verlangen then none else some (decide (bewohner ≤ 10 * verlangen ∧ 5 ≤ verlangen))

/-- § 7 Abs 5 am `stichtag` (Tag des Verlangens): `none` vor dem 1. Juli 2005. -/
def versammlungZuVeranlassen (stichtag : Datum) (bewohner verlangen : Nat) : Option Bool :=
  if Datum.lt stichtag giltAb then none else versammlungNoetig bewohner verlangen

/-- **Fünf als Untergrenze:** Vier Bewohner reichen nie, gleich wie klein das Heim ist. -/
theorem versammlung_fuenf_minimum (n v : Nat) (h : v < 5) : versammlungNoetig n v ≠ some true := by
  unfold versammlungNoetig
  split
  · simp
  · simp; omega

/-- Beispiel: Anwendung auf vier Verlangende. -/
example : versammlungNoetig 20 4 ≠ some true := versammlung_fuenf_minimum 20 4 (by decide)

/-- **Zehntel:** Bei 100 Bewohnern reichen 10, nicht 9; bei 101 braucht es 11. -/
theorem versammlung_zehntel :
    versammlungNoetig 100 10 = some true ∧ versammlungNoetig 100 9 = some false ∧
      versammlungNoetig 101 10 = some false ∧ versammlungNoetig 101 11 = some true ∧
      versammlungNoetig 30 5 = some true ∧ versammlungNoetig 50 5 = some true ∧ versammlungNoetig 51 5 = some false ∧
      versammlungNoetig 10 20 = none ∧ versammlungNoetig 10 10 = some true ∧ versammlungNoetig 10 11 = none := by
  decide

example : versammlungZuVeranlassen ⟨2005, 6, 30⟩ 40 20 = none ∧ versammlungZuVeranlassen ⟨2005, 7, 1⟩ 40 20 = some true := by
  decide +kernel

/-- § 7 Abs 5 Satz 2: Die Wahl eines Heimbeirats ist zu organisieren, wenn mindestens ein Drittel der `bewohner` an der Versammlung
    teilnimmt und die einfache Mehrheit der Anwesenden (`dafuer`) es verlangt (Annahme 2). Ob die Versammlung selbst nach Satz 1
    zustande kam, wird vorausgesetzt. `none`: mehr Anwesende als Bewohner oder mehr Stimmen als Anwesende. -/
def beiratswahlZuOrganisieren (bewohner anwesend dafuer : Nat) : Option Bool :=
  if bewohner < anwesend ∨ anwesend < dafuer then none
  else some (decide (bewohner ≤ 3 * anwesend ∧ anwesend < 2 * dafuer))

/-- **Beide Bedingungen:** Ohne ein Drittel Teilnahme keine Wahl, auch wenn alle Anwesenden dafür sind; mit Drittel und genau der
    Hälfte Zustimmung ebenfalls nicht. -/
theorem beirat_braucht_beides :
    beiratswahlZuOrganisieren 60 19 19 = some false ∧ beiratswahlZuOrganisieren 60 20 10 = some false ∧
      beiratswahlZuOrganisieren 60 20 11 = some true ∧ beiratswahlZuOrganisieren 61 20 20 = some false ∧
      beiratswahlZuOrganisieren 61 21 11 = some true ∧ beiratswahlZuOrganisieren 30 40 40 = none ∧
      beiratswahlZuOrganisieren 30 30 31 = none := by
  decide

/-- Nehmen alle Bewohner teil, ist die Eingabe möglich. -/
example : beiratswahlZuOrganisieren 30 30 16 = some true := by decide

/-- § 7 Abs 5 Satz 2: Der Heimbeirat besteht aus mindestens drei und höchstens fünf Vertretern. -/
def beiratGroesseZulaessig (vertreter : Nat) : Bool := decide (3 ≤ vertreter ∧ vertreter ≤ 5)

example : beiratGroesseZulaessig 2 = false ∧ beiratGroesseZulaessig 3 = true ∧ beiratGroesseZulaessig 5 = true ∧
    beiratGroesseZulaessig 6 = false := by decide

/-- § 7 Abs 5 Satz 4: Ein gewählter Heimbeirat ist mindestens zweimal im Jahr einzuberufen. -/
def einberufungenGenuegen (anzahl : Nat) : Bool := decide (2 ≤ anzahl)

example : einberufungenGenuegen 1 = false ∧ einberufungenGenuegen 2 = true := by decide

/-! ## Freiheit (§ 7 Abs 6) -/

/-- § 7 Abs 6: Jemanden gegen seinen Willen ins Heim zu bringen oder am Verlassen zu hindern ist nur zulässig, soweit
    bundesgesetzliche Vorschriften die Beschränkung erlauben (`bundesrechtlichZulaessig`, Wertung; etwa nach dem
    Heimaufenthaltsgesetz, das das Modell nicht prüft). `gegenWillen`: Tatsache. -/
def abs6StehtNichtEntgegen (gegenWillen : Bool) (bundesrechtlichZulaessig : Wertung) : Wertung :=
  if gegenWillen then bundesrechtlichZulaessig else .ja

/-- **Ohne bundesrechtliche Grundlage nie:** Gegen den Willen ist es nur mit ihr zulässig; mit Zustimmung steht § 7 Abs 6 nicht
    entgegen. -/
theorem freiheit_nur_mit_bundesrecht :
    abs6StehtNichtEntgegen true .nein = .nein ∧ abs6StehtNichtEntgegen true .offen = .offen ∧ abs6StehtNichtEntgegen true .ja = .ja ∧
      abs6StehtNichtEntgegen false .nein = .ja := by decide

/-! ## Ausstattung (§ 7 Abs 7 lit e) -/

/-- Die Fassung des § 7 Abs 7 lit e, die Rundfunk und Internet nennt, gilt ab diesem Tag (`LTI40051087`). -/
def rundfunkInternetAb : Datum := ⟨2024, 9, 1⟩

/-- § 7 Abs 7 lit e: Welche Zugänge die Bestimmung am `stichtag` ausdrücklich nennt, als Paar (Telefon, Rundfunk und Internet).
    `false` heißt nur ‚nicht genannt‘: Abs 7 zählt „insbesondere“ auf. Vor dem 1. Juli 2005 (§ 53 Abs 1) `none`. -/
def genannteZugaenge (stichtag : Datum) : Option (Bool × Bool) :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none
  else some (true, Datum.le rundfunkInternetAb stichtag)

/-- **Internet ausdrücklich erst ab 1. September 2024:** Am Vortag nennt lit e nur das Telefon. -/
theorem internet_erst_ab_september_2024 :
    genannteZugaenge ⟨2024, 8, 31⟩ = some (true, false) ∧ genannteZugaenge ⟨2024, 9, 1⟩ = some (true, true) ∧
      genannteZugaenge ⟨2005, 6, 30⟩ = none := by decide +kernel

/-! ## Personal (§ 9 Abs 2 und 4) -/

/-- § 9 Abs 2 und 4: Für Heime für mehr als 50 Personen sind ein Personalkonzept und eine Pflegedienstleitung mit der nötigen
    Berufsberechtigung vorgesehen. Die Pflicht steht seit 2005 im Text (früher ‚Heimleiter‘ statt ‚Wirtschaftsleiter‘).
    `plaetze` sind die Personen, für die das Heim bestimmt ist (Lesart, Annahme 4; Abs 4 sagt ‚mit mehr als 50 Personen‘, was
    auch die Belegung meinen könnte). -/
def pflegedienstleitungNoetig (stichtag : Datum) (plaetze : Nat) : Option Bool :=
  if Datum.lt stichtag giltAb then none else some (decide (50 < plaetze))

/-- **Grenze 50:** Bei 50 Plätzen nicht, ab 51 schon. -/
theorem pflegedienstleitung_grenze :
    pflegedienstleitungNoetig ⟨2026, 1, 1⟩ 50 = some false ∧ pflegedienstleitungNoetig ⟨2026, 1, 1⟩ 51 = some true ∧
      pflegedienstleitungNoetig ⟨2005, 6, 30⟩ 80 = none := by decide +kernel

/-! ## Geschenkverbot (§ 12) -/

/-- § 12: Eine über das vereinbarte Entgelt hinausgehende Zuwendung an den Heimträger oder an im Heim tätige Personen ist nur zulässig
    bei geringem Wert (`geringerWert`, Wertung, Annahme 5) oder mit Notariatsakt oder gerichtlicher Testierung
    (`formGewahrt`, Tatsache) für wohltätige oder gemeinnützige Zwecke (`zweck`, Annahme 6). -/
def zuwendungErlaubt (geringerWert : Wertung) (formGewahrt : Bool) (zweck : Wertung) : Wertung :=
  oder geringerWert (und (ofBool formGewahrt) zweck)

/-- § 12 am `stichtag` (Tag der Zuwendung): `none` vor dem 1. Juli 2005. -/
def zuwendungZulaessig (stichtag : Datum) (geringerWert : Wertung) (formGewahrt : Bool) (zweck : Wertung) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (zuwendungErlaubt geringerWert formGewahrt zweck)

/-- **Ohne Ausnahme verboten:** Ist der Wert nicht gering und fehlt die Form, ist die Zuwendung nie zulässig. -/
theorem geschenk_nie_ohne_ausnahme (z : Wertung) : zuwendungErlaubt .nein false z = .nein := by cases z <;> rfl

/-- **Form allein genügt nicht:** Ein Notariatsakt ohne wohltätigen oder gemeinnützigen Zweck macht die Zuwendung nicht zulässig;
    eine geringwertige braucht weder Form noch Zweck. -/
theorem notariatsakt_ohne_zweck :
    zuwendungErlaubt .nein true .nein = .nein ∧ zuwendungErlaubt .nein true .ja = .ja ∧
      zuwendungErlaubt .ja false .nein = .ja ∧ zuwendungErlaubt .offen true .nein = .offen := by decide

example : zuwendungZulaessig ⟨2005, 6, 30⟩ .nein false .nein = none ∧
    zuwendungZulaessig ⟨2026, 1, 1⟩ .nein false .nein = some .nein := by decide +kernel

/-! ## Dokumentation (§ 6 Abs 3) -/

/-- § 6 Abs 3: Letzter Tag der Aufbewahrung der Pflege- und Therapiedokumentation nach Beendigung des Heimaufenthalts
    (Annahme 3). -/
def aufbewahrungBis (ende : Datum) : Datum := ende.plusJahre 10

/-- § 6 Abs 3: Ist die Dokumentation am `tag` noch aufzubewahren? -/
def aufzubewahren (ende tag : Datum) : Bool := Datum.le tag (aufbewahrungBis ende)

/-- **Zehn Jahre, am Jahrestag noch:** Nach einem Ende am 15. März 2026 noch am 15. März 2036, nicht mehr am 16. März. -/
theorem zehn_jahre_aufbewahren :
    aufzubewahren ⟨2026, 3, 15⟩ ⟨2036, 3, 15⟩ = true ∧ aufzubewahren ⟨2026, 3, 15⟩ ⟨2036, 3, 16⟩ = false ∧
      aufbewahrungBis ⟨2028, 2, 29⟩ = ⟨2038, 2, 28⟩ := by decide +kernel

/-! ## Vorlaufzeit bei Einstellung (§ 14 Abs 6) -/

/-- Die heutige Fassung des § 14 Abs 6 gilt ab diesem Tag (`LTI40051090`). -/
def abs6Neu : Datum := ⟨2024, 9, 1⟩

/-- § 14 Abs 6: Vorlaufzeit in Monaten für die Anzeige der geplanten Einstellung, je nach dem Tag (`stichtag`) der Anzeige
    (Lesart; welches Recht für eine Einstellung kurz nach dem 1. September 2024 galt, die vor und nach diesem Tag verschieden
    anzuzeigen war, sagt der Text nicht). Vor dem 1. Jänner 2019 ist die Fassung nicht geprüft (`none`); vom 1. Jänner 2019 bis 31. August 2024 sechs
    Monate, seit 1. September 2024 vier. `traegerwechsel`: Seit der heutigen Fassung ist auch er anzuzeigen; davor nannte § 14
    Abs 6 ihn nicht (`some none`: nach dieser Bestimmung keine Frist). -/
def vorlaufMonate (stichtag : Datum) (traegerwechsel : Bool) : Option (Option Nat) :=
  if Datum.lt stichtag ⟨2019, 1, 1⟩ then none
  else if Datum.lt stichtag abs6Neu then some (if traegerwechsel then none else some 6)
  else some (some 4)

/-- **Heute vier Monate, früher sechs:** An den beiden Tagen um die Änderung, für Einstellung und Trägerwechsel. -/
theorem einstellungsfrist_neu :
    vorlaufMonate ⟨2024, 8, 31⟩ false = some (some 6) ∧ vorlaufMonate ⟨2024, 9, 1⟩ false = some (some 4) ∧
      vorlaufMonate ⟨2024, 8, 31⟩ true = some none ∧ vorlaufMonate ⟨2024, 9, 1⟩ true = some (some 4) ∧
      vorlaufMonate ⟨2018, 12, 31⟩ false = none := by decide +kernel

end AustrianLawLean.TirHPG.Betrieb
