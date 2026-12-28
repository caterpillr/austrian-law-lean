import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Anerbengesetz: Geltungsbereich, Erbhof, Ausschluss des Anerben, Antragsfrist, Auszahlungsfrist, Versorgung, Nachtragserbteilung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, Gesetzesnummer 10001969 (BGBl. Nr. 106/1958, zuletzt geändert durch BGBl. I Nr. 38/2019).
Modelliert: § 0 (`NOR11001992`) und § 21 (`NOR12034847`), § 1 Abs 1 bis 3 (`NOR40214088`, Fassung 2019), § 4 Abs 1 (`NOR12034837`), § 5 Abs 1 und 2
(`NOR40214091`, Fassung 2019), § 6 Abs 1 Satz 2 (`NOR40173125`), § 8 Abs 1 und 6 (`NOR40173127`), § 12 Abs 1 (`NOR40173131`), § 13 Abs 1
(`NOR40214092`), § 18 Abs 1, 4 und 5 (`NOR40173136`), § 22 Abs 5 (`NOR40214093`).

## Geltungsbeginn

Die Fassungen der modellierten Paragraphen sind 2015 (ErbRÄG, § 6 bis § 18 ab 1. Jänner 2017), 2018 (§ 5 und § 13 ab 1. August 2018) und 2019 (§ 1, § 2 Abs 3, § 3 Abs 2,
§ 5 Abs 1 und § 13 Abs 2 ab 1. Juni 2019; § 1 und § 3 für Erbfälle nach dem 31. Mai 2019). Vor 2019 galt bei § 1 noch das Zwanzigfache und zwei erwachsene Personen als Maßstab (Fassung 2017, RIS-Abruf „vor 2019-05-31“); das Modell rechnet deshalb die geltende Fassung für Erbfälle ab dem
1. Juni 2019 (`geltungsZeit`). Für frühere Erbfälle gibt es keine Aussage: `offen`, weil das Übergangsrecht hier nicht gelesen ist. Art. 3 BGBl. Nr. 659/1989
(`NOR12160251`) ist für die Erbfälle nach dem 1. Jänner 1990 eingeführt und hier nicht modelliert.

## Modelliert

**Wörtlich zitiert (Auswahl):**
* § 1 Abs 1: „mindestens einen zur angemessenen Erhaltung einer erwachsenen Person ausreichenden, jedoch das Vierzigfache dieses Ausmaßes nicht übersteigenden
  Durchschnittsertrag“.
* § 5 Abs 1 Z 3: „über zwei Jahre ohne Nachricht von seinem Aufenthalt“; „Eine Abwesenheit durch Krieg oder Kriegsgefangenschaft bleibt außer Betracht.“
* § 5 Abs 2: „nur ausschließen, wenn innerhalb derselben Linie (§ 731 ABGB.) mehrere Miterben vorhanden sind und wenigstens einer von ihnen nicht ausgeschlossen ist“.
* § 6 Abs 1: „innerhalb eines Monats nach Feststellung der Erbhofeigenschaft“.
* § 12 Abs 1: „bis zu einer Frist von höchstens fünf Jahren vom Todestag des Verstorbenen“; „Auf Verlangen des Anerben … mit wenigstens drei Jahren“.
* § 13 Abs 1: „längstens bis zur Volljährigkeit“.
* § 18 Abs 1: „binnen zehn Jahren nach dem Tod des Verstorbenen“; § 18 Abs 4: „Dieses Recht erlischt drei Jahre nach der Einverleibung des Eigentumsrechts des Erwerbers.“

**Modellierte Bestandteile:**
* `geltungsbereich`: Geltung nach Lage des Erbhofs (§ 21) und nach dem Todestag (§ 22 Abs 5).
* `erbhofEigenschaft`: die Tatsachen des § 1 Abs 1 (Hofstelle, Eigentumsform, Ertrag zwischen Erhaltungsausmaß und dem Vierzigfachen).
* `ehegattenAnerbe` (§ 4 Abs 1), `abwesenheitW` und `ausschlussW` (§ 5 Abs 1 und 2).
* `antragsfristEnde`, `antragRechtzeitigW` (§ 6 Abs 1).
* `gewillkuertAnwendbarW` (§ 8 Abs 1 und 6).
* `auszahlungsfristW` (§ 12 Abs 1).
* `versorgungMinderjaehrigW` (§ 13 Abs 1).
* `nachtragserbteilungW` und `antragsrechtNochW` (§ 18 Abs 1, 4 und 5).

