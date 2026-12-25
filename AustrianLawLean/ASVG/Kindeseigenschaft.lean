import AustrianLawLean.Grundlagen.Wertung

/-!
# Kinder in der Krankenversicherung und in der Waisenpension: die Altersgrenzen (§§ 123, 252, 260 ASVG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Allgemeines Sozialversicherungsgesetz (ASVG, Gesetzesnummer
10008147): § 123 (`NOR40275019`), § 252 (`NOR40264354`), § 260 (`NOR40276438`).

Zitate:
* **§ 123 Abs 4 ASVG:** „Kinder und Enkel (Abs. 2 Z. 2 bis 6) gelten als Angehörige bis zur Vollendung des 18. Lebensjahres.“
  „Nach diesem Zeitpunkt gelten sie als Angehörige, wenn und solange sie 1. sich in einer Schul- oder Berufsausbildung befinden,
  die ihre Arbeitskraft überwiegend beansprucht, längstens bis zur Vollendung des 27. Lebensjahres;“ „die Angehörigeneigenschaft
  von Kindern, die eine im § 3 des Studienförderungsgesetzes 1992 genannte Einrichtung besuchen, verlängert sich nur dann, wenn
  für sie a) entweder Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967 bezogen wird oder b) zwar keine
  Familienbeihilfe bezogen wird, sie jedoch ein ordentliches Studium ernsthaft und zielstrebig im Sinne des § 2 Abs. 1 lit. b
  des Familienlastenausgleichsgesetzes 1967 in der Fassung des Bundesgesetzes BGBl. Nr. 311/1992 betreiben;“ „2. seit der
  Vollendung des 18. Lebensjahres oder seit dem Ablauf des in Z. 1 genannten Zeitraumes a) infolge Krankheit oder Gebrechen
  erwerbsunfähig sind oder b) erwerbslos sind;“ „3. an einem Programm der Europäischen Union zur Förderung der Mobilität junger
  Menschen teilnehmen, längstens bis zur Vollendung des 27. Lebensjahres.“ „Die Angehörigeneigenschaft bleibt in den Fällen der
  Z 2 lit. b längstens für die Dauer von 24 Monaten ab den in Z 2 genannten Zeitpunkten gewahrt.“
* **§ 252 Abs 1 und 2 ASVG:** „Als Kinder gelten bis zum vollendeten 18. Lebensjahr:“ „Die Kindeseigenschaft besteht auch nach
  der Vollendung des 18. Lebensjahres, wenn und solange das Kind 1. sich in einer Schul- oder Berufsausbildung befindet, die
  seine Arbeitskraft überwiegend beansprucht, längstens bis zur Vollendung des 27. Lebensjahres;“ „2. als Teilnehmer/in des
  Freiwilligen Sozialjahres, des Freiwilligen Umweltschutzjahres, des Gedenkdienstes oder des Friedens- und Sozialdienstes im
  Ausland nach den Abschnitten 2 bis 4 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, tätig ist, längstens bis zur Vollendung
  des 27. Lebensjahres;“ „3. seit der Vollendung des 18. Lebensjahres oder seit dem Ablauf des in Z 1 oder des in Z 2 genannten
  Zeitraumes infolge Krankheit oder Gebrechens erwerbsunfähig ist.“
* **§ 260 ASVG:** „Anspruch auf Waisenpension haben nach dem Tode des (der) Versicherten die Kinder im Sinne des § 252 Abs. 1
  Z 1 bis 4 und Abs. 2. Über das vollendete 18. Lebensjahr hinaus wird Waisenpension nur auf besonderen Antrag gewährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Bis zum 18. Geburtstag zählt ein Kind ohne weitere Voraussetzung (`unter18_angehoerig`, `unter18_waisenpension`); die
  Enkel haben keinen Anspruch auf Waisenpension (§ 260 nennt nur Z 1 bis 4).
* Ab 27 bleibt in der Krankenversicherung nur, wer erwerbsunfähig oder (höchstens 24 Monate lang) erwerbslos ist
  (`ab27_nur_z2`); bei der Waisenpension nur die Erwerbsunfähigkeit (`ab27_waisenpension_nur_erwerbsunfaehig`).
* Monate der Erwerbslosigkeit, die zum Alter nicht passen, beantwortet das Modul nicht (`unmoegliche_monate`).

## Rechtsprechung

