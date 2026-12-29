import AustrianLawLean.Hoefe.Gemeinsam

/-!
# Anerbengesetz: Geltung, Erbhof, Ausschluss des Anerben, Auszahlungsfrist, Fruchtgenuss, Versorgung und Nachtragserbteilung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Gesetzesnummer 10001969 (BGBl. Nr. 106/1958, zuletzt geändert durch BGBl. I Nr. 38/2019).
Modelliert: § 1 Abs 1 (`NOR40214088`, Fassung 2019, gilt für Erbfälle nach dem 31. Mai 2019), § 5 Abs 1 und 2 (`NOR40214091`, Fassung 2019), § 12 Abs 1
(`NOR40173131`, Fassung 2017), § 13 Abs 1 (`NOR40214092`, Fassung 2019), § 14 Abs 2 (`NOR40173133`, Fassung 2017), § 18 Abs 1 bis 5 (`NOR40173136`,
Fassung 2017), § 21 (`NOR12034847`), § 22 Abs 1 und 5 (`NOR40214093`, Fassung 2019), Art. 3 Z 1 (`NOR12160251`).

## Geltungsbeginn

Die Änderung von 1989 (BGBl. 659/1989, Art. 3) gilt für Erbfälle nach dem 31. Dezember 1989 (Art. 3 Z 2 Abs 1); davor gilt die Fassung von 1958, die hier nicht
gelesen ist. Das Gesetz gilt nicht in Kärnten und Tirol (§ 21); dort gelten eigene Höferechtsgesetze (`KEHG/Erbhof.lean`, `THRG/Hoefe.lean`). Die Fassung von
§ 1 und § 3 gilt für Erbfälle nach dem 31. Mai 2019 (§ 22 Abs 5); für die anderen Paragraphen sind die Fassungen 2017 bis 2019 gleich geregelt wie hier
modelliert (§ 22 Abs 2 bis 4). Für Vorgänge vor dem 1. Juni 2019 gibt jede Funktion `offen` (`mitFassung`), mit Ausnahme der Geltung in § 21.

## Modelliert

* `geltungW`: Ausschluss in Kärnten und Tirol (§ 21); Erbfälle vor 1990 sind `offen` (Art. 3 Z 2).
* `erbhofMerkmale`, `erbhofW`: Hofstelle, Eigentumsform und Ertrag zwischen dem Erhaltungsausmaß und dem Vierzigfachen (§ 1 Abs 1).
* `abwesenheitW`, `ausschlussW`: Ausschluss des Anerben (§ 5 Abs 1 Z 3 mit „über zwei Jahre“; Z 1 und Z 2 als Wertung; Abs 2 mit dem zweiten Miterben).
* `auszahlungsfristW`: die Auszahlungsfrist der Abfindung, höchstens fünf Jahre vom Todestag, auf Verlangen mindestens drei Jahre (§ 12 Abs 1).
* `sofortBegehrbarW`: sofortige Fälligkeit bei Veräußerung an andere als Ehegatte oder Abkömmling (§ 12 Abs 1 Satz 4).
* `fruchtgenussW`: das Fruchtgenussrecht des überlebenden Ehegatten, solange der Anerbe Abkömmling ist und das 25. Lebensjahr nicht erreicht hat
  (§ 14 Abs 2).
* `versorgungAnerbeW`: die Versorgung minderjähriger Abkömmlinge bis zur Volljährigkeit (§ 13 Abs 1).
* `nachtragPflicht`, `antragRechtzeitigW`: die Nachtragserbteilung und das Erlöschen des Antragsrechts (§ 18 Abs 1 bis 5; gemeinsames Modul).

## Annahmen

* **Lage (§ 21):** Der Ort des Erbhofs entscheidet (Lesart). `Ort.kaernten` und `Ort.tirol` sind ausgeschlossen; andere Länder sind `anderes`.
* **Abwesenheit (§ 5 Abs 1 Z 3):** Die Abwesenheit ist mit der letzten Nachricht gerechnet; „über zwei Jahre“ heißt: am Stichtag ist mehr als zwei Jahre
  nach der letzten Nachricht vergangen (`Datum.lt`).
