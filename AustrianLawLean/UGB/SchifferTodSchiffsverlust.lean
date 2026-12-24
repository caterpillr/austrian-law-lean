import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer

/-!
# Seehandel: Tod des Schiffers und Verlust des Schiffes (§§ 554, 555 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 554 (`NOR12022085`), § 555 (`NOR12022086`).

Fünftes Buch ‚Seehandel‘, im Anschluss an den Abschnitt über den Schiffer (§§ 511 bis 553c, Paket 11); Inkrafttreten laut RIS: 1. 3. 1939. **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 554 und 555 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, was der Reeder beim Tod des Schiffers schuldet (Heuer bis zum Todestag mit bedungenen Vorteilen, Beerdigungskosten nach Antritt der Reise, Belohnung bei Tötung während der Verteidigung des Schiffes: § 554) und welche Pflichten und Ansprüche der Schiffer nach dem Verlust des Schiffes hat (Verklarung, Wahrnehmung des Interesses des Reeders, Fortbezug der Heuer und Unterhaltskosten, Rückbeförderung oder Vergütung: § 555). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 554 UGB:**
  * § 554 Abs 1: „Stirbt der Schiffer nach dem Antritte des Dienstes, so hat der Reeder die bis zum Todestage verdiente Heuer einschließlich aller sonst bedungenen Vorteile zu entrichten; ist der Tod nach dem Antritte der Reise erfolgt, so hat der Reeder auch die Beerdigungskosten zu tragen.“
  * § 554 Abs 2: „Wird der Schiffer bei Verteidigung des Schiffes getötet, so hat der Reeder überdies eine angemessene Belohnung zu zahlen.“
* **§ 555 UGB:**
  * § 555 Satz 1: „Auch nach dem Verluste des Schiffes ist der Schiffer verpflichtet, noch für die Verklarung zu sorgen und überhaupt das Interesse des Reeders solange wahrzunehmen, als es erforderlich ist.“
  * § 555 Satz 2: „Er hat für diese Zeit Anspruch auf Fortbezug der Heuer und auf Erstattung der Kosten des Unterhalts.“
  * § 555 Satz 3: „Außerdem kann er freie Rückbeförderung (§ 547) oder nach seiner Wahl eine entsprechende Vergütung beanspruchen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 554 und § 555 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §554“ und „UGB §555“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 554 Abs 1 unterscheidet drei Zeitpunkte des Todes: vor dem Antritt des Dienstes (der Text sagt nichts), nach dem Antritt des Dienstes (Heuer bis zum Todestag samt bedungenen Vorteilen) und nach dem Antritt der Reise (zusätzlich die Beerdigungskosten). Das Modell nimmt an, dass die Reise erst nach dem Dienst angetreten werden kann; die drei Fälle schließen einander aus. Ob der Todestag bei ‚bis zum Todestage verdiente Heuer‘ mitgezählt wird, sagt der Text nicht; die verdiente Heuer ist daher eine Eingabe in Cent, keine Rechnung des Modells.
* § 554 Abs 2 nennt keine Bedingung des Dienst- oder Reiseantritts: ‚überdies‘ heißt zusätzlich zu den Ansprüchen nach Absatz 1, aber der Text knüpft die Belohnung nur an die Tötung ‚bei Verteidigung des Schiffes‘. Wie hoch eine ‚angemessene Belohnung‘ ist, sagt er nicht; das Modell nimmt den Betrag als Eingabe (`none` heißt nicht angegeben, nie null).
* § 555 Satz 1: ‚solange … als es erforderlich ist‘ hängt nach dem Satzbau am Wahrnehmen des Interesses des Reeders. Ob die Dauer auch für die Sorge um die Verklarung gilt, sagt der Text nicht ausdrücklich. **Lesart des Modells:** Die Pflicht zur Verklarung besteht nach dem Verlust des Schiffes unabhängig von der Erforderlichkeit; nur die Wahrnehmung des Interesses hängt daran. Der Satz `verklarung_unabhaengig` zeigt den Unterschied an einem Beispiel (bei feststehend fehlender Erforderlichkeit endet nur die Interessenwahrung).
* § 555 Satz 2 sagt ‚für diese Zeit‘: Das Modell nimmt die Zeit der Pflicht nach Satz 1 (Interessenwahrung, solange erforderlich) als diese Zeit; endet sie feststehend, sagt Satz 2 für danach nichts (`offen`).
* § 555 Satz 3 sagt ‚freie Rückbeförderung (§ 547) oder nach seiner Wahl eine entsprechende Vergütung‘: Die Wahl liegt beim Schiffer; beides zugleich ist nach dem Text nicht angeordnet (‚oder‘). Was die freie Rückbeförderung umfasst, steht in § 547 Abs 3 (Unterhalt während der Reise, Beförderung der Sachen) und wird hier nicht wiederholt.