* **OGH RS0085125** (`ECLI:AT:OGH0002:1988:RS0085125`): »Die Kindeseigenschaft besteht bei einer Berufsausbildung nur dann über die Vollendung des achtzehnten Lebensjahres hinaus weiter, wenn im Rahmen der Ausbildung kein oder nur ein geringer, die Selbsterhaltungsfähigkeit nicht sicherndes Entgelt bezogen wird«. Der Satz betrifft § 252 (Waisenpension); im Feld `ausbildung` ist er vom Anwender zu berücksichtigen.
* **OGH RS0124265** (`ECLI:AT:OGH0002:2008:RS0124265`): »Das vollendete 27. Lebensjahr stellt für den Anspruch auf Waisenpension eine Altershöchstgrenze dar.« Auch Präsenz- oder Zivildienst verlängert nicht. Der Rechtssatz steht zu § 252 Abs 2 Z 1; die Erwerbsunfähigkeit (Z 3) hat nach dem Wortlaut keine Altersgrenze.

## Nicht modelliert

* Die Voraussetzungen des § 123 Abs 1 und 2 (Aufenthalt im Inland, keine eigene Versicherung, Kreis der Angehörigen,
  Hausgemeinschaft) und Abs 10; die Pensionsvoraussetzungen der Waisenpension (Wartezeit, Tod der versicherten Person);
  § 252 Abs 3 (Wiederaufleben). Diese sind angenommen.
* Ob eine Ausbildung ein die Selbsterhaltung sicherndes Entgelt bringt (RS0085125), rechnet das Modul nicht; die Wertung `ausbildung`
  ist bei der Waisenpension dann mit `nein` anzugeben.
* Das Alter ist die Zahl der vollendeten Lebensjahre; an welchem Tag ein Jahr vollendet ist, rechnet das Modul nicht.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p123/abs1: Anspruch auf Leistungen nur bei gewöhnlichem Aufenthalt im Inland und ohne eigene Versicherung; angenommen.
* @nicht-modelliert 10008147/p123/abs2: Kreis der Angehörigen; angenommen.
* @nicht-modelliert 10008147/p123/abs3: Begriff der Stiefkinder.
* @nicht-modelliert 10008147/p123/abs5: Ausbildung im Ausland.
* @nicht-modelliert 10008147/p123/abs6: Mehrfache Angehörigeneigenschaft.
* @nicht-modelliert 10008147/p123/abs7: Haushaltsführende Angehörige, keine Kinder.
* @nicht-modelliert 10008147/p123/abs7a: Pflegende Angehörige.
* @nicht-modelliert 10008147/p123/abs8: Ermächtigung an die Satzung.
* @nicht-modelliert 10008147/p123/abs9: Ausschlüsse nach Berufsgruppen, die für Kinder nicht gelten (nur Abs 2 Z 1 und Abs 7, 7a, 8).
* @nicht-modelliert 10008147/p123/abs10: Ausschluss bei Erwerbstätigkeit im Ausland oder Pension daraus; angenommen, dass keine vorliegt.
* @nicht-modelliert 10008147/p123/abs11: Weitere Pflegekinder.
* @nicht-modelliert 10008147/p252/abs3: Wiederaufleben der Kindeseigenschaft.
-/

-- Modultabelle: §§ 123 Abs 4, 252, 260 ASVG (Altersgrenzen 18 und 27) | `unter18_angehoerig`, `ab27_nur_z2`, `ab27_waisenpension_nur_erwerbsunfaehig`

namespace AustrianLawLean.ASVG.Kindeseigenschaft

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Lage eines Kindes nach Vollendung des 18. Lebensjahres (§ 123 Abs 4, § 252 Abs 2 ASVG). -/
structure Kind where
  /-- Alter in vollendeten Lebensjahren. -/
  alter : Nat
  /-- Schul- oder Berufsausbildung, die die Arbeitskraft überwiegend beansprucht. Bei der Waisenpension nur ohne die
  Selbsterhaltung sicherndes Entgelt (OGH RS0085125). -/
  ausbildung : Wertung
  /-- Das Kind besucht eine im § 3 StudFG genannte Einrichtung. -/
  hochschule : Bool
  /-- Nur für Hochschulen: Familienbeihilfe wird bezogen, oder das ordentliche Studium wird ernsthaft und zielstrebig betrieben. -/
  beihilfeOderZielstrebig : Wertung
  /-- Seit der Vollendung des 18. Lebensjahres oder seit dem Ende des Zeitraumes davor infolge Krankheit oder Gebrechens erwerbsunfähig. -/
  erwerbsunfaehig : Wertung

