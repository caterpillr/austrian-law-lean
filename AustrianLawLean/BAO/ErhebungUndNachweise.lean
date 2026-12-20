import AustrianLawLean.BAO.Verjaehrung

/-! # Abgabenerhebung und Nachweiswege

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BAO § 238 (NOR40246314), AbgEO § 26 (NOR40246266), § 51 (NOR40218081), DBA-Entlastungsverordnung § 2 (NOR40065885), § 3 (NOR40065886), § 4 (NOR40065887).

§ 238 Abs 1 Satz 1 BAO (Auszug): „Das Recht eine fällige Abgabe einzuheben und zwangsweise einzubringen, verjährt binnen fünf Jahren nach Ablauf des Kalenderjahres, in welchem die Abgabe fällig geworden ist, keinesfalls jedoch früher als das Recht zur Festsetzung der Abgabe.“

Weitere Rechtsgrundlagen (nur im Text zitiert, ohne Stellenschlüssel: §§ 33 und 37 GebG enthalten alle Tarifposten und Übergangsbestimmungen mit mehreren hundert Sätzen):
* GebG 1957 § 33 (NOR40273691): Tarifpost 5 Abs 5 Z 3 Satz 2 bis 4
* GebG 1957 § 37 (NOR40281471): Abs 53 Z 5 (Inkrafttreten der Änderung von Tarifpost 5 Abs 5 Z 3 am 1. Jänner 2028, durch Verordnung bis 1. Jänner 2029 verschiebbar)

## Was das Modul rechnet

* **Bestandvertragsgebühr (`dokumentiert`, `anmeldungKannUnterbleiben`):** Die Pflichtangaben des Vermerks oder der Beilage bei der Selbstberechnung durch den Bestandgeber, und der hinreichende Grund, aus dem die Anmeldung unterbleiben kann. Beide gelten nur für die Fassung 2026 und 2027; für andere Jahre ist das Ergebnis `andereFassung`.
* **Einhebungsverjährung (`konsens`):** Der Vergleich zweier Lesarten, ob eine Amtshandlung auch im Verlängerungszeitraum bis zum Festsetzungsende unterbricht.
* **Vollstreckungsgebühren (`bescheide`):** Die Verteilung eines Erlöses auf Gebühren, Kosten und Abgabe und welche Bescheide ergehen (§ 26 Abs 5, § 51 AbgEO).
* **Nachweise zur DBA-Entlastung (`dokumentation`, `anteilsnachweise`, `personengesellschaftNachweise`):** Die Nachweise nach §§ 2 bis 4 der DBA-Entlastungsverordnung.

## Rechtsprechung

Für die hier geprüften Nachweiswege und die Verteilung des Erlöses ist kein direkt tragender Rechtssatz belegt. Auch für die Einhebungsverjährung enthält das Modul keinen Rechtssatz: Die beiden Lesarten in `konsens` sind keine Rechtsprechung, sondern zwei Auslegungen des Wortlauts.

## Spannungen

* **Wortlautfrage** (`konsens`) — § 238 Abs 1 und 2 BAO. Unterbricht eine Amtshandlung auch während der Verlängerung bis zum Festsetzungsende? Fälligkeit 2024, Handlung 2030, Festsetzungsende 2031 ergeben je nach Lesart 2031 oder 2035. Das Modul gibt das Ergebnis nur dort an, wo beide Lesarten übereinstimmen. Der Wortlaut entscheidet die Frage nicht; es ist kein Widerspruch zu einem anderen Modul, sondern eine offene Auslegung.

## Befunde

* **Die Anmeldung „kann“ unterbleiben (`anmeldung_nur_mit_verrechnungsweisung`):** Sie darf nur entfallen, wenn die Gebührenschuld mit Verrechnungsweisung im Wege von FinanzOnline bis zum Fälligkeitstag entrichtet wird. Fehlt die Voraussetzung, sagt Satz 4 nichts: das Ergebnis ist `nichtGeregelt`, nicht „Anmeldung nötig“.
* **Der Erlös wird vollständig verteilt (`erloes_wird_vollstaendig_verteilt`):** Gebühren und Kosten werden zuerst aus dem Erlös berichtigt, der Rest wird auf die Abgabe verrechnet; was der Erlös nicht deckt, wird mit Bescheid festgesetzt (§ 26 Abs 5). Ein Verwendungsbescheid ergeht bei jedem Erlös, auch bei einem auf andere Art als durch Versteigerung erzielten (§ 51 Abs 2).
* **Gesellschaften brauchen mehr als Einzelpersonen (`unvollstaendig_nur_bei_gesellschaft`):** Die zusätzliche Erklärung des § 3 betrifft nur juristische Personen; bis 10 000 Euro im Kalenderjahr genügt statt der Bescheinigung eine Erklärung (`dokumentation_ohne_bescheinigung_nur_bis_10000`).
* **Gesellschafter einer Personengesellschaft (`anteil_ueber_10000_braucht_bescheinigung`):** Ab mehr als 10 000 Euro Anteil verlangt § 4 Satz 2 die Ansässigkeitsbescheinigung; ohne Gesellschafter gibt es keine Aussage (`keineGesellschafter`).