## Befunde

* **Heuer und Beerdigung (`heuer_beim_tod_gdw`, `beerdigung_nach_reiseantritt_gdw`):** Die Heuer bis zum Todestag samt Vorteilen ist nach dem Antritt des Dienstes zu entrichten; die Beerdigungskosten trägt der Reeder genau, wenn der Tod nach dem Antritt der Reise eintrat. Beim Tod vor Antritt des Dienstes sagt § 554 Abs 1 nichts (`none`, nicht ‚null‘).
* **Belohnung (`belohnung_bei_verteidigung_gdw`, `belohnung_betrag_bei_verteidigung`):** Die Belohnung ist geschuldet, wenn der Schiffer bei der Verteidigung des Schiffes getötet wird; sonst sagt § 554 Abs 2 nichts, nie `nein`.
* **Pflichten nach dem Verlust (`pflicht_nach_verlust_werte`, `verklarung_unabhaengig`):** Nach dem Verlust des Schiffes besteht die Pflicht zur Verklarung; das Interesse des Reeders ist wahrzunehmen, solange es erforderlich ist, und die Pflicht endet feststehend, wenn es nicht mehr erforderlich ist.
* **Ansprüche des Schiffers (`fortbezug_nach_verlust_gdw`, `wahl_rueckbefoerderung_gdw`, `tod_verlust_beispiele`):** Heuer und Unterhaltskosten gebühren für die Zeit der Pflicht; Rückbeförderung oder Vergütung gebühren nach seiner Wahl, nicht beides zugleich.

**Annahmen:**
* Beträge in ganzen Cent. Die verdiente Heuer, die bedungenen Vorteile, die Beerdigungskosten und die angemessene Belohnung sind Eingaben; das Modell rechnet keinen Betrag aus, den der Text nicht bestimmt. Tatsachen (Todeszeitpunkt, Tötung bei Verteidigung, Verlust des Schiffes) sind Pflichteingaben; unbestimmte Rechtsbegriffe (erforderlich) sind Wertungen mit Voreinstellung ‚offen‘.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Berechnung der verdienten Heuer im Einzelnen (Tagessätze, Monatsheuer: § 549 UGB, Modul zur Entlassung des Schiffers und zur Heuer, Paket 11), die Rechtsfolgen einer Verletzung der Pflichten nach § 555 (Schadenersatz nach § 511: Modul zur Sorgfalt und Haftung des Schiffers, Paket 10) und der Inhalt der Verklarung (§§ 522 bis 525: Modul zur Verklarung, Paket 11).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 554, 555 UGB (Seehandel: Heuer, Beerdigungskosten und Belohnung beim Tod des Schiffers; Pflichten und Ansprüche des Schiffers nach dem Verlust des Schiffes) | `heuer_beim_tod_gdw`, `beerdigung_nach_reiseantritt_gdw`, `belohnung_bei_verteidigung_gdw`, `pflicht_nach_verlust_werte`, `verklarung_unabhaengig`, `fortbezug_nach_verlust_gdw`, `wahl_rueckbefoerderung_gdw`

namespace AustrianLawLean.UGB.SchifferTodSchiffsverlust

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)

/-! ## § 554: Tod des Schiffers -/

/-- Wann der Schiffer stirbt (§ 554 Abs 1). Die drei Fälle schließen einander aus; das Modell nimmt an, dass die Reise erst nach dem Dienst angetreten wird. -/
inductive Todeszeitpunkt where
  /-- Vor dem Antritt des Dienstes: § 554 Abs 1 sagt dazu nichts. -/
  | vorDienstantritt
  /-- Nach dem Antritt des Dienstes, aber vor dem Antritt der Reise. -/
  | nachDienstantrittVorReiseantritt
  /-- Nach dem Antritt der Reise. -/
  | nachReiseantritt
  deriving DecidableEq, Repr

