import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Berufsreifeprüfung: Wer darf antreten? (§ 1 Abs 1 und § 4 Abs 3 BRPG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Berufsreifeprüfungsgesetz, BGBl. I Nr. 68/1997, zuletzt
geändert durch BGBl. I Nr. 2/2026 (Gesetzesnummer `10010064`). § 1 (`NOR40275529`), § 4 (`NOR40192070`).

Zitate:
* **§ 1 Abs 1 BRPG (Auszug):** „Personen ohne Reifeprüfung können nach Maßgabe dieses Bundesgesetzes durch die
  Ablegung der Berufsreifeprüfung die mit der Reifeprüfung einer höheren Schule verbundenen Berechtigungen erwerben,
  wenn sie eine der nachstehend genannten Prüfungen bzw. Ausbildungen erfolgreich abgelegt bzw. absolviert haben:
  1. Lehrabschlussprüfung nach dem Berufsausbildungsgesetz, […] 2. Facharbeiterprüfung nach dem Land- und
  forstwirtschaftlichen Berufsausbildungsgesetz […] 3. mindestens dreijährige a) mittlere Schule oder b) Schule nach
  einem vom zuständigen Bundesminister genehmigten oder erlassenen Organisationsstatut, mit deren erfolgreichem
  Abschluss zumindest eine Berufsberechtigung für ein aufgrund einer bundes- oder landesgesetzlichen Regelung
  erlassenes Berufsbild verbunden ist, 4. mindestens dreijährige Ausbildung nach dem Gesundheits- und
  Krankenpflegegesetz, […] 5. mindestens 30 Monate umfassende Ausbildung nach dem Bundesgesetz über die Regelung des
  medizinisch-technischen Fachdienstes und der Sanitätshilfsdienste (MTF-SHD-G), […] 6. Meisterprüfung nach der
  Gewerbeordnung 1994, […] 7. Befähigungsprüfung nach der Gewerbeordnung 1994, […] 8. land- und forstwirtschaftliche
  Meisterprüfung nach dem Land- und forstwirtschaftlichen Berufsausbildungsgesetz […] 9. Dienstprüfung gemäß § 28 des
  Beamten-Dienstrechtsgesetzes 1979 […] für eine entsprechende oder höhere Einstufung in die Verwendungs- bzw.
  Entlohnungsgruppen A 4, D, E 2b, W 2, M BUO 2, M BUO, d oder die Bewertungsgruppe v4/2, jeweils gemeinsam mit einer
  tatsächlich im Dienstverhältnis verbrachten Dienstzeit von mindestens drei Jahren nach Vollendung des 18.
  Lebensjahres, 10. erfolgreicher Abschluss sämtlicher Pflichtgegenstände in allen Semestern der 10. und 11.
  Schulstufe einer berufsbildenden höheren Schule oder einer höheren Anstalt der Lehrer- und Erzieherbildung jeweils
  gemeinsam mit einer mindestens dreijährigen beruflichen Tätigkeit sowie erfolgreicher Abschluss aller Module über
  Pflichtgegenstände der ersten vier Semester einer berufsbildenden höheren Schule für Berufstätige oder einer
  höheren Anstalt der Lehrer- und Erzieherbildung für Berufstätige, 11. erfolgreicher Abschluss eines gemäß § 5 Abs. 3
  des Studienförderungsgesetzes 1992, […] durch Verordnung des zuständigen Bundesministers genannten Hauptstudienganges
  an einem Konservatorium, 12. erfolgreicher Abschluss eines mindestens dreijährigen künstlerischen Studiums an einer
  Universität […] für welches die allgemeine Universitätsreife mittels positiv beurteilter Zulassungsprüfung
  nachzuweisen war, 13. erfolgreicher Abschluss einer Ausbildung zum Heilmasseur […] 14. erfolgreicher Abschluss einer
  Ausbildung in der medizinischen Fachassistenz oder Operationstechnischen Assistenz […] 15. erfolgreicher Abschluss
  einer Ausbildung in der Pflegefachassistenz […]“
