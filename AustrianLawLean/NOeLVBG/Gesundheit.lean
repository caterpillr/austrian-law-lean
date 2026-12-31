import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# NÖ LVBG: gesundheitlich nicht geeignete Bedienstete und Höherversicherung (§§ 58, 59, 60 Abs 1 lit e)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am 31. Dezember 2026. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 58 (`LNO40006161`), § 59 (`LNO40006162`), beide seit 1. Jänner 2015; § 60 (`LNO40084240`, seit 6. Jänner 2026; davor `LNO40006163`), § 31 (`LNO40006129`), § 69 (`LNO40006173`).

Zitate:
* **§ 58 Abs 1**: „Einem Vertragsbediensteten, der für die vereinbarte Tätigkeit gesundheitlich nicht mehr geeignet ist, jedoch ihm zumutbare Aufgaben im Rahmen der
  Landesverwaltung erfüllen kann, sind auf Antrag solche Aufgaben schriftlich anzubieten. Der Vertragsbedienstete hat zu diesem Angebot binnen einem Monat Stellung
  zu nehmen. Diese Frist ist bei Vorliegen berücksichtigungswürdiger Umstände zu erstrecken.“
* **§ 58 Abs 3**: „gebührt eine Ausgleichszulage, wenn die Voraussetzungen des § 31 Abs. 7 lit.b und c oder Abs. 8 vorliegen.“
* **§ 58 Abs 4**: „50 v.H. des jährlichen Durchschnittes der Mehrdienstleistungsentschädigungen und Sonderzulagen“ … „auf die der Vertragsbedienstete während der
  letzten fünf Jahre Anspruch hatte.“
* **§ 31 Abs 7**: „eine Dienstzeit von mindestens 20 Jahren aufweist“ (lit b) und „in den letzten zwei Jahren eine mindestens durchschnittliche Dienstleistung
  erbracht hat.“ (lit c)
* **§ 60 Abs 1 lit e**: „mit dem Ablauf des Kalendermonates, in dem der Vertragsbedienstete, der für die vereinbarte Tätigkeit nicht mehr geeignet ist, zumutbare
  Arbeiten in der Landesverwaltung ablehnt oder zu einem Angebot gemäß § 58 nicht Stellung nimmt;“
* **§ 59 Abs 2**: „das 45. Lebensjahr vollendet hat“, „eine Dienstzeit von mindestens 15 Jahren aufweist“ und „für die letzten zwei Jahre vor Beginn des
  Ersatzzeitraumes eine mindestens auf Durchschnitt lautende Dienstbeschreibung aufweist.“
* **§ 59 Abs 3**: „Der Ersatzzeitraum beginnt mit dem der Erfüllung der Voraussetzungen folgenden 1. Jänner oder 1. Juli und dauert 120 Monate.“
* **§ 59 Abs 4**: „Grundbetrag für 15 Dienstjahre“ und „für jedes weitere Dienstjahr“ „5 % des jeweiligen Grundbetrages“ (e, p5, p4: 18,17; d1, d2, kshd,
  p3, p2, p1: 22,67; c, kl3, klk, kl3s, kmf: 27,32; b, kl2v, ks, l2b, l2a2, kf, ks4: 36,34; a, l1: 54,50 Euro).
* **§ 59 Abs 5**: „Die Abfindung beträgt 75 v.H. des Ersatzbetrages, der dem Vertragsbediensteten bei Fortbestand des Dienstverhältnisses bis zum Ablauf des
  Ersatzzeitraumes noch zugestanden wäre.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen mit Datum geben vor dem 1. Jänner 2015 `none` (`erfuellt`: `.offen`): Ältere Fassungen führt das RIS nicht. Die Frist des § 58 Abs 1 ist eine vertragsrechtliche Frist
(§§ 902, 903 ABGB), keine Frist eines Verfahrens; die Hemmung im Frühjahr 2020 (COVID-19-VwBG) ist deshalb nicht gerechnet.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 mit ‚NÖ LVBG §58‘ (Justiz zwei, Vwgh kein Rechtssatz) und ‚NÖ LVBG §59‘ (kein Rechtssatz).

