import AustrianLawLean.GesAusG.Voraussetzungen
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Umwandlungsgesetz: Umwandlung einer Kapitalgesellschaft (§§ 1, 2, 5 UmwG)

Eine GmbH oder AG kann umgewandelt werden: Das Unternehmen geht im Ganzen auf den **Hauptgesellschafter** über (§ 2) oder auf eine neue Personengesellschaft, also eine OG oder KG (§ 5). Die Kapitalgesellschaft endet dabei ohne Abwicklung. Wer ausscheidet, bekommt Geld, die **Barabfindung**. Dieses Modul rechnet, wer umwandeln kann, wer zustimmen muss und wann die Barabfindung zu zahlen ist. Den Ablauf rechnet `UmwG.Ablauf`, den Rest des § 5 `UmwG.Errichtung`, das Übergangsrecht `UmwG.Uebergang`.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Umwandlungsgesetz (UmwG, Gesetzesnummer `10003417`): § 1 (`NOR40070271`), § 2 (`NOR40254320`), § 5 (`NOR40070274`). Das UmgrStG (Art II, §§ 7 bis 11) knüpft an diese Umwandlung an: `AustrianLawLean.UmgrStG.Umwandlung`.

Verwendet wird auch § 1 Abs 3 des Gesellschafter-Ausschlussgesetzes (GesAusG, `20004778`, `NOR40109030`).

Zitate:
* **§ 1 UmwG:** „Kapitalgesellschaften können nach Maßgabe der folgenden Bestimmungen unter Ausschluß der Abwicklung durch Übertragung des Unternehmens im Weg der Gesamtrechtsnachfolge auf einen Gesellschafter
  oder in eine offene Gesellschaft oder Kommanditgesellschaft (Nachfolgerechtsträger) umgewandelt werden.“
* **§ 2 Abs 1 Satz 1 UmwG:** „Die Hauptversammlung (Generalversammlung) der Kapitalgesellschaft kann die Umwandlung durch Übertragung des Unternehmens auf den Hauptgesellschafter beschließen, wenn ihm Anteilsrechte
  an mindestens neun Zehnteln des Grundkapitals (Stammkapitals) gehören und er für die Umwandlung stimmt, es sei denn, dass der Hauptgesellschafter eine Aktiengesellschaft, eine Gesellschaft mit beschränkter Haftung
  oder sonst eine Kapitalgesellschaft im Sinn des § 2 Z 1 EU-Umgründungsgesetz (EU-UmgrG) oder des § 27 Z 2 EU-UmgrG mit Sitz in einem Mitgliedstaat im Sinn des § 2 Z 2 EU-UmgrG ist.“
* **§ 2 Abs 1 Satz 2 UmwG:** „Hiebei werden eigene Aktien der Kapitalgesellschaft den Gesellschaftern nach dem Verhältnis ihrer Anteilsrechte zugerechnet.“
* **§ 2 Abs 2 Z 3 Satz 1, 4 und 5 UmwG:** „Der Hauptgesellschafter hat den anderen Gesellschaftern und den Berechtigten aus von der Gesellschaft eingeräumten Rechten zum Bezug von Anteilen (Umtausch-, Bezugs-,
  Optionsrechte oder ähnliche Rechte) eine angemessene Barabfindung zu gewähren. […] Die Barabfindung ist zwei Monate nach dem Tag fällig, an dem die Eintragung der Umwandlung gemäß § 10 UGB als bekannt gemacht gilt;
  der Anspruch verjährt innerhalb von drei Jahren. Die Barabfindung ist ab dem der Beschlussfassung durch die Gesellschafterversammlung folgenden Tag bis zur Fälligkeit mit jährlich zwei Prozentpunkten über dem jeweils
  geltenden Basiszinssatz zu verzinsen.“
* **§ 5 Abs 1 Satz 2 und 3 UmwG:** „An dieser Personengesellschaft müssen Personen, deren Anteilsrechte zumindest neun Zehntel des Grundkapitals (Stammkapitals) der Kapitalgesellschaft umfassen, beteiligt sein; die übrigen
  Gesellschafter haben einen Anspruch auf Abfindung. Neue Gesellschafter dürfen höchstens im Umfang von einem Zehntel der Anteilsrechte am Grundkapital (Stammkapital) hinzutreten.“
