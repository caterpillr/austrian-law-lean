import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Monatsbezug, Sonderzahlung, Kinderzuschuss, Auszahlung, Teilbeschäftigung, Übergenuss (§§ 3, 4, 6, 7, 12e, 13a GehG 1956)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`)
§ 3 (`NOR40172388`), § 4 (`NOR40213828`), § 6 (`NOR40145383`), § 7 (`NOR40266953`), § 12e (`NOR40274313`, in Kraft seit 1. Jänner 2026),
§ 13a (`NOR40103624`). Eine kundgemachte Fassung dieser Bestimmungen mit Wirkung ab 1. Jänner 2027 gibt es im RIS nicht (Abfrage
mit Fassungsdatum 2. Jänner 2027: dieselben Dokumentnummern). Die Gehaltstabelle, die Vorrückung und die Anrechnung von Vordienstzeiten
stehen im Modul `GehG.Gehaltsschema`.

Zitate:
* **§ 3 Abs 1 und 3 GehG:** „Dem Beamten gebühren Monatsbezüge.“ […] „Außer den Monatsbezügen gebührt dem Beamten für jedes
  Kalendervierteljahr eine Sonderzahlung in der Höhe von 50 vH des Monatsbezuges, der ihm für den Monat der Auszahlung zusteht. Steht ein
  Beamter während des Kalendervierteljahres, für das die Sonderzahlung gebührt, nicht ununterbrochen im Genuß des vollen Monatsbezuges, so
  gebührt ihm als Sonderzahlung nur der entsprechende Teil. Als Monat der Auszahlung gilt bei Ausscheiden aus dem Dienststand jedenfalls
  der Monat des Ausscheidens aus dem Dienststand.“
* **§ 4 Abs 1 Satz 1 GehG:** „Ein Kinderzuschuss von 15,6 € monatlich gebührt, soweit im Abs. 3 nicht anderes bestimmt ist, für jedes Kind für das
  Familienbeihilfe nach dem Familienlastenausgleichsgesetz, BGBl. Nr. 376/1967, bezogen wird oder für das nur deshalb keine Familienbeihilfe
  bezogen wird, weil für dieses Kind eine gleichartige ausländische Beihilfe bezogen wird.“
* **§ 4 Abs 3 GehG:** „Für ein und dasselbe Kind gebührt der Kinderzuschuss nur einmal. Hätten mehrere Personen für ein und dasselbe Kind
  Anspruch auf diesen Zuschuss oder eine ähnliche Leistung aus einem Dienstverhältnis zu einer inländischen Gebietskörperschaft, gebührt der
  Kinderzuschuss nur der Person, deren Haushalt das Kind angehört. Hiebei geht der früher entstandene Anspruch dem später entstandenen vor.
  Bei gleichzeitigem Entstehen der Ansprüche geht der Anspruch der älteren Person vor.“
* **§ 4 Abs 5 und 6 GehG:** „Die Beamtin oder der Beamte ist verpflichtet, alle Tatsachen, die für den Anfall, die Änderung oder die Einstellung
  des Kinderzuschusses von Bedeutung sind, binnen einem Monat nach dem Eintritt der Tatsache, wenn sie oder er aber nachweist, dass erst später
  von dieser Tatsache Kenntnis erlangt wurde, binnen einem Monat nach Kenntnis, der Dienstbehörde zu melden. (6) Bei rechtzeitiger Meldung nach
  Abs. 5 gebührt der Kinderzuschuss ab dem Monat, in dem die Voraussetzungen für den Anspruch entstehen. Bei verspäteter Meldung gebührt der
  Anspruch erst mit dem der Meldung nächstfolgenden Monatsersten oder, wenn die Meldung an einem Monatsersten erstattet wurde, mit diesem Tag.“
* **§ 4 Abs 7 GehG:** „Auf die Dauer des gänzlichen Entfalls des Monatsbezuges entfällt auch der Kinderzuschuss.“
* **§ 6 Abs 1 bis 3 GehG:** „Der Anspruch auf den Monatsbezug beginnt mit dem auf den Tag des Dienstantrittes nächstfolgenden Monatsersten oder,
  wenn der Dienst an einem Monatsersten angetreten wird, mit diesem Tage. Der Anspruch auf Monatsbezug beginnt auch dann mit einem
  Monatsersten, wenn der Dienst zwar nicht am Ersten des Monats, wohl aber am ersten Arbeitstag des betreffenden Monats angetreten wird. (2) Der
  Anspruch auf den Monatsbezug endet mit Ablauf des Monates, in dem der Beamte aus dem Dienststand ausscheidet. (3) Änderungen des Monatsbezuges
  werden mit dem auf den maßgebenden Tag folgenden Monatsersten oder, wenn der maßgebende Tag der Monatserste ist, mit diesem Tag wirksam.“
* **§ 6 Abs 6 GehG:** „Wird eine Kündigung oder eine Entlassung aufgehoben, gebühren dem Beamten die Monatsbezüge und Sonderzahlungen für die
  Dauer des aufgelösten Dienstverhältnisses unter Einrechnung dessen, was er durch anderweitige Verwendung erworben hat. Für die ersten drei
  Monate dieses Zeitraumes hat die Anrechnung zu unterbleiben.“
* **§ 7 Abs 1 bis 3 GehG:** „Der Monatsbezug ist am Ersten jedes Monats oder, wenn der Monatserste kein Arbeitstag ist, am vorhergehenden
  Arbeitstag im Vorhinein auszuzahlen. (2) Die für das erste Kalendervierteljahr gebührende Sonderzahlung ist am 1. März, die für das zweite
  Kalendervierteljahr gebührende Sonderzahlung am 1. Juni, die für das dritte Kalendervierteljahr gebührende Sonderzahlung am 1. September und
  die für das vierte Kalendervierteljahr gebührende Sonderzahlung am 1. Dezember auszuzahlen. Sind diese Tage keine Arbeitstage, so ist die
  Sonderzahlung am vorhergehenden Arbeitstag auszuzahlen. […] (3) Auszahlungsbeträge oder einzelne Bestandteile der Bezüge sind nötigenfalls
  auf ganze Cent kaufmännisch zu runden.“
* **§ 12e Abs 1 GehG (Satz 1):** „Einer Beamtin oder einem Beamten, 1. deren oder dessen regelmäßige Wochendienstzeit nach den §§ 50a, 50b, 50e
  oder 50g BDG 1979 herabgesetzt worden ist, oder 2. der oder dem unter anteiliger Kürzung der Bezüge eine Dienstfreistellung gemäß § 78a Abs. 1
  oder § 78d Abs. 1 Z 2 BDG 1979 gewährt wurde, oder 3. die oder der eine Teilzeitbeschäftigung nach dem MSchG oder nach dem VKG in Anspruch nimmt,
  gebührt der Monatsbezug in dem Ausmaß, das dem Anteil der herabgesetzten Wochendienstzeit an der für eine Vollbeschäftigung vorgesehenen
  Dienstzeit entspricht.“
* **§ 13a Abs 1 und 2 Satz 1 GehG:** „Zu Unrecht empfangene Leistungen (Übergenüsse) sind, soweit sie nicht im guten Glauben empfangen worden
  sind, dem Bund zu ersetzen. (2) Die rückforderbaren Leistungen sind durch Abzug von den aus dem Bundesdienstverhältnis gebührenden Leistungen
  hereinzubringen; hiebei können Raten festgesetzt werden.“
* **§ 13a Abs 5 GehG:** „Übergenüsse, die ausschließlich auf Grund der Rückwirkung des Widerrufs einer schriftlichen Erklärung des Beamten nach
  § 254 Abs. 15 BDG 1979 oder nach § 262 Abs. 11 BDG 1979 oder nach § 269 Abs. 12 BDG 1979 entstanden sind, sind dem Bund abweichend vom Abs. 1 in
  jedem Fall zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §13a" --gericht Vwgh --text` (481 Treffer, die ersten zehn gelesen) und `ris.py judikatur "GehG 1956 §3"
--gericht Vwgh --text` (94 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2026/12/0034 (ECLI:AT:VWGH:2026:RA2026120034.L02, Stammrechtssatz):** »Nach der in Auslegung des § 13a Abs. 1 GehG 1956 ergangenen Rsp des
  VwGH ist ein gutgläubiger Empfang der Leistung schon dann ausgeschlossen, wenn der Leistungsempfänger - nicht nach seinem subjektiven Wissen,
  sondern objektiv beurteilt - bei Anwendung eines durchschnittlichen Maßes an Sorgfalt an der Rechtmäßigkeit der ihm ausgezahlten Leistung auch nur
  Zweifel hätte haben müssen«. Das Modell hat dafür den Parameter `Uebergenuss.objektivZweifel`.
* **VwGH Ra 2026/12/0034 (ECLI:AT:VWGH:2026:RA2026120034.L01):** »Der maßgebliche Zeitpunkt für die Beurteilung der Gutgläubigkeit liegt in der Gutschrift
  des Gehaltes am Konto des Beamten. Es kommt daher auf einen allfälligen guten Glauben beim Verbrauch der zu Unrecht empfangenen Bezüge nicht an«.
  Das Modell fragt deshalb nur nach den Umständen bei der Gutschrift, nicht danach, ob der Betrag verbraucht ist.
* **VwGH Ra 2025/12/0003 (ECLI:AT:VWGH:2026:RA2025120003.L02):** »Für die Frage der Rückforderbarkeit nach § 13a Abs. 1 GehG kommt es nicht darauf an,
  ob der betroffene Beamte in Besoldungsfragen gebildet ist oder nicht.« Das Modell kennt kein Merkmal „Fachkenntnis“.
* **VwGH Ra 2026/12/0014 (ECLI:AT:VWGH:2026:RA2026120014.L01):** Im Spruch eines Bescheids ist festzustellen, in welcher Höhe in welchen Zeiträumen die
  Geldleistungen gebührt haben bzw. welche Übergenüsse entstanden sind; in einem zweiten Spruchteil ist festzustellen, ob und inwieweit eine
  Rückersatzpflicht besteht. Das Modell trennt entsprechend Betrag (`Uebergenuss.betrag`) und Rückforderbarkeit (`rueckforderung`).
* Zu den Rechenregeln (Sonderzahlung, Kinderzuschuss, Rundung) wurde keine Entscheidung gefunden; der Rechtssatz VwGH Ra 2021/09/0235 (L11) nennt
  nur die Bezugsbestandteile nach § 3 Abs 1 und die Fälle des Entfalls nach § 12c.
* **VwGH Ra 2023/12/0095** (22. Oktober 2026, ECLI:AT:VWGH:2026:RA2023120095.L08 und .L04, §§ 3, 13a, 22 GehG), L08: »Das Nichteinbehalten des Pensionsbeitrages hat auf den Rechtsgrund der empfangenen Bezüge keinerlei Einfluss.« L04 (`ECLI:AT:VWGH:2026:RA2023120095.L00`): »Beim Pensionsbeitrag handelt es sich nicht um einen Bestandteil der Bezüge (vgl § 3 GehG)«. Das passt zum
  Modell, das nur die Bezugsbestandteile nach § 3 Abs 1 kennt; der Pensionsbeitrag nach § 22 und seine
  Bemessungsgrundlage (PG 1965 § 4) sind nicht modelliert, und ein unterbliebener Abzug erzeugt im Modell
  keinen Übergenuss.

## Befunde

* **Sonderzahlung (`sonderzahlung_halber_monatsbezug`, `sonderzahlung_nie_mehr_als_voll`):** Bei vollem Monatsbezug im ganzen Kalendervierteljahr beträgt sie die Hälfte
  des Monatsbezuges des Auszahlungsmonats, kaufmännisch gerundet; bei Unterbrechung nie mehr als das.
* **Der Bezug beginnt mit dem Monatsersten (`wirksamAb_ist_monatserster`, `anspruchsbeginn_beispiele`):** Wer den Dienst am 15. 9. 2026 antritt,
  bezieht ab dem 1. 10. 2026; wer am 4. 1. 2027 (erster Arbeitstag nach dem Feiertag am 1. 1.) antritt, ab dem 1. 1. 2027.
* **Kinderzuschuss (`kinderzuschuss_beispiele`, `kz_verspaetet_nicht_rueckwirkend`):** 15,60 Euro je Kind; bei verspäteter Meldung gebührt er nicht rückwirkend.
* **Teilbeschäftigung (`teilbezug_nie_mehr_als_voll`):** Der Monatsbezug einer Teilbeschäftigten ist nie höher als der Vollbezug; bei Vollzeit gleich.
* **Übergenuss (`rueckforderung_beispiele`):** Maßgebend ist, ob der Empfänger bei durchschnittlicher Sorgfalt Zweifel hätte haben müssen; ob er
  fachkundig ist, spielt keine Rolle.

**Annahmen:** Alle Beträge in ganzen Cent. Die Rundung „kaufmännisch“ ist die Rundung ab 0,5 aufwärts (`rundeKaufm`). Der „entsprechende Teil“ der
Sonderzahlung (§ 3 Abs 3 Satz 2) wird nach Tagen des Kalendervierteljahres bemessen (**Lesart**: der Wortlaut sagt nur „entsprechender Teil“, eine
Entscheidung zur Einheit Tag oder Monat wurde nicht gefunden). Ob ein Tag ein Arbeitstag ist, ist ein Parameter (der Wochentag allein
genügt nicht, Feiertage sind nicht modelliert).

## Nicht modelliert

* Die Höhe des Monatsbezuges selbst (Gehalt: `GehG.Gehaltsschema`), Nebengebühren und Zulagen im Einzelnen.
* Der Entfall und die Kürzung der Bezüge (§§ 12c bis 12g, 12j, 13c): `GehG.Kuerzungen`; Suspendierung, Kinderzuschuss im Einzelnen, Hereinbringung und
  Verjährung (§§ 4, 13, 13a, 13b): `GehG.Grundsaetze`; Beschäftigungsverbot und Urlaubsersatzleistung (§§ 13d, 13e): `GehG.Ausscheiden`.
* Die Bezüge des Ruhestands und der Hinterbliebenen (`PG1965`); die Auslandsverwendung (§ 4 Abs 8).
* Die Höhe der Raten (nach wirtschaftlichen Verhältnissen, Parameter) und die Hereinbringung nach dem VVG.
* Die Sonderzahlung bei Ausscheiden und bei Entfall einzelner Monate im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6, 7, 12e, 13a GehG 1956 (Monatsbezug, Sonderzahlung, Kinderzuschuss, Auszahlung, Teilbeschäftigung, Übergenuss), VwGH Ra 2026/12/0034 | `rundeKaufm_vielfaches`, `sonderzahlung_halber_monatsbezug`, `sonderzahlung_nie_mehr_als_voll`, `wirksamAb_ist_monatserster`, `le_wirksamAb`, `teilbezug_nie_mehr_als_voll`, `teilbezug_voll`, `nachzahlung_drei_monate_ungekuerzt`, `nachzahlung_mindestens_drei_monate`, `ratenMonate_deckt`, `ratenMonate_knapp`, `rueckforderung_beispiele`, `gehg_sonderzahlung_mit_letztem_bezug`

namespace AustrianLawLean.GehG.Bezuege

open Grundlagen
open Grundlagen.Datum

/-! ## Rundung (§ 7 Abs 3) -/

/-- § 7 Abs 3 GehG: Kaufmännische Rundung des Bruchs `z / n` auf ganze Einheiten (ab 0,5 aufwärts); für `n = 0` ist das Ergebnis 0.
    @key p7/abs3 -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Befund: Ein Vielfaches des Nenners bleibt unverändert (die Rundung verändert ganze Zahlen nicht). -/
theorem rundeKaufm_vielfaches (k n : Nat) (hn : 0 < n) : rundeKaufm (k * n) n = k := by
  unfold rundeKaufm
  have h1 : 2 * (k * n) + n = k * (2 * n) + n := by
    simp [Nat.mul_comm, Nat.mul_assoc]
  rw [h1]
  apply Nat.div_eq_of_lt_le
  · omega
  · have : (k + 1) * (2 * n) = k * (2 * n) + 2 * n := by simp [Nat.add_mul]
    omega

/-- Beispiele: 5 : 2 ergibt 3 (2,5 wird aufgerundet), 7 : 3 ergibt 2 (2,33), 8 : 3 ergibt 3 (2,67). -/
example : rundeKaufm 5 2 = 3 ∧ rundeKaufm 7 3 = 2 ∧ rundeKaufm 8 3 = 3 := by decide

/-! ## Sonderzahlung (§ 3 Abs 3) -/

/-- § 3 Abs 3 GehG: Die Sonderzahlung eines Kalendervierteljahres in Cent: 50 vH des Monatsbezuges des Auszahlungsmonats (`monatsbezug`),
    bei nicht ununterbrochenem Genuss des vollen Monatsbezuges nur der entsprechende Teil (`tageVoll` von `tageQuartal` Tagen, **Lesart** nach Tagen);
    kaufmännisch auf ganze Cent gerundet (§ 7 Abs 3).
    @key p3/abs3/satz1 @key p3/abs3/satz2 -/
def sonderzahlung (monatsbezug tageVoll tageQuartal : Nat) : Nat :=
  rundeKaufm (monatsbezug * tageVoll) (2 * tageQuartal)

/-- Befund: Bei vollem Monatsbezug im ganzen Vierteljahr beträgt die Sonderzahlung die Hälfte des Monatsbezuges, kaufmännisch gerundet
    (Beispiel: 3 522,35 Euro ergibt 1 761,18 Euro). -/
theorem sonderzahlung_halber_monatsbezug :
    sonderzahlung 352235 92 92 = 176118 ∧ sonderzahlung 352234 92 92 = 176117 ∧ sonderzahlung 300000 92 92 = 150000 := by
  decide

/-- Befund: Wer das Vierteljahr nicht ganz im Genuss des vollen Monatsbezuges steht, erhält nie mehr als die volle Sonderzahlung. -/
theorem sonderzahlung_nie_mehr_als_voll (m v q : Nat) (h : v ≤ q) :
    sonderzahlung m v q ≤ sonderzahlung m q q := by
  unfold sonderzahlung rundeKaufm
  have h1 : m * v ≤ m * q := Nat.mul_le_mul_left m h
  exact Nat.div_le_div_right (by omega)

/-- Beispiel: 61 von 92 Tagen im vollen Genuss bei 3 000 Euro Monatsbezug: 994,57 Euro statt 1 500 Euro. -/
example : sonderzahlung 300000 61 92 = 99457 ∧ sonderzahlung 300000 0 92 = 0 := by decide

/-- § 3 Abs 3 Satz 3 GehG: Als Monat der Auszahlung gilt beim Ausscheiden aus dem Dienststand der Monat des Ausscheidens, sonst der Monat, in dem die
    Sonderzahlung auszuzahlen ist.
    @key p3/abs3/satz3 -/
def monatDerAuszahlung (ausscheidensmonat : Option Nat) (auszahlungsmonat : Nat) : Nat := ausscheidensmonat.getD auszahlungsmonat

example : monatDerAuszahlung (some 5) 6 = 5 ∧ monatDerAuszahlung none 6 = 6 := by decide

/-! ## Auszahlungstage (§ 7 Abs 1 und 2) -/

/-- Der Wochentag von `d` ist ein Werktag von Montag bis Freitag (`Datum.wochentag`: 0 ist Montag). Feiertage sind hier nicht berücksichtigt;
    die Funktionen unten nehmen den Arbeitstag als Parameter. -/
def werktag (d : Datum) : Bool := wochentag d < 5

/-- Der letzte Arbeitstag auf oder vor `d`; höchstens `n` Tage zurück (danach `d` selbst). -/
def vorherArbeitstag (arbeitstag : Datum → Bool) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if arbeitstag d then d else vorherArbeitstag arbeitstag n (vortag d)

/-- § 7 Abs 1 GehG: Auszahlungstag des Monatsbezuges im Monat `monat` des Jahres `jahr`: der Erste oder der vorhergehende Arbeitstag.
    @key p7/abs1 -/
def auszahlungMonatsbezug (arbeitstag : Datum → Bool) (jahr monat : Nat) : Datum :=
  vorherArbeitstag arbeitstag 10 ⟨jahr, monat, 1⟩

/-- § 7 Abs 2 GehG: Auszahlungstag der Sonderzahlung für das Kalendervierteljahr `quartal` (1 bis 4) des Jahres `jahr`: 1. März, 1. Juni,
    1. September, 1. Dezember, sonst der vorhergehende Arbeitstag.
    @key p7/abs2/satz1 @key p7/abs2/satz2 -/
def auszahlungSonderzahlung (arbeitstag : Datum → Bool) (jahr quartal : Nat) : Datum :=
  vorherArbeitstag arbeitstag 10 ⟨jahr, 3 * quartal, 1⟩

/-- Befund: Fällt der Erste auf einen Arbeitstag, ist er der Auszahlungstag (1. 12. 2026 ist ein Dienstag); fällt er auf einen Samstag,
    ist es der Freitag davor (1. 8. 2026 ist ein Samstag: Auszahlung am 31. 7. 2026), bei einem Sonntag der Freitag (1. 11. 2026: 30. 10. 2026). -/
theorem auszahlung_beispiele :
    auszahlungMonatsbezug werktag 2026 12 = ⟨2026, 12, 1⟩ ∧
    auszahlungMonatsbezug werktag 2026 8 = ⟨2026, 7, 31⟩ ∧
    auszahlungMonatsbezug werktag 2026 11 = ⟨2026, 10, 30⟩ ∧
    auszahlungSonderzahlung werktag 2026 4 = ⟨2026, 12, 1⟩ ∧
    auszahlungSonderzahlung werktag 2027 2 = ⟨2027, 6, 1⟩ ∧
    auszahlungSonderzahlung werktag 2026 3 = ⟨2026, 9, 1⟩ := by
  decide

/-- Befund: Ist der erste Tag ein Arbeitstag, ist er auch der Auszahlungstag. -/
theorem auszahlung_am_ersten (arbeitstag : Datum → Bool) (j m : Nat) (h : arbeitstag ⟨j, m, 1⟩ = true) :
    auszahlungMonatsbezug arbeitstag j m = ⟨j, m, 1⟩ := by
  simp [auszahlungMonatsbezug, vorherArbeitstag, h]

/-- § 7 Abs 2 Satz 3 GehG: Gebühren nicht für alle Monate des Kalendervierteljahres Bezüge, ist die Sonderzahlung gemeinsam mit dem letzten
    gebührenden Monatsbezug des Vierteljahres auszuzahlen (`letzterMonat`, sonst der Tag nach § 7 Abs 2 Satz 1 und 2).
    @key p7/abs2/satz3 -/
def auszahlungSonderzahlungBeiLuecke (arbeitstag : Datum → Bool) (jahr quartal : Nat) (letzterMonat : Option Nat) : Datum :=
  match letzterMonat with
  | none => auszahlungSonderzahlung arbeitstag jahr quartal
  | some m => auszahlungMonatsbezug arbeitstag jahr m

/-- Beispiele: Wer im zweiten Vierteljahr 2027 nur bis Mai Bezüge hat, erhält die Sonderzahlung mit dem Mai-Bezug (30. 4. 2027, weil der 1. 5. ein
    Samstag ist), sonst am 1. 6. -/
theorem gehg_sonderzahlung_mit_letztem_bezug :
    auszahlungSonderzahlungBeiLuecke werktag 2027 2 (some 5) = ⟨2027, 4, 30⟩ ∧
    auszahlungSonderzahlungBeiLuecke werktag 2027 2 none = ⟨2027, 6, 1⟩ := by
  decide

/-- § 7 Abs 4 GehG: Die Bezüge stehen rechtzeitig zur Verfügung, wenn die Überweisung spätestens am Auszahlungstag einlangt; ohne ein Konto, für das der
    Beamte selbst zu sorgen hat, ist offen, was gilt.
    @key p7/abs4/satz1 @key p7/abs4/satz2 -/
def ueberweisungRechtzeitig (konto : Bool) (auszahlungstag eingang : Datum) : Grundlagen.Wertung.Wertung :=
  if konto then Grundlagen.Wertung.Wertung.ofBool (le eingang auszahlungstag) else .offen

example : ueberweisungRechtzeitig true ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ ueberweisungRechtzeitig true ⟨2027, 6, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    ueberweisungRechtzeitig false ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .offen := by decide

/-! ## Anfall und Wirksamkeit (§ 6 Abs 1 bis 3) -/

/-- Der Monatserste des Monats von `d`. -/
def monatserster (d : Datum) : Datum := ⟨d.jahr, d.monat, 1⟩

/-- Der Erste des auf `d` folgenden Monats. -/
def folgemonatserster (d : Datum) : Datum :=
  if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩ else ⟨d.jahr + 1, 1, 1⟩

/-- § 6 Abs 1 Satz 1 und Abs 3 GehG: Wirksam wird die Änderung mit dem auf den maßgebenden Tag `d` folgenden Monatsersten oder, wenn `d` selbst ein
    Monatserster ist, mit diesem Tag.
    @key p6/abs1/satz1 @key p6/abs3/satz1 -/
def wirksamAb (d : Datum) : Datum := if d.tag = 1 then d else folgemonatserster d

/-- Befund: Wirksamkeit ist immer an einem Monatsersten. -/
theorem wirksamAb_ist_monatserster (d : Datum) : (wirksamAb d).tag = 1 := by
  unfold wirksamAb folgemonatserster
  split <;> (try split) <;> simp_all

/-- Befund: Die Wirksamkeit liegt nie vor dem maßgebenden Tag (der Bezug wirkt nie zurück). -/
theorem le_wirksamAb (d : Datum) : le d (wirksamAb d) = true := by
  unfold wirksamAb folgemonatserster
  by_cases ht : d.tag = 1
  · simp [ht, le]
  · by_cases hm : d.monat < 12
    · simp [ht, hm, le]
    · simp [ht, hm, le]

/-- § 6 Abs 1 GehG: Beginn des Anspruchs auf den Monatsbezug bei Dienstantritt am `antritt`. `ersterArbeitstag` sagt, dass der Dienst am ersten
    Arbeitstag des Monats angetreten wird (Satz 2).
    @key p6/abs1/satz2 -/
def anspruchsbeginn (antritt : Datum) (ersterArbeitstag : Bool) : Datum :=
  if ersterArbeitstag then monatserster antritt else wirksamAb antritt

/-- § 6 Abs 2 GehG: Der Anspruch endet mit Ablauf des Monats des Ausscheidens aus dem Dienststand: letzter Tag des Anspruchs.
    @key p6/abs2 -/
def anspruchsende (ausscheiden : Datum) : Datum := ⟨ausscheiden.jahr, ausscheiden.monat, tageImMonat ausscheiden.jahr ausscheiden.monat⟩

/-- Beispiele (alle Ausgänge): Antritt am 15. 9. 2026 ergibt Bezug ab 1. 10. 2026; am 1. 9. 2026 ab 1. 9.; am 4. 1. 2027 als erstem Arbeitstag ab 1. 1. 2027;
    am 4. 1. 2027 ohne diesen Umstand ab 1. 2. 2027; Antritt am 15. 12. 2026 ergibt Bezug ab 1. 1. 2027 (Jahreswechsel). Ausscheiden am 10. 2. 2028: Ende mit
    Ablauf des 29. 2. 2028 (Schaltjahr). -/
theorem anspruchsbeginn_beispiele :
    anspruchsbeginn ⟨2026, 9, 15⟩ false = ⟨2026, 10, 1⟩ ∧
    anspruchsbeginn ⟨2026, 9, 1⟩ false = ⟨2026, 9, 1⟩ ∧
    anspruchsbeginn ⟨2027, 1, 4⟩ true = ⟨2027, 1, 1⟩ ∧
    anspruchsbeginn ⟨2027, 1, 4⟩ false = ⟨2027, 2, 1⟩ ∧
    anspruchsbeginn ⟨2026, 12, 15⟩ false = ⟨2027, 1, 1⟩ ∧
    anspruchsende ⟨2028, 2, 10⟩ = ⟨2028, 2, 29⟩ := by
  decide

/-! ## Kinderzuschuss (§ 4) -/

/-- § 4 Abs 1 GehG: Der Kinderzuschuss je Kind und Monat in Cent (15,6 Euro). -/
def kinderzuschussJeKind : Nat := 1560

/-- § 4 Abs 1 und 7 GehG: Der Kinderzuschuss für `kinder` Kinder, für die Familienbeihilfe bezogen wird (oder nur wegen einer gleichartigen ausländischen Beihilfe
    nicht), in Cent; Abs 7: Er entfällt bei gänzlichem Entfall des Monatsbezuges (`bezugEntfaellt`).
    @key p4/abs7 -/
def kinderzuschuss (kinder : Nat) (bezugEntfaellt : Bool) : Nat := if bezugEntfaellt then 0 else kinder * kinderzuschussJeKind

/-- Beispiele: Drei Kinder ergeben 46,80 Euro, kein Kind nichts, und beim gänzlichen Entfall des Monatsbezuges entfällt auch der Zuschuss. -/
theorem kinderzuschuss_beispiele :
    kinderzuschuss 3 false = 4680 ∧ kinderzuschuss 0 false = 0 ∧ kinderzuschuss 3 true = 0 := by decide

/-- Ein Bewerber um den Kinderzuschuss für dasselbe Kind (§ 4 Abs 3). -/
structure Anspruchswerber where
  /-- Das Kind gehört dem Haushalt der Person an. -/
  haushalt : Bool
  /-- Tag, an dem der Anspruch entstanden ist. -/
  entstanden : Datum
  /-- Geburtstag der Person. -/
  geburt : Datum
  deriving DecidableEq, Repr

/-- § 4 Abs 3 GehG: `a` geht `b` vor: zuerst der Haushalt, dann der früher entstandene Anspruch, dann die ältere Person (bei gleicher Anspruchsentstehung und gleichem
    Alter geht keiner vor, `geht_vor a a` ist wahr, die Entscheidung bleibt offen).
    @key p4/abs3/satz2 @key p4/abs3/satz3 @key p4/abs3/satz4 -/
def gehtVor (a b : Anspruchswerber) : Bool :=
  if a.haushalt != b.haushalt then a.haushalt
  else if a.entstanden != b.entstanden then lt a.entstanden b.entstanden
  else le a.geburt b.geburt

/-- Beispiele (alle Zweige): Der Haushalt geht vor, auch bei späterem Anspruch; sonst der frühere Anspruch; sonst die ältere Person. -/
theorem gehtVor_beispiele :
    let a : Anspruchswerber := ⟨true, ⟨2026, 5, 1⟩, ⟨1990, 1, 1⟩⟩
    let b : Anspruchswerber := ⟨false, ⟨2025, 5, 1⟩, ⟨1980, 1, 1⟩⟩
    let c : Anspruchswerber := ⟨false, ⟨2026, 5, 1⟩, ⟨1980, 1, 1⟩⟩
    gehtVor a b = true ∧ gehtVor b a = false ∧ gehtVor b c = true ∧ gehtVor c b = false ∧
    gehtVor ⟨false, ⟨2026, 5, 1⟩, ⟨1980, 1, 1⟩⟩ ⟨false, ⟨2026, 5, 1⟩, ⟨1985, 1, 1⟩⟩ = true ∧
    gehtVor ⟨false, ⟨2026, 5, 1⟩, ⟨1985, 1, 1⟩⟩ ⟨false, ⟨2026, 5, 1⟩, ⟨1980, 1, 1⟩⟩ = false := by
  decide

/-- § 4 Abs 5 und 6 GehG: Beginn des Kinderzuschusses. `entstehung` ist der Tag, an dem die Voraussetzungen entstehen, `fristbeginn` der Tag der Tatsache
    (oder, bei Nachweis späterer Kenntnis, der Kenntnis), `meldung` der Tag der Meldung. Rechtzeitig ist die Meldung binnen einem Monat (Fristende nach
    `plusMonate`); dann gebührt der Zuschuss ab dem Monat der Entstehung, sonst ab dem der Meldung nächstfolgenden Monatsersten (oder dem Monatsersten selbst).
    @key p4/abs6/satz1 @key p4/abs6/satz2 @key p4/abs5 -/
def kinderzuschussBeginn (entstehung fristbeginn meldung : Datum) : Datum :=
  if le meldung (plusMonate fristbeginn 1) then monatserster entstehung else wirksamAb meldung

/-- Befund: Bei verspäteter Meldung gebührt der Kinderzuschuss nie rückwirkend, frühestens ab dem Tag der Meldung. -/
theorem kz_verspaetet_nicht_rueckwirkend (e f m : Datum) (h : le m (plusMonate f 1) = false) :
    le m (kinderzuschussBeginn e f m) = true := by
  unfold kinderzuschussBeginn
  rw [h]
  exact le_wirksamAb m

/-- Beispiele: Geburt am 20. 3. 2027, Meldung am 15. 4. 2027 (binnen eines Monats): Zuschuss ab 1. 3. 2027. Meldung am 21. 4. 2027 (nach dem 20. 4.): ab 1. 5. 2027.
    Meldung am Monatsersten 1. 6. 2027: ab diesem Tag. Kenntnis erst am 10. 4. 2027 nachgewiesen, Meldung am 21. 4. 2027: rechtzeitig, ab 1. 3. 2027. -/
theorem kinderzuschussBeginn_beispiele :
    kinderzuschussBeginn ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 15⟩ = ⟨2027, 3, 1⟩ ∧
    kinderzuschussBeginn ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 21⟩ = ⟨2027, 5, 1⟩ ∧
    kinderzuschussBeginn ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 6, 1⟩ = ⟨2027, 6, 1⟩ ∧
    kinderzuschussBeginn ⟨2027, 3, 20⟩ ⟨2027, 4, 10⟩ ⟨2027, 4, 21⟩ = ⟨2027, 3, 1⟩ := by
  decide

/-! ## Teilbeschäftigung (§ 12e Abs 1) -/

/-- § 12e Abs 1 GehG: Der Monatsbezug bei herabgesetzter Wochendienstzeit: der Anteil `teil` der Wochendienstzeit an der Vollbeschäftigung `voll`
    (beide in derselben Einheit, etwa Minuten), kaufmännisch auf ganze Cent gerundet (§ 7 Abs 3).
    @key p12e/abs1/s1/satz1 -/
def teilbezug (monatsbezug teil voll : Nat) : Nat := rundeKaufm (monatsbezug * teil) voll

/-- Befund: Der Monatsbezug einer Teilbeschäftigten ist nie höher als der Vollbezug. -/
theorem teilbezug_nie_mehr_als_voll (v t s : Nat) (hs : 0 < s) (ht : t ≤ s) : teilbezug v t s ≤ v := by
  unfold teilbezug rundeKaufm
  have h1 : v * t ≤ v * s := Nat.mul_le_mul_left v ht
  have h2 : (v + 1) * (2 * s) = 2 * (v * s) + 2 * s := by
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_left_comm]
  have h3 : 2 * (v * t) + s < (v + 1) * (2 * s) := by omega
  have h4 := (Nat.div_lt_iff_lt_mul (by omega : 0 < 2 * s)).mpr h3
  omega