* RS0125343 (ECLI:AT:OGH0002:2009:RS0125343): »Die Behauptungs- und Beweislast dafür, dass einem Vertragsbediensteten, der für die vereinbarte Tätigkeit
  gesundheitlich nicht mehr geeignet ist, jedoch ihm zumutbare Aufgaben im Rahmen der Landesverwaltung erfüllen kann, solche Aufgaben etwa mangels offener
  Planstellen nicht angeboten (§ 58 Abs 1 nö LVBG) werden können, trifft den Arbeitgeber.«
* RS0125344 (ECLI:AT:OGH0002:2009:RS0125344): »Wenn der Vertragsbedienstete rechtzeitig vor Ablauf der Jahresfrist des § 60 Abs 2 NÖ LVBG einen Antrag auf
  Zuweisung einer anderen zumutbaren Aufgabe im Sinne des § 58 NÖ LVBG stellt, der Arbeitgeber diese Verpflichtung aber verletzt, und der Vertragsbedienstete bei
  der gemäß § 58 NÖ LVBG zuzuweisenden Aufgabe keinen Krankenstand gehabt hätte, kann sich der Arbeitgeber nicht auf das Auslaufen der Frist nach § 60 Abs 2
  NÖ LVBG berufen.«

## Lesarten

* Der Monat nach § 58 Abs 1 läuft ab dem Angebot (§ 902 ABGB); fällt sein Ende auf einen Samstag, Sonntag oder Feiertag, endet er nach Art 5 EuFrÜb am
  nächsten Werktag. Nimmt die Person nicht Stellung, endet das Dienstverhältnis mit dem Monat, in dem die Frist abläuft.
* § 58 Abs 3: ‚lit b und c oder Abs 8‘ heißt: 20 Jahre Dienstzeit und durchschnittliche Leistung, oder statt der Dienstzeit ein anerkannter Dienstunfall oder eine
  anerkannte Berufskrankheit (Abs 8 Satz 2), die die Unfähigkeit verursacht hat, und durchschnittliche Leistung. Ob Abs 8 auch von lit c befreit, sagt der Wortlaut nicht: dann offen.
* § 59 Abs 3: ‚dem der Erfüllung folgenden‘ Stichtag; sind die Voraussetzungen genau am 1. Jänner oder 1. Juli erfüllt, ist offen, ob dieser Tag zählt.
* Die Beträge des § 59 Abs 4 werden in Hundertstel Cent geführt: Der Zuschlag von 5 % ergibt Bruchteile eines Cents, und keine Regel rundet.

## Nicht modelliert

* § 58 Abs 2 (Überstellung), Abs 5 (Anpassung der Ausgleichszulage, auch bei der erstmaligen Ermittlung), Abs 6 (Beschäftigungsausmaß, Urlaub, Dienstverhinderung).
* § 59 Abs 4 ‚§ 27 Abs 1 gilt sinngemäß‘ (Teilbeschäftigung): Die Beträge gelten für Vollbeschäftigte. Die Dienstzeit und die Entlohnungsgruppe sind Eingaben.
* Vertragslehrer des Entlohnungsschemas II L sind nach § 69 Abs 5 NÖ LVBG von § 59 ausgenommen (Eingaben `lehrerZweiIL`, `dienstbeginn`).
* § 46 Abs 2 und 3 (anderer Aufgabenkreis auf Antrag oder Angebot bei herabgesetzter Leistungsfähigkeit, ab dem 55. bzw. 50.
  Lebensjahr; nur in der Fassung bis 31. Dezember 2026). Ab 1. Jänner 2027 gilt § 46 in neuer Fassung, die diese Absätze nicht
  mehr enthält. Nicht modelliert.
* Ein Sondervertrag (§ 3 NÖ LVBG) kann abweichen.
-/

