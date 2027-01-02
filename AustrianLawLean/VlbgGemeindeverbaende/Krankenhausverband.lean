import AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeindeverband „Krankenhaus und Altersheim Au“: Beiträge, Ausschuss, Vorstand (Verordnung 20000827)

Gesetzesnummer `20000827` (Vorarlberg, „Verordnung der Vorarlberger Landesregierung über die Bildung des Gemeindeverbandes
‚Krankenhaus und Altersheim Au‘“). Der Verband bildet sich aus Au, Damüls, Schnepfau, Schoppernau, Schröcken und Warth.
Quelle: RIS, Gesamtfassung (Abruf 1. Jänner 2027, Geltung 2. Jänner 2027). Dokumentnummern: `LVB40010727` (§ 2),
`LVB40010728` (§ 3, seit 1990-12-20), `LVB40010731` (§ 6), `LVB40010732` (§ 7), `LVB40010733` (§ 8), `LVB40010734` (§ 9),
`LVB40010736` (§ 11), `LVB40010738` (§ 13). Frühere Fassungen: `LVB40028542` (§ 2, bis 1985-10-11), `LVB40028545` (§ 6, bis 1985-10-11).
Die Fassung der §§ 2, 5, 6 und 8 bis 13 stammt aus 1985 (LGBl. Nr. 42/1985), § 3 aus 1990 (LGBl. Nr. 54/1990), § 7 unverändert seit 1967.

Wörtlich (Auszüge):

§ 3 Abs 2: „Zum Aufwand für Insassen mit gewöhnlichem Aufenthalt in einer der Verbandsgemeinden haben die Gemeinden im Verhältnis der
Verpflegstage der ihnen nach dem gewöhnlichen Aufenthalt zurechenbaren Insassen beizutragen.“

§ 3 Abs 3: „… im Verhältnis ihrer nach der Verwaltungszählung zum 31.12. des vergangenen Jahres festgestellten Einwohnerzahlen mit der
Maßgabe beizutragen, daß die Anteile der Gemeinden Damüls, Schnepfau, Schröcken und Warth um je einen Prozentpunkt zu verringern sind
und der Anteil der Gemeinde Au um vier Prozentpunkte zu erhöhen ist.“

§ 3 Abs 4: „Der Tag der Aufnahme und der Tag der Entlassung gelten als je ein Verpflegstag.“

§ 3 Abs 5: „Die Verbandsgemeinden haben dem Gemeindeverband auf Verlangen vierteljährlich im vorhinein Vorschüsse in Höhe eines
Sechstels der zu erwartenden Beiträge gegen nachträgliche Verrechnung zu überweisen.“

§ 6 Abs 1: „Dem Verwaltungsausschuß gehören 12 Mitglieder an“ (Au 5, Damüls 1, Schnepfau 1, Schoppernau 3, Schröcken 1, Warth 1).

§ 7 Abs 2: „Der Verwaltungsausschuß ist beschlußfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung einberufen wurden und zur
Zeit der Beschlußfassung fünf Mitglieder aus mindestens drei verbandsangehörigen Gemeinden anwesend sind. Zu einem gültigen Beschluß ist
die einfache Mehrheit der anwesenden Mitglieder erforderlich.“

§ 8 h: „die Beschlußfassung über die Vergabe von Aufträgen, deren Wert den Betrag von 500.000 S übersteigt.“

§ 9 Abs 1: „Dem Verwaltungsvorstand gehören der Obmann und drei weitere Mitglieder an …“ (Au 2, Schoppernau 1, übrige Gemeinden 1).
§ 9 Abs 3: „… wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung einberufen wurden und zur Zeit der Beschlußfassung drei Mitglieder aus
mindestens zwei verschiedenen Gemeinden anwesend sind.“

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz
(Abruf 1. Jänner 2027).

## Spannungen

