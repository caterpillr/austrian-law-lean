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
  (`bhs_module_unter_drei_jahren_offen`, für jede Dauer `bhs_alternativen_allgemein`):** Der Wortlaut („jeweils gemeinsam mit einer mindestens dreijährigen beruflichen Tätigkeit sowie
  erfolgreicher Abschluss aller Module …“) lässt offen, ob die Tätigkeit auch für den Abschluss der Module der ersten vier
  Semester einer Schule für Berufstätige verlangt wird. **Lesart A** (die Materialien zur Fassung von 2008 stützen sie,
  Annahme 6): nicht verlangt, der Abschluss der Module genügt. **Lesart B** (Wortlaut allein): verlangt, mindestens 36 Monate.
  Ab drei Jahren gehen beide Lesarten gleich aus (`ja`), darunter verschieden; das Modell entscheidet das nicht und gibt dort
  `offen`. Die erste Alternative (Schulstufen 10 und 11) braucht die drei Jahre in jedem Fall (`bhs_schulstufen_grenze`:
  ab 36 Monaten `ja`, darunter `nein`). Es gibt dazu weder Rechtsprechung noch Materialien zur geltenden Fassung (nicht gelesen).
* **Z 3 lit. a braucht im Modell keine Berufsberechtigung (`mittlere_schule_allgemein`, `dauer_grenzen`; Lesart,
  Vergleichssatz `mittlere_schule_andere_lesart`):** Der Relativsatz zur Berufsberechtigung steht nach lit. b. Die Materialien
  (ErläutRV 368 BlgNR XXVIII. GP, Art. 5 zu Z 1 und 2) stützen die Lesart, dass er nur Schulen nach Organisationsstatut
  betrifft (ausdrücklich sagen sie es nicht, Annahme 5). Ab 36 Monaten genügt die mittlere Schule daher (`ja`), darunter `nein`.
* **Wer die Reifeprüfung hat, darf nicht antreten (`mit_reifepruefung_nie`):** auch nicht zu den ersten drei
  Teilprüfungen vor dem Zugang.
* **Die Zahl der Teilprüfungen vor dem Zugang ist begrenzt (`vierte_ohne_zugang_nie`):** Wer die Zugangsprüfung nach
  § 1 Abs 1 noch nicht abgelegt hat, darf höchstens zu drei Teilprüfungen antreten; steht fest, dass der Zugang fehlt,
  ist der Antritt zu einer vierten Teilprüfung immer `nein` (auch am Tag des 19. Geburtstags). Gezählt werden
  Teilprüfungen, nicht Antritte: Die Wiederholung einer dieser drei Teilprüfungen ist keine vierte.
* **Die letzte Teilprüfung erst ab 19 (`letzte_vor_neunzehn_nie`, `neunzehn_grenzen`):** Vor dem 19. Geburtstag ist
  der Antritt zur letzten Teilprüfung nie zulässig, gleich wie der Zugang steht; am Geburtstag selbst gilt das Lebensjahr
  nach der Konvention des Repositories als vollendet (Lesart, siehe `Grundlagen/Lebensalter.lean`).