## Annahmen

* **Lage:** Der Ausschluss „in den Ländern Kärnten und Tirol“ (§ 21) knüpft am Ort des Erbhofs an (Lesart; der Wortlaut sagt „Länder“, nicht „Wohnsitz“).
* **Abwesenheit:** Die Abwesenheit beginnt mit der letzten Nachricht; „über zwei Jahre“ heißt: später als zwei Jahre nach der letzten Nachricht (`Datum.plusJahre`).
* **Monatsfrist:** Ein Monat wird als vollendeter Kalendermonat mit der Klemmregel gerechnet (`Datum.plusMonate`). Es gilt Art 5 EuFrÜb (`Regel.zivilrecht`), weil das
  Verlassenschaftsgericht eine Frist setzt; das ist eine Lesart.
* **Volljährigkeit:** Die Volljährigkeit tritt mit der Vollendung des 18. Lebensjahres ein (`geburt.plusJahre 18`); § 21 ABGB ist hier nicht gelesen (Annahme).
* **Zehnjahresfrist (§ 18):** Der Tag des Todes zählt nicht mit; am Tag zehn Jahre nach dem Anfang ist die Veräußerung noch rechtzeitig (Annahme).
* **Dreijahresfrist (§ 18 Abs 4):** Das Recht besteht noch am Tag drei Jahre nach der Einverleibung (Annahme).

## Befunde

* **Ausschluss nach dem Ort ist feststehend.** § 21 nimmt Kärnten und Tirol aus dem Geltungsbereich aus; für diese Länder gibt es eigene Höferechtsgesetze
  (Tiroler Höferechtsgesetz, Kärntner Erbhöfegesetz 1990), die hier nicht modelliert sind.
* **Auf Verlangen gilt die Mindestfrist ohne Erschwernis.** Verlangt der Anerbe es, muss die Auszahlungsfrist mindestens drei Jahre betragen, auch
  wenn die Leistungsfähigkeit des Erbhofs nicht erheblich beeinträchtigt ist (`auszahlungsfristW`). Die Höchstfrist von fünf Jahren gilt in allen Fällen.
* **Der Ausschluss des Anerben braucht einen zweiten Miterben.** Nach § 5 Abs 2 darf der Anerbe nur ausgeschlossen werden, wenn ein anderer Miterbe derselben
  Linie da ist, der nicht ausgeschlossen wird; das ist eine Tatsache, kein Ermessen (`ausschlussZulaessig`).

* **Die Monatsfrist des § 6 Abs 1 setzt voraus, dass das Anerbengesetz anzuwenden ist.** Nach 6 Ob 19/77 (frühere Fassung) gilt die Befristung nur, wenn von
  vornherein klar ist, dass nach Anerbenrecht abzuhandeln ist. Das Modell kennt diese Tatfrage nicht: `antragRechtzeitigW` rechnet die Frist, sobald die
  Erbhofeigenschaft festgestellt ist. Offen, ob die Frist davor schon läuft.


## Rechtsprechung

Abfrage `judikatur "Anerbengesetz"`: Rechtssätze 0 Treffer; Justiz-Entscheidungstexte 12 Treffer, alle aus den Jahren 1961 bis 1978 (zehn gezeigt).
Zu den modellierten Stellen:

* OGH 6 Ob 19/77, 16. März 1978 (Entscheidungstext, Spruch): »Die Befristung des § 6 Abs. 1 AnerbenG gilt nur dort, wo von vornherein klar ist, daß der Nachlaß
  nach Anerbenrecht abgehandelt wird.« Die Entscheidung beruht auf der früheren Fassung, nach der der Antrag spätestens mit der Erbserklärung gestellt werden
  musste; die Monatsfrist der geltenden Fassung ist nicht darin behandelt. Übertragen auf die Monatsfrist wäre das eine Analogie.
* OGH 1 Ob 203/74, 20. November 1974 (Entscheidungstext, Spruch): »Das Anerbengesetz ist auch anzuwenden, wenn durch ein Vermächtnis bereits feststeht, welcher
  Miterbe den Erbhof übernehmen soll.« Betrifft § 9, hier nicht modelliert.

## Nicht modelliert