/-- § 554 Abs 1 Halbsatz 1: Stirbt der Schiffer nach dem Antritte des Dienstes, so hat der Reeder die bis zum Todestage verdiente Heuer einschließlich aller sonst bedungenen Vorteile zu entrichten: Der Betrag ist die Summe aus der verdienten Heuer und den bedungenen Vorteilen (beide Eingaben in Cent); beim Tod vor dem Antritt des Dienstes sagt der Text nichts (`none`).
    @key p554/abs1 -/
def heuerAnspruch (z : Todeszeitpunkt) (verdienteHeuerCent vorteileCent : Nat) : Option Nat :=
  match z with
  | .vorDienstantritt => none
  | _ => some (verdienteHeuerCent + vorteileCent)

/-- § 554 Abs 1 Halbsatz 2: Ist der Tod nach dem Antritte der Reise erfolgt, so hat der Reeder auch die Beerdigungskosten zu tragen: Die Kosten (Eingabe in Cent) trägt der Reeder, wenn der Tod nach dem Antritt der Reise eintrat; sonst sagt der Text nichts (`none`).
    @key p554/abs1 -/
def beerdigungskosten (z : Todeszeitpunkt) (kostenCent : Nat) : Option Nat :=
  match z with
  | .nachReiseantritt => some kostenCent
  | _ => none

/-- **Befund (§ 554 Abs 1):** Die Heuer samt Vorteilen ist zu entrichten genau nach dem Antritt des Dienstes (und ist dann die Summe); vor dem Antritt sagt der Text nichts. -/
theorem heuer_beim_tod_gdw (z : Todeszeitpunkt) (h v : Nat) :
    (heuerAnspruch z h v = some (h + v) ↔ z ≠ .vorDienstantritt) ∧ (heuerAnspruch z h v = none ↔ z = .vorDienstantritt) := by
  cases z <;> simp [heuerAnspruch]

/-- **Befund (§ 554 Abs 1):** Die Beerdigungskosten trägt der Reeder genau, wenn der Tod nach dem Antritt der Reise eintrat. -/
theorem beerdigung_nach_reiseantritt_gdw (z : Todeszeitpunkt) (k : Nat) :
    (beerdigungskosten z k = some k ↔ z = .nachReiseantritt) ∧ (beerdigungskosten z k = none ↔ z ≠ .nachReiseantritt) := by
  cases z <;> simp [beerdigungskosten]

/-- § 554 Abs 2: Wird der Schiffer bei Verteidigung des Schiffes getötet, so hat der Reeder überdies eine angemessene Belohnung zu zahlen: Bei Tötung bei der Verteidigung ist sie geschuldet (`ja`), und zwar unabhängig vom Todeszeitpunkt (Absatz 2 nennt keine Bedingung des Dienstantritts); sonst sagt der Text nichts (`offen`).
    @key p554/abs2 -/
def belohnungGeschuldet (beiVerteidigungGetoetet : Bool) : Wertung :=
  if beiVerteidigungGetoetet then .ja else .offen

/-- Der Betrag der Belohnung nach § 554 Abs 2: Der Text nennt nur ‚angemessen‘; der angemessene Betrag ist eine Eingabe (`none`: nicht angegeben, nie null). Ohne Tötung bei der Verteidigung ist kein Betrag bestimmt.
    @key p554/abs2 -/
def belohnungBetrag (beiVerteidigungGetoetet : Bool) (angemessenerBetragCent : Option Nat) : Option Nat :=
  if beiVerteidigungGetoetet then angemessenerBetragCent else none

/-- **Befund (§ 554 Abs 2):** Die Belohnung ist geschuldet genau bei Tötung bei der Verteidigung; sonst offen, nie `nein`. -/
theorem belohnung_bei_verteidigung_gdw (b : Bool) : (belohnungGeschuldet b = .ja ↔ b = true) ∧ belohnungGeschuldet b ≠ .nein := by
  cases b <;> simp [belohnungGeschuldet]