Keine belegte Spannung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 3 Abs 4: Bei Aufnahme und Entlassung am selben Tag kann man „je ein Verpflegstag“ als einen oder als zwei Tage lesen (`verpflegstage`
  gibt `none`).
* § 3 Abs 5 („Sechstels der zu erwartenden Beiträge“): Das Modell liest je Vorschuss ein Sechstel der Beiträge eines Jahres, weil Satz 2 auf
  den Voranschlag verweist. Vier Vorschüsse sind dann zwei Drittel (`vlbgVorschuss_zwei_drittel`).
* § 3 Abs 3: Ein Anteil unter einem Prozentpunkt würde nach dem Abzug negativ. Der Text regelt das nicht (`sonstigeBeitrag` gibt `none`).
* § 8 lit h: Zuständigkeit für Aufträge bis zur Wertgrenze: Vorstand (§ 10) oder laufende Verwaltung des Obmannes (§ 11 Abs 1 lit c); der
  Text grenzt das nicht ab (`offen`).

## Befunde

* **Der Abzug von einem Prozentpunkt trifft auch sehr kleine Gemeinden (`sonstigeBeitrag`):** Hätte eine der vier Gemeinden weniger als ein
  Prozent der Einwohner, wäre ihr Anteil negativ; der Text sagt dazu nichts.
* **Die Zu- und Abschläge heben sich auf (`vlbgZaehlerSumme`):** Au gewinnt vier Punkte, vier Gemeinden verlieren je einen; die Anteile
  ergeben zusammen wieder hundert Prozent, bei allen Einwohnerzahlen.
* **Au hat nicht die Mehrheit der Sitze, aber drei aus Au können den Ausschlag geben (`vlbgAuKeineSitzmehrheit`, `vlbgAuDreiVonFuenf`):** Au
  stellt fünf von zwölf Mitgliedern. Sind alle ordnungsgemäß einberufen und außer drei aus Au zwei aus zwei verschiedenen anderen
  Gemeinden anwesend, ist der Ausschuss beschlussfähig, und drei Ja-Stimmen sind die Mehrheit.
* **Wertgrenze in Schilling (`vergabeVerwaltungsausschuss`):** Der Text nennt 500.000 S. Bezugnahmen auf Schilling sind seit der
  Euro-Umstellung als Euro-Beträge zu lesen (Art. 14 der Verordnung (EG) Nr. 974/98), zum Umrechnungskurs 13,7603 (Art. 1 der
  Verordnung (EG) Nr. 2866/98, englische Fassung in CELLAR, Abruf 1. Jänner 2027), das sind rund
  36.336,42 Euro.

## Annahmen

* Beträge in Cent; Aufwand ist der durch eigene Einnahmen nicht gedeckte Teil und wird je Bereich nach § 3 Abs 1 getrennt eingegeben.
* Einwohnerzahlen, Verpflegstage und Tagesnummern sind Eingaben. Wo eine Teilung nicht in ganzen Cent aufgeht, gibt es keinen Betrag; der
  Text nennt keine Rundung.
* Der Stichtag ist der Tag, für den gerechnet wird (Aufwand, Sitzung oder Vergabe).

## Geltungsbeginn

§ 2 LGBl. Nr. 42/1985 (seit 1985-10-12; davor der Schlüssel 47/8/12/22/7/4, im Modell ab 1967-09-19). § 3 LGBl. Nr. 54/1990 (seit
1990-12-20; davor ein anderes Verfahren, nicht modelliert). § 6 seit 1985-10-12 (davor neun Mitglieder, modelliert). § 7 seit 1967-09-20.
§§ 8, 9, 11 und 13 seit 1985-10-12; die frühere Gliederung hatte keinen Verwaltungsvorstand, davor nicht modelliert.

## Nicht modelliert

* @nicht-modelliert 20000827/p1: Bildung, Name und Sitz des Verbandes.
* @nicht-modelliert 20000827/p3/abs1: Beitragspflicht nach Maßgabe der Abs 2 bis 5 und Trennung nach drei Bereichen; die Aufwände der
  Bereiche sind Eingaben.