## Annahmen

* **Annahme (Bestandvertragsgebühr):** Die Fassung von Tarifpost 5 Abs 5 Z 3 GebG gilt in den Jahren 2026 und 2027; ab 1. Jänner 2028 tritt eine geänderte Fassung in Kraft (§ 37 Abs 53 Z 5 GebG), vor 2026 ist die Fassung nicht geprüft. Ausgenommen sind Bestandgeber nach Z 2, Parteienvertreter (Z 4), laufende Bestandgeber nach § 3 Abs 4a (Z 5) und Bestandnehmer (Z 6); die rechtzeitige Zahlung ist Eingabe.
* **Annahme (Vollstreckungsgebühren):** Gebührenhöhe, vorrangige Kosten (Versteigerungs- und Schätzungskosten) und Barauslagen sind geklärt und Eingabe.
* **Annahme (DBA-Nachweise):** Die Prüfung der Substanz je Gesellschafter wird getrennt übergeben (`Substanz`); ein Nachweis allein ist keine Entlastungsfreigabe.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 101 Mutanten, 88 gültig, 88 getötet, 0 überlebt, 13 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.


## Nicht modelliert

* Unterjährige absolute Verjährungsgrenzen, Hemmungen, mehrstufige Beteiligungsketten und materielle Abkommensberechtigung.
* Die Höhe der Vollstreckungsgebühren (Prozentsätze, Mindestmaß, Rundung) und die Einstellung des Vollstreckungsverfahrens.

@nicht-modelliert 10003940/p238/abs1/satz2: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs2/satz1: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/satz1: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/lita: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/litb: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/litc: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs4/satz1: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs4/satz2: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs5: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs6: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003825/p26/abs1/satz1: Höhe der Vollstreckungsgebühren (Pfändungsgebühr 1 %, Versteigerungsgebühr 1½ %, Mindestmaß 10 Euro): die Rundung der Prozentsätze ist nicht geregelt, die Gebührenhöhe ist Eingabe.
@nicht-modelliert 10003825/p26/abs1/lita: Pfändungsgebühr, siehe Abs 1 Satz 1: die Gebührenhöhe ist Eingabe.
@nicht-modelliert 10003825/p26/abs1/litb: Versteigerungsgebühr, siehe Abs 1 Satz 1: die Gebührenhöhe ist Eingabe.
@nicht-modelliert 10003825/p26/abs1/s1: Mindestmaß der Gebühren, siehe Abs 1 Satz 1: die Gebührenhöhe ist Eingabe.
@nicht-modelliert 10003825/p26/abs2: Gebühren auch bei erfolgloser Amtshandlung: ob eine Amtshandlung vorlag, ist Tatsache und Eingabe der Gebührenhöhe.
@nicht-modelliert 10003825/p26/abs3/satz1-3: Ersatz der Barauslagen des Vollstreckungsverfahrens: die Barauslagen sind Eingabe (Gebühren und Auslagen), keine Rechenregel.
@nicht-modelliert 10003825/p26/abs6/satz1-2: Aufhebung der Gebührenfestsetzung bei Einstellung des Vollstreckungsverfahrens: der Einstellungsgrund ist nicht modelliert.
@nicht-modelliert 10003825/p51/abs3: Dritte können ihr besseres Recht nur im Klageweg geltend machen: Verfahrensvorschrift ohne Rechenschritt.
-/
-- Modultabelle: Abgabenerhebung und Nachweiswege | `anmeldung_nur_mit_verrechnungsweisung`, `dokumentiert_nur_2026_2027`, `erloes_wird_vollstaendig_verteilt`, `konsensNichtVorFestsetzung`, `unvollstaendig_nur_bei_gesellschaft`, `dokumentation_ohne_bescheinigung_nur_bis_10000`, `ohne_firmenanschrift_luecken`, `bescheinigung_genuegt_jeder_hoehe`, `anteil_ueber_10000_braucht_bescheinigung`

namespace AustrianLawLean.BAO.ErhebungUndNachweise
open AustrianLawLean.BAO.Verjaehrung

/-! ## Selbstberechnung der Bestandvertragsgebühr (§ 33 Tarifpost 5 Abs 5 Z 3 GebG) -/