* **§ 5 Abs 2 Satz 1 und 2 UmwG:** „Der Umwandlungsbeschluss bedarf der Zustimmung von neun Zehnteln des gesamten Grundkapitals (Stammkapitals), wenn ein Gesellschafter diese Anteile hält; § 1 Abs. 3 GesAusG gilt
  sinngemäß. Ansonsten bedarf der Umwandlungsbeschluss der Zustimmung aller Gesellschafter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 6 UmwG (Justiz und VwGH), gelesen als Rechtssätze. Zu den neun Zehnteln, den Zinsen und der Verjährung der Barabfindung fand sich keiner. Die übrigen stehen in `UmwG.Ablauf` und `UmwG.Errichtung`.

* **OGH RS0109697** (6 Ob 335/97a, 7 Ob 38/98h), zum alten § 5: »Der Minderheitsgesellschafter einer Gesellschaft mit beschränkter Haftung hat gegen die mit qualifizierter Mehrheit von den Hauptgesellschaftern beschlossene errichtende Umwandlung der Gesellschaft mit beschränkter Haftung in eine Kommanditgesellschaft kein Zustimmungsrecht (Vetorecht), selbst wenn ihm in der übertragenden Gesellschaft ein Aufgriffsrecht (Sonderrecht) eingeräumt ist.« Seit 20. Mai 2006 gilt das nur mehr, wenn ein Gesellschafter neun Zehntel hält; sonst müssen alle zustimmen (`zustimmung`).

**Materialien:** Erläuterungen zur Regierungsvorlage 32 BlgNR XX. GP zur Fassung 1996 (Verjährung, siehe Auslegung) und 171 BlgNR XXIII. GP: Eine Umwandlung auf eine Kapitalgesellschaft mit Sitz in Österreich oder einem anderen Staat der EU oder des EWR ist seit 2007 nicht mehr möglich, dafür gibt es die Verschmelzung und den Gesellschafterausschluss. Auf eine Kapitalgesellschaft aus einem Staat außerhalb davon bleibt sie zulässig.

## Befunde

* **Neun Zehntel, nicht „mehr als“ (`hauptgesellschafter_neun_zehntel`):** Der Hauptgesellschafter braucht mindestens neun Zehntel; genau neun Zehntel genügen (z. B. 90 000 von 100 000 Anteilen), 89 999 nicht.
  Er muss für die Umwandlung stimmen, und auf eine Kapitalgesellschaft mit Sitz in Österreich oder einem anderen Staat der EU oder des EWR kann man nicht nach § 2 umwandeln.
* **Zinsen der Barabfindung (`abfindung_zinsen`):** Die Verzinsung läuft vom Tag nach der Beschlussfassung bis zur Fälligkeit mit dem Basiszinssatz plus zwei Prozentpunkte; die Fälligkeit liegt zwei Monate nach der
  Bekanntmachung der Eintragung. Bei 1 000 000 Euro, 3 % Basiszinssatz (also 5 % Zinssatz) und 100 Tagen sind das (abgerundet) 13 698,63 Euro.
* **Zustimmung bei der Personengesellschaft (`zustimmung_neun_zehntel_oder_alle`):** Hält ein Gesellschafter neun Zehntel, genügt dessen Zustimmung; sonst müssen alle Gesellschafter zustimmen.
  Neue Gesellschafter dürfen höchstens ein Zehntel der Anteilsrechte erhalten (`personengesellschaft_hoechstens_ein_zehntel_neu`).
* **Eigene Aktien zählen einfach nicht mit** (`eigene_aktien_abziehen`): Das Gesetz rechnet sie allen Gesellschaftern im Verhältnis zu. Das Ergebnis ist immer dasselbe, wie wenn man sie vom Grundkapital abzieht. Wer 81 von 100 Aktien hält, erreicht neun Zehntel, wenn die Gesellschaft selbst 10 hält.
* **Die Barabfindung verjährt drei Jahre nach der Fälligkeit** (`abfindung_verjaehrung`), also drei Jahre und zwei Monate nach der Eintragung.

