import AustrianLawLean.ASVG.Arbeitsunfall
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Versehrtenrente (§§ 203, 205, 205a ASVG; Bemessungsgrundlage § 178 Abs 2)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ASVG (Gesetzesnummer 10008147):
§ 203 (`NOR40121022`), § 205 (`NOR12093698`), § 178 (`NOR40190891`); § 205a (`NOR40016392`, abgerufen am 29. Dezember 2026); § 8 Abs 1 Z 3 lit h, i, l
ASVG wird nur als Verweis des § 203 Abs 2 genannt.

Zitate:
* **§ 203 Abs 1 ASVG:** „Anspruch auf Versehrtenrente besteht, wenn die Erwerbsfähigkeit des
  Versehrten durch die Folgen eines Arbeitsunfalles oder eine Berufskrankheit über drei Monate nach
  dem Eintritt des Versicherungsfalles hinaus um mindestens 20 v. H. vermindert ist; die
  Versehrtenrente gebührt für die Dauer der Minderung der Erwerbsfähigkeit um mindestens 20 v. H.“
* **§ 203 Abs 2 ASVG:** „Wegen Arbeitsunfällen der nach § 8 Abs. 1 Z 3 lit. h, i und l in der
  Unfallversicherung Teilversicherten sowie wegen einer Berufskrankheit im Sinne des § 177 Abs. 2 und
  3 besteht, außer in den Fällen des § 175 Abs. 5 Z 2, nur dann Anspruch auf Versehrtenrente, wenn die
  dadurch bewirkte Minderung der Erwerbsfähigkeit über drei Monate nach dem Eintritt des
  Versicherungsfalles hinaus mindestens 50 v. H. beträgt; die Versehrtenrente gebührt für die Dauer
  der Minderung der Erwerbsfähigkeit um mindestens 50 vH.“
* **§ 205 Abs 1 ASVG:** „Die Versehrtenrente wird nach dem Grade der durch den Arbeitsunfall oder die
  Berufskrankheit herbeigeführten Minderung der Erwerbsfähigkeit bemessen.“
* **§ 205 Abs 2 ASVG:** „Die Rente beträgt jährlich, solange der Versehrte infolge des Arbeitsunfalles
  oder der Berufskrankheit 1. völlig erwerbsunfähig ist, 66⅔ v. H. der Bemessungsgrundlage
  (Vollrente); 2. teilweise erwerbsunfähig ist, den Teil der Vollrente, der dem Grade der Minderung
  der Erwerbsfähigkeit entspricht (Teilrente).“
* **§ 205 Abs 4 ASVG:** „Versehrte, die Anspruch auf eine Versehrtenrente von mindestens 50 vH oder
  auf mehrere Versehrtenrenten nach diesem oder einem anderen Bundesgesetz haben, deren Hundertsätze
  zusammen die Zahl 50 erreichen, gelten als Schwerversehrte.“
* **§ 178 Abs 2 ASVG:** „Die Bemessungsgrundlage beträgt jährlich höchstens das 360fache der im
  letzten Kalenderjahr vor dem Eintritt des Versicherungsfalles geltenden täglichen
  Höchstbeitragsgrundlage in der Unfallversicherung (§ 45 Abs. 1) zuzüglich allfälliger nach § 179
  zu berücksichtigender Sonderzahlungen bis zum 60fachen dieser täglichen Höchstbeitragsgrundlage
  (§ 54 Abs. 1).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ASVG §203 Abs1" --gericht Justiz --text`.
* **RS0084203 (OGH):** »In den Fällen, in denen durch die Änderung der Verhältnisse ein
  Rentenanspruch erst entsteht, muß der Grad der Minderung der Erwerbsfähigkeit des Versehrten durch
  mehr als drei Monate geändert werden.« Das Modell prüft nur den Regelfall (Dauer ab dem
  Versicherungsfall); die Änderung der Verhältnisse rechnet `ASVG/Rentenaenderung183`.
* **RS0106723 (OGH):** Für die Bewertung des Ausmaßes des unfallbedingten Schadens kommt es »auf die
  Verhältnisse im Zeitpunkt des Eintrittes der Schädigung« an. Der Grad der Minderung der
  Erwerbsfähigkeit ist daher Eingabe des Aufrufers (Stand zum Zeitpunkt des Versicherungsfalls).