/-- Die Merkmale des Nachweises der Selbstberechnung durch den Bestandgeber. -/
structure BestandNachweis where
  /-- Auf der Urkunde ist ein Vermerk über die erfolgte Selbstberechnung angebracht (Satz 2). -/
  vermerkAufUrkunde : Bool
  /-- Bei elektronischen Urkunden: eine Beilage dokumentiert die Selbstberechnung (Satz 3). -/
  beilage : Bool
  /-- Die erfolgte Selbstberechnung ist ausgewiesen. -/
  selbstberechnung : Bool
  /-- Der berechnete Gebührenbetrag ist ausgewiesen. -/
  betrag : Bool
  /-- Das Datum des Tages der Selbstberechnung ist ausgewiesen. -/
  datum : Bool
  /-- Der Vermerk bzw. die Beilage ist vom Bestandgeber unterschrieben. -/
  unterschriftBestandgeber : Bool

/-- Das Ergebnis der Prüfung der Nachweispflichten. -/
inductive Dokumentiert where
  /-- Alle Pflichtangaben liegen vor. -/
  | vollstaendig
  /-- Mindestens eine Pflichtangabe fehlt. -/
  | luecken
  /-- Das Jahr liegt außerhalb der modellierten Fassung (2026 und 2027). -/
  | andereFassung
  deriving DecidableEq, Repr

/-- Ob die Pflichtangaben des Vermerks (Satz 2) bzw. bei elektronischen Urkunden der Beilage (Satz 3) vorliegen; die Fassung gilt für die Jahre 2026 und 2027. Das Ergebnis `luecken` heißt
    nur, dass der Nachweis nicht vollständig ist, nicht, dass die Gebühr nicht entrichtet wurde.
    Nicht von dieser Prüfung erfasst: Bestandgeber nach Z 2, Parteienvertreter (Z 4), laufende Bestandgeber (Z 5) und Bestandnehmer (Z 6).
    Die Stellen sind im Text zitiert (GebG § 33 Tarifpost 5 Abs 5 Z 3 Satz 2 und 3), ohne Stellenschlüssel (siehe Kopf). -/
def dokumentiert (jahr : Nat) (elektronisch : Bool) (n : BestandNachweis) : Dokumentiert :=
  if jahr < 2026 ∨ 2028 ≤ jahr then .andereFassung
  else if (if elektronisch then n.beilage else n.vermerkAufUrkunde) &&
      n.selbstberechnung && n.betrag && n.datum && n.unterschriftBestandgeber then .vollstaendig
  else .luecken

/-- **Satz (Grenzfall):** Die Prüfung gilt nur für die Jahre 2026 und 2027: Ein Nachweis, der 2027 vollständig ist, ist 2028 `andereFassung`, und 2025 ebenso. -/
theorem dokumentiert_nur_2026_2027 (j : Nat) (e : Bool) (n : BestandNachweis) (h : dokumentiert j e n ≠ .andereFassung) :
    2026 ≤ j ∧ j ≤ 2027 := by
  unfold dokumentiert at h
  split at h
  · exact absurd rfl h
  · omega

/-- Das Ergebnis einer Vorschrift „kann unterbleiben“. -/
inductive Entbehrlich where
  /-- Die Voraussetzungen liegen vor: die Anmeldung kann unterbleiben. -/
  | kannUnterbleiben
  /-- Die Voraussetzungen liegen nicht vor: Satz 4 sagt dazu nichts. -/
  | nichtGeregelt
  /-- Das Jahr liegt außerhalb der modellierten Fassung (2026 und 2027). -/
  | andereFassung
  deriving DecidableEq, Repr

/-- Ob die Anmeldung unterbleiben kann: Sie „kann unterbleiben“, wenn die Gebührenschuld mit Verrechnungsweisung (§ 214 Abs 4 BAO) im Wege von FinanzOnline bis zum Fälligkeitstag entrichtet wird
    (Z 3 Satz 4). Ein hinreichender Grund: Fehlt er, sagt Satz 4 nichts (`nichtGeregelt`), die Anmeldung ist dann nicht deshalb nötig. Die Stelle ist im Text zitiert, ohne Stellenschlüssel (siehe Kopf). -/
def anmeldungKannUnterbleiben (jahr : Nat) (finanzOnline verrechnungsweisung bisFaelligkeitstagBezahlt : Bool) : Entbehrlich :=
  if jahr < 2026 ∨ 2028 ≤ jahr then .andereFassung
  else if finanzOnline && verrechnungsweisung && bisFaelligkeitstagBezahlt then .kannUnterbleiben
  else .nichtGeregelt