* **Auszahlungsfrist (§ 12 Abs 1):** „vom Todestag“ gilt für beide Grenzen (fünf Jahre und drei Jahre). Ob die Frist auf Verlangen auch den Fall „ohne
  Rücksicht auf die Leistungsfähigkeit“ meint, ist nach dem Wortlaut klar; eine Verlängerung über fünf Jahre ist ausgeschlossen.
* **Fruchtgenuss (§ 14 Abs 2):** Das 25. Lebensjahr ist vollendet am 25. Geburtstag (Lesart).
* **Volljährigkeit (§ 13):** der 18. Geburtstag (Lesart, siehe `Hoefe/Gemeinsam.lean`).

## Befunde

* **COVID-19 (2020-03-22 bis 2020-04-30):** Die Fristen dieser Regeln sind solche des materiellen Rechts; die Hemmungsregeln der COVID-19-Gesetze sind hier nicht angewandt, Fristen, die in diese Zeit fielen, sind nicht geprüft.
* **Die Auszahlungsfrist ist ohne Verlangen eine Frage der Leistungsfähigkeit.** Ohne Verlangen des Anerben darf das Gericht über drei Jahre hinaus nur
  stunden, wenn die sofortige Auszahlung die Leistungsfähigkeit des Erbhofs erheblich beeinträchtigen würde (`und`). Verlangt der Anerbe es, muss die Frist
  mindestens drei Jahre betragen, auch ohne Beeinträchtigung (`auszahlungsfristW`, Beispiele unten).
* **Der Ausschluss des Anerben braucht einen zweiten Miterben derselben Linie**, der nicht ausgeschlossen wird (§ 5 Abs 2). Ohne ihn bleibt der Anerbe
  (`ausschlussW` mit `anderer = false`).
* **Der Fruchtgenuss endet mit 25 Jahren des Anerben, nicht mit der Volljährigkeit.** Das weicht von THRG § 24 Abs 2 und KEHG § 19 Abs 1 ab, die auf die
  Volljährigkeit stellen. Beide Länder haben ein eigenes Gesetz, daher ist das kein Widerspruch.
* **Die Sofortfälligkeit (§ 12 Abs 1 Satz 4) nennt nur Ehegatte und Abkömmling als Ausnahme,** nicht Eltern. Erwirbt ein Elternteil den Erbhof, werden
  die Ansprüche sofort fällig (`sofortBegehrbarW`, Beispiel). Die Höfegesetze für Tirol und Kärnten haben dagegen den Elternteil in der Ausnahme.

## Rechtsprechung

Abfrage `judikatur "AnerbenG"` im RIS: 6 Treffer im Verwaltungsgerichtshof, 5 im Verfassungsgerichtshof, 145 in der Justiz. Die 14 neuesten Justiz-Treffer
betreffen das Außerstreitverfahren allgemein (§§ 5, 6, 10 AußStrG) und keine modellierte Stelle. Die Rechtssätze zu § 5, § 12, § 14 und zur Nachtragserbteilung
(§ 18) stehen in `Hoefe/Gemeinsam.lean` (Spannungen) bzw. sind nicht gelesen; die Befunde zu § 12 und § 14 sind deshalb `offen` genannt. Eine gezielte Abfrage
je Stelle fehlt (offener Punkt).

## Nicht modelliert

* § 1 Abs 2 und 3 (Wein-, Obst- und Gemüsebau; Erhaltungsausmaß nach den örtlichen Verhältnissen): der Erhaltungsbetrag ist eine Eingabe.
* § 2 (Umfang des Erbhofs, Gebäude, Nutzungsrechte, Betriebe): Wertung.
* § 3 (Auswahl des Anerben nach Erziehung, Aufwuchs und Alter; Brauch; Landesgesetze nach Abs 3): Rangfolge mit Wertungen.
* § 4 Abs 2, § 4a, § 7, § 8 Abs 2 bis 6, § 9 (gleichzeitige Todesfälle, Eltern und Kind, gewillkürte Erbfolge, Vermächtnis): Verweise.
* § 5 Abs 1 Z 1 und Z 2 bleiben Wertungen im Modell (Eingaben), und die Vermutung des Abs 3 wirkt nicht eigens.
* § 6 (Zurücktreten, Wahlrecht bei mehreren Erbhöfen, Monatsfrist für den Antrag): nicht modelliert. Die Monatsfrist kann auf einen Samstag, Sonntag
  oder Feiertag fallen; der Wortlaut regelt die Verschiebung nicht ausdrücklich, deshalb bleibt die Frage offen.