* **§ 4 Abs 3 BRPG (Auszug):** „Der Prüfungskandidat darf zur letzten Teilprüfung nicht vor Vollendung des 19.
  Lebensjahres antreten. Abweichend von § 1 Abs. 1 darf der Prüfungskandidat zu höchstens drei Teilprüfungen bereits
  vor erfolgreichem Abschluss einer der in § 1 Abs. 1 genannten Ausbildungen bzw. Prüfungen antreten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 13. Dezember 2026: `ris.py judikatur "Berufsreifeprüfungsgesetz"` beim OGH (Justiz), VwGH und VfGH (je 0
Treffer, die Norm heißt im RIS „BRPG“ bzw. „BerufsreifeprüfungsG“), danach `"BRPG"` beim Bundesverwaltungsgericht (12
Treffer) und Volltext „Berufsreifeprüfung“ beim VfGH (5 Treffer). Zu § 1 Abs 1 und § 4 Abs 3 selbst fand sich keine
Entscheidung, die über den Wortlaut hinausgeht: **VfGH G 145/2024** (26. 11. 2024,
`ECLI:AT:VFGH:2024:G145.2024`) wies einen Individualantrag auf Aufhebung der §§ 4, 5 und 6 BRPG nur aus formalen
Gründen zurück (kein Rechtsanwalt), und **BVwG W111 2311459-2** (8. 7. 2025, `ECLI:AT:BVWG:2025:W111.2311459.2.00`,
Verwaltungsgericht) betraf eine Person, deren Zulassung der Vorsitzende abgelehnt hatte, weil sie die Reifeprüfung
bereits abgelegt hatte; das Gericht wies die als „Bescheidbeschwerde“ bezeichnete Beschwerde als unzulässig zurück
(Widerspruch nach § 10 BRPG). Über § 1 Abs 1 („Personen ohne Reifeprüfung“) entschied es nicht in der Sache. Ein
Rechtsprechungssatz zu den beiden Normen ist das alles nicht.

## Befunde

* **Die Dauer-Schwellen der Z 3, 4, 5 und 12 sind verschieden (`ausbildung_30_bis_35_monate`):** Eine 30 Monate
  umfassende Ausbildung nach dem MTF-SHD-G genügt (Z 5), eine ebenso lange nach dem GuKG (Z 4: „mindestens
  dreijährig“) oder an einer mittleren Schule (Z 3) nicht; erst 36 Monate genügen dort (`dauer_grenzen`).
* **Dienstprüfung nur mit drei Jahren Dienstzeit nach dem 18. Geburtstag (`dienstpruefung_grenzen`,
  `dienstpruefung_monoton`):** 36 Monate genügen, 35 nicht; mehr Dienstzeit schadet nie.
* **Z 10 zweite Alternative ist offen, solange die Berufstätigkeit unter drei Jahren liegt
  (`bhs_module_unter_drei_jahren_offen`):** Der Satz lässt offen, ob die „mindestens dreijährigen beruflichen
  Tätigkeit“ (angehängt an „jeweils gemeinsam mit“) auch für den Abschluss der Module der ersten vier Semester einer BHS für
  Berufstätige verlangt wird. Das Modell entscheidet das nicht: ab drei Jahren ist Z 10 nach beiden Lesarten erfüllt
  (`ja`), darunter `offen`; die erste Alternative (Schulstufen 10 und 11) braucht die drei Jahre in jedem Fall (`nein`).
* **Z 3 lit. a ist ohne Berufsberechtigung offen (`dauer_grenzen`):** Der Relativsatz zur Berufsberechtigung steht nach
  lit. b; das Modell lässt offen, ob er auch die mittlere Schule (lit. a) erfasst (Annahme 5), die Schule nach
  Organisationsstatut (lit. b) braucht sie.
* **Wer die Reifeprüfung hat, darf nicht antreten (`mit_reifepruefung_nie`):** auch nicht zu den ersten drei
  Teilprüfungen vor dem Zugang.
* **Die Zahl der Teilprüfungen vor dem Zugang ist begrenzt (`vierte_ohne_zugang_nie`):** Wer die Zugangsprüfung nach
  § 1 Abs 1 noch nicht abgelegt hat, darf höchstens drei Teilprüfungen antreten; steht fest, dass der Zugang fehlt, ist
  der vierte Antritt immer `nein` (auch am Tag des 19. Geburtstags).
* **Die letzte Teilprüfung erst ab 19 (`letzte_vor_neunzehn_nie`, `neunzehn_grenzen`):** Vor dem 19. Geburtstag ist
  der Antritt zur letzten Teilprüfung nie zulässig, gleich wie der Zugang steht; am Geburtstag selbst gilt das Lebensjahr
  nach der Konvention des Repositories als vollendet (Lesart, siehe `Grundlagen/Lebensalter.lean`).