**Annahmen (Lesarten):** (1) „Jeweils gemeinsam mit einer … Dienstzeit“ (Z 9) wird als Bedingung für die Dienstprüfung
gelesen, die Einstufung in die genannten Gruppen ist eine Tatsache der Eingabe. (2) Dauer von Ausbildungen in ganzen
Monaten; „dreijährig“ heißt 36 Monate (die Schulform „dreijährig“ ist eine Gliederung nach Schulstufen; Unterbrechungen
und Wiederholungen sind nicht modelliert). Bei Schulen (Z 3) ist die Eingabe die Dauer der Schulform (drei Schuljahre
gleich 36 Monate), nicht die Zeit vom ersten bis zum letzten Schultag. (3) „Zur letzten Teilprüfung“ ist die Teilprüfung, mit der die Berufsreifeprüfung
vervollständigt wird; die Zahl der Teilprüfungen, die tatsächlich zu absolvieren sind, hängt von Entfall und Anerkennung
ab (siehe `BRPG/Pruefung.lean`). (4) Altersgrenze nach der Konvention des Repositories: Das Lebensjahr ist am Anfang des
Geburtstags vollendet (§ 903 Satz 1 ABGB, `vollendetAmAnfang`). (5) Z 3: Der Relativsatz „mit deren erfolgreichem Abschluss zumindest eine Berufsberechtigung für ein […] Berufsbild
verbunden ist“ steht nach lit. b; der Wortlaut lässt beide Bezüge zu. Die Materialien (ErläutRV 368 BlgNR XXVIII. GP, Art. 5, zu
Z 1 und 2 (§ 1 Abs. 1 Z 2, 3 und 8), Absatz ‚Z 3:‘, am 18. Dezember 2026 auf parlament.gv.at gelesen; zur Novelle BGBl. I Nr. 2/2026)
sagen: ‚Die derzeitige Formulierung der Z 3 hat in der Praxis zu Unsicherheit über die Reichweite des Begriffes der mindestens
dreijährigen mittleren Schulen geführt. Die Präzisierung soll zur Verbesserung der Rechtssicherheit beitragen. Neben den bereits bisher
umfassten berufsbildenden mittleren Schulen nach dem Schulorganisationsgesetz und den land- und forstwirtschaftlichen Fachschulen sollen auch
Schulen mit eigenem Organisationsstatut, mit deren erfolgreichem Abschluss zumindest eine Berufsberechtigung verbunden ist, eine Zulassung zur
Berufsreifeprüfung ermöglichen.‘ Das Modell liest den Relativsatz daher nur auf lit. b bezogen: Die Materialien stützen diese Lesart, sagen sie aber
nicht ausdrücklich (Lesart nach Materialien, keine Rechtsprechung; Vergleichssatz `mittlere_schule_andere_lesart`). Die Materialien nennen
‚berufsbildende‘ mittlere Schulen; Wortlaut und Modell sagen „mittlere Schule“ ohne Art, welche Schule das ist, ist Eingabe (siehe „Nicht modelliert“).
(6) Z 10 zweite Alternative: Die berufliche Tätigkeit („jeweils gemeinsam mit …“) gehört nach Lesart A nur zur ersten Alternative. Dafür
sprechen die **Materialien zur Fassung von 2008** (ErläutRV 577 BlgNR XXIII. GP zur Novelle BGBl. I Nr. 118/2008, Erläuterungen ‚Zu Z 2 (§ 1 Abs. 1 Z 8, 9
und 10 – Zugang zur Berufsreifeprüfung)‘, am 18. Dezember 2026 auf parlament.gv.at gelesen). Dort ging es um den Abschluss des III. Jahrgangs und, bei Schulen für
Berufstätige, des 4. Semesters (so die Fassung vom 1. 1. 2009 im RIS: Abschluss des 4. Semesters einer als Schule für Berufstätige geführten Sonderform); die
Fassung vom 1. 6. 2012 fügte die Module hinzu, und der heutige Satzbau (aller Module der ersten vier Semester) ist später entstanden. Die Erläuterungen sagen: ‚Eine
Öffnung für Schulabbrecher soll unterbunden werden, sodass hinsichtlich der Absolventen von III. Jahrgängen bzw. 3. Klassen höherer Schulen das Erfordernis der mindestens
dreijährigen beruflichen Tätigkeit hinzukommt (bei Schulen für Berufstätige erscheint dieses Erfordernis entbehrlich).‘ Dieselbe Stelle sagt kurz davor: ‚Auch hier ist das
Anknüpfen an eine Berufstätigkeit im Sinne der Intentionen des „Berufs“reifeprüfungsgesetzes wesensnotwendig.‘ Die Materialien betreffen also eine ältere Fassung mit anderem
Satzbau und begründen nicht, warum die Tätigkeit entbehrlich erscheint; Materialien zu den späteren Änderungen (ab 2012) sind nicht gelesen. Ob Lesart A die heutige
Fassung trägt, haben weder Wortlaut noch Rechtsprechung entschieden. Das Modell gibt daher bei weniger als 36 Monaten Tätigkeit `offen` (Lesart B, nur der Wortlaut, wäre `nein`).
(7) § 4 Abs 3 Satz 2 zählt
Teilprüfungen: Das Feld der bisherigen Antritte ohne Zugang zählt die anderen Teilprüfungen, zu denen der Kandidat schon ohne den Zugang
angetreten ist; die Wiederholung einer davon ist keine weitere.

## Nicht modelliert

* Was im Einzelnen eine „mittlere Schule“, eine Schule nach einem „Organisationsstatut“ oder eine
  „Berufsberechtigung“ für ein Berufsbild ist (Eingabe), die Gruppen der Z 9 (Eingabe), die Verordnung nach Z 11 (Eingabe), die Anrechnung
  gleichwertiger Ausbildungen außerhalb der Liste (nicht vorgesehen).
* Die Zulassung selbst: Ansuchen, Schule und Wechsel der Kommission (§ 4 Abs 1, 2, 5) stehen in `BRPG.Kommission`; die
  Entscheidung des Vorsitzenden (Abs 4) ist nicht modelliert.