## Auslegung

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der Verjährung (§ 2 Abs 2 Z 3 Satz 4):** Das Gesetz sagt nur, dass „der Anspruch verjährt innerhalb von drei Jahren“, nicht ab wann. `abfindungVerjaehrt` rechnet ab der Fälligkeit. So die Erläuterungen (32 BlgNR XX. GP, zur Fassung 1996): ‚Zugleich beginnt die dreijährige Verjährungsfrist.‘ Das entspricht § 1478 ABGB, wonach die Frist läuft, sobald man das Recht ausüben kann.
* **Fälligkeit an einem freien Tag:** Fällt sie auf einen Sonntag oder Feiertag, genügt die Zahlung am nächsten Werktag (§ 903 Satz 3 ABGB). Beim Samstag ist das `offen`, weil § 903 ihn nicht nennt, Art 5 des Europäischen Fristenübereinkommens aber schon (`letzterZahltag`). Ob dann auch die Verjährung später beginnt, sagt das Gesetz nicht. Die Tage, um die sie sich verschieben würde, sind `offen`.
* **Eigene Geschäftsanteile einer GmbH:** § 2 Abs 1 spricht nur von Aktien. Hängt das Ergebnis bei einer GmbH davon ab, ist es `offen` (`neunZehntelErreicht`, `pruefe`).
* **Anteile verbundener Unternehmen** zählen nach § 5 Abs 2 mit, wenn die Verbindung im ganzen letzten Jahr vor dem Beschluss bestand (§ 1 Abs 3 GesAusG, `anteileMitVerbundenen`). § 2 Abs 1 verweist darauf nicht. Dort zählen im Modell nur die eigenen Anteile.

## Zeitlicher Bereich

`abfindungVerjaehrt` gilt für Umwandlungen, die ab 20. Mai 2006 beschlossen wurden; davor gibt sie kein Ergebnis. Bis 30. November 2022 zählt für die Bekanntmachung der Tag in der Ediktsdatei, den man angeben muss, seither der Tag der Eintragung. Fällt das Ende der Verjährung in das Frühjahr 2020, rechnet `ABGB.VerjaehrungKlage` die Hemmung mit. Alle anderen Funktionen fragen nicht nach dem Datum und geben das heutige Recht wieder.

**Annahmen:** Anteile sind Stück oder Cent des Nennkapitals; maßgebend ist ihr Verhältnis zum gesamten Nennkapital. Der Zinssatz wird in Basispunkten (1/100 Prozentpunkt) geführt, der Basiszinssatz ist Eingabe. „Jährlich“ wird mit
365 Tagen gerechnet (Lesart; Schaltjahre und der wechselnde „jeweils geltende“ Basiszinssatz sind nicht abgebildet: ein einziger Satz für den ganzen Zeitraum); der Fälligkeitstag wird mitgezählt (Tage = Fälligkeit minus Beschlusstag; Lesart von „bis zur Fälligkeit“), und die Zinsen auf ganze Cent abgerundet. Die Zinsen rechnet das Modell bis zu dem Tag zwei Monate nach der Bekanntmachung, auch wenn das ein freier Tag ist.

## Nicht modelliert

* Ob die Barabfindung angemessen ist (Bewertung, Stichtag ist der Tag des Beschlusses), und wer nach § 1 Abs 3 GesAusG als verbundenes Unternehmen gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 5 UmwG (Umwandlung auf den Hauptgesellschafter: neun Zehntel; Barabfindung: Fälligkeit und Zinsen; Personengesellschaft: Zustimmung) | `hauptgesellschafter_neun_zehntel`, `moeglich_verlangt_alles`, `abfindung_zinsen`, `zinsen_monoton_im_basiszins`, `personengesellschaft_hoechstens_ein_zehntel_neu`, `zustimmung_neun_zehntel_oder_alle`, `zustimmung_monoton`, `eigene_aktien_abziehen`, `eigene_aktien_beispiele`, `abfindung_verjaehrung`, `verbundene_anteile`

namespace AustrianLawLean.UmwG.Umwandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)

/-! ## Umwandlung auf den Hauptgesellschafter (§ 2 Abs 1) -/