/-- **Satz (Grenzfall):** Die Anmeldung kann nur unterbleiben, wenn mit Verrechnungsweisung über FinanzOnline bis zum Fälligkeitstag bezahlt wird. -/
theorem anmeldung_nur_mit_verrechnungsweisung (j : Nat) (f w r : Bool) (h : anmeldungKannUnterbleiben j f w r = .kannUnterbleiben) :
    f = true ∧ w = true ∧ r = true := by
  unfold anmeldungKannUnterbleiben at h
  split at h
  · simp at h
  · split at h
    · rename_i hc
      simp only [Bool.and_eq_true] at hc
      exact ⟨hc.1.1, hc.1.2, hc.2⟩
    · simp at h

example : dokumentiert 2026 true ⟨true, false, true, true, true, true⟩ = .luecken ∧
    dokumentiert 2026 false ⟨true, false, true, true, true, true⟩ = .vollstaendig ∧
    dokumentiert 2027 true ⟨false, true, true, true, true, true⟩ = .vollstaendig ∧
    dokumentiert 2027 false ⟨true, false, false, true, true, true⟩ = .luecken ∧
    dokumentiert 2027 false ⟨true, false, true, false, true, true⟩ = .luecken ∧
    dokumentiert 2027 false ⟨true, false, true, true, false, true⟩ = .luecken ∧
    dokumentiert 2027 false ⟨true, false, true, true, true, false⟩ = .luecken ∧
    dokumentiert 2028 false ⟨true, false, true, true, true, true⟩ = .andereFassung ∧
    dokumentiert 2025 false ⟨true, false, true, true, true, true⟩ = .andereFassung ∧
    anmeldungKannUnterbleiben 2026 true true true = .kannUnterbleiben ∧
    anmeldungKannUnterbleiben 2027 true true false = .nichtGeregelt ∧
    anmeldungKannUnterbleiben 2027 false true true = .nichtGeregelt ∧
    anmeldungKannUnterbleiben 2027 true false true = .nichtGeregelt ∧
    anmeldungKannUnterbleiben 2025 true true true = .andereFassung ∧
    anmeldungKannUnterbleiben 2028 true true true = .andereFassung := by decide

/-! ## Einhebungsverjährung (§ 238 BAO) -/

/-- Das Ende der Einhebungsverjährung unter der Lesart, dass eine Unterbrechung auch im Verlängerungszeitraum bis zum Festsetzungsende wirkt: Die Unterbrechungen werden auf das
    Ende angewandt, das nicht früher als das Festsetzungsende liegt. Die andere Lesart ist `AustrianLawLean.BAO.Verjaehrung.einhebungEnde`. -/
def verlaengert (f : Nat) (u : List Nat) (fest : Nat) :=
  einhebungSchritt u (u.length + 1) (max (f + 5) fest)

/-- Das gemeinsame Ergebnis beider Lesarten, soweit sie übereinstimmen (Eingaben: Fälligkeitsjahr, Jahre der Unterbrechungen, Festsetzungsende); `none` heißt nur, dass sich die Lesarten
    unterscheiden, sonst nichts. Ohne Hemmungen, § 209a und unterjährige Grenzen aus § 209 Abs 3; nur wirksame Unterbrechungen nach Eintritt der Fälligkeit; keine Vollstreckungsfreigabe.
    @key 10003940/p238/abs1/satz1, 10003940/p238/abs2/satz2 -/
def konsens (f : Nat) (u : List Nat) (fest : Nat) : Option Nat :=
  let v := verlaengert f u fest
  if v = einhebungEnde f u fest then some v else none

/-- **Satz:** Bei jedem gemeinsamen Ergebnis der beiden Lesarten liegt das Ende nicht vor dem Festsetzungsende (§ 238 Abs 1 letzter Halbsatz). -/
theorem konsensNichtVorFestsetzung (f fest ende : Nat) (u : List Nat)
    (h : konsens f u fest = some ende) : fest ≤ ende := by
  simp only [konsens] at h
  split at h
  · have eq := Option.some.inj h
    exact eq ▸ (Nat.le_trans (Nat.le_max_right _ _) (einhebungSchritt_ge u (u.length + 1) (max (f + 5) fest)))
  · contradiction

example : konsens 2024 [2030] 2031 = none ∧ verlaengert 2024 [2030] 2031 = 2035 ∧
    konsens 2024 [2029, 2034] 2028 = some 2039 ∧ konsens 2024 [] 2031 = some 2031 ∧
    konsens 2024 [] 2026 = some 2029 := by decide

/-! ## Gebühren und Erlös im Vollstreckungsverfahren (§ 26 Abs 5, § 51 AbgEO) -/

/-- Der Erlös aus dem Verkauf oder aus einer anderen Verwertung (§ 51 Abs 2), abzüglich der Versteigerungs- und Schätzungskosten, in Cent. -/
inductive Erloes where
  /-- Kein Erlös erzielt. -/
  | keiner
  /-- Ein Erlös abzüglich der Versteigerungs- und Schätzungskosten. -/
  | netto (cent : Nat)
  deriving DecidableEq, Repr