* § 1 Abs 2 und 3 (Weinbau, Obstbau, Gemüsebau, Ausmaß nach den örtlichen Verhältnissen): der Erhaltungsbetrag ist als Zahl eingegeben, seine Bestimmung nicht.
* § 2 (Umfang des Erbhofs, Gebäude, Nutzungsrechte, Agrargemeinschaften, Betriebe): Wertung der wirtschaftlichen Einheit.
* § 3 (Auslese des Anerben unter mehreren Miterben nach Erziehung, Aufwuchs und Alter; Brauch; Landesgesetze nach Abs 3): Rangfolge mit Wertungen.
* § 4 Abs 2 und § 4a (Gleichzeitige Todesfälle, Eltern und Kind als Miteigentümer), § 7 (Zusammentreffen mit gewillkürter Erbfolge), § 8 Abs 2 bis 5, § 9
  (Vermächtnis): Verweise und Ausnahmen ohne eigene Rechenregel im Modell.
* § 5 Abs 1 Z 1 und Z 2 (psychische Krankheit, Verschwendung, Trunksucht, Suchtgift) und Abs 3 (Vermutung): Wertungen, im Modell als Eingaben.
* § 6 Abs 1 Satz 1 bis 6 und Abs 2 (Miterben mit eigenem Erbhof, Wahlrecht bei mehreren Erbhöfen): Rangregeln ohne Zahl.
* § 10 bis § 11 (Zuweisung, Übernahmspreis, Abfindung, Dienste der Miterben): Schätzung und billiges Ermessen.
* § 12 Abs 1 (Verzinsung, Zwischenfall der Veräußerung) und Abs 2 (Pfandrecht): Eintragung und Verzinsung ohne Rechenregel.
* § 13 Abs 1 Satz 1 zur Selbsterhaltung, Abs 2 (volljährige Behinderte), Abs 3 (auswärtige Berufsausbildung): Wertung der Unterhaltsfähigkeit.
* § 14 (Ausgedinge und Fruchtgenuss des überlebenden Ehegatten), § 15 (Reallasten), § 16 (vorläufige Aufschiebung), § 17 (Pflichtteil): Verfahren und Wertung.
* § 18 Abs 2 (Zwangsversteigerung), Abs 3 (Verwendung innerhalb von zwei Jahren, Tausch): Wertungen zur Verwendung des Mehrbetrags.
* § 19 (Anhörung der Landwirtschaftskammer), § 20 (Überleitung der Nacherbschaft), § 22 Abs 1 bis 4 (Inkrafttreten 1958 und Fassungen 2015 und 2018),
  § 23 (Vollziehung), Art. 3 und Art. 31 bis 32 (Übergangsrecht 1989, Justizverwaltung): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AnerbG.Anerbenrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)