* **RS0106725 und RS0106722 (OGH):** Eine Verschlimmerung ohne ursächlichen Zusammenhang mit dem
  Unfall (Nachschaden) führt nicht zu einer höheren Unfallrente. Anwendung: Der eingegebene Grad
  muss die Unfallfolgen allein betreffen.
* **RS0135525 (OGH, 2025):** »§ 205a Abs 1 ASVG knüpft (ebenso wie § 205 Abs 4 ASVG) an die Höhe des Anspruchs auf die
  Versehrtenrente(n) an.« Gelesen am 30. Dezember 2026; stützt die Summe der Grade der Renten als Maß.
* **RS0108289 (OGH):** Eine Änderung auf ein höheres Maß muss bei durchgehend mindestens 20 v. H.
  nicht ebenfalls über drei Monate hinausreichen, um berücksichtigt zu werden.

## Befunde

* **Schwelle 20 und drei Monate (`anspruch_gdw`):** Ohne Minderung um mindestens 20 v. H. über drei
  Monate nach dem Versicherungsfall gibt es keine Versehrtenrente (`zu_kurz_kein_anspruch`,
  `unter_20_kein_anspruch`). Für die Teilversicherten nach § 8 Abs 1 Z 3 lit h, i und l (Schüler,
  Studierende, Kinder im letzten Kindergartenjahr) und für Berufskrankheiten nach § 177 Abs 2 und 3
  liegt die Schwelle bei 50 (`strenge_schwelle_nie_leichter`, `einzelfall_bk_strenge_schwelle`).
* **„Über drei Monate“ tagesgenau (`anspruchTage`, `anspruchTage_gdw`, `ganze_monate_zu_eng`):** Das Gesetz sagt „über drei Monate nach dem Eintritt des
  Versicherungsfalles hinaus“. Mit ganzen Monaten (`anspruch`) fällt ein Anspruch weg, wenn die
  Minderung nur wenige Tage über drei Monate hinaus dauert: Unfall am 15. Jänner, Minderung bis zum
  16. April: ganze Monate 3, also kein Anspruch (`anspruch`), aber nach dem Kalender besteht sie über
  die Frist hinaus (`anspruchTage`). Die Frist wird dabei wie die Monatsfristen des § 32 Abs 2 AVG
  gerechnet (Lesart, das ASVG nennt keine eigene Regel); sie endet am gleichnamigen Tag des dritten
  Folgemonats.
* **Rente als Bruchteil (`teilrente_le_vollrente`, `rente_monoton`):** Die Teilrente beträgt den
  Teil der Vollrente (66⅔ v. H. der Bemessungsgrundlage), der dem Grad entspricht; sie wächst mit
  dem Grad und übersteigt die Vollrente nie. Bei 20 v. H. und 3 600 000 Cent Bemessungsgrundlage
  (36 000 Euro) beträgt sie 480 000 Cent (4 800 Euro) im Jahr (`rente_beispiel`).
* **Schwerversehrt (`schwerversehrt_gdw_summe`):** Ab 50 v. H. in Summe der Renten.

**Annahmen:** (1) `anspruch` rechnet „über drei Monate“ als vollendete Monate, größer als 3; das ist
eine Unterschätzung (siehe oben), die tagesgenaue Prüfung ist `anspruchTage`. (2) Die
Bemessungsgrundlage ist ein Betrag in Cent je Jahr, vom Aufrufer aus §§ 178 ff ermittelt (laufendes
Entgelt, Sonderzahlungen getrennt); das Modell kappt sie nur nach § 178 Abs 2. Die vollständige Ermittlung
(Anpassungsfaktor, Hochrechnung, Schüler) steht in `ASVG/BemessungUnfall` (`BemessungUnfall.bemessung`;
das Modul baut auf diesem auf, daher hier kein Import und `bemessungsgrundlage` als Eingabe). Die tägliche
Höchstbeitragsgrundlage ist Parameter und gilt nach dem Gesetz für das letzte Kalenderjahr **vor**
dem Versicherungsfall (für einen Unfall im Jahr 2027 also die von 2026: 231 Euro, siehe
`ASVG/Beitragsgrundlage.lean`). (3) Die Rente ist ein ganzzahlig abgerundeter Jahresbetrag (Cent).
(4) § 205a Abs 1: Maß der Minderung bei mehreren Renten ist die Summe der Grade (Lesart, § 205a nennt kein eigenes Maß).