/-- Die Bescheide und Beträge. -/
structure Bescheide where
  /-- Ob dem Abgabenschuldner ein Bescheid über die Verwendung des Erlöses zuzustellen ist (§ 51 Abs 1 Satz 1 letzter Halbsatz). -/
  verwendungsbescheid : Bool
  /-- Aus dem Erlös berichtigte Gebühren und Kosten. -/
  ausErloesCent : Nat
  /-- Der Rest der Gebühren und Kosten, der nicht aus einem Erlös beglichen wird und mit Bescheid festzusetzen ist (§ 26 Abs 5). -/
  festsetzungRestCent : Nat
  /-- Der Rest des Erlöses, der auf die Abgabenforderung verrechnet wird. -/
  aufAbgabeCent : Nat
  deriving DecidableEq, Repr

/-- Die Verteilung des Erlöses: Aus dem Erlös abzüglich der Versteigerungs- und Schätzungskosten werden zuerst die Gebühren und Kosten des Vollstreckungsverfahrens berichtigt und der Rest wird auf die Abgabe
    verrechnet; dazu ergeht ein Bescheid (§ 51 Abs 1, nach Abs 2 auch bei einem auf andere Art erzielten Erlös). Gebühren und Auslagen, die nicht unmittelbar aus einem Verkaufserlös beglichen
    werden, sind mit Bescheid festzusetzen (§ 26 Abs 5). Ohne Erlös bleibt die ganze Gebühr festzusetzen. Es wird nichts gekürzt: Der Erlös deckt die Gebühren bis zu ihrem Betrag.
    Gebührenhöhe, Kosten und Auslagen sind Eingabe.
    @key 10003825/p26/abs5, 10003825/p51/abs1, 10003825/p51/abs2 -/
def bescheide (gebuehrenUndAuslagen : Nat) (erloes : Erloes) : Bescheide :=
  match erloes with
  | .keiner => ⟨false, 0, gebuehrenUndAuslagen, 0⟩
  | .netto e => ⟨true, min gebuehrenUndAuslagen e, gebuehrenUndAuslagen - min gebuehrenUndAuslagen e, e - min gebuehrenUndAuslagen e⟩

/-- **Satz:** Was der Erlös enthält, wird vollständig verteilt (auf Gebühren und Kosten oder auf die Abgabe), und jede Gebühr wird entweder aus dem Erlös berichtigt oder mit Bescheid festgesetzt. -/
theorem erloes_wird_vollstaendig_verteilt (g e : Nat) :
    (bescheide g (.netto e)).ausErloesCent + (bescheide g (.netto e)).aufAbgabeCent = e ∧
    (bescheide g (.netto e)).ausErloesCent + (bescheide g (.netto e)).festsetzungRestCent = g ∧
    (bescheide g (.netto e)).verwendungsbescheid = true := by
  simp only [bescheide]
  refine ⟨?_, ?_, trivial⟩ <;> omega

example : bescheide 1000 .keiner = ⟨false, 0, 1000, 0⟩ ∧ bescheide 1000 (.netto 600) = ⟨true, 600, 400, 0⟩ ∧
    bescheide 1000 (.netto 1000) = ⟨true, 1000, 0, 0⟩ ∧ bescheide 1000 (.netto 1001) = ⟨true, 1000, 0, 1⟩ ∧
    bescheide 1000 (.netto 999) = ⟨true, 999, 1, 0⟩ ∧ bescheide 0 (.netto 500) = ⟨true, 0, 0, 500⟩ ∧
    bescheide 0 .keiner = ⟨false, 0, 0, 0⟩ ∧ bescheide 1000 (.netto 0) = ⟨true, 0, 1000, 0⟩ := by decide

/-! ## Nachweise zur DBA-Entlastung (§§ 2 bis 4 DBA-Entlastungsverordnung) -/

/-- Der Empfänger: ein Mensch oder eine juristische Person bzw. eine im Ausland so behandelte Personengesellschaft (Gesellschaft). -/
inductive Empfaenger where | mensch | gesellschaft deriving DecidableEq, Repr