* @nicht-modelliert 20000827/p4: Geschäftsjahr gleich Kalenderjahr.
* @nicht-modelliert 20000827/p5: Aufzählung der Organe.
* @nicht-modelliert 20000827/p6/abs2-4: Ersatzmänner, Bestellung, Wahl von Obmann und Stellvertreter.
* @nicht-modelliert 20000827/p7/abs1: Sitzung mindestens halbjährlich und binnen einer Woche auf Verlangen von drei Mitgliedern.
* @nicht-modelliert 20000827/p8/t1: Einleitung der Aufgabenliste des Verwaltungsausschusses.
* @nicht-modelliert 20000827/p8/lita: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p8/litb: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p8/litc: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p8/litd: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p8/lite: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p8/litf: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p8/litg: Aufgaben ohne Betrag.
* @nicht-modelliert 20000827/p9/abs2: Einberufung des Vorstandes nach Bedarf.
* @nicht-modelliert 20000827/p10: Auffangzuständigkeit des Vorstandes.
* @nicht-modelliert 20000827/p11/abs1: Aufgaben des Obmannes.
* @nicht-modelliert 20000827/p11/abs3: Form der Dringlichkeitsverfügung und Mitteilung binnen einer Woche.
* @nicht-modelliert 20000827/p12: Haushalt und Aufsicht nach dem Gemeindegesetz (Verweis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 6 bis 9, 11, 13 Krankenhaus und Altersheim Au (Beiträge, Ausschuss, Vorstand, Urkunden) | `sonstigeBeitrag`, `ausschussBeschlussfaehig`, `vlbgZaehlerSumme`

set_option autoImplicit false

namespace AustrianLawLean.VlbgGemeindeverbaende.Krankenhausverband

open AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die sechs Gemeinden des Verbandes (§ 1). -/
inductive Gemeinde where
  | au
  | damuels
  | schnepfau
  | schoppernau
  | schroecken
  | warth
  deriving DecidableEq, Repr

/-- Summe einer Größe über die sechs Gemeinden. -/
def summe (f : Gemeinde → Nat) : Nat :=
  f .au + f .damuels + f .schnepfau + f .schoppernau + f .schroecken + f .warth

/-- Verteilungsschlüssel für den Errichtungsaufwand in Zehntel Prozent (§ 2), seit 1985-10-12 und davor ab 1967-09-19.
    @key 20000827/p2 -/
def errichtungZehntel (stichtag : Datum) : Option (Gemeinde → Nat) :=
  if Datum.lt stichtag ⟨1967, 9, 19⟩ then none
  else if Datum.lt stichtag ⟨1985, 10, 12⟩ then some fun
    | .au => 470 | .damuels => 80 | .schnepfau => 120 | .schoppernau => 220 | .schroecken => 70 | .warth => 40
  else some fun
    | .au => 530 | .damuels => 65 | .schnepfau => 65 | .schoppernau => 270 | .schroecken => 40 | .warth => 30

/-- Beitrag zum ungedeckten Errichtungsaufwand in Cent (§ 2).
    @key 20000827/p2 -/
def errichtungsBeitrag (stichtag : Datum) (aufwandCent : Nat) (g : Gemeinde) : Option Nat :=
  (errichtungZehntel stichtag).bind fun k => verhaeltnisAnteil aufwandCent (k g) 1000

/-- Zu- und Abschlag in Zehntel Prozent (§ 3 Abs 3): Au plus vier Prozentpunkte, vier Gemeinden minus einen, Schoppernau keinen. -/
def anpassungZehntel : Gemeinde → Int
  | .au => 40
  | .damuels => -10
  | .schnepfau => -10
  | .schoppernau => 0
  | .schroecken => -10
  | .warth => -10

/-- Angepasster Anteil einer Gemeinde als Zähler über dem Nenner `1000 · Gesamteinwohner`: Einwohneranteil plus Zu- oder Abschlag. -/
def zaehler (einwohner : Gemeinde → Nat) (g : Gemeinde) : Int :=
  1000 * (einwohner g : Int) + anpassungZehntel g * (summe einwohner : Int)

/-- Beitrag zum Aufwand für „sonstige Insassen“ in Cent (§ 3 Abs 3), nach den Einwohnern zum 31.12. des Vorjahres mit Zu- und Abschlag.
    `none` vor 1990-12-20, ohne Einwohner, wenn irgendein Anteil negativ würde oder der Betrag nicht in ganzen Cent aufgeht.
    @key 20000827/p3/abs3 -/
def sonstigeBeitrag (stichtag : Datum) (aufwandCent : Nat) (einwohner : Gemeinde → Nat) (g : Gemeinde) : Option Nat :=
  if Datum.lt stichtag ⟨1990, 12, 20⟩ then none
  else if zaehler einwohner .au < 0 ∨ zaehler einwohner .damuels < 0 ∨ zaehler einwohner .schnepfau < 0
      ∨ zaehler einwohner .schoppernau < 0 ∨ zaehler einwohner .schroecken < 0 ∨ zaehler einwohner .warth < 0 then none
  else verhaeltnisAnteil aufwandCent (zaehler einwohner g).toNat (1000 * summe einwohner)

/-- Verpflegstage eines Aufenthalts (§ 3 Abs 4 Satz 2): Aufnahme- und Entlassungstag zählen mit. Bei Entlassung am Aufnahmetag `none`
    (ein oder zwei Tage), ebenso bei Entlassung vor der Aufnahme.
    @key 20000827/p3/abs4/satz2 -/
def verpflegstage (aufnahmeTag entlassungTag : Nat) : Option Nat :=
  if aufnahmeTag < entlassungTag then some (entlassungTag - aufnahmeTag + 1) else none

/-- Teil eines gemeinsamen Aufwandes, der auf die Insassen mit gewöhnlichem Aufenthalt in einer Verbandsgemeinde entfällt
    (§ 3 Abs 4 Satz 1): nach dem Verhältnis der Verpflegstage. `none` vor 1990-12-20 (damals anderes Verfahren).
    @key 20000827/p3/abs4/satz1 -/
def aufwandVerbandsInsassen (stichtag : Datum) (aufwandCent tageVerband tageSonstige : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨1990, 12, 20⟩ then none
  else verhaeltnisAnteil aufwandCent tageVerband (tageVerband + tageSonstige)

/-- Beitrag für Insassen mit gewöhnlichem Aufenthalt in einer Verbandsgemeinde (§ 3 Abs 2): im Verhältnis der Verpflegstage der
    Insassen, die der Gemeinde zuzurechnen sind. `none` vor 1990-12-20.
    @key 20000827/p3/abs2 -/
def verpflegungsBeitrag (stichtag : Datum) (aufwandCent : Nat) (tage : Gemeinde → Nat) (g : Gemeinde) : Option Nat :=
  if Datum.lt stichtag ⟨1990, 12, 20⟩ then none else verhaeltnisAnteil aufwandCent (tage g) (summe tage)

/-- Vorschuss je Vierteljahr (§ 3 Abs 5): auf Verlangen ein Sechstel der zu erwartenden Beiträge; ohne Verlangen nichts. Lesart: je Vorschuss
    ein Sechstel der Beiträge eines Jahres (Gegenlesart: ein Sechstel des auf das Vierteljahr entfallenden Teils). `none` vor
    1990-12-20 oder wenn das Sechstel keine ganzen Cent sind.
    @key 20000827/p3/abs5 -/
def vorschussCent (stichtag : Datum) (verlangt : Bool) (jahresbeitragCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨1990, 12, 20⟩ then none
  else if !verlangt then some 0
  else verhaeltnisAnteil jahresbeitragCent 1 6

/-- Sitze im Verwaltungsausschuss (§ 6 Abs 1): seit 1985-10-12 zwölf, davor (ab 1967-09-19) neun.
    @key 20000827/p6/abs1 -/
def ausschussSitze (stichtag : Datum) : Option (Gemeinde → Nat) :=
  if Datum.lt stichtag ⟨1967, 9, 19⟩ then none
  else if Datum.lt stichtag ⟨1985, 10, 12⟩ then some fun
    | .au => 3 | .damuels => 1 | .schnepfau => 1 | .schoppernau => 2 | .schroecken => 1 | .warth => 1
  else some fun
    | .au => 5 | .damuels => 1 | .schnepfau => 1 | .schoppernau => 3 | .schroecken => 1 | .warth => 1

/-- Zahl der Gemeinden, aus denen jemand anwesend ist. -/
def gemeindenAnwesend (anwesende : Gemeinde → Nat) : Nat :=
  summe fun g => if anwesende g = 0 then 0 else 1

/-- Beschlussfähigkeit des Verwaltungsausschusses (§ 7 Abs 2 Satz 1): alle einberufen, fünf Mitglieder aus mindestens drei Gemeinden
    anwesend. `anwesende` zählt je Gemeinde; `none`, wenn eine Gemeinde mehr Anwesende als Sitze hätte oder vor 1967-09-19.
    @key 20000827/p7/abs2/satz1 -/
def ausschussBeschlussfaehig (stichtag : Datum) (alleEinberufen : Bool) (anwesende : Gemeinde → Nat) : Option Bool :=
  (ausschussSitze stichtag).bind fun s =>
    if s .au < anwesende .au ∨ s .damuels < anwesende .damuels ∨ s .schnepfau < anwesende .schnepfau
        ∨ s .schoppernau < anwesende .schoppernau ∨ s .schroecken < anwesende .schroecken ∨ s .warth < anwesende .warth then none
    else some (alleEinberufen && decide (5 ≤ summe anwesende) && decide (3 ≤ gemeindenAnwesend anwesende))

/-- Ist die einfache Mehrheit der anwesenden Mitglieder erreicht, im Ausschuss (§ 7 Abs 2 Satz 2) wie im Vorstand (§ 9 Abs 3
    Satz 2)? Nur die Mehrheit; die Beschlussfähigkeit prüfen `ausschussBeschlussfaehig` und `vorstandBeschlussfaehig`. `none` bei
    mehr Ja-Stimmen als Anwesenden.
    @key 20000827/p7/abs2/satz2
    @key 20000827/p9/abs3/satz2 -/
def mehrheitErreicht (anwesend ja : Nat) : Option Bool :=
  if anwesend < ja then none else some (mehrheitAnwesende anwesend ja)

/-- Zusammensetzung des Verwaltungsvorstandes samt Obmann (§ 9 Abs 1): zwei aus Au, einer aus Schoppernau, einer aus den übrigen.
    @key 20000827/p9/abs1 -/
def vorstandZusammensetzungZulaessig (stichtag : Datum) (au schoppernau uebrige : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨1985, 10, 12⟩ then none else some (decide (au = 2 ∧ schoppernau = 1 ∧ uebrige = 1))

/-- Beschlussfähigkeit des Verwaltungsvorstandes (§ 9 Abs 3 Satz 1): alle einberufen, drei Mitglieder aus mindestens zwei Gemeinden
    anwesend. `none` vor 1985-10-12 und bei unmöglichen Zahlen (mehr als vier Anwesende, mehr als drei Gemeinden oder mehr als zwei
    aus derselben Gemeinde; zwei aus einer Gemeinde gibt es nach § 9 Abs 1 nur bei Au).
    @key 20000827/p9/abs3/satz1 -/
def vorstandBeschlussfaehig (stichtag : Datum) (alleEinberufen : Bool) (anwesend gemeinden : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨1985, 10, 12⟩ then none
  else if 4 < anwesend ∨ 3 < gemeinden ∨ anwesend < gemeinden ∨ (0 < anwesend ∧ gemeinden = 0) ∨ gemeinden + 1 < anwesend then none
  else some (alleEinberufen && decide (3 ≤ anwesend) && decide (2 ≤ gemeinden))

/-- Ergebnis zur Vergabe nach § 8 lit h. -/
inductive VergabeKH where
  | ausschuss
  | nichtAusschuss
  | offen
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Über 500.000 S entscheidet der Verwaltungsausschuss (§ 8 lit h), in Euro 500.000 / 13,7603 = 36.336,417…; ab 36.336,43 Euro steht das
    auch bei Rundung auf Cent fest. Bis 36.336,41 Euro ist der Ausschuss nach lit h nicht zuständig (`nichtAusschuss`), bei 36.336,42 Euro
    `offen` (Rundung). Vor 2002 (Schilling) `nichtModelliert`.
    @key 20000827/p8/lith -/
def vergabeVerwaltungsausschuss (stichtag : Datum) (wertCent : Nat) : VergabeKH :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then .nichtModelliert
  else if 3633642 < wertCent then .ausschuss
  else if wertCent < 3633642 then .nichtAusschuss
  else .offen

/-- Darf der Obmann anstelle des Ausschusses oder Vorstandes handeln (§ 11 Abs 2)? Nur in dringenden Fällen und nie beim Voranschlag
    oder Rechnungsabschluss.
    @key 20000827/p11/abs2 -/
def obmannEilbefugnis (dringlich : Wertung) (voranschlagOderAbschluss : Bool) : Wertung :=
  if voranschlagOderAbschluss then .nein else dringlich

/-- Unterschriften einer Urkunde gegenüber Dritten (§ 13): Obmann und ein weiteres Mitglied des Verwaltungsvorstandes aus einer anderen
    Gemeinde als der Obmann.
    @key 20000827/p13 -/
def urkundeFormGewahrt (obmannUnterschreibt vorstandsmitgliedUnterschreibt gleicheGemeindeWieObmann : Bool) : Bool :=
  obmannUnterschreibt && vorstandsmitgliedUnterschreibt && !gleicheGemeindeWieObmann

/-! ## Sätze -/

/-- Die angepassten Anteile ergeben bei allen Einwohnerzahlen zusammen hundert Prozent. -/
theorem vlbgZaehlerSumme (e : Gemeinde → Nat) :
    zaehler e .au + zaehler e .damuels + zaehler e .schnepfau + zaehler e .schoppernau + zaehler e .schroecken + zaehler e .warth
      = 1000 * (summe e : Int) := by
  simp only [zaehler, anpassungZehntel, summe]
  omega

/-- Au hat weniger als die Hälfte der zwölf Sitze. -/
theorem vlbgAuKeineSitzmehrheit :
    (ausschussSitze ⟨2027, 1, 1⟩).map (fun s => decide (summe s < 2 * s .au)) = some false := by decide

/-- Drei aus Au, einer aus Schoppernau, einer aus Warth: beschlussfähig, und die drei aus Au beschließen. -/
theorem vlbgAuDreiVonFuenf :
    ausschussBeschlussfaehig ⟨2027, 1, 1⟩ true
        (fun | .au => 3 | .schoppernau => 1 | .warth => 1 | _ => 0) = some true
      ∧ mehrheitErreicht 5 3 = some true := by decide

/-- Vier Vorschüsse sind zwei Drittel des Jahresbeitrags. -/
theorem vlbgVorschuss_zwei_drittel (st : Datum) (b v : Nat) (h : vorschussCent st true b = some v) : 3 * (4 * v) = 2 * b := by
  simp only [vorschussCent, verhaeltnisAnteil] at h
  split at h
  · simp at h
  · simp at h
    obtain ⟨h1, h2⟩ := h
    omega

example : 3 * (4 * 10000) = 2 * 60000 := vlbgVorschuss_zwei_drittel ⟨2027, 1, 1⟩ 60000 10000 (by decide)
example : vorschussCent ⟨2027, 1, 1⟩ false 60000 = some 0 := by decide
example : vorschussCent ⟨1990, 12, 19⟩ true 60000 = none := by decide
example : errichtungsBeitrag ⟨1985, 10, 11⟩ 100000 .au = some 47000 := by decide
example : errichtungsBeitrag ⟨1985, 10, 12⟩ 100000 .au = some 53000 := by decide
example : errichtungsBeitrag ⟨1967, 9, 18⟩ 100000 .au = none := by decide
/-- Je 100 Einwohner außer Au (500): Au zahlt 50 % plus 4 Punkte. -/
example : sonstigeBeitrag ⟨2027, 1, 1⟩ 100000 (fun | .au => 500 | _ => 100) .au = some 54000 := by decide
example : sonstigeBeitrag ⟨2027, 1, 1⟩ 100000 (fun | .au => 500 | _ => 100) .warth = some 9000 := by decide
example : sonstigeBeitrag ⟨2027, 1, 1⟩ 100000 (fun | .au => 999 | .warth => 1 | _ => 0) .au = none := by decide
example : sonstigeBeitrag ⟨1990, 12, 19⟩ 100000 (fun _ => 100) .au = none := by decide
example : verpflegstage 62 64 = some 3 := by decide
example : verpflegstage 62 62 = none := by decide
example : aufwandVerbandsInsassen ⟨2027, 1, 1⟩ 90000 2 1 = some 60000 := by decide
example : aufwandVerbandsInsassen ⟨1990, 12, 19⟩ 90000 2 1 = none := by decide
example : verpflegungsBeitrag ⟨2027, 1, 1⟩ 60000 (fun | .au => 2 | .warth => 1 | _ => 0) .au = some 40000 := by decide
example : ausschussBeschlussfaehig ⟨2027, 1, 1⟩ true (fun | .au => 4 | .warth => 1 | _ => 0) = some false := by decide
example : ausschussBeschlussfaehig ⟨2027, 1, 1⟩ true (fun | .au => 2 | .schoppernau => 1 | .warth => 1 | _ => 0) = some false := by decide
example : ausschussBeschlussfaehig ⟨1980, 1, 1⟩ true (fun | .au => 4 | .warth => 1 | .schroecken => 1 | _ => 0) = none := by decide
example : mehrheitErreicht 4 2 = some false := by decide
example : mehrheitErreicht 2 3 = none := by decide
example : vorstandZusammensetzungZulaessig ⟨2027, 1, 1⟩ 2 1 1 = some true := by decide
example : vorstandZusammensetzungZulaessig ⟨2027, 1, 1⟩ 1 2 1 = some false := by decide
example : vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 2 1 = some false := by decide
example : vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 3 1 = none := by decide
example : vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 4 2 = none := by decide
example : vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 3 2 = some true := by decide
example : vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 2 2 = some false := by decide
example : vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 5 3 = none := by decide
example : vergabeVerwaltungsausschuss ⟨2027, 1, 1⟩ 3633643 = .ausschuss := by decide
example : vergabeVerwaltungsausschuss ⟨2027, 1, 1⟩ 3633642 = .offen := by decide
example : vergabeVerwaltungsausschuss ⟨2027, 1, 1⟩ 3633641 = .nichtAusschuss := by decide
example : vergabeVerwaltungsausschuss ⟨2001, 12, 31⟩ 4000000 = .nichtModelliert := by decide
example : obmannEilbefugnis .ja false = .ja := by decide
example : obmannEilbefugnis .ja true = .nein := by decide
example : urkundeFormGewahrt true true false = true := by decide
example : urkundeFormGewahrt true true true = false := by decide

end AustrianLawLean.VlbgGemeindeverbaende.Krankenhausverband