/-- Befund: Bei Vollbeschäftigung (`teil = voll`) gebührt der volle Monatsbezug. -/
theorem teilbezug_voll (v s : Nat) (hs : 0 < s) : teilbezug v s s = v := by
  unfold teilbezug
  exact rundeKaufm_vielfaches v s hs

/-- Beispiele (Gehalt 3 522,35 Euro): 20 von 40 Stunden ergeben 1 761,18 Euro (aufgerundet), 30 von 40 Stunden 2 641,76 Euro (abgerundet, 264 176,25 Cent). -/
example : teilbezug 352235 20 40 = 176118 ∧ teilbezug 352235 30 40 = 264176 ∧ teilbezug 352235 40 40 = 352235 := by decide

/-! ## Aufhebung einer Kündigung (§ 6 Abs 6) -/

/-- § 6 Abs 6 GehG: Nachzahlung nach Aufhebung einer Kündigung oder Entlassung in Cent: Monatsbezug für `monate` Monate des aufgelösten Dienstverhältnisses; für die ersten drei Monate
    unterbleibt die Anrechnung (sie gebühren voll), für jeden weiteren Monat wird abgezogen, was durch anderweitige Verwendung erworben wurde (`anderweitigJeMonat`). Ein Monat
    nach dem dritten bringt nie einen negativen Betrag und mindert die ersten drei Monate nicht.
    @key p6/abs6/satz1 @key p6/abs6/satz2 -/