/-- Warum eine Umwandlung auf den Hauptgesellschafter nach § 2 UmwG nicht möglich ist. -/
inductive Grund where
  /-- Die Anteilsrechte des Hauptgesellschafters erreichen nicht neun Zehntel (§ 2 Abs 1). -/
  | wenigerAlsNeunZehntel
  /-- Der Hauptgesellschafter stimmt nicht für die Umwandlung (§ 2 Abs 1). -/
  | stimmtNichtDafuer
  /-- Der Hauptgesellschafter ist selbst eine Kapitalgesellschaft mit Sitz in Österreich oder einem anderen Staat der EU oder des EWR (§ 2 Abs 1, Ausnahme). -/
  | kapitalgesellschaftImEWR
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Die Hauptversammlung (Generalversammlung) kann die Umwandlung beschließen. -/
  | moeglich
  /-- Nach § 2 UmwG nicht möglich. -/
  | nichtMoeglich (grund : Grund)
  /-- Es hängt davon ab, ob eigene Anteile einer GmbH abgezogen werden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 2 Abs 1 Satz 2:** Hält der Hauptgesellschafter neun Zehntel, wenn die Gesellschaft selbst `eigene` Anteile hält? Eigene Aktien werden allen im Verhältnis ihrer Anteile zugerechnet. Bei einer GmbH (`aktiengesellschaft = false`) `offen`, wenn es darauf ankommt. `none`, wenn die Zahlen nicht zusammenpassen.
    * @key p2/abs1/satz2 -/
def neunZehntelErreicht (aktiengesellschaft : Bool) (anteile eigene kapital : Nat) : Option Wertung :=
  if kapital < anteile + eigene ∨ kapital ≤ eigene then none
  else
    let mitZurechnung := decide (9 * kapital * (kapital - eigene) ≤ 10 * (anteile * (kapital - eigene) + eigene * anteile))
    let ohne := decide (9 * kapital ≤ 10 * anteile)
    some (if aktiengesellschaft ∨ mitZurechnung = ohne then Wertung.ofBool mitZurechnung else .offen)

/-- **§ 2 Abs 1:** Kann die Umwandlung auf den Hauptgesellschafter beschlossen werden? `anteile`: seine Anteilsrechte; `eigene`: Anteile, die die Gesellschaft selbst hält; `kapital`: gesamtes Grund- oder Stammkapital. `none`, wenn die Zahlen nicht zusammenpassen.
    * @key p2/abs1/satz1 -/
def pruefe (aktiengesellschaft : Bool) (anteile eigene kapital : Nat) (stimmtDafuer kapitalgesellschaftImEWR : Bool) : Option Ergebnis :=
  (neunZehntelErreicht aktiengesellschaft anteile eigene kapital).map fun neunZehntel =>
    if kapitalgesellschaftImEWR then .nichtMoeglich .kapitalgesellschaftImEWR
    else match neunZehntel with
      | .nein => .nichtMoeglich .wenigerAlsNeunZehntel
      | .offen => if stimmtDafuer then .offen else .nichtMoeglich .stimmtNichtDafuer
      | .ja => if stimmtDafuer then .moeglich else .nichtMoeglich .stimmtNichtDafuer

/-- Befund (§ 2 Abs 1): Mindestens neun Zehntel genügen; genau neun Zehntel sind genug, ein Anteil weniger nicht. Hält die AG selbst 10 von 100 Aktien, genügen 81. Alle Ausgänge. -/
theorem hauptgesellschafter_neun_zehntel :
    pruefe true 90000 0 100000 true false = some .moeglich ∧
    pruefe true 89999 0 100000 true false = some (.nichtMoeglich .wenigerAlsNeunZehntel) ∧
    pruefe true 81 10 100 true false = some .moeglich ∧ pruefe false 81 10 100 true false = some .offen ∧
    pruefe false 81 10 100 false false = some (.nichtMoeglich .stimmtNichtDafuer) ∧
    pruefe true 100000 0 100000 false false = some (.nichtMoeglich .stimmtNichtDafuer) ∧
    pruefe true 100000 0 100000 true true = some (.nichtMoeglich .kapitalgesellschaftImEWR) ∧
    pruefe true 95 10 100 true false = none := by
  decide