/-- **Befund (§ 554 Abs 2):** Ein Betrag besteht nur bei Tötung bei der Verteidigung und ist dann genau der eingegebene angemessene Betrag. -/
theorem belohnung_betrag_bei_verteidigung (b : Bool) (x : Option Nat) :
    (b = true → belohnungBetrag b x = x) ∧ (b = false → belohnungBetrag b x = none) := by
  cases b <;> simp [belohnungBetrag]

/-! ## § 555: Verlust des Schiffes -/

/-- Wozu der Schiffer nach dem Verlust des Schiffes verpflichtet ist (§ 555 Satz 1). -/
inductive Pflicht where
  /-- ‚noch für die Verklarung zu sorgen‘. -/
  | verklarung
  /-- ‚überhaupt das Interesse des Reeders solange wahrzunehmen, als es erforderlich ist‘. -/
  | interesseWahrnehmen
  deriving DecidableEq, Repr

/-- § 555 Satz 1: Auch nach dem Verluste des Schiffes ist der Schiffer verpflichtet, noch für die Verklarung zu sorgen und überhaupt das Interesse des Reeders solange wahrzunehmen, als es erforderlich ist: Nach dem Verlust besteht die Pflicht zur Verklarung (`ja`, Lesart des Modells: unabhängig von der Erforderlichkeit); das Interesse ist wahrzunehmen, solange es erforderlich ist (`ja` bei feststehender Erforderlichkeit, `nein` bei feststehend fehlender). Ist das Schiff nicht verloren, sagt § 555 nichts (`offen`).
    @key p555/t1/satz1 -/
def pflichtNachVerlust (p : Pflicht) (schiffVerloren : Bool) (erforderlich : Wertung := .offen) : Wertung :=
  if schiffVerloren then
    match p with
    | .verklarung => .ja
    | .interesseWahrnehmen => erforderlich
  else .offen

/-- **Befund (§ 555 Satz 1):** Nach dem Verlust besteht die Pflicht zur Verklarung immer, die Wahrnehmung des Interesses genau so weit, wie sie erforderlich ist (`ja` genau bei feststehender Erforderlichkeit, `nein` genau bei feststehend fehlender); ohne Verlust ist alles offen, nie `nein`. -/
theorem pflicht_nach_verlust_werte (p : Pflicht) (e : Wertung) :
    pflichtNachVerlust .verklarung true e = .ja ∧ pflichtNachVerlust .interesseWahrnehmen true e = e ∧
    pflichtNachVerlust p false e = .offen := by
  cases p <;> simp [pflichtNachVerlust]

/-- **Befund (§ 555 Satz 1, Lesart):** Fehlt die Erforderlichkeit feststehend, endet nur die Wahrnehmung des Interesses (`nein`); die Pflicht zur Verklarung besteht weiter (`ja`). Das ist der Unterschied zur Lesart, nach der ‚solange … als es erforderlich ist‘ auch die Verklarung begrenzt. -/
theorem verklarung_unabhaengig :
    pflichtNachVerlust .verklarung true .nein = .ja ∧ pflichtNachVerlust .interesseWahrnehmen true .nein = .nein ∧
    pflichtNachVerlust .verklarung true .offen = .ja ∧ pflichtNachVerlust .interesseWahrnehmen true .offen = .offen := by decide

/-- § 555 Satz 2: Er hat für diese Zeit Anspruch auf Fortbezug der Heuer und auf Erstattung der Kosten des Unterhalts: Besteht die Pflicht zur Wahrnehmung des Interesses feststehend (`ja`), gebühren beide Ansprüche (`ja`); sonst sagt Satz 2 nichts (`offen`, auch bei feststehend fehlender Erforderlichkeit: für die Zeit danach regelt der Satz nichts).
    @key p555/t1/satz2 -/
def fortbezugHeuerUndUnterhalt (schiffVerloren : Bool) (erforderlich : Wertung := .offen) : Wertung :=
  nurJa (pflichtNachVerlust .interesseWahrnehmen schiffVerloren erforderlich)