/-- § 123 Abs 4 Z 1 und § 252 Abs 2 Z 1: die Verlängerung wegen Ausbildung, längstens bis zur Vollendung des 27. Lebensjahres. -/
def ausbildungsGrund (k : Kind) : Wertung :=
  und (ofBool (decide (k.alter < 27))) (und k.ausbildung (if k.hochschule then k.beihilfeOderZielstrebig else ja))

/-- Können `m` Monate Erwerbslosigkeit seit dem 18. Geburtstag oder dem Ausbildungsende (spätestens dem 27. Geburtstag) zum Alter
passen? Unter 18 kommt es nicht darauf an. -/
def monatePassen (alter m : Nat) : Bool :=
  decide (alter < 18) || (decide (m < 12 * (alter - 17)) && decide (12 * (alter - 27) ≤ m))

/-- § 123 Abs 4 ASVG: Gilt das Kind (Enkel) als Angehöriger? `erwerbslos`: seit dem 18. Geburtstag oder dem Ausbildungsende
erwerbslos; `monateErwerbslos`: Monate seit diesem Zeitpunkt; `euProgramm`: Teilnahme an einem Mobilitätsprogramm der EU.
`none`: Die Angaben zur Erwerbslosigkeit passen nicht zum Alter (`monatePassen`).
    @key 10008147/p123/abs4 -/
def angehoerig (k : Kind) (erwerbslos : Wertung) (monateErwerbslos : Nat) (euProgramm : Wertung) : Option Wertung :=
  if erwerbslos ≠ nein && !monatePassen k.alter monateErwerbslos then none
  else if k.alter < 18 then some ja
  else some (oder (ausbildungsGrund k) (oder k.erwerbsunfaehig
    (oder (und erwerbslos (ofBool (decide (monateErwerbslos < 24)))) (und (ofBool (decide (k.alter < 27))) euProgramm))))

/-- § 252 Abs 1 und 2 ASVG: Besteht die Kindeseigenschaft in der Pensionsversicherung? `freiwilligendienst`: Freiwilliges
Sozialjahr, Umweltschutzjahr, Gedenkdienst oder Friedens- und Sozialdienst im Ausland.
    @key 10008147/p252/abs1
    @key 10008147/p252/abs2 -/
def kindeseigenschaft (k : Kind) (freiwilligendienst : Wertung) : Wertung :=
  if k.alter < 18 then ja
  else oder (ausbildungsGrund k) (oder k.erwerbsunfaehig (und (ofBool (decide (k.alter < 27))) freiwilligendienst))

/-- § 260 ASVG: Anspruch auf Waisenpension (die Pensionsvoraussetzungen angenommen). Enkel sind nicht erfasst; ab 18 nur auf
besonderen Antrag.
    @key 10008147/p260 -/
def waisenpension (k : Kind) (enkel antrag : Bool) (freiwilligendienst : Wertung) : Wertung :=
  if enkel then nein
  else if k.alter < 18 then ja
  else und (ofBool antrag) (kindeseigenschaft k freiwilligendienst)

/-- Bis zum 18. Geburtstag ist das Kind ohne weitere Voraussetzung Angehöriger. -/
theorem unter18_angehoerig (k : Kind) (h : k.alter < 18) (e : Wertung) (m : Nat) (p : Wertung) :
    angehoerig k e m p = some ja := by
  simp [angehoerig, monatePassen, h]

/-- Bis zum 18. Geburtstag braucht die Waisenpension keinen besonderen Antrag (Enkel ausgenommen). -/
theorem unter18_waisenpension (k : Kind) (h : k.alter < 18) (a : Bool) (f : Wertung) : waisenpension k false a f = ja := by
  simp [waisenpension, h]

/-- Ein Kind ohne Ausbildung, ohne Erwerbsunfähigkeit und ohne Programm: mit 18 weder Angehöriger noch Waise mit Pension. -/
def ohneGrund (alter : Nat) : Kind :=
  { alter := alter, ausbildung := nein, hochschule := false, beihilfeOderZielstrebig := nein, erwerbsunfaehig := nein }