/-- Hauptsatz: Ist die Umwandlung möglich, sind die neun Zehntel erreicht, der Hauptgesellschafter stimmt dafür und ist keine Kapitalgesellschaft aus Österreich, der EU oder dem EWR. -/
theorem moeglich_verlangt_alles (ag : Bool) (a e k : Nat) (s ewr : Bool) (h : pruefe ag a e k s ewr = some .moeglich) :
    neunZehntelErreicht ag a e k = some .ja ∧ s = true ∧ ewr = false := by
  unfold pruefe at h
  cases hn : neunZehntelErreicht ag a e k with
  | none => simp [hn] at h
  | some w => cases w <;> cases s <;> cases ewr <;> simp_all

/-- **Eigene Aktien abziehen:** Die Zurechnung im Verhältnis führt immer zum selben Ergebnis wie der Abzug der eigenen Aktien vom Grundkapital. -/
theorem eigene_aktien_abziehen (a e k : Nat) (h : e < k) :
    9 * k * (k - e) ≤ 10 * (a * (k - e) + e * a) ↔ 9 * (k - e) ≤ 10 * a := by
  have h1 : a * (k - e) + e * a = k * a := by
    rw [Nat.mul_comm e a, ← Nat.mul_add, Nat.sub_add_cancel (Nat.le_of_lt h), Nat.mul_comm]
  have h2 : 9 * k * (k - e) = k * (9 * (k - e)) := by rw [Nat.mul_comm 9 k, Nat.mul_assoc]
  have h3 : 10 * (k * a) = k * (10 * a) := by rw [Nat.mul_left_comm]
  rw [h1, h2, h3]
  exact Nat.mul_le_mul_left_iff (by omega)

/-- 81 von 100 Aktien reichen, wenn die Gesellschaft 10 selbst hält; 80 reichen nicht. Bei der GmbH ist das offen, außer es kommt nicht darauf an. -/
theorem eigene_aktien_beispiele :
    neunZehntelErreicht true 81 10 100 = some .ja ∧ neunZehntelErreicht true 80 10 100 = some .nein ∧
    neunZehntelErreicht true 81 0 100 = some .nein ∧ neunZehntelErreicht true 90 0 100 = some .ja ∧
    neunZehntelErreicht false 81 10 100 = some .offen ∧ neunZehntelErreicht false 82 10 100 = some .offen ∧ neunZehntelErreicht false 90 10 100 = some .ja ∧
    neunZehntelErreicht false 80 10 100 = some .nein ∧
    neunZehntelErreicht true 91 10 100 = none ∧ neunZehntelErreicht true 0 100 100 = none ∧ neunZehntelErreicht true 0 99 100 = some .nein := by
  decide

/-! ## Barabfindung (§ 2 Abs 2 Z 3) -/

/-- § 2 Abs 2 Z 3 Satz 4: Der Tag der Fälligkeit der Barabfindung: zwei Monate nach dem Tag, an dem die Eintragung als bekannt gemacht gilt.
    * @key p2/abs2/z3/satz4 -/
def faelligkeit (bekanntmachung : Datum) : Datum := plusMonate bekanntmachung 2

/-- **§ 2 Abs 2 Z 3 Satz 4 mit § 903 ABGB:** Bis wann kann ohne Verzug gezahlt werden? Bis zum Tag der Fälligkeit, an einem Sonntag oder Feiertag bis zum nächsten Werktag. Beim Samstag gibt es zwei mögliche Tage. -/
def letzterZahltag (k : Fristkalender) (bekanntmachung : Datum) : Ende :=
  GmbHG.Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (faelligkeit bekanntmachung).toTag

/-- § 2 Abs 2 Z 3 Satz 5 (Lesart): Die Zinsen in Cent ab dem Tag nach der Beschlussfassung bis zur Fälligkeit: Zinssatz in Basispunkten (Basiszinssatz plus 200), Tage mit 365 Tagen je Jahr, abgerundet.
    * @key p2/abs2/z3/satz5 -/
def zinsen (abfindung : Nat) (basiszinssatzBp : Nat) (beschluss bekanntmachung : Datum) : Nat :=
  abfindung * (basiszinssatzBp + 200) * ((faelligkeit bekanntmachung).toTag - (beschluss.toTag)) / (365 * 10000)