**Annahmen (Lesarten):** (1) „Jeweils gemeinsam mit einer … Dienstzeit“ (Z 9) wird als Bedingung für die Dienstprüfung
gelesen, die Einstufung in die genannten Gruppen ist eine Tatsache der Eingabe. (2) Dauer von Ausbildungen in ganzen
Monaten; „dreijährig“ heißt 36 Monate (die Schulform „dreijährig“ ist eine Gliederung nach Schulstufen; Unterbrechungen
und Wiederholungen sind nicht modelliert). (3) „Zur letzten Teilprüfung“ ist die Teilprüfung, mit der die Berufsreifeprüfung
vervollständigt wird; die Zahl der Teilprüfungen, die tatsächlich zu absolvieren sind, hängt von Entfall und Anerkennung
ab (siehe `BRPG/Pruefung.lean`). (4) Altersgrenze nach der Konvention des Repositories: Das Lebensjahr ist am Anfang des
Geburtstags vollendet (§ 903 Satz 1 ABGB, `vollendetAmAnfang`). (5) Z 3: Der Relativsatz „mit deren erfolgreichem Abschluss zumindest eine Berufsberechtigung für
ein […] Berufsbild verbunden ist“ steht nach lit. b und kann sich auf beide Buchstaben beziehen; bei lit. a ohne
Berufsberechtigung ist das Ergebnis deshalb `offen` (mit Berufsberechtigung `ja` nach beiden Lesarten), bei lit. b `nein`.

## Nicht modelliert

* Was im Einzelnen eine „mittlere Schule“, eine Schule nach einem „Organisationsstatut“ oder eine
  „Berufsberechtigung“ für ein Berufsbild ist (Eingabe), die Gruppen der Z 9 (Eingabe), die Verordnung nach Z 11 (Eingabe), die Anrechnung
  gleichwertiger Ausbildungen außerhalb der Liste (nicht vorgesehen).