/-- Ein Kind in Ausbildung an einer Schule. -/
def lernend (alter : Nat) : Kind := { ohneGrund alter with ausbildung := ja }

/-- Bis 18 zählt das Kind ohne weiteren Grund; Enkel bekommen keine Waisenpension, auch nicht mit Antrag. -/
theorem unter18_kind_enkel_keine_waisenpension :
    kindeseigenschaft (ohneGrund 17) nein = ja ∧ waisenpension (ohneGrund 17) true true nein = nein := by decide

theorem ab18_ohne_grund_weg :
    angehoerig (ohneGrund 17) nein 0 nein = some ja ∧ angehoerig (ohneGrund 18) nein 0 nein = some nein ∧
    waisenpension (ohneGrund 18) false true nein = nein ∧ waisenpension (ohneGrund 17) false false nein = ja := by decide

theorem ausbildung_bis_27 :
    angehoerig (lernend 26) nein 0 nein = some ja ∧ angehoerig (lernend 27) nein 0 nein = some nein ∧
    waisenpension (lernend 26) false true nein = ja ∧ waisenpension (lernend 27) false true nein = nein ∧
    waisenpension (lernend 26) false false nein = nein := by decide

/-- Monate, die zum Alter nicht passen, werden nicht beantwortet: mit 50 sind fünf Monate seit dem 27. Geburtstag zu wenig,
mit 20 sind vier Jahre zu viel. -/
theorem unmoegliche_monate :
    angehoerig (ohneGrund 50) ja 5 nein = none ∧ angehoerig (ohneGrund 20) ja 48 nein = none ∧
    angehoerig (ohneGrund 20) ja 35 nein = some nein ∧ angehoerig (ohneGrund 28) ja 12 nein = some ja ∧
    angehoerig (ohneGrund 50) nein 0 nein = some nein := by decide

/-- Die Grenzen der möglichen Monate: mit 20 höchstens 35 seit dem 18. Geburtstag, mit 28 oder 50 mindestens die vollen Jahre seit
dem 27. -/
theorem monatePassen_grenzen :
    monatePassen 20 35 = true ∧ monatePassen 20 36 = false ∧ monatePassen 18 11 = true ∧ monatePassen 18 12 = false ∧
    monatePassen 28 12 = true ∧ monatePassen 28 11 = false ∧ monatePassen 50 276 = true ∧ monatePassen 50 275 = false ∧
    monatePassen 17 999 = true := by decide

/-- Erwerbslos: höchstens 24 Monate, und nur in der Krankenversicherung. -/
theorem erwerbslos_24_monate_asvg :
    angehoerig (ohneGrund 20) ja 23 nein = some ja ∧ angehoerig (ohneGrund 20) ja 24 nein = some nein := by decide

/-- Ab 27 trägt in der Krankenversicherung nur noch Z 2 (erwerbsunfähig oder kurz erwerbslos). -/
theorem ab27_nur_z2 (k : Kind) (h : 27 ≤ k.alter) (e : Wertung) (m : Nat) (p : Wertung) (hm : monatePassen k.alter m = true) :
    angehoerig k e m p = some (oder k.erwerbsunfaehig (und e (ofBool (decide (m < 24))))) := by
  have h1 : ¬ k.alter < 18 := by omega
  have h2 : ¬ k.alter < 27 := by omega
  unfold angehoerig ausbildungsGrund
  simp only [hm, Bool.not_true, Bool.and_false, Bool.false_eq_true, h1, h2, ite_false, decide_false]
  cases k.erwerbsunfaehig <;> cases e <;> cases p <;> cases (ofBool (decide (m < 24))) <;> rfl

/-- Ab 27 trägt bei der Waisenpension nur die Erwerbsunfähigkeit. -/
theorem ab27_waisenpension_nur_erwerbsunfaehig (k : Kind) (h : 27 ≤ k.alter) (f : Wertung) :
    waisenpension k false true f = k.erwerbsunfaehig := by
  have h1 : ¬ k.alter < 18 := by omega
  have h2 : ¬ k.alter < 27 := by omega
  unfold waisenpension kindeseigenschaft ausbildungsGrund
  simp only [h1, h2, decide_false, Bool.false_eq_true, ite_false]
  cases k.erwerbsunfaehig <;> cases f <;> rfl

end AustrianLawLean.ASVG.Kindeseigenschaft