/-- Befund (§ 2 Abs 2 Z 3): 1 000 000 Euro, Basiszinssatz 3 % (300 Basispunkte, Zinssatz 5 %). Beschluss am 1. Jänner 2026, Bekanntmachung am 11. Februar 2026, Fälligkeit am 11. April 2026 (100 Tage): abgerundet
    13 698,63 Euro; bei Bekanntmachung am 11. März 2026 (Fälligkeit am 11. Mai, 130 Tage) 17 808,21 Euro. -/
theorem abfindung_zinsen :
    faelligkeit ⟨2026, 2, 11⟩ = ⟨2026, 4, 11⟩ ∧
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ = 1369863 ∧
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 3, 11⟩ = 1780821 := by
  decide

/-- Befund: Bei gleichem Betrag und gleichen Tagen sind die Zinsen bei einem höheren Basiszinssatz nie niedriger. -/
theorem zinsen_monoton_im_basiszins (a b b' : Nat) (s v : Datum) (h : b ≤ b') :
    zinsen a b s v ≤ zinsen a b' s v := by
  unfold zinsen
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  apply Nat.mul_le_mul_left
  omega

/-- **§ 2 Abs 2 Z 3 Satz 4:** Ist die Barabfindung verjährt, wenn am Tag `klage` geklagt wird? Drei Jahre ab der Fälligkeit. Verschiebt sich der letzte Zahltag, sind die Tage dazwischen `offen`. `ediktsdatei` ist der Tag der Bekanntmachung, nötig nur für Eintragungen bis 30. November 2022. `none` für Beschlüsse vor dem 20. Mai 2006 und bei unmöglicher Reihenfolge.
    * @key p2/abs2/z3/satz4 -/
def abfindungVerjaehrt (k : Fristkalender) (beschluss eintragung : Datum) (ediktsdatei : Option Datum) (klage : Datum) (hemmungBehauptet : Bool) : Option Wertung :=
  if Datum.lt beschluss ⟨2006, 5, 20⟩ ∨ Datum.lt eintragung beschluss then none
  else (AustrianLawLean.UGB.FirmenbuchFuehrung.bekanntmachungstag10 eintragung ediktsdatei).map fun b =>
    let ab := fun (beginn : Datum) => AustrianLawLean.ABGB.VerjaehrungKlage.verjaehrtBeiKlage k beginn (plusJahre beginn 3) klage hemmungBehauptet
    if ab (faelligkeit b) = ab (ofTag (letzterZahltag k b).spaet) then ab (faelligkeit b) else .offen