/-- Die Merkmale der Dokumentation. -/
structure Nachweis where
  /-- Eine Ansässigkeitsbescheinigung der ausländischen Steuerverwaltung mit dem passenden Vordruck (ZS-QU1 für natürliche, ZS-QU2 für juristische Personen) liegt vor (§ 2 Abs 1). -/
  amtlichPassenderVordruck : Bool
  /-- Die schriftliche Erklärung enthält Name bzw. Bezeichnung sowie Art und Höhe der Vergütung (§ 2 Abs 2 Z 1 und 7). -/
  schriftlichNameArtHoehe : Bool
  /-- Die Erklärung verneint die Weitergabeverpflichtung und die inländische Betriebstätte (§ 2 Abs 2 Z 5 und 6). -/
  keineWeitergabeKeineInlandsBetriebsstaetteDerEinkuenfte : Bool
  /-- In Österreich besteht kein Wohnsitz des Einkünfteempfängers (§ 2 Abs 2 Satz 1). -/
  keinWohnsitzAT : Bool
  /-- Natürliche Personen: Erklärung über weitere Wohnsitze und Anschriften samt Mittelpunkt der Lebensinteressen (§ 2 Abs 2 Z 2 und 3). -/
  wohnsitzeUndMittelpunktUndErklaerung : Bool
  /-- Juristische Personen: Gründungsstaat und Anschrift der tatsächlichen Geschäftsleitung (§ 2 Abs 2 Z 4). -/
  gruendungsstaatLeitungsadresse : Bool
  /-- Erklärung, dass der Empfänger eine über die Vermögensverwaltung hinausgehende Betätigung entfaltet (§ 3 Abs 1 Z 1). -/
  aktivitaetUeberVerwaltung : Bool
  /-- Erklärung, dass der Empfänger eigene Arbeitskräfte beschäftigt (§ 3 Abs 1 Z 2). -/
  eigeneArbeitskraefte : Bool
  /-- Erklärung, dass der Empfänger über eigene Betriebsräumlichkeiten verfügt (§ 3 Abs 1 Z 3). -/
  eigeneRaeume : Bool
  /-- Nachweis über die Stattgabe eines Rückzahlungsantrags für denselben Schuldner innerhalb der letzten drei Jahre (§ 3 Abs 2). -/
  erstattungGleicherSchuldnerLetzteDreiJahre : Bool

/-- Das Ergebnis der Dokumentationsprüfung. -/
inductive Dokumentation where
  /-- Die Dokumentation nach §§ 2 und 3 genügt. -/
  | genuegt
  /-- Der Weg des § 2 ist erfüllt, aber bei einer Gesellschaft fehlt die zusätzliche Erklärung (oder der Nachweis) des § 3. -/
  | unvollstaendig
  /-- Der Weg des § 2 ist nicht erfüllt: § 2 sagt dazu nur „kann“, die Glaubhaftmachung auf anderem Weg ist damit nicht ausgeschlossen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Dokumentation der Abkommensberechtigung: Die Ansässigkeitsbescheinigung „kann“ sie glaubhaft machen (§ 2 Abs 1); bei Vergütungen von höchstens 10 000 Euro im Kalenderjahr und ohne Wohnsitz in
    Österreich „kann“ eine schriftliche Erklärung mit den Angaben der Z 1 bis 7 genügen (§ 2 Abs 2). Bei juristischen Personen und im Ausland so behandelten Personengesellschaften ist zusätzlich die Erklärung
    des § 3 Abs 1 Z 1 bis 3 abzugeben oder ein Nachweis nach Abs 2 zu erbringen. Das Ergebnis `nichtGeregelt` heißt nicht ‚nicht glaubhaft gemacht‘.
    @key 20004176/p2/abs1, 20004176/p2/abs2/satz1, 20004176/p2/abs2/z1, 20004176/p2/abs2/z2, 20004176/p2/abs2/z3, 20004176/p2/abs2/z4, 20004176/p2/abs2/z5, 20004176/p2/abs2/z6, 20004176/p2/abs2/z7, 20004176/p3/abs1/satz1, 20004176/p3/abs1/z1, 20004176/p3/abs1/z2, 20004176/p3/abs1/z3, 20004176/p3/abs2 -/
def dokumentation (art : Empfaenger) (jahresCent : Nat) (n : Nachweis) : Dokumentation :=
  let erklaerung := jahresCent ≤ 1000000 && n.keinWohnsitzAT && n.schriftlichNameArtHoehe &&
    n.keineWeitergabeKeineInlandsBetriebsstaetteDerEinkuenfte &&
    (if art == .mensch then n.wohnsitzeUndMittelpunktUndErklaerung else n.gruendungsstaatLeitungsadresse)
  if !(n.amtlichPassenderVordruck || erklaerung) then .nichtGeregelt
  else if art == .mensch then .genuegt
  else if n.erstattungGleicherSchuldnerLetzteDreiJahre ||
      (n.aktivitaetUeberVerwaltung && n.eigeneArbeitskraefte && n.eigeneRaeume) then .genuegt
  else .unvollstaendig

/-- **Satz:** Die zusätzliche Erklärung des § 3 betrifft nur Gesellschaften: Bei Menschen ist die Dokumentation nie unvollständig. -/
theorem unvollstaendig_nur_bei_gesellschaft (j : Nat) (n : Nachweis) : dokumentation .mensch j n ≠ .unvollstaendig := by
  unfold dokumentation
  simp only [beq_self_eq_true, ite_true]
  split <;> simp