* § 10 und § 11 (Zuweisung, Übernahmspreis, Schätzung, Dienste der Miterben), § 15 (Reallasten), § 16 (vorläufige Aufschiebung), § 17 (Pflichtteil):
  Schätzung und Verfahren.
* § 13 Abs 1 Satz 1 zur Selbsterhaltung und Abs 2 bis 3 (Behinderung, auswärtige Berufsausbildung): Wertung der Unterhaltsfähigkeit.
* § 14 Abs 1 (Ausgedinge), Abs 3 (Abfindung trägt der Fruchtnießer): Ermessen und Verteilung.
* § 18 Abs 2 (Zwangsversteigerung) und Abs 3 Z 1 und Z 2 (Verwendung innerhalb zwei Jahren, Tausch): gemeinsam im Modul `Hoefe/Gemeinsam.lean` als Eingabe.
* § 19 (Anhörung der Landwirtschaftskammer), § 20 (Nacherbschaft nach der Erbhoffortbildungsverordnung), § 22 Abs 1 bis 4 (Inkrafttreten 1958 und
  Fassungen 2015 und 2018), § 23 (Vollziehung), Art. 31 bis 32 (Justizverwaltung): ohne Rechtsfolge für den Einzelfall oder übergangsrechtlich.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AnerbG.Anerbenrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Hoefe.Gemeinsam

/-- Der Ort des Erbhofs (§ 21). -/
inductive Ort where
  /-- In Kärnten: das Kärntner Erbhöfegesetz 1990 gilt, nicht dieses Gesetz. -/
  | kaernten
  /-- In Tirol: das Tiroler Höferechtsgesetz gilt, nicht dieses Gesetz. -/
  | tirol
  /-- In einem anderen Land. -/
  | anderes
  deriving DecidableEq, Repr

/-- Gilt dieses Gesetz für den Erbhof am Ort `ort` beim Tod am Datum `tod`? Kärnten und Tirol sind ausgeschlossen (§ 21). Für Erbfälle vor dem 1. Jänner 1990
    ist die Fassung nicht gelesen: `offen` (Art. 3 Z 2 Abs 1). -/
def geltungW : Ort → Datum → Wertung
  | .kaernten, _ => .nein
  | .tirol, _ => .nein
  | .anderes, tod => if Datum.le tod ⟨1989, 12, 31⟩ then .offen else .ja

/-- Die Merkmale des Erbhofs nach § 1 Abs 1: Hofstelle, land- und forstwirtschaftlicher Betrieb, Eigentum einer natürlichen Person, Ehegatten oder
    eines Elternteils und eines Kindes, Durchschnittsertrag von mindestens dem Erhaltungsausmaß und höchstens dem Vierzigfachen (Beträge in Cent). -/
def erbhofMerkmale (hofstelle landForstlich naturlichesEigentum : Bool) (ertragCent erhaltungCent : Int) : Bool :=
  hofstelle && landForstlich && naturlichesEigentum
    && decide (erhaltungCent ≤ ertragCent) && decide (ertragCent ≤ 40 * erhaltungCent)

/-- Ist es ein Erbhof (§ 1 Abs 1)? Die Fassung 2019 gilt für Erbfälle nach dem 31. Mai 2019 (§ 22 Abs 5); davor `offen`. -/
def erbhofW (tod : Datum) (hofstelle landForstlich naturlichesEigentum : Bool) (ertragCent erhaltungCent : Int) : Wertung :=
  mitFassung tod (Wertung.ofBool (erbhofMerkmale hofstelle landForstlich naturlichesEigentum ertragCent erhaltungCent))

/-- Ist der Anerbe ausgeschlossen wegen einer Abwesenheit (§ 5 Abs 1 Z 3)? Mehr als zwei Jahre nach der letzten Nachricht bis zum Stichtag, und die
    Rückkehr zweifelhaft (Wertung). Eine Abwesenheit durch Krieg oder Kriegsgefangenschaft bleibt außer Betracht. -/