/-- Ein Datum als Hilfsfunktion für Beispiele. -/
def tagDatum (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

/-! ## Geltungsbereich (§ 21, § 22 Abs 5) -/

/-- Der Tag, ab dem die Fassung 2019 für alle hier modellierten Paragraphen gilt (`§ 22 Abs 5`: Erbfall nach dem 31. Mai 2019). -/
def geltungsZeitAb : Datum := { jahr := 2019, monat := 6, tag := 1 }

/-- Die geltende Fassung gilt für einen Erbfall, dessen Stichtag (Todestag) `stichtag` ist, ab dem 1. Juni 2019. Früher `offen`: das Übergangsrecht ist nicht gelesen. -/
def geltungsZeit (stichtag : Datum) : Wertung :=
  if Datum.le geltungsZeitAb stichtag then .ja else .offen

/-- Das Gesetz gilt nicht in den Ländern Kärnten und Tirol (§ 21); der Ort des Erbhofs entscheidet (Annahme im Kopf). -/
def geltungsbereich (inKaerntenOderTirol : Bool) (stichtag : Datum) : Wertung :=
  if inKaerntenOderTirol then .nein else geltungsZeit stichtag

example : geltungsbereich true (tagDatum 2025 1 1) = .nein := by decide
example : geltungsbereich false (tagDatum 2025 1 1) = .ja := by decide
example : geltungsbereich false (tagDatum 2019 5 31) = .offen := by decide
example : geltungsbereich false (tagDatum 2019 6 1) = .ja := by decide

/-! ## Erbhof (§ 1 Abs 1) -/

/-- Die Tatsachen des § 1 Abs 1. `hofstelle` und `eigentumsform` (natürliche Person, Ehegatten, Elternteil und Kind) sind Tatsachen. `ertragCent` ist der
    Durchschnittsertrag in Cent, `erhaltungCent` das zur angemessenen Erhaltung einer erwachsenen Person ausreichende Ausmaß (nach § 1 Abs 3 nach den örtlichen
    Verhältnissen bestimmt; hier als Zahl eingegeben). Beträge in ganzen Cent, damit die Grenze exakt ist. -/
structure Erbhof where
  hofstelle : Bool
  eigentumsform : Bool
  ertragCent : Nat
  erhaltungCent : Nat

/-- Ist der Betrieb ein Erbhof (§ 1 Abs 1)? Der Ertrag muss mindestens das Erhaltungsausmaß erreichen und darf höchstens das Vierzigfache betragen. -/
def istErbhof (e : Erbhof) : Bool :=
  e.hofstelle && e.eigentumsform && decide (e.erhaltungCent ≤ e.ertragCent) && decide (e.ertragCent ≤ 40 * e.erhaltungCent)

example : istErbhof ⟨true, true, 40 * 100000, 100000⟩ = true := by decide
example : istErbhof ⟨true, true, 40 * 100000 + 1, 100000⟩ = false := by decide
example : istErbhof ⟨true, true, 99999, 100000⟩ = false := by decide
example : istErbhof ⟨true, false, 100000, 100000⟩ = false := by decide

/-- Ein Erbhof mit dem Ertrag genau am Erhaltungsausmaß ist ein Erbhof (untere Grenze „mindestens“), mit dem Vierzigfachen auch (obere Grenze
    „nicht übersteigenden“). -/
theorem grenzen_eingeschlossen (e : Nat) (h : 0 < e) :
    istErbhof ⟨true, true, e, e⟩ = true ∧ istErbhof ⟨true, true, 40 * e, e⟩ = true := by
  unfold istErbhof
  constructor <;> simp [Nat.mul_comm] <;> omega

/-! ## Der Anerbe (§ 4 Abs 1, § 5) -/

/-- § 4 Abs 1: Stand der Erbhof im Eigentum von Ehegatten, ist bei der gesetzlichen Erbfolge der überlebende Ehegatte Anerbe. -/
def ehegattenAnerbe (imEigentumVonEhegatten ueberlebend : Bool) : Bool :=
  imEigentumVonEhegatten && ueberlebend

example : ehegattenAnerbe true true = true := by decide
example : ehegattenAnerbe true false = false := by decide
example : ehegattenAnerbe false true = false := by decide

/-- § 5 Abs 1 Z 3: Der Anerbe ist ausgeschlossen, wenn er über zwei Jahre ohne Nachricht von seinem Aufenthalt abwesend ist (Annahme: die Frist läuft ab
    der letzten Nachricht). Abwesenheit durch Krieg oder Kriegsgefangenschaft bleibt außer Betracht (`krieg`: dann `nein`). Die Umstände, die eine Rückkehr
    zweifelhaft machen, sind eine Wertung. -/
def abwesenheitW (letzteNachricht heute : Datum) (krieg : Bool) (umstaendeZweifelhaft : Wertung) : Wertung :=
  if krieg then .nein
  else if Datum.lt (letzteNachricht.plusJahre 2) heute then umstaendeZweifelhaft
  else .nein

example : abwesenheitW (tagDatum 2024 1 1) (tagDatum 2026 1 1) true .ja = .nein := by decide
example : abwesenheitW (tagDatum 2024 1 1) (tagDatum 2026 1 2) false .offen = .offen := by decide
example : abwesenheitW (tagDatum 2024 1 1) (tagDatum 2026 1 2) false .ja = .ja := by decide

/-- Die Grenze der zwei Jahre: am Tag zwei Jahre nach der letzten Nachricht ist die Abwesenheit noch nicht „über zwei Jahre“. -/
theorem abwesenheit_zwei_jahre_grenze (t : Datum) :
    abwesenheitW t (t.plusJahre 2) false .ja = .nein := by
  unfold abwesenheitW
  have h : Datum.lt (t.plusJahre 2) (t.plusJahre 2) = false := by
    unfold Datum.lt
    simp
  simp [h]

/-- § 5 Abs 1 und 2: Der Anerbe darf nur ausgeschlossen werden, wenn ein anderer Miterbe derselben Linie vorhanden ist und wenigstens einer der anderen
    nicht ausgeschlossen ist (`andere`: Miterben derselben Linie außer dem Anerben; `nichtAusgeschlossen`: davon die nicht ausgeschlossenen; Annahme,
    `nichtAusgeschlossen` ist höchstens `andere`). Dann entscheidet der Ausschlussgrund (`grund`: Z 1 bis 3 als Wertung). -/
def ausschlussZulaessig (grund : Wertung) (andere nichtAusgeschlossen : Nat) : Wertung :=
  if decide (1 ≤ andere) && decide (1 ≤ nichtAusgeschlossen) then grund else .nein

example : ausschlussZulaessig .ja 1 1 = .ja := by decide
example : ausschlussZulaessig .ja 0 0 = .nein := by decide
example : ausschlussZulaessig .ja 1 0 = .nein := by decide
example : ausschlussZulaessig .offen 2 1 = .offen := by decide

/-! ## Antragsfrist (§ 6 Abs 1) -/

/-- Das Ende der Monatsfrist des § 6 Abs 1 Satz 2 ab der Feststellung der Erbhofeigenschaft: ein Monat (vollendet, mit Klemmregel); Art 5 EuFrÜb. -/
def antragsfristEnde (feststellung : Datum) : Ende :=
  Fristfunktion.ende Fristfunktion.zivilrecht (argKalender .offen) (feststellung.plusMonate 1).toTag

/-- Der Antrag auf Vorrang nach § 6 Abs 1 ist rechtzeitig, wenn er mit der Erbserklärung eingebracht wird (`mitErbserklaerung`) oder innerhalb der Monatsfrist.
    Vor dem 1. Juni 2019 (Fassung) `offen`. -/
def antragRechtzeitigW (feststellung antrag : Datum) (mitErbserklaerung : Bool) : Wertung :=
  if Datum.le geltungsZeitAb feststellung = false then .offen
  else if mitErbserklaerung then .ja
  else (antragsfristEnde feststellung).rechtzeitig antrag.toTag

example : antragRechtzeitigW (tagDatum 2026 3 2) (tagDatum 2026 4 2) false = .ja := by decide
example : antragRechtzeitigW (tagDatum 2026 3 2) (tagDatum 2026 4 3) false = .nein := by decide
example : antragRechtzeitigW (tagDatum 2026 3 2) (tagDatum 2026 6 1) true = .ja := by decide
example : antragRechtzeitigW (tagDatum 2019 5 2) (tagDatum 2019 5 3) false = .offen := by decide

/-! ## Gewillkürte Erbfolge (§ 8 Abs 1 und 6) -/

/-- Die Tatsachen aus § 8 Abs 1 für ein Testament des Alleineigentümers. `einzigerErbe`: eine einzige natürliche Person, Ehegatten allein oder ein Elternteil
    und ein Kind allein sind eingesetzt (Z 1, mit `keinVermaechtnis`: kein Vermächtnis über den Erbhof). `uebernahmeBestimmt`: das Testament bestimmt eine
    solche Person zur Übernahme (Z 2). `aufgriffsrecht` und `aufgriffGenutzt`: das Recht zum Aufgreifen besteht und wird tatsächlich genutzt (Z 3). -/
structure Testament where
  einzigerErbe : Bool
  keinVermaechtnis : Bool
  uebernahmeBestimmt : Bool
  aufgriffsrecht : Bool
  aufgriffGenutzt : Bool

/-- Wendet sich das Gesetz auf die gewillkürte Erbfolge an (§ 8 Abs 1)? Ohne eine der drei Tatsachen-Bedingungen `nein`; sonst gilt es, solange das
    Testament nicht ausdrücklich oder stillschweigend (§ 863 ABGB) die Anwendung ausschließt (§ 8 Abs 6, `ausschluss` als Wertung). -/
def gewillkuertAnwendbarW (t : Testament) (ausschluss : Wertung) : Wertung :=
  if (t.einzigerErbe && t.keinVermaechtnis) || t.uebernahmeBestimmt || (t.aufgriffsrecht && t.aufgriffGenutzt) then nicht ausschluss
  else .nein

example : gewillkuertAnwendbarW ⟨true, true, false, false, false⟩ .nein = .ja := by decide
example : gewillkuertAnwendbarW ⟨true, false, false, false, false⟩ .nein = .nein := by decide
example : gewillkuertAnwendbarW ⟨false, false, false, true, false⟩ .nein = .nein := by decide
example : gewillkuertAnwendbarW ⟨false, false, true, false, false⟩ .offen = .offen := by decide

/-! ## Auszahlungsfrist (§ 12 Abs 1) -/

/-- § 12 Abs 1: Die Auszahlung der Abfindungsansprüche kann bis zu höchstens fünf Jahren ab dem Todestag hinausgeschoben werden, wenn die sofortige
    Auszahlung die Leistungsfähigkeit des Erbhofs erheblich beeinträchtigen würde (`leistungBeeintraechtigt`, Wertung). Verlangt der Anerbe es, sind
    mindestens drei Jahre zu bestimmen, ohne Rücksicht auf die Leistungsfähigkeit. Mehr als fünf Jahre sind feststehend `nein`. -/
def auszahlungsfristW (tod frist : Datum) (leistungBeeintraechtigt : Wertung) (verlangt : Bool) : Wertung :=
  if Datum.lt (tod.plusJahre 5) frist then .nein
  else if verlangt then (if Datum.lt frist (tod.plusJahre 3) then .nein else .ja)
  else leistungBeeintraechtigt

example : auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2025 6 1) .ja false = .ja := by decide
example : auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2025 6 2) .ja false = .nein := by decide
example : auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2023 5 31) .nein true = .nein := by decide
example : auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2023 6 1) .nein true = .ja := by decide
example : auszahlungsfristW (tagDatum 2020 6 1) (tagDatum 2023 6 1) .nein false = .nein := by decide