/-- **Satz (Grenze):** Ohne Ansässigkeitsbescheinigung genügt die Erklärung nur bis 10 000 Euro im Kalenderjahr: Wer ohne Bescheinigung dokumentiert hat, hat höchstens 1 000 000 Cent. -/
theorem dokumentation_ohne_bescheinigung_nur_bis_10000 (art : Empfaenger) (j : Nat) (n : Nachweis)
    (hb : n.amtlichPassenderVordruck = false) (h : dokumentation art j n ≠ .nichtGeregelt) : j ≤ 1000000 := by
  unfold dokumentation at h
  by_cases hj : j ≤ 1000000
  · exact hj
  · have : (decide (j ≤ 1000000)) = false := by simp [hj]
    simp [hb, this] at h

/-- Der Anteil eines Gesellschafters an den Vergütungen. -/
structure Anteil where
  /-- Der Anteil an den abkommensrechtlich zu entlastenden Vergütungen im Kalenderjahr in Cent. -/
  jahresCent : Nat
  /-- Die vollständig bestätigte Ansässigkeitsbescheinigung im passenden Vordruck (ZS-QU1 oder ZS-QU2) liegt vor. -/
  amtlicheAnsaessigkeitsbescheinigung : Bool
  /-- Name und Anschrift des Gesellschafters sind in Evidenz genommen. -/
  nameAnschriftInEvidenz : Bool
  /-- Die Entlastungsberechtigung ist auf andere Weise glaubhaft gemacht. -/
  anderweitigGlaubhaft : Bool

/-- Ob der Nachweis für einen Gesellschafter genügt: bei mehr als 10 000 Euro Anteil die Ansässigkeitsbescheinigung (Satz 2); sonst Name und Anschrift in Evidenz, sofern nicht auf andere Weise die
    Entlastungsberechtigung glaubhaft gemacht ist (Satz 3). Eine Bescheinigung ersetzt auch dort die Evidenz.
    @key 20004176/p4/t1/satz2, 20004176/p4/t1/satz3 -/
def anteilOk (a : Anteil) : Bool :=
  a.amtlicheAnsaessigkeitsbescheinigung || (a.jahresCent ≤ 1000000 && (a.nameAnschriftInEvidenz || a.anderweitigGlaubhaft))

/-- Das Ergebnis der Prüfung der Anteilsnachweise. -/
inductive Anteilspruefung where
  /-- Firmenname und Anschrift sind angegeben und jeder Gesellschafter ist nachgewiesen. -/
  | erfuellt
  /-- Firmenname und Anschrift fehlen oder ein Gesellschafter ist nicht nachgewiesen. -/
  | luecken
  /-- Es sind keine Gesellschafter angegeben; die Vorschrift enthält dazu keine Aussage. -/
  | keineGesellschafter
  deriving DecidableEq, Repr

/-- Die Anteilsnachweise einer im Ausland als steuerlich transparent behandelten Personengesellschaft: Firmenname und Anschrift der Gesellschaft sind anzugeben (Satz 1), je Gesellschafter gilt
    `anteilOk`. Ohne Gesellschafter gibt es keine Aussage.
    @key 20004176/p4/t1/satz1 -/
def anteilsnachweise (firmaAdresse : Bool) (ps : List Anteil) : Anteilspruefung :=
  if ps.isEmpty then .keineGesellschafter
  else if firmaAdresse && ps.all anteilOk then .erfuellt else .luecken

/-- **Satz:** Ohne Firmenname und Anschrift der Gesellschaft sind die Nachweise lückenhaft, welche Gesellschafter es gibt (außer es gibt keine Angabe von Gesellschaftern). -/
theorem ohne_firmenanschrift_luecken (ps : List Anteil) (h : ps ≠ []) : anteilsnachweise false ps = .luecken := by
  cases ps with
  | nil => exact absurd rfl h
  | cons a as => simp [anteilsnachweise]

/-- **Satz:** Eine vollständig bestätigte Ansässigkeitsbescheinigung genügt für den Gesellschafter in jeder Höhe. -/
theorem bescheinigung_genuegt_jeder_hoehe (cent : Nat) (e g : Bool) :
    anteilOk ⟨cent, true, e, g⟩ = true := by
  simp [anteilOk]

/-- **Satz (Grenze):** Über 10 000 Euro (1 000 000 Cent) Anteil braucht der Gesellschafter die Bescheinigung: Evidenz oder anderweitige Glaubhaftmachung genügen dort nicht. -/
theorem anteil_ueber_10000_braucht_bescheinigung (a : Anteil) (hc : 1000000 < a.jahresCent) (h : anteilOk a = true) :
    a.amtlicheAnsaessigkeitsbescheinigung = true := by
  unfold anteilOk at h
  have : (decide (a.jahresCent ≤ 1000000)) = false := by simp; omega
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with h | h
  · exact h
  · omega