def abwesenheitW (letzteNachricht stichtag : Datum) (rueckkehrZweifelhaft : Wertung) (kriegsbedingt : Bool) : Wertung :=
  mitFassung stichtag
    (if kriegsbedingt then .nein
     else if !(Datum.lt (letzteNachricht.plusJahre 2) stichtag) then .nein
     else rueckkehrZweifelhaft)

/-- Ist der Anerbe nach § 5 Abs 1 ausgeschlossen (Z 1 psychische Krankheit, Z 2 Verschwendung, Z 3 Abwesenheit)? Nach Abs 2 nur, wenn ein anderer Miterbe
    derselben Linie da ist, der nicht ausgeschlossen wird (`anderer`). -/
def ausschlussW (tod : Datum) (z1 z2 z3 : Wertung) (anderer : Bool) : Wertung :=
  mitFassung tod (if anderer then Wertung.oder z1 (Wertung.oder z2 z3) else .nein)

/-- Die Auszahlungsfrist der Abfindung (§ 12 Abs 1), nur wenn die Miterben sich nicht einigen (`mangelsEinigung`); sonst `none`. Die Frist endet am Tag
    `ende`; höchstens fünf Jahre ab dem Todestag. Auf Verlangen des Anerben mindestens drei Jahre; sonst nur bei erheblicher Beeinträchtigung der
    Leistungsfähigkeit (`beeintraechtigt`) und auf Antrag (`antrag`). -/
def auszahlungsfristW (tod ende : Datum) (mangelsEinigung verlangen : Bool) (antrag beeintraechtigt : Wertung) : Option Wertung :=
  if !mangelsEinigung then none
  else some (mitFassung tod
    (if !(Datum.le ende (tod.plusJahre 5)) then .nein
     else if verlangen then (if Datum.le (tod.plusJahre 3) ende then .ja else .nein)
     else Wertung.und antrag beeintraechtigt))

/-- Werden die Abfindungsansprüche sofort fällig, wenn der Anerbe am Tag `uebertragung` vor dem Ende der Frist veräußert (§ 12 Abs 1 Satz 4)? Ausgenommen
    ist nur der Erwerb durch Ehegatte oder Abkömmling (Lesart: Eltern sind nicht ausgenommen). -/
def sofortBegehrbarW (uebertragung frist : Datum) (ehegattenOderAbkoemmling : Bool) : Wertung :=
  mitFassung uebertragung (Wertung.ofBool (Datum.lt uebertragung frist && !ehegattenOderAbkoemmling))

/-- Versorgung minderjähriger Abkömmlinge (§ 13 Abs 1): bis zur Selbsterhaltungsfähigkeit, längstens bis zur Volljährigkeit. -/
def versorgungAnerbeW (geburt stichtag : Datum) (aufHofUndMiterbe : Bool) (selbsterhaltend : Wertung) : Wertung :=
  mitFassung stichtag (versorgungW (volljaehrigAm geburt) stichtag aufHofUndMiterbe selbsterhaltend)

/-- Das Fruchtgenussrecht des überlebenden Ehegatten (§ 14 Abs 2): Er lebte beim Tod auf dem Erbhof (`aufHofGelebt`), ist Eigentümer (`eigentuemer`),
    bewirtschaftet den Hof (`bewirtschaftet`); ist der Anerbe Abkömmling, endet es mit dem 25. Lebensjahr des Anerben. -/
def fruchtgenussW (geburt stichtag : Datum) (abkoemmling eigentuemer aufHofGelebt : Bool) (bewirtschaftet : Wertung) : Wertung :=
  mitFassung stichtag
    (if !eigentuemer then .nein
     else if !aufHofGelebt then .nein
     else if abkoemmling && !(Datum.lt stichtag (geburt.plusJahre 25)) then .nein
     else bewirtschaftet)

/-- Besteht eine Pflicht zur Nachtragserbteilung (§ 18 Abs 1 bis 5)? Gemeinsame Regel, siehe `Hoefe/Gemeinsam.lean`; Beträge in Cent. -/
def nachtragPflicht (tod volljaehrig uebertragung : Datum) (minderjaehrigBeiTod anFamilie : Bool)
    (erloes uebernahmswert verbesserungen verwendet : Int) : Wertung :=
  mitFassung uebertragung
    (nachtragsPflicht (rechtzeitig (nachtragsfristRechnerisch tod volljaehrig minderjaehrigBeiTod) uebertragung)
      anFamilie (offenerBetrag erloes uebernahmswert verbesserungen verwendet))