## Nicht modelliert

* Ermittlung der Bemessungsgrundlage im Einzelnen (§§ 178 bis 182, 179 Sonderzahlungen,
  Mindestbemessungsgrundlagen): siehe `ASVG/BemessungUnfall`; Wert der täglichen Höchstbeitragsgrundlage in
  der Unfallversicherung: `ASVG/Beitragsgrundlage`.
* Wer den Grad der Minderung festlegt (Gutachten, Ermessen der Bewertung nach RS0087649), Erhöhung der
  Gesamt- und
  Dauerrente, Rentenänderung (§ 183), Integritätsabgeltung (§ 213a), Witwen- und Waisenrente,
  Unfallheilbehandlung und Rehabilitation, Valorisierung (Anpassung nach § 108 ASVG).
* @nicht-modelliert 10008147/p205a/abs2: Die Vorschriften über die Versehrtenrenten gelten entsprechend für die Zusatzrente; etwa Beginn,
  Ruhen und Änderung der Zusatzrente sind hier nicht gerechnet.
* Mehrere Renten nach anderen Bundesgesetzen im Einzelnen (Abs 4 nimmt sie als Zahlen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 178 Abs 2, 203, 205 ASVG, OGH RS0084203, RS0106723 | `anspruch_gdw`, `teilrente_le_vollrente`, `vollrente_zwei_drittel`, `schwerversehrt_gdw_summe`

namespace AustrianLawLean.ASVG.Versehrtenrente

open AustrianLawLean.Grundlagen

/-- Mindestgrad der Minderung der Erwerbsfähigkeit in v. H.: 20 (§ 203 Abs 1), 50 für die
    Teilversicherten nach § 8 Abs 1 Z 3 lit h (Schüler), i (Studierende), l (Kinder im letzten
    Kindergartenjahr) sowie für Berufskrankheiten nach § 177 Abs 2 und 3 (§ 203 Abs 2). -/
def mindestgrad (strengeSchwelle : Bool) : Nat :=
  if strengeSchwelle then 50 else 20

/-- § 203 Abs 1 und 2: Anspruch auf Versehrtenrente, wenn die Minderung der Erwerbsfähigkeit
    (`grad` in v. H.) über drei Monate nach dem Eintritt des Versicherungsfalles hinaus
    (`dauerMonate` > 3, vollendete Monate; Näherung, die tagesgenaue Prüfung ist `anspruchTage`)
    mindestens den Mindestgrad beträgt.
    @key 10008147/p203/abs1
    @key 10008147/p203/abs2 -/
def anspruch (strengeSchwelle : Bool) (grad dauerMonate : Nat) : Bool :=
  decide (3 < dauerMonate) && decide (mindestgrad strengeSchwelle ≤ grad)

/-- § 203 Abs 2: Gilt wegen dieses Arbeitsunfalls die Schwelle von 50 v. H.? Die Schwelle hängt an der Versicherung, aus der der Unfall
    stammt: bei Teilversicherten nach § 8 Abs 1 Z 3 lit h, i und l (Schule, Universität, institutionelle Kinderbetreuung), außer bei einer
    vorgeschriebenen oder üblichen praktischen Tätigkeit (§ 175 Abs 5 Z 2). Ein Unfall im Job oder in der Lehre zählt nicht dazu, auch wenn
    dieselbe Person studiert. -/
def strengeSchwelleUnfall (ausSchuleUniKindergarten vorgeschriebenePraxis : Bool) : Bool :=
  ausSchuleUniKindergarten && !vorgeschriebenePraxis

/-- § 203 Abs 2: Eine Berufskrankheit nach § 177 Abs 2 (Einzelfallfeststellung) löst die strenge
    Schwelle von 50 v. H. aus; die Anlagen-Berufskrankheit (Abs 1) und Nicht-Berufskrankheiten
    nicht (Teilversicherte nach § 8 Abs 1 Z 3 lit h, i, l und § 177 Abs 3 sind nicht Teil dieser
    Eingabe). -/
def strengeSchwelleBK : Arbeitsunfall.Berufskrankheit → Bool
  | .einzelfall => true
  | .nachAnlage1 => false
  | .keine => false

/-- Ende der Drei-Monats-Frist nach dem Eintritt `d` des Versicherungsfalles: der gleichnamige Tag
    des dritten Folgemonats, fehlt er, der letzte Tag dieses Monats (Lesart nach § 32 Abs 2 AVG, das
    ASVG nennt keine Regel). -/
def dreiMonateNach (d : Datum) : Datum :=
  let gm := d.monat - 1 + 3
  let j := d.jahr + gm / 12
  let m := gm % 12 + 1
  { jahr := j, monat := m, tag := min d.tag (Datum.tageImMonat j m) }

/-- § 203 Abs 1 und 2 tagesgenau: Die Minderung (`grad` v. H.) besteht noch am `letzterTag`; Anspruch,
    wenn sie über drei Monate nach dem Eintritt `unfall` des Versicherungsfalles hinaus besteht
    (`letzterTag` liegt nach dem Ende der Frist) und den Mindestgrad erreicht. -/
def anspruchTage (strengeSchwelle : Bool) (grad : Nat) (unfall letzterTag : Datum) : Bool :=
  decide (mindestgrad strengeSchwelle ≤ grad) && Datum.lt (dreiMonateNach unfall) letzterTag

/-- § 178 Abs 2: Die Bemessungsgrundlage beträgt jährlich höchstens das 360fache der täglichen
    Höchstbeitragsgrundlage in der Unfallversicherung im letzten Kalenderjahr vor dem Versicherungs-
    fall (Sonderzahlungen bis zum 60fachen nach § 179 hier nicht). Ergebnis in Cent. -/
def hoechstBemessungsgrundlage (hbgTag : Nat) : Nat := 360 * hbgTag

/-- Bemessungsgrundlage nach der Kappung des § 178 Abs 2 (laufendes Jahresentgelt ohne
    Sonderzahlungen). -/
def bemessungsgrundlage (hbgTag verdienstJahr : Nat) : Nat :=
  min verdienstJahr (hoechstBemessungsgrundlage hbgTag)

/-- Bemessungsgrundlage nach § 178 Abs 2 mit Sonderzahlungen: laufendes Entgelt höchstens das
    360fache, die nach § 179 zu berücksichtigenden Sonderzahlungen zusätzlich höchstens das 60fache
    der täglichen Höchstbeitragsgrundlage.
    @key 10008147/p178/abs2 -/
def bemessungsgrundlageMitSonderzahlung (hbgTag laufendJahr sonderzahlung : Nat) : Nat :=
  min laufendJahr (360 * hbgTag) + min sonderzahlung (60 * hbgTag)

/-- § 205 Abs 2 Z 2: Teilrente je Jahr in Cent. Die Vollrente beträgt 66⅔ v. H. der
    Bemessungsgrundlage `bgl`, die Teilrente den Teil davon, der dem Grad `grad` (v. H.)
    entspricht: `bgl * (200/3)/100 * grad/100 = bgl * grad / 150` (abgerundet).
    @key 10008147/p205/abs2/satz1
    @key 10008147/p205/abs1
    @key 10008147/p205/abs2/z1
    @key 10008147/p205/abs2/z2 -/
def jahresrente (bgl grad : Nat) : Nat := bgl * grad / 150

/-- § 205 Abs 2 Z 1: Vollrente (völlige Erwerbsunfähigkeit, 100 v. H.). -/
def vollrente (bgl : Nat) : Nat := jahresrente bgl 100

/-- § 205 Abs 4: Schwerversehrt ist, wer eine Versehrtenrente von mindestens 50 v. H. hat oder
    dessen Hundertsätze mehrerer Renten zusammen 50 erreichen (die Summe deckt auch den Fall einer
    einzigen Rente von mindestens 50 ab).
    @key 10008147/p205/abs4 -/
def schwerversehrt (grade : List Nat) : Bool :=
  decide (50 ≤ grade.foldl (· + ·) 0)

/-! ## Zusatzrente (§ 205a) und Erhöhung bei Arbeitslosigkeit (§ 205 Abs 3) -/

/-- § 205a Abs 1: Zusatzrente in Cent für Schwerversehrte, gerechnet von der Versehrtenrente oder der Summe der Renten `rente`
    (Cent, abgerundet): 20 % bei einer Minderung unter 70 v. H., 50 % ab 70 v. H.; ohne Schwerversehrung nichts. Maß ist die
    Summe der Grade `grade`.
    @key 10008147/p205a/abs1/satz1
    @key 10008147/p205a/abs1/z1
    @key 10008147/p205a/abs1/z2 -/
def zusatzrente (grade : List Nat) (rente : Nat) : Nat :=
  if !schwerversehrt grade then 0
  else if grade.foldl (· + ·) 0 < 70 then rente * 20 / 100
  else rente * 50 / 100

/-- § 205 Abs 3: Unverschuldete Arbeitslosigkeit wegen der Folgen erlaubt, die Teilrente bis zur Vollrente zu erhöhen (‚kann‘),
    also nie `ja`; ohne diese Voraussetzung nicht.
    @key 10008147/p205/abs3 -/
def erhoehungArbeitslos (unverschuldetArbeitslosWegenFolgen : Bool) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if unverschuldetArbeitslosWegenFolgen then .offen else .nein

/-- § 207 Abs 2: Ab dem vollendeten 18. Lebensjahr gibt es den Kinderzuschuss nur auf besonderen Antrag.
    @key 10008147/p207/abs2 -/
def kinderzuschussNurAufAntrag (alterDesKindes : Nat) : Bool := decide (18 ≤ alterDesKindes)

theorem asvg_kinderzuschuss_ab_18 : kinderzuschussNurAufAntrag 17 = false ∧ kinderzuschussNurAufAntrag 18 = true := by decide

theorem asvg_zusatzrente_schwelle :
    zusatzrente [50] 1000000 = 200000 ∧ zusatzrente [69] 1000000 = 200000 ∧ zusatzrente [70] 1000000 = 500000 ∧
    zusatzrente [49] 1000000 = 0 ∧ zusatzrente [30, 40] 1000000 = 500000 ∧
    erhoehungArbeitslos true = .offen ∧ erhoehungArbeitslos false = .nein := by decide

/-! ## Sätze -/

/-- Anspruch genau dann, wenn Dauer über drei Monate und Grad mindestens der Mindestgrad. -/
theorem anspruch_gdw (s : Bool) (g d : Nat) :
    anspruch s g d = true ↔ 3 < d ∧ mindestgrad s ≤ g := by
  simp [anspruch]

/-- Dauert die Minderung höchstens drei Monate, gibt es keinen Anspruch (auch bei Grad 100). -/
theorem zu_kurz_kein_anspruch (s : Bool) (g d : Nat) (h : d ≤ 3) : anspruch s g d = false := by
  simp [anspruch]
  omega

/-- Unter 20 v. H. gibt es nie einen Anspruch. -/
theorem unter_20_kein_anspruch (s : Bool) (g d : Nat) (h : g < 20) : anspruch s g d = false := by
  cases s <;> simp [anspruch, mindestgrad] <;> omega

/-- Die strenge Schwelle (50) macht den Anspruch nie leichter als die allgemeine (20). -/
theorem strenge_schwelle_nie_leichter (g d : Nat) (h : anspruch true g d = true) :
    anspruch false g d = true := by
  simp [anspruch, mindestgrad] at h ⊢
  omega

/-- Die Rente wächst mit dem Grad der Minderung. -/
theorem rente_monoton (bgl g g' : Nat) (h : g ≤ g') : jahresrente bgl g ≤ jahresrente bgl g' := by
  unfold jahresrente
  exact Nat.div_le_div_right (Nat.mul_le_mul_left bgl h)

/-- Die Teilrente übersteigt die Vollrente nie (Grad höchstens 100 v. H.). -/
theorem teilrente_le_vollrente (bgl g : Nat) (h : g ≤ 100) : jahresrente bgl g ≤ vollrente bgl :=
  rente_monoton bgl g 100 h

/-- Die Vollrente sind 66⅔ v. H. der Bemessungsgrundlage, abgerundet: Dreimal die Vollrente ist
    höchstens zweimal die Bemessungsgrundlage und liegt um weniger als 3 darunter. -/
theorem vollrente_zwei_drittel (bgl : Nat) :
    3 * vollrente bgl ≤ 2 * bgl ∧ 2 * bgl < 3 * vollrente bgl + 3 := by
  unfold vollrente jahresrente
  omega

/-- Eine Berufskrankheit nach § 177 Abs 2 braucht mindestens 50 v. H.; eine nach Anlage 1 nur 20. -/
theorem einzelfall_bk_strenge_schwelle :
    mindestgrad (strengeSchwelleBK .einzelfall) = 50 ∧
    mindestgrad (strengeSchwelleBK .nachAnlage1) = 20 := by
  decide

/-- Tagesgenau: genau dann Anspruch, wenn der Grad den Mindestgrad erreicht und der letzte Tag der
    Minderung nach dem Ende der Drei-Monats-Frist liegt. -/
theorem anspruchTage_gdw (s : Bool) (g : Nat) (u l : Datum) :
    anspruchTage s g u l = true ↔ mindestgrad s ≤ g ∧ Datum.lt (dreiMonateNach u) l = true := by
  simp [anspruchTage]

/-- Die Rechnung in ganzen Monaten ist enger als das Gesetz: Unfall am 15. Jänner 2026, Minderung von
    30 v. H. bis zum 16. April 2026 (drei vollendete Monate plus ein Tag): `anspruch` verneint,
    `anspruchTage` bejaht; bis zum 15. April (genau drei Monate) beide nicht. Die Frist endet am
    gleichnamigen Tag, bei fehlendem Tag am Monatsletzten. -/
theorem ganze_monate_zu_eng :
    anspruch false 30 3 = false ∧
    anspruchTage false 30 ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = true ∧
    anspruchTage false 30 ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = false ∧
    dreiMonateNach ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧ dreiMonateNach ⟨2026, 1, 31⟩ = ⟨2026, 4, 30⟩ := by
  decide

/-- Die Kappung nach § 178 Abs 2 erhöht nie. -/
theorem bemessungsgrundlage_le (hbg v : Nat) : bemessungsgrundlage hbg v ≤ v := by
  exact Nat.min_le_left _ _

/-- Schwerversehrt genau dann, wenn die Summe der Grade mindestens 50 beträgt. -/
theorem schwerversehrt_gdw_summe (gs : List Nat) :
    schwerversehrt gs = true ↔ 50 ≤ gs.foldl (· + ·) 0 := by
  simp [schwerversehrt]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: 20 v. H. über vier Monate: Anspruch; 19 v. H. oder nur drei Monate: keiner. -/
example : anspruch false 20 4 = true ∧ anspruch false 19 12 = false ∧
    anspruch false 40 3 = false := by decide

/-- Beispiel Teilversicherte: bei 40 v. H. kein Anspruch, bei 50 v. H. ja. -/
example : anspruch true 40 12 = false ∧ anspruch true 50 12 = true := by decide

/-- Rente: Bemessungsgrundlage 36 000 Euro (3 600 000 Cent). Bei 20 v. H. 480 000 Cent, bei 100 v. H.
    (Vollrente) 2 400 000 Cent, das sind 66⅔ v. H. -/
theorem rente_beispiel :
    jahresrente 3600000 20 = 480000 ∧ vollrente 3600000 = 2400000 := by decide

/-- Beispiel Kappung: Verdienst über dem Höchstbetrag wird gekappt (hier mit angenommener
    Höchstbeitragsgrundlage von 20 000 Cent je Tag, nur als Rechenbeispiel). -/
example : bemessungsgrundlage 20000 9000000 = 7200000 ∧ bemessungsgrundlage 20000 3600000 = 3600000 := by
  decide

/-- Beispiel Kappung mit der Höchstbeitragsgrundlage 2026 (231 Euro je Tag, `hbgTag2026`; maßgeblich für
    Unfälle im Jahr 2027): 360fach 83 160 Euro, bei 100 000 Euro Jahresverdienst gekappt; mit
    Sonderzahlungen von 40 000 Euro (über dem 60fachen, das sind 13 860 Euro, daher gekappt auf diesen
    Betrag). -/
example :
    bemessungsgrundlage Beitragsgrundlage.hbgTag2026 10000000 = 8316000 ∧
    bemessungsgrundlageMitSonderzahlung Beitragsgrundlage.hbgTag2026 10000000 4000000
      = 8316000 + 1386000 := by
  decide

/-- Beispiel Schwerversehrte: 30 und 20 v. H. zusammen 50; 30 und 10 nicht. -/
example : schwerversehrt [30, 20] = true ∧ schwerversehrt [30, 10] = false ∧
    schwerversehrt [60] = true := by decide

end AustrianLawLean.ASVG.Versehrtenrente