/-! ## Versorgung minderjähriger Abkömmlinge (§ 13 Abs 1) -/

/-- § 13 Abs 1 Satz 1: Minderjährige Abkömmlinge des Verstorbenen, die auf dem Erbhof leben und ihren Unterhalt nicht selbst bestreiten können
    (`selbsterhaltend` als Wertung), haben das Recht auf Versorgung bis zur Selbsterhaltungsfähigkeit, längstens bis zur Volljährigkeit (Annahme:
    18 Jahre). Das Recht besteht am Tag der Volljährigkeit nicht mehr. -/
def versorgungMinderjaehrigW (geburt heute : Datum) (abkoemmling aufErbhofLebend : Bool) (selbsterhaltend : Wertung) : Wertung :=
  if abkoemmling && aufErbhofLebend && Datum.lt heute (geburt.plusJahre 18) then nicht selbsterhaltend
  else .nein

example : versorgungMinderjaehrigW (tagDatum 2008 5 10) (tagDatum 2026 5 9) true true .nein = .ja := by decide
example : versorgungMinderjaehrigW (tagDatum 2008 5 10) (tagDatum 2026 5 10) true true .nein = .nein := by decide
example : versorgungMinderjaehrigW (tagDatum 2008 5 10) (tagDatum 2026 5 9) true true .ja = .nein := by decide