-- Modultabelle: §§ 58, 59, 60 Abs 1 lit e NÖ LVBG (Angebot einer anderen Aufgabe, Ausgleichszulage, Höherversicherung) | `fristablauf_nicht_berufbar`, `ersatzbetrag_monoton`, `ersatzbeginn_nach_erfuellung`

namespace AustrianLawLean.NOeLVBG.Gesundheit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende Fristkalender argKalender)

/-- Erster Tag, für den die Fassungen im RIS vorliegen. -/
def beginn : Datum := ⟨2015, 1, 1⟩

/-! ## § 58 Abs 1 und RS0125343: das Angebot -/

/-- § 58 Abs 1: Sind andere Aufgaben anzubieten? `antrag` ist eine Tatsache, `ungeeignet` und `kannZumutbareAufgaben` sind Wertungen.
`kannZumutbareAufgaben`: Kann die Person ihr zumutbare Aufgaben erfüllen? `nichtAnbietbarBewiesen`: Hat der Arbeitgeber bewiesen, dass er solche Aufgaben etwa
mangels offener Planstellen nicht anbieten kann (RS0125343)? Die Beweislast des Rechtssatzes betrifft nur diese Anbietbarkeit; ob die Person die Aufgaben
erfüllen kann, bleibt eine eigene Wertung. -/
def angebotspflicht (antrag : Bool) (ungeeignet kannZumutbareAufgaben : Wertung) (nichtAnbietbarBewiesen : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) (Wertung.und ungeeignet (if nichtAnbietbarBewiesen then .nein else kannZumutbareAufgaben))

/-- Ohne Antrag besteht keine Angebotspflicht nach Abs 1. -/
theorem ohne_antrag_kein_angebot (u z : Wertung) (b : Bool) : angebotspflicht false u z b = .nein := by
  cases u <;> cases z <;> cases b <;> decide

example : angebotspflicht false .ja .ja false = .nein := ohne_antrag_kein_angebot _ _ _

/-- Erst der Beweis, dass nichts angeboten werden kann, entlastet den Arbeitgeber; ist offen, ob die Person die Aufgaben erfüllen kann, bleibt das Ergebnis offen. -/
theorem beweislast_beim_arbeitgeber :
    angebotspflicht true .ja .ja false = .ja ∧ angebotspflicht true .ja .ja true = .nein ∧ angebotspflicht true .ja .offen false = .offen := by decide

/-- RS0125344: Kann sich der Arbeitgeber auf den Ablauf der Jahresfrist des § 60 Abs 2 berufen? Der Rechtssatz sagt nur, wann nicht: Antrag auf eine andere
Aufgabe rechtzeitig vor Fristablauf, verletzte Angebotspflicht und kein Krankenstand bei der zuzuweisenden Aufgabe. Fehlt eine der Voraussetzungen, sagt er
nichts: offen. -/
def berufungAufFristablauf (antragRechtzeitig pflichtVerletzt : Bool) (ohneKrankenstand : Wertung) : Wertung :=
  if antragRechtzeitig && pflichtVerletzt && decide (ohneKrankenstand = .ja) then .nein else .offen

/-- Unter den Voraussetzungen des RS0125344 ist die Berufung ausgeschlossen; ohne sie sagt das Modell nicht ‚ja‘. -/
theorem fristablauf_nicht_berufbar (a p : Bool) (k : Wertung) :
    berufungAufFristablauf a p k = .nein ↔ a = true ∧ p = true ∧ k = .ja := by
  cases a <;> cases p <;> cases k <;> decide

example : berufungAufFristablauf true true .ja = .nein := (fristablauf_nicht_berufbar _ _ _).mpr ⟨rfl, rfl, rfl⟩

/-! ## § 58 Abs 1 und § 60 Abs 1 lit e: Stellungnahme und Ende -/