* Die Zulassung selbst (§ 4 Abs 1, 2, 4, 5: Ansuchen, Vorsitzender entscheidet, Schule, Wechsel der Kommission).
* § 4 Abs 3 Satz 3 (Fachbereichsprüfung bei vierjährigen Lehrberufen im Rahmen der Lehrabschlussprüfung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BRPG.Zugang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 1 Abs 1: Zugangsvoraussetzungen -/

/-- § 1 Abs 1 Z 1 bis 15 BRPG: die Prüfung oder Ausbildung, die jemand erfolgreich abgelegt bzw. absolviert hat.
    Die Zahlen sind die Mindestdauern und -zeiten der Ziffern. -/
inductive Vorbildung where
  /-- Z 1: Lehrabschlussprüfung nach dem Berufsausbildungsgesetz. -/
  | lehrabschluss
  /-- Z 2: Facharbeiterprüfung nach dem LFBAG. -/
  | facharbeiter
  /-- Z 3 lit. a: Abschluss einer mittleren Schule; Dauer in Monaten; ob mit dem Abschluss eine Berufsberechtigung für ein
      gesetzlich geregeltes Berufsbild verbunden ist. Ob der Relativsatz („mit deren erfolgreichem Abschluss […]“)
      auch lit. a erfasst, lässt der Satzbau offen (Kopf, Annahme 5). -/
  | mittlereSchule (dauerMonate : Nat) (berufsberechtigung : Bool)
  /-- Z 3 lit. b: Abschluss einer Schule nach einem vom Bundesminister genehmigten oder erlassenen Organisationsstatut,
      mit der eine Berufsberechtigung verbunden ist; Dauer in Monaten. -/
  | statutschule (dauerMonate : Nat) (berufsberechtigung : Bool)
  /-- Z 4: Ausbildung nach dem GuKG; Dauer in Monaten. -/
  | krankenpflege (dauerMonate : Nat)
  /-- Z 5: Ausbildung nach dem MTF-SHD-G; Dauer in Monaten. -/
  | medizinischTechnisch (dauerMonate : Nat)
  /-- Z 6: Meisterprüfung nach der Gewerbeordnung 1994. -/
  | meister
  /-- Z 7: Befähigungsprüfung nach der Gewerbeordnung 1994. -/
  | befaehigung
  /-- Z 8: land- und forstwirtschaftliche Meisterprüfung. -/
  | landForstMeister
  /-- Z 9: Dienstprüfung für eine entsprechende oder höhere Einstufung in die genannten Gruppen, gemeinsam mit
      Dienstzeit nach Vollendung des 18. Lebensjahres in Monaten. -/
  | dienstpruefung (einstufungPasst : Bool) (dienstzeitMonateNach18 : Nat)
  /-- Z 10 erste Alternative: sämtliche Pflichtgegenstände der 10. und 11. Schulstufe einer BHS oder höheren Anstalt
      der Lehrer- und Erzieherbildung, gemeinsam mit beruflicher Tätigkeit in Monaten. -/
  | bhsSchulstufen (berufstaetigkeitMonate : Nat)
  /-- Z 10 zweite Alternative: alle Module der ersten vier Semester einer BHS (HLA) für Berufstätige; die berufliche
      Tätigkeit in Monaten wird nur gebraucht, wenn der Satz sie auch hier verlangt (offen, siehe Kopf). -/
  | bhsModule (berufstaetigkeitMonate : Nat)
  /-- Z 11: Hauptstudiengang an einem Konservatorium, der durch Verordnung nach § 5 Abs 3 StudFG genannt ist. -/
  | konservatorium (inVerordnung : Bool)
  /-- Z 12: künstlerisches Studium; Dauer in Monaten, Zulassungsprüfung für die Universitätsreife. -/
  | kuenstlerischesStudium (dauerMonate : Nat) (zulassungspruefung : Bool)
  /-- Z 13: Ausbildung zum Heilmasseur. -/
  | heilmasseur
  /-- Z 14: Ausbildung in der medizinischen Fachassistenz oder Operationstechnischen Assistenz. -/
  | medizinischeAssistenz
  /-- Z 15: Ausbildung in der Pflegefachassistenz. -/
  | pflegefachassistenz
  deriving DecidableEq, Repr

/-- Drei Jahre in Monaten (Z 3, Z 4, Z 9, Z 10, Z 12: „mindestens dreijährig“ bzw. „drei Jahre“). -/
def dreiJahre : Nat := 36

/-- Z 5: „mindestens 30 Monate“. -/
def dreissigMonate : Nat := 30

/-- § 1 Abs 1 Z 1 bis 15: Genügt die Vorbildung als Zugang? `ja` oder `nein` nach den Zahlen der Ziffern; `offen`
    nur bei Z 10 zweite Alternative mit weniger als drei Jahren Berufstätigkeit (Lesart, siehe Kopf). -/
def genuegt : Vorbildung → Wertung
  | .lehrabschluss => .ja
  | .facharbeiter => .ja
  | .mittlereSchule d b => if dreiJahre ≤ d then (if b then .ja else .offen) else .nein
  | .statutschule d b => Wertung.ofBool (decide (dreiJahre ≤ d) && b)
  | .krankenpflege d => Wertung.ofBool (decide (dreiJahre ≤ d))
  | .medizinischTechnisch d => Wertung.ofBool (decide (dreissigMonate ≤ d))
  | .meister => .ja
  | .befaehigung => .ja
  | .landForstMeister => .ja
  | .dienstpruefung e m => Wertung.ofBool (e && decide (dreiJahre ≤ m))
  | .bhsSchulstufen m => Wertung.ofBool (decide (dreiJahre ≤ m))
  | .bhsModule m => if dreiJahre ≤ m then .ja else .offen
  | .konservatorium v => Wertung.ofBool v
  | .kuenstlerischesStudium d z => Wertung.ofBool (decide (dreiJahre ≤ d) && z)
  | .heilmasseur => .ja
  | .medizinischeAssistenz => .ja
  | .pflegefachassistenz => .ja

/-- § 1 Abs 1 Satz 1: Zugang haben „Personen ohne Reifeprüfung“ mit einer der Vorbildungen. Wer die Reifeprüfung
    schon hat, ist nicht zugangsberechtigt (feststehend schlägt offen: `nein`, auch wenn die Vorbildung offen ist). -/
def zugang (ohneReifepruefung : Bool) (v : Vorbildung) : Wertung :=
  Wertung.und (Wertung.ofBool ohneReifepruefung) (genuegt v)

/-- Jeder Ausgang von `zugang` und `genuegt` ist erreichbar. -/
theorem zugang_ausgaenge :
    zugang true .lehrabschluss = .ja ∧ zugang true (.krankenpflege 35) = .nein ∧
    zugang true (.bhsModule 35) = .offen ∧ zugang false .lehrabschluss = .nein ∧
    zugang false (.bhsModule 35) = .nein := by decide

/-- Z 3, Z 4, Z 5, Z 12: Grenzen beidseitig. Z 3 und Z 4: 36 Monate genügen, 35 nicht; Z 5: 30 genügen, 29 nicht;
    Z 12: 36 mit Zulassungsprüfung genügen, ohne nicht. -/
theorem dauer_grenzen :
    genuegt (.mittlereSchule 36 true) = .ja ∧ genuegt (.mittlereSchule 35 true) = .nein ∧
    genuegt (.mittlereSchule 36 false) = .offen ∧ genuegt (.mittlereSchule 35 false) = .nein ∧
    genuegt (.statutschule 36 true) = .ja ∧ genuegt (.statutschule 35 true) = .nein ∧
    genuegt (.statutschule 36 false) = .nein ∧
    genuegt (.krankenpflege 36) = .ja ∧ genuegt (.krankenpflege 35) = .nein ∧
    genuegt (.medizinischTechnisch 30) = .ja ∧ genuegt (.medizinischTechnisch 29) = .nein ∧
    genuegt (.kuenstlerischesStudium 36 true) = .ja ∧ genuegt (.kuenstlerischesStudium 35 true) = .nein ∧
    genuegt (.kuenstlerischesStudium 36 false) = .nein := by decide

/-- **Eine 30 Monate lange Ausbildung genügt nur nach Z 5.** Für jede Dauer von 30 bis 35 Monaten genügt die
    Ausbildung nach dem MTF-SHD-G (Z 5), nicht aber eine gleich lange nach dem GuKG (Z 4) oder an einer mittleren
    Schule oder Statutschule (Z 3) und nicht das künstlerische Studium (Z 12). -/
theorem ausbildung_30_bis_35_monate (d : Nat) (h1 : 30 ≤ d) (h2 : d < 36) (b z : Bool) :
    genuegt (.medizinischTechnisch d) = .ja ∧ genuegt (.krankenpflege d) = .nein ∧
    genuegt (.mittlereSchule d b) = .nein ∧ genuegt (.statutschule d b) = .nein ∧
    genuegt (.kuenstlerischesStudium d z) = .nein := by
  have h3 : ¬ (36 ≤ d) := by omega
  simp [genuegt, dreiJahre, dreissigMonate, h1, h3, Wertung.ofBool]

/-- Z 9: Dienstprüfung, Grenzen beidseitig (36 Monate Dienstzeit nach dem 18. Lebensjahr genügen, 35 nicht;
    ohne passende Einstufung genügt auch die längste Dienstzeit nicht). -/
theorem dienstpruefung_grenzen :
    genuegt (.dienstpruefung true 36) = .ja ∧ genuegt (.dienstpruefung true 35) = .nein ∧
    genuegt (.dienstpruefung false 600) = .nein := by decide

/-- Ohne passende Einstufung genügt die Dienstprüfung bei jeder Dienstzeit nicht (Z 9). -/
theorem dienstpruefung_ohne_einstufung (m : Nat) : genuegt (.dienstpruefung false m) = .nein := by
  simp [genuegt, Wertung.ofBool]

/-- Mehr Dienstzeit schadet nie (Z 9): genügt die Dienstprüfung mit `m` Monaten, dann auch mit jeder größeren
    Zahl. -/
theorem dienstpruefung_monoton (e : Bool) (m m' : Nat) (h : m ≤ m')
    (hg : genuegt (.dienstpruefung e m) = .ja) : genuegt (.dienstpruefung e m') = .ja := by
  cases e
  · simp [genuegt, Wertung.ofBool] at hg
  · have h1 : 36 ≤ m := by
      by_cases h0 : 36 ≤ m
      · exact h0
      · simp [genuegt, Wertung.ofBool, dreiJahre, h0] at hg
    have h2 : 36 ≤ m' := by omega
    simp [genuegt, Wertung.ofBool, dreiJahre, h2]

/-- Z 10: Die erste Alternative braucht drei Jahre Berufstätigkeit in jedem Fall, die zweite ist darunter offen,
    ab drei Jahren nach beiden Lesarten erfüllt. -/
theorem bhs_module_unter_drei_jahren_offen :
    genuegt (.bhsModule 36) = .ja ∧ genuegt (.bhsModule 35) = .offen ∧
    genuegt (.bhsSchulstufen 36) = .ja ∧ genuegt (.bhsSchulstufen 35) = .nein := by decide

/-- Z 10 für jede Dauer: ab 36 Monaten ist die zweite Alternative `ja`, darunter `offen`; die erste ab 36 `ja`,
    darunter `nein`. -/
theorem bhs_alternativen_allgemein (m : Nat) :
    (36 ≤ m → genuegt (.bhsModule m) = .ja ∧ genuegt (.bhsSchulstufen m) = .ja) ∧
    (m < 36 → genuegt (.bhsModule m) = .offen ∧ genuegt (.bhsSchulstufen m) = .nein) := by
  constructor
  · intro h; simp [genuegt, dreiJahre, h, Wertung.ofBool]
  · intro h
    have h' : ¬ (36 ≤ m) := by omega
    simp [genuegt, dreiJahre, h', Wertung.ofBool]

/-- Beispiel (Nicht-Leerheit für `ausbildung_30_bis_35_monate`): 30 Monate Ausbildung nach dem MTF-SHD-G. -/
example : zugang true (.medizinischTechnisch 30) = .ja := by decide

/-! ## § 4 Abs 3: Antritt zu den Teilprüfungen -/

/-- Ein Antritt zu einer Teilprüfung der Berufsreifeprüfung (§ 4 Abs 3). Alle Felder sind Tatsachen oder
    Ergebnis von `zugang`, keines hat eine Voreinstellung. -/
structure Antritt where
  /-- Geburtsdatum des Prüfungskandidaten. -/
  geburt : Datum
  /-- Tag des Antritts. -/
  tag : Datum
  /-- Ob der Kandidat ohne Reifeprüfung ist (§ 1 Abs 1 Satz 1). -/
  ohneReifepruefung : Bool
  /-- Ob der Kandidat am Tag des Antritts eine der Ausbildungen bzw. Prüfungen des § 1 Abs 1 erfolgreich
      abgelegt hat (aus `genuegt`; `offen` bleibt offen). -/
  zugangErfuellt : Wertung
  /-- Zu wie vielen Teilprüfungen der Kandidat schon vor diesem Antritt ohne den Zugang angetreten ist. -/
  vorherOhneZugangAngetreten : Nat
  /-- Ob dies die letzte Teilprüfung ist, die zur Berufsreifeprüfung fehlt. -/
  letzteTeilpruefung : Bool

/-- § 4 Abs 3 Satz 1: zur letzten Teilprüfung nicht vor Vollendung des 19. Lebensjahres (Lesart: Lebensjahr
    am Anfang des Geburtstags vollendet, `vollendetAmAnfang`). Für andere Teilprüfungen keine Altersgrenze. -/
def alterOk (a : Antritt) : Bool :=
  !a.letzteTeilpruefung || Datum.vollendetAmAnfang a.geburt a.tag 19

/-- § 4 Abs 3 Satz 2: Ohne den Zugang höchstens drei Teilprüfungen: Dieser Antritt ist der
    `vorherOhneZugangAngetreten + 1`-te und darf nicht über drei hinausgehen. -/
def hoechstDreiOhneZugang (a : Antritt) : Bool := decide (a.vorherOhneZugangAngetreten + 1 ≤ 3)

/-- § 4 Abs 3 Satz 1 und 2: Ist der Antritt zulässig? Mit Zugang gilt nur die Altersgrenze der letzten
    Teilprüfung, ohne Zugang zusätzlich die Höchstzahl drei; fehlt der Zugang offen, entscheidet die Höchstzahl nur
    zugunsten (`ja`), sonst bleibt es `offen`. -/
def antrittZulaessig (a : Antritt) : Wertung :=
  Wertung.und (Wertung.ofBool a.ohneReifepruefung)
    (Wertung.und (Wertung.ofBool (alterOk a))
      (Wertung.oder a.zugangErfuellt (Wertung.ofBool (hoechstDreiOhneZugang a))))

/-- Ein Antritt aus seinen sechs Angaben (Kurzform für Beispiele, Fragen und Fälle). -/
def antritt (geburt tag : Datum) (ohneReifepruefung : Bool) (zugang : Wertung) (vorher : Nat) (letzte : Bool) :
    Antritt :=
  { geburt := geburt, tag := tag, ohneReifepruefung := ohneReifepruefung, zugangErfuellt := zugang,
    vorherOhneZugangAngetreten := vorher, letzteTeilpruefung := letzte }

/-- Muster für Beispiele: am 19. Geburtstag, ohne Reifeprüfung, Zugang erfüllt, letzte Teilprüfung. -/
def muster : Antritt := antritt ⟨2000, 6, 15⟩ ⟨2019, 6, 15⟩ true .ja 0 true

/-- **Der vierte Antritt ohne Zugang ist nie zulässig:** Steht fest, dass der Zugang fehlt, und ist der Kandidat
    schon zu drei Teilprüfungen ohne Zugang angetreten (oder öfter), so ist der Antritt `nein`, gleich wie alt er
    ist und ob es die letzte Teilprüfung ist (§ 4 Abs 3 Satz 2). -/
theorem vierte_ohne_zugang_nie (a : Antritt) (hz : a.zugangErfuellt = .nein)
    (hv : 3 ≤ a.vorherOhneZugangAngetreten) : antrittZulaessig a = .nein := by
  have h : hoechstDreiOhneZugang a = false := by simp [hoechstDreiOhneZugang]; omega
  unfold antrittZulaessig
  rw [hz, h]
  cases a.ohneReifepruefung <;> cases alterOk a <;> rfl

/-- **Vor dem 19. Geburtstag nie zur letzten Teilprüfung:** Ist es die letzte Teilprüfung und das 19. Lebensjahr
    noch nicht vollendet, ist der Antritt `nein`, auch wenn der Zugang offen oder erfüllt ist. -/
theorem letzte_vor_neunzehn_nie (a : Antritt) (hl : a.letzteTeilpruefung = true)
    (hj : Datum.vollendetAmAnfang a.geburt a.tag 19 = false) : antrittZulaessig a = .nein := by
  have h : alterOk a = false := by simp [alterOk, hl, hj]
  unfold antrittZulaessig
  rw [h]
  cases a.ohneReifepruefung <;> rfl

/-- **Wer die Reifeprüfung hat, darf nicht antreten:** Gleich wie alt er ist, wie viele Teilprüfungen er schon
    hat und ob der Zugang erfüllt ist: § 1 Abs 1 Satz 1 („Personen ohne Reifeprüfung“) schließt ihn aus. -/
theorem mit_reifepruefung_nie (a : Antritt) (h : a.ohneReifepruefung = false) : antrittZulaessig a = .nein := by
  simp [antrittZulaessig, h, Wertung.ofBool, Wertung.und]

/-- Beispiele: die Grenzen der Altersgrenze (Tag vor dem 19. Geburtstag nein, Geburtstag ja; vor dem 19. Geburtstag
    ja, wenn es nicht die letzte Teilprüfung ist) und der Reifeprüfung (mit Reifeprüfung nein). -/
theorem neunzehn_grenzen :
    antrittZulaessig { muster with tag := ⟨2019, 6, 14⟩ } = .nein ∧ antrittZulaessig muster = .ja ∧
    antrittZulaessig (antritt ⟨2000, 6, 15⟩ ⟨2018, 1, 1⟩ true .ja 0 false) = .ja ∧
    antrittZulaessig (antritt ⟨2000, 6, 15⟩ ⟨2020, 6, 15⟩ false .ja 0 false) = .nein := by decide

/-- Hilfsdefinition für Beispiele: `muster` mit anderem Zugang, anderer Zahl bisheriger Antritte ohne Zugang und
    anderer Angabe, ob es die letzte Teilprüfung ist. -/
def musterOhneZugang (z : Wertung) (v : Nat) (l : Bool) : Antritt :=
  antritt ⟨2000, 6, 15⟩ ⟨2019, 6, 15⟩ true z v l

/-- Beispiele für die Höchstzahl (§ 4 Abs 3 Satz 2): der dritte Antritt ohne Zugang ja, der vierte nein; `offen`, wo
    der Zugang offen ist und die Höchstzahl überschritten. -/
theorem hoechstzahl_grenzen :
    antrittZulaessig (musterOhneZugang .nein 2 false) = .ja ∧
    antrittZulaessig (musterOhneZugang .nein 3 false) = .nein ∧
    antrittZulaessig (musterOhneZugang .offen 3 true) = .offen ∧
    antrittZulaessig (musterOhneZugang .offen 1 true) = .ja := by decide

end AustrianLawLean.BRPG.Zugang