/-- Eingetragen am 4. März 2026: fällig am Montag, dem 4. Mai 2026, einklagbar bis 4. Mai 2029. Bei Eintragung am 2. März fällt die Fälligkeit auf einen Samstag; der 3. und 4. Mai 2029 sind dann `offen`. -/
theorem abfindung_verjaehrung :
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 2⟩ false = some .nein ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 4⟩ false = some .offen ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 5⟩ false = some .ja ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 4⟩ false = some .nein ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 5⟩ false = some .ja ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 5⟩ true = some .offen ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2006, 5, 20⟩ ⟨2006, 7, 3⟩ (some ⟨2006, 7, 10⟩) ⟨2009, 9, 10⟩ false = some .nein ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2006, 5, 20⟩ ⟨2006, 7, 3⟩ (some ⟨2006, 7, 10⟩) ⟨2009, 9, 11⟩ false = some .offen ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2006, 5, 20⟩ ⟨2006, 7, 3⟩ (some ⟨2006, 7, 10⟩) ⟨2009, 9, 12⟩ false = some .ja ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2006, 5, 20⟩ ⟨2006, 7, 3⟩ none ⟨2009, 9, 11⟩ false = none ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2006, 5, 19⟩ ⟨2006, 7, 3⟩ (some ⟨2006, 7, 10⟩) ⟨2009, 9, 11⟩ false = none ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 3⟩ false = none ∧
    abfindungVerjaehrt (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 5⟩ false = some .ja := by
  decide +kernel

/-! ## Umwandlung in eine Personengesellschaft (§ 5) -/

/-- § 5 Abs 1: Die Gesellschafterstruktur der neuen Personengesellschaft: Die an ihr beteiligten bisherigen Gesellschafter halten mindestens neun Zehntel des Kapitals; neue Gesellschafter erhalten höchstens ein Zehntel. `none`, wenn die Zahlen nicht zusammenpassen.
    * @key p5/abs1/satz2
    * @key p5/abs1/satz3 -/
def personengesellschaftZulaessig (kapital bisherigeBeteiligte neueGesellschafter : Nat) : Option Bool :=
  if kapital = 0 ∨ kapital < bisherigeBeteiligte then none
  else some (decide (9 * kapital ≤ 10 * bisherigeBeteiligte) && decide (10 * neueGesellschafter ≤ kapital))

/-- Befund (§ 5 Abs 1): Genau neun Zehntel bisherige und genau ein Zehntel neue Gesellschafter sind zulässig; ein Anteil weniger bisherige oder einer mehr neue nicht. -/
theorem personengesellschaft_hoechstens_ein_zehntel_neu :
    personengesellschaftZulaessig 100000 90000 10000 = some true ∧
    personengesellschaftZulaessig 100000 89999 10000 = some false ∧
    personengesellschaftZulaessig 100000 90000 10001 = some false ∧
    personengesellschaftZulaessig 100000 100001 0 = none ∧ personengesellschaftZulaessig 0 0 0 = none ∧ personengesellschaftZulaessig 100000 100000 0 = some true := by
  decide

/-- Welche Zustimmung der Umwandlungsbeschluss braucht. -/
inductive Zustimmung where
  /-- Zustimmung des Gesellschafters, der neun Zehntel hält (§ 5 Abs 2 Satz 1). -/
  | neunZehntel
  /-- Zustimmung aller Gesellschafter (§ 5 Abs 2 Satz 2). -/
  | alle
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Hält ein Gesellschafter mindestens neun Zehntel des Kapitals, genügt (und braucht es) dessen Zustimmung; sonst die Zustimmung aller.
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2 -/
def zustimmung (groessterAnteil kapital : Nat) : Zustimmung :=
  if 9 * kapital ≤ 10 * groessterAnteil then .neunZehntel else .alle

/-- **§ 5 Abs 2 Satz 1 mit § 1 Abs 3 GesAusG:** Die Anteile eines Gesellschafters samt denen verbundener Unternehmen. Diese zählen nur, wenn die Verbindung im ganzen letzten Jahr vor dem Beschluss bestand (zweiter Wert).
    * @key p5/abs2/satz1 -/
def anteileMitVerbundenen (eigene : Nat) (verbundene : List (Nat × Bool)) : Nat :=
  GesAusG.Voraussetzungen.anteileMitVerbundenen eigene verbundene

/-- 60 000 eigene Anteile und 30 000 einer Tochter, die es seit mehr als einem Jahr ist: Die Zustimmung dieses Gesellschafters reicht. Ist sie es kürzer, braucht es alle. -/
theorem verbundene_anteile :
    zustimmung (anteileMitVerbundenen 60000 [(30000, true)]) 100000 = .neunZehntel ∧
    zustimmung (anteileMitVerbundenen 60000 [(30000, false)]) 100000 = .alle ∧
    zustimmung (anteileMitVerbundenen 60000 [(20000, true), (5000, false), (9999, true)]) 100000 = .alle := by
  decide

/-- Befund (§ 5 Abs 2): Bei 90 000 von 100 000 genügt die Zustimmung des Mehrheitsgesellschafters, bei 89 999 braucht es alle. -/
theorem zustimmung_neun_zehntel_oder_alle :
    zustimmung 90000 100000 = .neunZehntel ∧ zustimmung 89999 100000 = .alle := by
  decide

/-- Befund: Je größer der größte Anteil, desto weniger Zustimmung wird gebraucht: braucht schon der kleinere Anteil nur neun Zehntel, gilt das auch für den größeren. -/
theorem zustimmung_monoton (a a' k : Nat) (h : zustimmung a k = .neunZehntel) (ha : a ≤ a') :
    zustimmung a' k = .neunZehntel := by
  unfold zustimmung at *
  split <;> simp_all <;> omega

end AustrianLawLean.UmwG.Umwandlung