/-- Der letzte Tag der Monatsfrist zur Stellungnahme (§ 902 ABGB, verschoben nach Art 5 EuFrÜb). -/
def stellungnahmeEnde (angebot : Datum) (k : Fristkalender := argKalender) : Option Ende :=
  if Datum.lt angebot beginn = true then none else some (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate angebot 1)))

/-- Ist eine Stellungnahme am Tag `tag` rechtzeitig? Nach dem Ende ist sie es nicht, außer die Frist ist wegen berücksichtigungswürdiger Umstände zu
erstrecken (`erstreckung`): Die Länge der Erstreckung nennt das Gesetz nicht, dann ist es offen. -/
def rechtzeitig (angebot tag : Datum) (erstreckung : Wertung) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt tag angebot = true then none
  else (stellungnahmeEnde angebot k).map (fun ende =>
    match ende.rechtzeitig (Datum.toTag tag), erstreckung with
    | .ja, _ => .ja
    | .nein, .nein => .nein
    | _, _ => .offen)

/-- § 60 Abs 1 lit e: Endet das Dienstverhältnis? Wer für die vereinbarte Tätigkeit nicht mehr geeignet ist und zumutbare Arbeiten in der Landesverwaltung
ablehnt oder zu einem Angebot nach § 58 nicht Stellung nimmt. -/
def endetNachLitE (ungeeignet lehntZumutbareAb ohneStellungnahme : Wertung) : Wertung :=
  Wertung.und ungeeignet (Wertung.oder lehntZumutbareAb ohneStellungnahme)

/-- Ablehnung oder Schweigen genügt je für sich; wer geeignet ist oder weder ablehnt noch schweigt, bleibt. -/
theorem endet_lit_e_beispiele :
    endetNachLitE .ja .ja .nein = .ja ∧ endetNachLitE .ja .nein .ja = .ja ∧ endetNachLitE .nein .ja .ja = .nein ∧ endetNachLitE .ja .nein .nein = .nein ∧
    endetNachLitE .offen .ja .nein = .offen := by decide

/-- § 60 Abs 1 lit e: das Ende des Dienstverhältnisses: der letzte Tag des Monats, in dem abgelehnt wurde (bei Schweigen: in dem die Frist abläuft). -/
def endeMitMonat (ereignis : Datum) : Datum := ⟨ereignis.jahr, ereignis.monat, Datum.tageImMonat ereignis.jahr ereignis.monat⟩

/-- Angebot am 15. Jänner 2027: Der Monat endet am Montag, dem 15. Februar; am 15. ist die Stellungnahme rechtzeitig, am 16. nicht, und das Ende bei Schweigen
ist der 28. Februar. -/
theorem noelvbg_stellungnahme_grenze :
    rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ .nein = some .ja ∧ rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ .nein = some .nein ∧
    rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ .offen = some .offen ∧ rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ .ja = some .offen ∧
    rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ .nein = none ∧ endeMitMonat ⟨2027, 2, 15⟩ = ⟨2027, 2, 28⟩ ∧
    endeMitMonat ⟨2028, 2, 1⟩ = ⟨2028, 2, 29⟩ := by decide +kernel

/-- Endet der Monat auf einem Samstag (Angebot am 13. Jänner 2027, 13. Februar), ist die Stellungnahme am Montag, dem 15. Februar, noch rechtzeitig. -/
theorem stellungnahme_wochenende :
    rechtzeitig ⟨2027, 1, 13⟩ ⟨2027, 2, 15⟩ .nein = some .ja ∧ rechtzeitig ⟨2027, 1, 13⟩ ⟨2027, 2, 16⟩ .nein = some .nein := by decide +kernel

/-! ## § 58 Abs 3 und 4: Ausgleichszulage -/

/-- Die Tatsachen zu § 31 Abs 7 und 8. `monate` ist die Dienstzeit nach § 31 Abs 8 in vollendeten Monaten, `unfallOderKrankheit` der vom
Unfallversicherungsträger anerkannte, nicht vorsätzlich oder grob fahrlässig herbeigeführte Dienstunfall oder die Berufskrankheit. Die Eingabe ist nur dann wahr, wenn die Unfähigkeit zur bisherigen Tätigkeit durch den Unfall oder die
      Berufskrankheit „verursacht wurde“ (§ 31 Abs 8 Satz 2). -/