/-- Der Prüfschritt je Gesellschafter bei juristischen Gesellschaftern. -/
inductive Substanz where
  | nichtEinschlaegig | belegt | fehlt | offen
  deriving DecidableEq, Repr

/-- Der Stand der Nachweise einer Personengesellschaft mit Substanzprüfung je Gesellschafter. -/
inductive Nachweisstand where
  /-- Alle Nachweise liegen vor und die Substanz ist je Gesellschafter belegt oder nicht einschlägig. -/
  | vollstaendig
  /-- Ein Nachweis fehlt oder die Substanz fehlt bei einem Gesellschafter. -/
  | luecken
  /-- Nichts fehlt feststehend, aber bei mindestens einem Gesellschafter ist die Substanz offen. -/
  | offen
  /-- Es sind keine Gesellschafter angegeben. -/
  | keineGesellschafter
  deriving DecidableEq, Repr

/-- Die Nachweise einer Personengesellschaft mit je Gesellschafter getrennter Substanzprüfung: ein feststehender Mangel (fehlender Anteilsnachweis oder fehlende Substanz) schlägt offene Prüfungen. Ein Nachweis allein
    ist keine Entlastungsfreigabe. -/
def personengesellschaftNachweise (firmaAdresse : Bool) (ps : List (Anteil × Substanz)) : Nachweisstand :=
  match anteilsnachweise firmaAdresse (ps.map Prod.fst) with
  | .keineGesellschafter => .keineGesellschafter
  | .luecken => .luecken
  | .erfuellt =>
    if ps.any (·.2 == .fehlt) then .luecken
    else if ps.any (·.2 == .offen) then .offen else .vollstaendig

example : personengesellschaftNachweise true [(⟨1000001, true, false, false⟩, .offen)] = .offen ∧
    personengesellschaftNachweise true [(⟨1000001, true, false, false⟩, .fehlt)] = .luecken ∧
    personengesellschaftNachweise true [(⟨1000001, true, false, false⟩, .belegt)] = .vollstaendig ∧
    personengesellschaftNachweise true [(⟨1000001, false, false, false⟩, .offen)] = .luecken ∧
    personengesellschaftNachweise false [(⟨1000001, true, false, false⟩, .belegt)] = .luecken ∧
    personengesellschaftNachweise true [] = .keineGesellschafter ∧
    personengesellschaftNachweise true [(⟨100, false, true, false⟩, .nichtEinschlaegig), (⟨100, false, false, true⟩, .offen)] = .offen := by decide

example : anteilsnachweise true [⟨1000000, true, false, false⟩] = .erfuellt ∧
    anteilsnachweise true [⟨1000001, true, false, false⟩] = .erfuellt ∧
    anteilsnachweise true [⟨1000000, false, false, false⟩] = .luecken ∧
    anteilsnachweise true [⟨1000000, true, false, false⟩, ⟨1000001, false, false, true⟩] = .luecken ∧
    anteilsnachweise true [⟨1000000, false, true, false⟩] = .erfuellt ∧
    anteilsnachweise true [⟨1000000, false, false, true⟩] = .erfuellt ∧
    anteilsnachweise true [⟨1000001, false, true, false⟩] = .luecken ∧
    anteilsnachweise true [] = .keineGesellschafter ∧
    anteilsnachweise false [] = .keineGesellschafter := by decide

private def n : Nachweis := ⟨false, true, true, true, true, true, true, true, false, false⟩
example : dokumentation .mensch 1000000 n = .genuegt ∧ dokumentation .mensch 1000001 n = .nichtGeregelt ∧
    dokumentation .gesellschaft 1000000 n = .unvollstaendig ∧
    dokumentation .gesellschaft 1000000 { n with eigeneRaeume := true } = .genuegt ∧
    dokumentation .gesellschaft 1000000 { n with erstattungGleicherSchuldnerLetzteDreiJahre := true } = .genuegt ∧
    dokumentation .gesellschaft 1000000 { n with gruendungsstaatLeitungsadresse := false } = .nichtGeregelt ∧
    dokumentation .gesellschaft 1000000 { n with aktivitaetUeberVerwaltung := false, eigeneRaeume := true } = .unvollstaendig ∧
    dokumentation .gesellschaft 1000001 { n with amtlichPassenderVordruck := true, eigeneRaeume := true } = .genuegt ∧
    dokumentation .mensch 1000001 { n with amtlichPassenderVordruck := true } = .genuegt ∧
    dokumentation .mensch 1000000 { n with keinWohnsitzAT := false } = .nichtGeregelt := by decide

end AustrianLawLean.BAO.ErhebungUndNachweise