/-! ## Nachtragserbteilung (§ 18) -/

/-- § 18 Abs 1: Veräußert der Anerbe binnen zehn Jahren ab `fristbeginn` (Todestag, bei Minderjährigkeit der Eintritt der Volljährigkeit) das Eigentum am
    Erbhof oder an Teilen, ist der Mehrbetrag herauszugeben (`mehrbetrag`: Wertung, ob sich ein Mehrbetrag ergibt). Nach § 18 Abs 5 gilt das nicht für den
    Erwerb durch Ehegatten, Elternteil oder Kind des Anerben (`angehoerigerErwerb`, feststehend `nein`). Die Frist: der Tag zehn Jahre nach dem Anfang
    ist noch innerhalb (Annahme). -/
def nachtragserbteilungW (fristbeginn veraeusserung : Datum) (angehoerigerErwerb : Bool) (mehrbetrag : Wertung) : Wertung :=
  if angehoerigerErwerb then .nein
  else if Datum.le veraeusserung (fristbeginn.plusJahre 10) then mehrbetrag
  else .nein

example : nachtragserbteilungW (tagDatum 2020 6 1) (tagDatum 2030 6 1) false .ja = .ja := by decide
example : nachtragserbteilungW (tagDatum 2020 6 1) (tagDatum 2030 6 2) false .ja = .nein := by decide
example : nachtragserbteilungW (tagDatum 2020 6 1) (tagDatum 2030 6 1) true .ja = .nein := by decide
example : nachtragserbteilungW (tagDatum 2020 6 1) (tagDatum 2025 1 1) false .offen = .offen := by decide

/-- § 18 Abs 4 Satz 2: Das Antragsrecht erlischt drei Jahre nach der Einverleibung des Eigentumsrechts des Erwerbers (Annahme: am Tag drei Jahre danach
    besteht es noch). -/
def antragsrechtNochW (einverleibung heute : Datum) : Bool :=
  Datum.le heute (einverleibung.plusJahre 3)

example : antragsrechtNochW (tagDatum 2025 1 1) (tagDatum 2028 1 1) = true := by decide
example : antragsrechtNochW (tagDatum 2025 1 1) (tagDatum 2028 1 2) = false := by decide

end AustrianLawLean.AnerbG.Anerbenrecht