def nachzahlungNachAufhebung (monatsbezug monate anderweitigJeMonat : Nat) : Nat :=
  monatsbezug * min monate 3 + (monatsbezug * (monate - 3) - anderweitigJeMonat * (monate - 3))

/-- Befund: Innerhalb der ersten drei Monate wird nichts angerechnet; es gebührt der volle Monatsbezug. -/
theorem nachzahlung_drei_monate_ungekuerzt (b m a : Nat) (h : m ≤ 3) : nachzahlungNachAufhebung b m a = b * m := by
  unfold nachzahlungNachAufhebung
  have h1 : m - 3 = 0 := by omega
  have h2 : min m 3 = m := by omega
  simp [h1, h2]

/-- Befund: Die ersten drei Monate gebühren immer voll, wie hoch der anderweitige Erwerb auch ist (Gegenbeispiel zur Rechnung ohne Untergrenze: 3 000 Euro Monatsbezug, 10 000 Euro
    anderweitig je Monat, sechs Monate: 9 000 Euro, nicht 0). -/
theorem nachzahlung_mindestens_drei_monate (b m a : Nat) : b * min m 3 ≤ nachzahlungNachAufhebung b m a := by
  unfold nachzahlungNachAufhebung
  omega

/-- Beispiele: Sechs Monate zu 3 000 Euro, anderweitig 1 000 Euro je Monat: 9 000 Euro für die ersten drei Monate und 3 mal 2 000 Euro, zusammen 15 000 Euro; bei hohem anderweitigem
    Erwerb (10 000 Euro je Monat) bleiben die 9 000 Euro der ersten drei Monate. -/