/-- **Befund (§ 555 Satz 2):** Heuer und Unterhaltskosten gebühren genau, wenn das Schiff verloren und die Wahrnehmung des Interesses feststehend erforderlich ist; sonst offen, nie `nein`. -/
theorem fortbezug_nach_verlust_gdw (v : Bool) (e : Wertung) :
    (fortbezugHeuerUndUnterhalt v e = .ja ↔ v = true ∧ e = .ja) ∧ fortbezugHeuerUndUnterhalt v e ≠ .nein := by
  cases v <;> cases e <;> simp [fortbezugHeuerUndUnterhalt, pflichtNachVerlust, nurJa]

/-- Was der Schiffer nach § 555 Satz 3 beansprucht. -/
inductive Wahl where
  /-- Freie Rückbeförderung (§ 547). -/
  | rueckbefoerderung
  /-- Eine entsprechende Vergütung. -/
  | verguetung
  /-- Beides zugleich. -/
  | beides
  deriving DecidableEq, Repr

/-- § 555 Satz 3: Außerdem kann er freie Rückbeförderung (§ 547) oder nach seiner Wahl eine entsprechende Vergütung beanspruchen: Nach dem Verlust des Schiffes kann der Schiffer eines von beiden beanspruchen (`ja`); beides zugleich nicht (`nein`: die Wahl schließt das andere aus). Ohne Verlust des Schiffes sagt Satz 3 nichts (`offen`).
    @key p555/t1/satz3 -/
def anspruchWahl (schiffVerloren : Bool) (w : Wahl) : Wertung :=
  if schiffVerloren then
    match w with
    | .beides => .nein
    | _ => .ja
  else .offen

/-- **Befund (§ 555 Satz 3):** Nach dem Verlust kann der Schiffer genau eines der beiden Dinge beanspruchen: jedes allein (`ja`), beides zusammen nicht (`nein`). -/
theorem wahl_rueckbefoerderung_gdw (w : Wahl) :
    (anspruchWahl true w = .ja ↔ w ≠ .beides) ∧ (anspruchWahl true w = .nein ↔ w = .beides) ∧ anspruchWahl false w = .offen := by
  cases w <;> simp [anspruchWahl]

/-- **Beispiele (§§ 554, 555):** Heuer und Beerdigungskosten je nach Zeitpunkt des Todes (vor dem Dienstantritt `none`, nicht null); Belohnung und Betrag bei Tötung bei der Verteidigung; Pflichten nach dem Verlust des Schiffes samt Lesart zur Erforderlichkeit; Fortbezug von Heuer und Unterhalt; die Wahl zwischen Rückbeförderung und Vergütung (nicht beides). -/
theorem tod_verlust_beispiele :
    heuerAnspruch .nachDienstantrittVorReiseantritt 80000 5000 = some 85000 ∧ heuerAnspruch .nachReiseantritt 0 0 = some 0 ∧
    heuerAnspruch .vorDienstantritt 80000 5000 = none ∧
    beerdigungskosten .nachReiseantritt 120000 = some 120000 ∧ beerdigungskosten .nachDienstantrittVorReiseantritt 120000 = none ∧
    beerdigungskosten .vorDienstantritt 120000 = none ∧
    belohnungGeschuldet true = .ja ∧ belohnungGeschuldet false = .offen ∧
    belohnungBetrag true (some 500000) = some 500000 ∧ belohnungBetrag true none = none ∧ belohnungBetrag false (some 500000) = none ∧
    pflichtNachVerlust .verklarung false = .offen ∧ pflichtNachVerlust .interesseWahrnehmen true = .offen ∧
    pflichtNachVerlust .interesseWahrnehmen true .ja = .ja ∧
    fortbezugHeuerUndUnterhalt true .ja = .ja ∧ fortbezugHeuerUndUnterhalt true .nein = .offen ∧ fortbezugHeuerUndUnterhalt true = .offen ∧ fortbezugHeuerUndUnterhalt false .ja = .offen ∧
    anspruchWahl true .rueckbefoerderung = .ja ∧ anspruchWahl true .verguetung = .ja ∧ anspruchWahl true .beides = .nein ∧
    anspruchWahl false .beides = .offen := by decide

end AustrianLawLean.UGB.SchifferTodSchiffsverlust