/-- Ist das Antragsrecht auf Nachtragserbteilung am Tag `antrag` noch da (§ 18 Abs 4)? Es erlischt drei Jahre nach der Einverleibung. -/
def antragRechtzeitigW (einverleibung antrag : Datum) : Wertung :=
  mitFassung einverleibung (rechtzeitig (erloeschenRechnerisch einverleibung) antrag)

/-! ## Beispiele -/

/-- Ausschluss in Kärnten und Tirol gilt für jeden Todestag: § 21. -/
theorem kaernten_und_tirol_ausgeschlossen (tod : Datum) : geltungW .kaernten tod = .nein ∧ geltungW .tirol tod = .nein := by
  constructor <;> rfl

example : geltungW .anderes ⟨1989, 12, 31⟩ = .offen := by decide
example : geltungW .anderes ⟨1990, 1, 1⟩ = .ja := by decide
example : geltungW .tirol ⟨2026, 1, 1⟩ = .nein := by decide

example : erbhofMerkmale true true true 4000 100 = true := by decide
example : erbhofMerkmale true true true 4001 100 = false := by decide
example : erbhofMerkmale true true true 99 100 = false := by decide
example : erbhofW ⟨2019, 5, 31⟩ true true true 4000 100 = .offen := by decide
example : erbhofW ⟨2019, 6, 1⟩ true true true 4000 100 = .ja := by decide

example : abwesenheitW ⟨2020, 5, 10⟩ ⟨2022, 5, 10⟩ .ja false = .nein := by decide
example : abwesenheitW ⟨2020, 5, 10⟩ ⟨2022, 5, 11⟩ .ja false = .ja := by decide
example : abwesenheitW ⟨2020, 5, 10⟩ ⟨2022, 5, 11⟩ .ja true = .nein := by decide

example : ausschlussW ⟨2026, 1, 1⟩ .ja .nein .nein false = .nein := by decide
example : ausschlussW ⟨2026, 1, 1⟩ .ja .nein .nein true = .ja := by decide

/-- Der Tod am 15. 6. 2020: Eine Auszahlungsfrist bis 15. 6. 2025 (fünf Jahre) ist zulässig; bis zum 16. 6. 2025 nicht mehr. Auf Verlangen sind drei Jahre
    das Mindestmaß. -/
example : auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2025, 6, 15⟩ true false .ja .ja = some .ja := by decide
example : auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2025, 6, 16⟩ true false .ja .ja = some .nein := by decide
example : auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2023, 6, 14⟩ true true .ja .nein = some .nein := by decide
example : auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ true true .ja .nein = some .ja := by decide
example : auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ false true .ja .nein = none := by decide
example : auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2025, 6, 15⟩ true false .ja .nein = some .nein := by decide

/-- Erwirbt ein Elternteil des Anerben, werden die Ansprüche sofort fällig (anders als bei Ehegatte und Abkömmling). -/
example : sofortBegehrbarW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false = .ja := by decide
example : sofortBegehrbarW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ true = .nein := by decide

/-- Geburt am 15. 6. 2000: das Fruchtgenussrecht endet am 25. Geburtstag, dem 15. 6. 2025. -/
example : fruchtgenussW ⟨2000, 6, 15⟩ ⟨2025, 6, 14⟩ true true true .ja = .ja := by decide
example : fruchtgenussW ⟨2000, 6, 15⟩ ⟨2025, 6, 15⟩ true true true .ja = .nein := by decide
example : fruchtgenussW ⟨2000, 6, 15⟩ ⟨2025, 6, 15⟩ false true true .ja = .ja := by decide

example : versorgungAnerbeW ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true .nein = .ja := by decide
example : versorgungAnerbeW ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ true .nein = .nein := by decide

example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false 15000000 10000000 0 0 = .ja := by decide
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false true 15000000 10000000 0 0 = .nein := by decide
example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 4⟩ = .nein := by decide

end AustrianLawLean.AnerbG.Anerbenrecht