example : nachzahlungNachAufhebung 300000 6 100000 = 1500000 ∧ nachzahlungNachAufhebung 300000 3 100000 = 900000 ∧
    nachzahlungNachAufhebung 300000 6 1000000 = 900000 := by decide

/-! ## Übergenuss (§ 13a Abs 1, 2 und 5) -/

/-- Eine zu Unrecht empfangene Leistung. -/
structure Uebergenuss where
  /-- Betrag des Übergenusses in Cent (zu Unrecht empfangen). -/
  betrag : Nat
  /-- Der Leistungsempfänger hätte bei Anwendung eines durchschnittlichen Maßes an Sorgfalt an der Rechtmäßigkeit der Leistung auch nur Zweifel haben müssen
      (VwGH Ra 2026/12/0034, objektive Beurteilung bei der Gutschrift). -/
  objektivZweifel : Bool
  /-- Der Übergenuss ist ausschließlich durch die Rückwirkung des Widerrufs einer Erklärung nach § 254 Abs 15, § 262 Abs 11 oder § 269 Abs 12 BDG entstanden (Abs 5). -/
  ausWiderrufRueckwirkung : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Rückforderbarkeit. -/
inductive Rueckforderung where
  /-- Im guten Glauben empfangen: nicht zu ersetzen (§ 13a Abs 1). -/
  | nichtRueckforderbar
  /-- Dem Bund zu ersetzen, in der angegebenen Höhe (Cent). -/
  | rueckforderbar (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 13a Abs 1 und 5 GehG: Rückforderbar ist der Übergenuss, soweit er nicht im guten Glauben empfangen wurde; in den Fällen des Abs 5 immer. Guter Glaube fehlt nach dem VwGH
    schon bei objektivem Zweifel.
    @key p13a/abs1 @key p13a/abs5 -/
def rueckforderung (u : Uebergenuss) : Rueckforderung :=
  if u.ausWiderrufRueckwirkung || u.objektivZweifel then .rueckforderbar u.betrag else .nichtRueckforderbar

/-- § 13a Abs 2 GehG: Zahl der Monate, über die ein rückforderbarer Betrag bei einer monatlichen Rate (Parameter, nach den wirtschaftlichen Verhältnissen) durch Abzug
    hereingebracht wird (aufgerundet; bei Rate 0 gibt es keine Tilgung, Ergebnis 0).
    @key p13a/abs2/satz1 -/
def ratenMonate (betrag rate : Nat) : Nat := if rate = 0 then 0 else (betrag + rate - 1) / rate

/-- Befund: Die Raten decken den Betrag: Zahl der Monate mal Rate ist mindestens der Betrag. -/
theorem ratenMonate_deckt (b r : Nat) (hr : 0 < r) : b ≤ ratenMonate b r * r := by
  unfold ratenMonate
  have hr' : r ≠ 0 := by omega
  simp only [hr', ite_false]
  have h1 := Nat.div_add_mod' (b + r - 1) r
  have h2 := Nat.mod_lt (b + r - 1) hr
  omega

/-- Befund: Es wird nie mehr als eine Monatsrate zu viel abgezogen: Zahl der Monate mal Rate ist kleiner als Betrag plus Rate. -/
theorem ratenMonate_knapp (b r : Nat) (hr : 0 < r) : ratenMonate b r * r < b + r := by
  unfold ratenMonate
  have hr' : r ≠ 0 := by omega
  simp only [hr', ite_false]
  have h1 := Nat.div_add_mod' (b + r - 1) r
  omega

/-- Beispiele (alle Ausgänge): Wer bei durchschnittlicher Sorgfalt Zweifel hätte haben müssen, hat 1 200 Euro zu ersetzen (auch als Fachfremder); wer keinen objektiven
    Zweifel hatte, nicht; in den Fällen des Abs 5 immer. Bei 150 Euro Rate dauert die Tilgung von 1 200 Euro acht Monate, bei 500 Euro drei. -/
theorem rueckforderung_beispiele :
    rueckforderung ⟨120000, true, false⟩ = .rueckforderbar 120000 ∧
    rueckforderung ⟨120000, false, false⟩ = .nichtRueckforderbar ∧
    rueckforderung ⟨120000, false, true⟩ = .rueckforderbar 120000 ∧
    ratenMonate 120000 15000 = 8 ∧ ratenMonate 120000 50000 = 3 ∧ ratenMonate 0 50000 = 0 := by
  decide

end AustrianLawLean.GehG.Bezuege