structure Voraussetzungen where
  monate : Nat
  durchschnittlich : Wertung
  unfallOderKrankheit : Bool

/-- § 58 Abs 3 mit § 31 Abs 7 lit b und c und Abs 8: Gebührt die Ausgleichszulage (bei angenommenem Angebot)? -/
def ausgleichszulageGebuehrt (v : Voraussetzungen) : Wertung :=
  if 240 ≤ v.monate then v.durchschnittlich
  else if v.unfallOderKrankheit then (if v.durchschnittlich = .ja then .ja else .offen)
  else .nein

/-- 20 Jahre auf den Monat genau; der anerkannte Unfall ersetzt die Dienstzeit, nicht sicher aber die Leistung. -/
theorem ausgleichszulage_grenze :
    ausgleichszulageGebuehrt ⟨240, .ja, false⟩ = .ja ∧ ausgleichszulageGebuehrt ⟨239, .ja, false⟩ = .nein ∧
    ausgleichszulageGebuehrt ⟨12, .ja, true⟩ = .ja ∧ ausgleichszulageGebuehrt ⟨12, .nein, true⟩ = .offen ∧
    ausgleichszulageGebuehrt ⟨240, .nein, false⟩ = .nein ∧ ausgleichszulageGebuehrt ⟨240, .offen, true⟩ = .offen := by decide

/-- § 58 Abs 4: die jährliche Ausgleichszulage vor der Anpassung nach Abs 5 (die auch für die erstmalige Ermittlung gilt, hier nicht gerechnet), in Zehntel Cent: die Hälfte des Fünfjahresdurchschnitts der Entschädigungen und Zulagen (`summeFuenfJahre` in Cent,
ohne Fehlgeld- und Schmutzzulagen) abzüglich solcher Nebengebühren in der neuen Verwendung (`neu`, jährlich in Cent). -/
def ausgleichszulageVorAnpassung (summeFuenfJahre neu : Nat) : Nat := summeFuenfJahre - 10 * neu

/-- Die neuen Nebengebühren kürzen sie, und unter null geht sie nicht. 30 000 € in fünf Jahren sind 3 000 € jährlich. -/
theorem ausgleichszulage_beispiele :
    ausgleichszulageVorAnpassung 3000000 0 = 3000000 ∧ ausgleichszulageVorAnpassung 3000000 100000 = 2000000 ∧
    ausgleichszulageVorAnpassung 3000000 400000 = 0 := by decide

/-! ## § 59: Höherversicherung -/

/-- Die Voraussetzungen des § 59 Abs 1 und 2. `zugang` heißt: unkündbar oder aus gesundheitlichen Gründen nicht in das unkündbare Dienstverhältnis übernommen.
`monateDienstzeit` ist die für die Vorrückung voll angerechnete Zeit beim Land,
`lehrerZweiIL`: Vertragslehrer des Schemas II L; `dienstbeginn`: Beginn des Dienstverhältnisses. -/
structure Antragslage where
  zugang : Bool
  lehrerZweiIL : Bool
  dienstbeginn : Datum
  geburt : Datum
  monateDienstzeit : Nat
  durchschnittZweiJahre : Wertung

/-- § 59 Abs 2 lit a und b am `stichtag`, dazu Abs 1 und § 69 Abs 5. Vor dem 1. Jänner 2015 offen. Bei Vertragslehrern des Schemas II L mit Dienstbeginn vor 2003
gilt § 69 in alter Fassung (§ 71 Abs 10): höchstens offen. -/
def erfuellt (a : Antragslage) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag beginn = true then .offen
  else
    let altLehrer := a.lehrerZweiIL && Datum.lt a.dienstbeginn ⟨2003, 1, 1⟩
    Wertung.und (Wertung.ofBool (a.zugang && (!a.lehrerZweiIL || altLehrer) && Datum.vollendetAmAnfang a.geburt stichtag 45 &&
        decide (180 ≤ a.monateDienstzeit)))
      (Wertung.und a.durchschnittZweiJahre (if altLehrer then .offen else .ja))