* § 4 Abs 3 Satz 3 (Fachbereichsprüfung bei vierjährigen Lehrberufen im Rahmen der Lehrabschlussprüfung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1 und § 4 Abs 3 BRPG; keine Rechtsprechung zur Norm selbst (gesucht, Kopf) | `ausbildung_30_bis_35_monate`, `dienstpruefung_monoton`, `bhs_module_unter_drei_jahren_offen`, `vierte_ohne_zugang_nie`, `letzte_vor_neunzehn_nie`, `neunzehn_grenzen`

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
  /-- Z 3 lit. a: Abschluss einer mittleren Schule; Dauer in Monaten. Eine Berufsberechtigung verlangt lit. a nicht
      (Kopf, Annahme 5: der Relativsatz gilt nach den Materialien nur für lit. b). -/
  | mittlereSchule (dauerMonate : Nat)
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
  /-- Z 10 zweite Alternative: alle Module der ersten vier Semester einer BHS (HLA) für Berufstätige, gemeinsam mit
      beruflicher Tätigkeit in Monaten. Ob der Satz die Tätigkeit auch hier verlangt, ist offen (Kopf, Annahme 6):
      Lesart A nicht (Materialien zur Fassung 2008), Lesart B ja (Wortlaut allein); bei weniger als drei Jahren
      Tätigkeit gehen die Lesarten verschieden aus (`offen`). -/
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

/-- § 1 Abs 1 Z 1 bis 15: Genügt die Vorbildung als Zugang? `ja` oder `nein` nach den Zahlen der Ziffern; `offen` nur bei
    Z 10 zweite Alternative mit weniger als drei Jahren Berufstätigkeit (die beiden Lesarten gehen dort verschieden aus,
    Kopf, Annahme 6). Z 3 lit. a folgt einer Lesart nach den Materialien (Annahme 5, Vergleichssatz
    `mittlere_schule_andere_lesart`). -/
def genuegt : Vorbildung → Wertung
  | .lehrabschluss => .ja
  | .facharbeiter => .ja
  | .mittlereSchule d => Wertung.ofBool (decide (dreiJahre ≤ d))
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

/-- Jeder Ausgang von `zugang` und `genuegt` ist erreichbar (Beispiele; `offen` nur bei Z 10 zweite Alternative unter drei Jahren
    Berufstätigkeit, feststehend schlägt offen: ohne die Reifeprüfung-Voraussetzung `nein`). -/
theorem zugang_ausgaenge :
    zugang true .lehrabschluss = .ja ∧ zugang true (.krankenpflege 35) = .nein ∧
    zugang true (.bhsModule 35) = .offen ∧ zugang false .lehrabschluss = .nein ∧
    zugang false (.bhsModule 35) = .nein := by decide

/-- Z 1, 2, 6, 7, 8, 13, 14 und 15 nennen Prüfungen und Ausbildungen ohne Dauer oder weitere Bedingung: Der erfolgreiche
    Abschluss genügt (`ja`). Ausgewiesen: entfaltet `genuegt` (Wertetabelle, kein eigener Rechtssatz); sie bindet die Tabelle gegen
    Änderungen einzelner Ziffern. -/
theorem ziffern_ohne_zahl :
    genuegt .lehrabschluss = .ja ∧ genuegt .facharbeiter = .ja ∧ genuegt .meister = .ja ∧
    genuegt .befaehigung = .ja ∧ genuegt .landForstMeister = .ja ∧ genuegt .heilmasseur = .ja ∧
    genuegt .medizinischeAssistenz = .ja ∧ genuegt .pflegefachassistenz = .ja := by decide

/-- Beispiel: eine 36 Monate lange mittlere Schule genügt nach Z 3 lit. a; eine Berufsberechtigung ist dafür nicht
    Tatbestandsmerkmal (Kopf, Annahme 5). -/
example : zugang true (.mittlereSchule 36) = .ja := by decide

/-- Z 3, Z 4, Z 5, Z 12: Grenzen beidseitig. Z 3 und Z 4: 36 Monate genügen, 35 nicht; Z 5: 30 genügen, 29 nicht;
    Z 12: 36 mit Zulassungsprüfung genügen, ohne nicht. -/
theorem dauer_grenzen :
    genuegt (.mittlereSchule 36) = .ja ∧ genuegt (.mittlereSchule 35) = .nein ∧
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
    genuegt (.mittlereSchule d) = .nein ∧ genuegt (.statutschule d b) = .nein ∧
    genuegt (.kuenstlerischesStudium d z) = .nein := by
  have h3 : ¬ (36 ≤ d) := by omega
  simp [genuegt, dreiJahre, dreissigMonate, h1, h3, Wertung.ofBool]

/-- Z 9: Dienstprüfung, Grenzen beidseitig (36 Monate Dienstzeit nach dem 18. Lebensjahr genügen, 35 nicht;
    ohne passende Einstufung genügt auch die längste Dienstzeit nicht). -/
theorem dienstpruefung_grenzen :
    genuegt (.dienstpruefung true 36) = .ja ∧ genuegt (.dienstpruefung true 35) = .nein ∧
    genuegt (.dienstpruefung false 600) = .nein := by decide

/-- Ohne passende Einstufung genügt die Dienstprüfung bei jeder Dienstzeit nicht (Z 9; ausgewiesen: entfaltet
    `genuegt`). -/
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

/-- Z 10 zweite Alternative, Lesart B (Wortlaut allein, „jeweils gemeinsam mit …“ gilt auch hier): Die Module der ersten
    vier Semester genügen nur mit mindestens 36 Monaten Berufstätigkeit. Nur zum Vergleich, nicht Teil von `genuegt`. -/
def bhsModuleMitTaetigkeit (berufstaetigkeitMonate : Nat) : Wertung :=
  Wertung.ofBool (decide (dreiJahre ≤ berufstaetigkeitMonate))

/-- Z 10 zweite Alternative, Lesart A (Materialien zur Fassung 2008, Kopf, Annahme 6): Der Abschluss der Module genügt
    ohne Berufstätigkeit, für jede Dauer. Nur zum Vergleich, nicht Teil von `genuegt`. -/
def bhsModuleOhneTaetigkeit : Wertung := .ja

/-- **Z 10: unter drei Jahren Berufstätigkeit geht die zweite Alternative offen aus:** Ab 36 Monaten gehen Lesart A und
    Lesart B gleich aus (`ja`), darunter verschieden (A `ja`, B `nein`); `genuegt` gibt dort `offen`. An einem Beispiel:
    mit 35 Monaten Tätigkeit genügen die Module nach A, nach B nicht. Die erste Alternative (Schulstufen) braucht die drei
    Jahre in jedem Fall. -/
theorem bhs_module_unter_drei_jahren_offen :
    genuegt (.bhsModule 36) = .ja ∧ genuegt (.bhsModule 35) = .offen ∧
    bhsModuleOhneTaetigkeit = .ja ∧ bhsModuleMitTaetigkeit 35 = .nein ∧ bhsModuleMitTaetigkeit 36 = .ja ∧
    genuegt (.bhsSchulstufen 36) = .ja ∧ genuegt (.bhsSchulstufen 35) = .nein := by decide

/-- **Z 10 für jede Dauer:** Ab 36 Monaten ist die zweite Alternative `ja` und beide Lesarten stimmen überein; darunter
    ist sie `offen`, und die Lesarten sind verschieden (A `ja`, B `nein`). Die erste Alternative ab 36 Monaten `ja`,
    darunter `nein`. -/
theorem bhs_alternativen_allgemein (m : Nat) :
    (36 ≤ m → genuegt (.bhsModule m) = .ja ∧ bhsModuleOhneTaetigkeit = bhsModuleMitTaetigkeit m ∧
      genuegt (.bhsSchulstufen m) = .ja) ∧
    (m < 36 → genuegt (.bhsModule m) = .offen ∧ bhsModuleOhneTaetigkeit ≠ bhsModuleMitTaetigkeit m ∧
      genuegt (.bhsSchulstufen m) = .nein) := by
  constructor
  · intro h; simp [genuegt, dreiJahre, h, Wertung.ofBool, bhsModuleOhneTaetigkeit, bhsModuleMitTaetigkeit]
  · intro h
    have h' : ¬ (36 ≤ m) := by omega
    simp [genuegt, dreiJahre, h', Wertung.ofBool, bhsModuleOhneTaetigkeit, bhsModuleMitTaetigkeit]

/-- Z 10 erste Alternative (Schulstufen 10 und 11, jeweils mit Berufstätigkeit, ausgewiesen: entfaltet `genuegt`):
    ab 36 Monaten `ja`, darunter `nein`. -/
theorem bhs_schulstufen_grenze (m : Nat) :
    (36 ≤ m → genuegt (.bhsSchulstufen m) = .ja) ∧ (m < 36 → genuegt (.bhsSchulstufen m) = .nein) := by
  constructor
  · intro h; simp [genuegt, dreiJahre, h, Wertung.ofBool]
  · intro h
    have h' : ¬ (36 ≤ m) := by omega
    simp [genuegt, dreiJahre, h', Wertung.ofBool]

/-- Die andere Lesart zu Z 3 lit. a (Relativsatz „mit deren erfolgreichem Abschluss …“ gilt auch hier): ohne Berufsberechtigung genügt
    die mittlere Schule nicht. Nur zum Vergleich, nicht Teil von `genuegt`. -/
def mittlereSchuleMitBerufsberechtigung (dauerMonate : Nat) (berufsberechtigung : Bool) : Wertung :=
  Wertung.ofBool (decide (dreiJahre ≤ dauerMonate) && berufsberechtigung)

/-- Unterschied der Lesarten zu Z 3 lit. a an einem Beispiel: eine 36 Monate lange mittlere Schule ohne Berufsberechtigung
    genügt nach den Materialien (`ja`), nach der anderen Lesart nicht (`nein`). -/
theorem mittlere_schule_andere_lesart :
    genuegt (.mittlereSchule 36) = .ja ∧ mittlereSchuleMitBerufsberechtigung 36 false = .nein ∧
    mittlereSchuleMitBerufsberechtigung 36 true = .ja ∧ mittlereSchuleMitBerufsberechtigung 35 true = .nein := by decide

/-- Z 3 lit. a für jede Dauer (ausgewiesen: entfaltet `genuegt`): ab 36 Monaten `ja`, unter 36 Monaten `nein`.
    Eine Berufsberechtigung kommt in `genuegt` nicht vor (Kopf, Annahme 5). -/
theorem mittlere_schule_allgemein (d : Nat) :
    (36 ≤ d → genuegt (.mittlereSchule d) = .ja) ∧ (d < 36 → genuegt (.mittlereSchule d) = .nein) := by
  constructor
  · intro h; simp [genuegt, dreiJahre, h, Wertung.ofBool]
  · intro h
    have h' : ¬ (36 ≤ d) := by omega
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
      abgelegt hat (aus `genuegt` oder von Hand; `offen` bleibt offen). -/
  zugangErfuellt : Wertung
  /-- Zu wie vielen **anderen** Teilprüfungen (nicht der dieses Antritts) der Kandidat schon vor diesem Antritt ohne
      den Zugang angetreten ist. Wiederholungen zählen nicht gesondert: Wer eine seiner drei Teilprüfungen wiederholt,
      gibt hier die beiden anderen an (Kopf, Annahme 7). -/
  vorherOhneZugangAngetreten : Nat
  /-- Ob dies die letzte Teilprüfung ist, die zur Berufsreifeprüfung fehlt. -/
  letzteTeilpruefung : Bool

/-- § 4 Abs 3 Satz 1: zur letzten Teilprüfung nicht vor Vollendung des 19. Lebensjahres (Lesart: Lebensjahr
    am Anfang des Geburtstags vollendet, `vollendetAmAnfang`). Für andere Teilprüfungen keine Altersgrenze. -/
def alterOk (a : Antritt) : Bool :=
  !a.letzteTeilpruefung || Datum.vollendetAmAnfang a.geburt a.tag 19

/-- § 4 Abs 3 Satz 2: Ohne den Zugang höchstens drei Teilprüfungen: Die Teilprüfung dieses Antritts ist die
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

/-- **Eine vierte Teilprüfung ohne Zugang ist nie zulässig:** Steht fest, dass der Zugang fehlt, und ist der
    Kandidat schon zu drei anderen Teilprüfungen ohne Zugang angetreten (oder mehr), so ist der Antritt `nein`, gleich
    wie alt er ist und ob es die letzte Teilprüfung ist (§ 4 Abs 3 Satz 2). -/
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

/-- **Wer die Reifeprüfung hat, darf nicht antreten** (ausgewiesen: entfaltet `antrittZulaessig`): Gleich wie alt er ist, wie viele Teilprüfungen er schon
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

/-- Beispiele für die Höchstzahl (§ 4 Abs 3 Satz 2): die dritte Teilprüfung ohne Zugang ja, die vierte nein; `offen`,
    wo der Zugang offen ist und die Höchstzahl überschritten. -/
theorem hoechstzahl_grenzen :
    antrittZulaessig (musterOhneZugang .nein 2 false) = .ja ∧
    antrittZulaessig (musterOhneZugang .nein 3 false) = .nein ∧
    antrittZulaessig (musterOhneZugang .offen 3 true) = .offen ∧
    antrittZulaessig (musterOhneZugang .offen 1 true) = .ja := by decide

end AustrianLawLean.BRPG.Zugang
