import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Unterricht: Geltungsbereich, Stundenplan, Schulbücher, Unterrichtssprache, Hausübungen (§§ 1, 2b, 9, 10, 14, 16, 17 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 1 (`NOR40136221`), § 2 (`NOR12121760`), § 2a (`NOR12124117`), § 2b (`NOR40203763`), § 9 (`NOR40270629`), § 10 (`NOR40196980`), § 14 (`NOR40119622`), § 14a (`NOR40230635`), § 15 (`NOR40119623`), § 16 (`NOR40150775`), § 17 (`NOR40250437`).

* **Hausübungen über Wochenende, Feiertage und Ferien sind verboten**, wenn sie nur an diesen Tagen gemacht werden können. Ausgenommen sind Berufsschulen mit Lehrgängen.
* **Ohne Hilfe:** Hausübungen müssen so vorbereitet sein, dass das Kind sie allein machen kann.
* **Entfallene Stunden:** Die Schule muss die Kinder rechtzeitig verständigen und bis zum geplanten Unterrichtsende beaufsichtigen, wenn sie sonst gefährdet wären.
* **Stufe wechseln während des Jahres:** In der Vorschulstufe und den ersten drei Schulstufen kann ein Kind in die nächsthöhere oder nächstniedrigere Stufe wechseln.
* **Unterrichtssprache** ist Deutsch, mit Ausnahmen für Volksgruppen, Privatschulen und Fremdsprachen.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Beim VwGH: § 9: 13, § 10: 4, § 14: 2, § 16: 2 Treffer, meist zum Dienstrecht der Lehrpersonen oder zu Verordnungen; § 17: 32. Beim VfGH: §§ 9, 16 und 17 je 2, keiner zu den hier gerechneten Regeln. Beim BVwG: § 9: 4, § 14: 4, § 17: 49, davon drei zum Wechsel der Schulstufe ausgewertet.

* **VwGH Ra 2018/10/0190, 18. 12. 2018** (`ECLI:AT:VWGH:2018:RA2018100190.L01`): Ein Recht auf »"Einführung bzw. Verwendung der Österreichischen Gebärdensprache als Unterrichtssprache"« gibt es nicht.

* **BVwG W227 2344229-1, 24. 8. 2026** (`ECLI:AT:BVWG:2026:W227.2344229.1.00`): Ein Kind im häuslichen Unterricht ist »nicht Schüler einer Schule«. Den Wechsel der Schulstufe nach § 17 Abs 5 gibt es für es deshalb nicht.
* **BVwG W129 2318135-1, 29. 9. 2025** (`ECLI:AT:BVWG:2025:W129.2318135.1.00`): Der Wechsel in die niedrigere Stufe ist auch »kurz vor Ende des Unterrichtsjahres« möglich, dort am 23. Juni auf Antrag der Klassenlehrerin und gegen den Willen der Eltern.
* **BVwG W227 2318711-2, 8. 9. 2026** (`ECLI:AT:BVWG:2026:W227.2318711.2.00`): Diese Entscheidung ist nachweislich zuzustellen. Eine Nachricht über die Plattform SchoolFox genügt dafür nicht.
* **VwGH 2012/10/0009, 5. 11. 2014** (`ECLI:AT:VWGH:2014:2012100009.X01`): Verstöße der Schule gegen § 17 ändern nichts an einem »"Nicht genügend"«; beurteilt werden nur die »"Leistungen der Schüler"«.

## Zweifel

* **Hausübung am Freitag für Montag (§ 17 Abs 2):** Verboten sind Hausübungen, die am Samstag, Sonntag oder in den Ferien „erarbeitet werden müßten“. Ob der Freitagnachmittag dafür reicht, hängt vom Umfang ab. Das ist die Eingabe `anSchultagenMachbar`.
* **Wechsel in die 4. Schulstufe (§ 17 Abs 5):** Der Text erlaubt den Wechsel „innerhalb“ der Vorschulstufe und der ersten drei Schulstufen. Das Modell liest daraus: von der 3. in die 4. Stufe geht es während des Jahres nicht.

## Nicht modelliert

* @nicht-modelliert 10009600/p2: Aufgabe des Gesetzes.
* @nicht-modelliert 10009600/p2a: Bezeichnungen gelten auch in weiblicher Form.
* @nicht-modelliert 10009600/p2b/abs1: Begriff der abschließenden Prüfung.
* @nicht-modelliert 10009600/p2b/abs2: Begriff der Lehrperson.
* @nicht-modelliert 10009600/p2b/abs3: Begriff der Freizeitpädagogen.
* @nicht-modelliert 10009600/p2b/abs4: Leitung eines Schulclusters.
* @nicht-modelliert 10009600/p2b/abs5: Welche Regeln über Klassen in Deutschförderklassen gelten.
* @nicht-modelliert 10009600/p9: Einteilung der Klassen und Gruppen, Zuweisung der Lehrpersonen.
* @nicht-modelliert 10009600/p10/abs2/satz1: Aus welchen Gründen der Schulleiter den Stundenplan ändert.
* @nicht-modelliert 10009600/p10/abs2/satz2: Von jeder Änderung des Stundenplans sind die Schüler rechtzeitig zu verständigen.
* @nicht-modelliert 10009600/p10/abs3: Rechnerische Erfüllung der Unterrichtszeit.
* @nicht-modelliert 10009600/p14/abs1: Begriff der Unterrichtsmittel.
* @nicht-modelliert 10009600/p14/abs2: Eigenschaften der Unterrichtsmittel; Eingabe `lehrerGeprueft`.
* @nicht-modelliert 10009600/p14/abs3: Grundausstattung der Schule.
* @nicht-modelliert 10009600/p14/abs5: Antrag der Verlage auf Eignungserklärung.
* @nicht-modelliert 10009600/p14/abs6/satz1: Wer die Unterrichtsmittel festlegt.
* @nicht-modelliert 10009600/p14/abs6/satz2: Der Klassenvorstand gibt bis Ende des Unterrichtsjahres bekannt, was im nächsten Schuljahr gebraucht wird.
* @nicht-modelliert 10009600/p14/abs7: Richtlinien zur Wiederverwendung von Schulbüchern.
* @nicht-modelliert 10009600/p14/abs9: Die Lehrkraft legt Lesestoffe und Arbeitsmittel fest.
* @nicht-modelliert 10009600/p14a: Unterricht mit digitalen Geräten.
* @nicht-modelliert 10009600/p15: Gutachten über Schulbücher.
* @nicht-modelliert 10009600/p17/abs1: Aufgabe der Lehrkraft.
* @nicht-modelliert 10009600/p17/abs1a: Bildungsstandards.
* @nicht-modelliert 10009600/p17/abs1b: Ziel des Unterrichts in der Mittelschule.
* @nicht-modelliert 10009600/p17/abs2/satz4: Anmerkung des RIS, kein Gesetzestext.
* @nicht-modelliert 10009600/p17/abs4: Lehrplan bei sonderpädagogischem Förderbedarf.
* @nicht-modelliert 10009600/p17/abs5/satz3: Bekanntgabe der Entscheidung; den Widerspruch rechnet `SchUG.Widerspruch`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2b, 9, 10, 14, 16, 17 SchUG: Geltungsbereich, Stundenplan, Unterrichtssprache, Hausübungen, Wechsel der Schulstufe | `hausuebung_wochenende`, `stunde_entfaellt`, `stufenwechsel_volksschule`, `unterrichtssprache_deutsch`

namespace AustrianLawLean.SchUG.Unterricht

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Geltungsbereich (§§ 1, 2b) -/

/-- Welche Schule es ist. -/
inductive Schule where
  /-- Schule nach dem Schulorganisationsgesetz. `sonderformMitSemestern`: Sonderform in Semestern, etwa für Berufstätige. -/
  | schulorganisation (sonderformMitSemestern : Bool)
  /-- Höhere land- und forstwirtschaftliche Lehranstalt, Fachschule des Bundes oder Forstfachschule. -/
  | landUndForst
  | andere
  deriving DecidableEq, Repr

/-- § 1: Gilt das Schulunterrichtsgesetz? Die Schule muss öffentlich sein oder das Öffentlichkeitsrecht haben.
    * @key 10009600/p1/abs1
    * @key 10009600/p1/abs2/satz1
    * @key 10009600/p1/abs2/satz2 -/
def gilt (s : Schule) (oeffentlichOderOeffentlichkeitsrecht : Bool) : Bool :=
  oeffentlichOderOeffentlichkeitsrecht && match s with
    | .schulorganisation sonderform => !sonderform
    | .landUndForst => true
    | .andere => false

/-! ### Stundenplan (§ 10) -/

/-- § 10 Abs 1: Ist der Stundenplan rechtzeitig kundgemacht? `tag`: der wievielte Tag des Schuljahres, in der Berufsschule der wievielte Schultag der Klasse.
    * @key 10009600/p10/abs1 -/
def stundenplanRechtzeitig (tag : Nat) : Bool := decide (tag ≤ 2)

/-- § 10 Abs 2: Muss die Schule die Kinder um diese Uhrzeit beaufsichtigen, wenn der Unterricht früher endet? Zeiten in Minuten seit Mitternacht. `gefaehrdung`: Es ist zu befürchten, dass sie durch das frühere Ende gefährdet sind.
    * @key 10009600/p10/abs2/satz3 -/
def aufsichtBeiEntfall (tatsaechlichesEnde geplantesEnde uhrzeit : Nat) (gefaehrdung : Wertung) : Wertung :=
  und (ofBool (decide (tatsaechlichesEnde ≤ uhrzeit ∧ uhrzeit < geplantesEnde))) gefaehrdung

/-! ### Unterrichtsmittel und Unterrichtssprache (§§ 14, 16) -/

/-- § 14 Abs 4 und 8: Darf die Lehrkraft dieses Buch oder Material verwenden? Sie muss es selbst gewissenhaft geprüft haben, oder es ist für geeignet erklärt. Für den Religionsunterricht gilt das nicht (`none`).
    * @key 10009600/p14/abs4
    * @key 10009600/p14/abs8 -/
def materialErlaubt (religionsunterricht lehrerGeprueft fuerGeeignetErklaert : Bool) : Option Bool :=
  if religionsunterricht then none else some (lehrerGeprueft || fuerGeeignetErklaert)

/-- § 16: Worauf sich eine andere Unterrichtssprache als Deutsch stützen kann. -/
inductive Sprachgrund where
  | keiner
  /-- Schule für eine sprachliche Minderheit, durch Gesetz oder zwischenstaatliche Vereinbarung. -/
  | minderheit
  /-- Privatschule, die ihre Schüler nach der Sprache auswählen darf. -/
  | privatschuleMitSprachauswahl
  /-- Lebende Fremdsprache auf Anordnung der Schulbehörde, auch für einzelne Klassen oder Gegenstände. -/
  | anordnungDerSchulbehoerde
  deriving DecidableEq, Repr

/-- § 16: Darf in einer anderen Sprache als Deutsch unterrichtet werden?
    * @key 10009600/p16/abs1
    * @key 10009600/p16/abs2
    * @key 10009600/p16/abs3/satz1
    * @key 10009600/p16/abs3/satz2
    * @key 10009600/p16/abs3/satz3 -/
def Sprachgrund.andereSpracheErlaubt : Sprachgrund → Bool
  | .keiner => false
  | .minderheit | .privatschuleMitSprachauswahl | .anordnungDerSchulbehoerde => true

/-! ### Hausübungen (§ 17 Abs 2) -/

/-- § 17 Abs 2: Darf die Lehrkraft diese Hausübung geben? `ohneHilfeMachbar`: Das Kind kann sie allein machen. `belastbarkeitBeachtet`: Der Umfang nimmt Rücksicht auf Unterrichtsstunden, andere Hausübungen und Schulveranstaltungen. `anSchultagenMachbar`: Sie lässt sich machen, ohne einen Samstag, Sonntag, Feiertag oder Ferientag zu brauchen.
    * @key 10009600/p17/abs2/satz1
    * @key 10009600/p17/abs2/satz2
    * @key 10009600/p17/abs2/satz3 -/
def hausuebungErlaubt (lehrgangsberufsschule : Bool) (ohneHilfeMachbar belastbarkeitBeachtet anSchultagenMachbar : Wertung) : Wertung :=
  und ohneHilfeMachbar (und belastbarkeitBeachtet (oder (ofBool lehrgangsberufsschule) anSchultagenMachbar))

/-! ### Wechsel der Schulstufe (§ 17 Abs 5) -/

/-- § 17 Abs 5: Darf das Kind während des Unterrichtsjahres wechseln? Stufen: 0 Vorschulstufe, 1 bis 4 Volksschule. `passtBesser`: Die neue Stufe entspricht der Lernsituation eher. `ueberforderungZuBefuerchten`: auch Unterforderung, körperlich oder geistig. Den Antrag stellen Eltern oder Klassenlehrer, auch gegen den Willen der Eltern. Es entscheidet die Schulkonferenz. `haeuslicherUnterricht`: Das Kind ist nicht Schüler einer Schule, dann gibt es keinen Wechsel.
    * @key 10009600/p17/abs5/satz1
    * @key 10009600/p17/abs5/satz2 -/
def stufenwechsel (von nach : Nat) (haeuslicherUnterricht antrag : Bool) (passtBesser ueberforderungZuBefuerchten : Wertung) : Wertung :=
  und (ofBool (!haeuslicherUnterricht && antrag && decide (von ≤ 3 ∧ nach ≤ 3) && (nach == von + 1 || von == nach + 1))) (und passtBesser (nicht ueberforderungZuBefuerchten))

/-! ### Sätze -/

/-- Das Gesetz gilt an öffentlichen Schulen und an Schulen mit Öffentlichkeitsrecht. Für Schulen in Semestern, etwa für Berufstätige, gilt ein anderes Gesetz. -/
theorem schug_geltung :
    gilt (.schulorganisation false) true = true ∧ gilt (.schulorganisation true) true = false ∧ gilt .landUndForst true = true ∧ gilt .andere true = false ∧ gilt (.schulorganisation false) false = false := by
  decide

/-- Der Stundenplan ist in den ersten zwei Tagen bekannt zu geben. -/
theorem stundenplan_zwei_tage : [1, 2, 3].map stundenplanRechtzeitig = [true, true, false] := by decide

/-- Endet der Unterricht um 11 statt um 13 Uhr, muss die Schule gefährdete Kinder bis 13 Uhr beaufsichtigen. -/
theorem stunde_entfaellt :
    let a := aufsichtBeiEntfall (11 * 60) (13 * 60)
    a (11 * 60) ja = ja ∧ a (13 * 60 - 1) ja = ja ∧ a (13 * 60) ja = nein ∧ a (12 * 60) nein = nein ∧ a (12 * 60) offen = offen ∧ a (11 * 60 - 1) ja = nein := by
  decide

/-- Bücher muss die Lehrkraft selbst prüfen, außer sie sind schon für geeignet erklärt. -/
theorem material_geprueft :
    materialErlaubt false true false = some true ∧ materialErlaubt false false true = some true ∧ materialErlaubt false false false = some false ∧ materialErlaubt true true true = none := by
  decide

/-- Unterrichtet wird auf Deutsch, eine andere Sprache braucht einen Grund aus dem Gesetz. -/
theorem unterrichtssprache_deutsch :
    [Sprachgrund.keiner, .minderheit, .privatschuleMitSprachauswahl, .anordnungDerSchulbehoerde].map (·.andereSpracheErlaubt) = [false, true, true, true] := by
  decide

/-- Befund: Eine Hausübung, die nur am Wochenende oder in den Ferien zu schaffen ist, darf die Schule nicht geben. In Berufsschulen mit Lehrgängen gilt das nicht. -/
theorem hausuebung_wochenende :
    hausuebungErlaubt false ja ja ja = ja ∧ hausuebungErlaubt false ja ja nein = nein ∧ hausuebungErlaubt true ja ja nein = ja ∧ hausuebungErlaubt false ja ja offen = offen ∧
    hausuebungErlaubt false nein ja ja = nein ∧ hausuebungErlaubt false ja nein ja = nein := by
  decide

/-- Während des Jahres geht der Wechsel nur um eine Stufe und nur bis zur dritten Schulstufe. Im häuslichen Unterricht gibt es ihn nicht. -/
theorem stufenwechsel_volksschule :
    stufenwechsel 1 2 false true ja nein = ja ∧ stufenwechsel 2 1 false true ja nein = ja ∧ stufenwechsel 0 1 false true ja nein = ja ∧ stufenwechsel 2 3 false true ja nein = ja ∧ stufenwechsel 3 2 false true ja nein = ja ∧ stufenwechsel 1 3 false true ja nein = nein ∧ stufenwechsel 3 1 false true ja nein = nein ∧
    stufenwechsel 3 4 false true ja nein = nein ∧ stufenwechsel 4 3 false true ja nein = nein ∧ stufenwechsel 2 2 false true ja nein = nein ∧ stufenwechsel 1 2 false false ja nein = nein ∧
    stufenwechsel 1 2 false true nein nein = nein ∧ stufenwechsel 1 2 false true ja ja = nein ∧ stufenwechsel 1 2 false true offen nein = offen ∧ stufenwechsel 1 0 true true ja nein = nein := by
  decide

end AustrianLawLean.SchUG.Unterricht