/-- § 59 Abs 3: der Beginn des Ersatzzeitraums nach dem `stichtag`, an dem die Voraussetzungen erfüllt sind. `none`: Das ist genau ein 1. Jänner oder 1. Juli,
oder ein Tag vor dem 1. Jänner 2015. -/
def ersatzbeginn (stichtag : Datum) : Option Datum :=
  if Datum.lt stichtag beginn = true then none
  else if stichtag.tag = 1 ∧ (stichtag.monat = 1 ∨ stichtag.monat = 7) then none
  else if stichtag.monat < 7 then some ⟨stichtag.jahr, 7, 1⟩ else some ⟨stichtag.jahr + 1, 1, 1⟩

/-- Der Beginn ist immer ein 1. Jänner oder 1. Juli und liegt nach dem Tag der Erfüllung. -/
theorem ersatzbeginn_nach_erfuellung (t b : Datum) (h : ersatzbeginn t = some b) :
    b.tag = 1 ∧ (b.monat = 1 ∨ b.monat = 7) ∧ Datum.lt t b = true := by
  unfold ersatzbeginn at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · cases Option.some.inj h
        simp [Datum.lt]; omega
      · cases Option.some.inj h
        simp [Datum.lt]

example : Datum.lt ⟨2027, 3, 5⟩ ⟨2027, 7, 1⟩ = true := (ersatzbeginn_nach_erfuellung ⟨2027, 3, 5⟩ ⟨2027, 7, 1⟩ (by decide)).2.2

/-- 30. Juni führt zum 1. Juli, 2. Juli zum folgenden 1. Jänner; am Stichtag selbst ist es offen. -/
theorem ersatzbeginn_grenzen :
    ersatzbeginn ⟨2027, 6, 30⟩ = some ⟨2027, 7, 1⟩ ∧ ersatzbeginn ⟨2027, 7, 2⟩ = some ⟨2028, 1, 1⟩ ∧ ersatzbeginn ⟨2027, 12, 31⟩ = some ⟨2028, 1, 1⟩ ∧
    ersatzbeginn ⟨2027, 1, 2⟩ = some ⟨2027, 7, 1⟩ ∧ ersatzbeginn ⟨2027, 7, 1⟩ = none ∧ ersatzbeginn ⟨2027, 1, 1⟩ = none ∧
    ersatzbeginn ⟨2014, 12, 31⟩ = none := by decide

/-- Beispiel: unkündbar, geboren am 15. Mai 1982, Dienstbeginn 1. Juni 2012, 180 Monate, durchschnittlich. -/
def beispielAntrag : Antragslage := ⟨true, false, ⟨2012, 6, 1⟩, ⟨1982, 5, 15⟩, 180, .ja⟩

/-- Geboren am 15. Mai 1982, unkündbar, 15 Jahre Dienstzeit, durchschnittlich: am Vortag des 45. Geburtstags noch nicht, am Geburtstag schon; mit 179
Monaten nicht, als Vertragslehrer des Schemas II L nicht. -/
theorem erfuellt_grenzen :
    erfuellt beispielAntrag ⟨2027, 5, 14⟩ = .nein ∧ erfuellt beispielAntrag ⟨2027, 5, 15⟩ = .ja ∧
    erfuellt { beispielAntrag with monateDienstzeit := 179 } ⟨2027, 5, 15⟩ = .nein ∧
    erfuellt { beispielAntrag with lehrerZweiIL := true } ⟨2027, 5, 15⟩ = .nein ∧
    erfuellt { beispielAntrag with lehrerZweiIL := true, dienstbeginn := ⟨2002, 12, 31⟩ } ⟨2027, 5, 15⟩ = .offen ∧
    erfuellt { beispielAntrag with zugang := false } ⟨2027, 5, 15⟩ = .nein ∧
    erfuellt { beispielAntrag with durchschnittZweiJahre := .offen } ⟨2027, 5, 15⟩ = .offen := by decide

/-- Die Gruppen der Tabelle in § 59 Abs 4. -/
inductive Gruppe where
  /-- e, p5, p4. -/
  | e
  /-- d1, d2, kshd, p3, p2, p1. -/
  | d
  /-- c, kl3, klk, kl3s, kmf. -/
  | c
  /-- b, kl2v, ks, l2b, l2a2, kf, ks4. -/
  | b
  /-- a, l1. -/
  | a
  deriving DecidableEq, Repr

/-- Der Grundbetrag für 15 Dienstjahre in Cent. -/
def grundbetrag : Gruppe → Nat
  | .e => 1817
  | .d => 2267
  | .c => 2732
  | .b => 3634
  | .a => 5450

/-- § 59 Abs 4: der monatliche Ersatzbetrag in Hundertstel Cent bei `jahre` zu Beginn des Ersatzzeitraums vollendeten Dienstjahren; `none` unter 15
(dann fehlt die Voraussetzung des Abs 2 lit b). -/
def ersatzbetrag (g : Gruppe) (jahre : Nat) : Option Nat :=
  if jahre < 15 then none else some (grundbetrag g * (100 + 5 * (jahre - 15)))

/-- Ein weiteres Dienstjahr bringt nie weniger. -/
theorem ersatzbetrag_monoton (g : Gruppe) (a b x y : Nat) (h : a ≤ b) (hx : ersatzbetrag g a = some x) (hy : ersatzbetrag g b = some y) : x ≤ y := by
  unfold ersatzbetrag at hx hy
  split at hx
  · simp at hx
  · split at hy
    · simp at hy
    · cases Option.some.inj hx
      cases Option.some.inj hy
      exact Nat.mul_le_mul_left _ (by omega)

example : (545000 : Nat) ≤ 572250 := ersatzbetrag_monoton .a 15 16 _ _ (by omega) (by decide) (by decide)

/-- Die Gruppe a mit 15 Jahren: 54,50 €; mit 16 Jahren 57,225 € (5722,5 Cent in Hundertstel Cent); unter 15 Jahren kein Betrag. -/
theorem noelvbg_ersatzbetrag_beispiele :
    ersatzbetrag .a 15 = some 545000 ∧ ersatzbetrag .a 16 = some 572250 ∧ ersatzbetrag .e 25 = some 272550 ∧ ersatzbetrag .a 14 = none := by decide

/-- § 59 Abs 5: die Beendigungsgründe, die zur Abfindung führen: § 60 Abs 1 lit d oder § 60 Abs 2. -/
inductive Ende60 where
  | abs1d
  | abs2
  | anderer
  deriving DecidableEq, Repr

/-- Die Abfindung in Zehntausendstel Cent: 75 % des Ersatzbetrags (`betrag` in Hundertstel Cent) für die restlichen Monate der 120. `bezogen` sind die schon
verstrichenen Monate. Andere Beendigungsgründe nennt Abs 5 nicht: `none`. -/
def abfindung (grund : Ende60) (betrag bezogen : Nat) : Option Nat :=
  if grund = .anderer ∨ 120 < bezogen then none else some (betrag * (120 - bezogen) * 75)

/-- Von 120 Monaten 20 verstrichen: 75 % von 100 Monatsbeträgen; nach 120 Monaten ist nichts mehr offen. -/
theorem noelvbg_abfindung_beispiele :
    abfindung .abs1d 545000 20 = some 4087500000 ∧ abfindung .abs2 545000 120 = some 0 ∧ abfindung .anderer 545000 20 = none ∧
    abfindung .abs1d 545000 121 = none := by decide

end AustrianLawLean.NOeLVBG.Gesundheit
