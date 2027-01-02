import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ Flurverfassungs-Landesgesetz 1975: Nutzungsbeschränkung und Antrag auf Neubewertung (§ 11 Abs 4, § 12 Abs 2)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz 1975 – NÖ FLG (Gesetzesnummer `20000625`), Gesamtfassung abgerufen am 2. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrNO_20000625_2027-01-02.html`).
Fassung: § 11 (`LNO40018009`, in Kraft seit 8. Jänner 2016; die Fassung vom 1. Jänner 2015 bis 7. Jänner 2016 ist im Zwischenspeicher
nicht enthalten, ihr Wortlaut von Abs 4 ist hier nicht geprüft), § 12 (`LNO40005038`, seit 1. Jänner 2015). Gesetzesnummer `20000625`.

Wortlaut (Auszug):

* § 11 Abs 4: „Soweit es zur Sicherung einer ordnungsgemäßen Bewertung der dem Verfahren unterzogenen Waldgrundstücke und zur Ermittlung
  der Abfindungen erforderlich ist, darf die Behörde für diese zeitlich begrenzte Nutzungsbeschränkungen bis zur Höchstdauer von
  zwei Jahren verfügen.“
* § 12 Abs 2: „Treten Wertänderungen durch Elementarereignisse nach der Bewertung, aber vor der vorläufigen Übernahme der
  Grundabfindungen ein, dann müssen die betroffenen Grundstücke neu bewertet werden. Anträge darauf müssen spätestens zwei Monate
  ab der vorläufigen Übernahme der Grundabfindungen gestellt werden.“

## Geltungsbeginn

Die Fassung des § 12 gilt seit 1. Jänner 2015; die Funktionen sagen `offen` für einen Tag davor. Die Fassung des § 11 Abs 4 gilt seit
8. Jänner 2016; für eine Anordnung davor sagt die Funktion `offen`, weil der ältere Wortlaut nicht geprüft ist.

## Lesarten und Annahmen

* **Zählung der zwei Monate** (`Datum.plusMonate`, Klemmregel: fehlt der Tag im Zielmonat, der letzte Tag dieses Monats). Der Tag der
  Übernahme zählt nicht mit (Lesart: „ab“ der Übernahme).
* **Rahmen der Verschiebung.** Im Verfahren vor der Agrarbehörde gilt das AVG (§ 1 Agrarverfahrensgesetz, `NOR40151826`). Die Funktion
  verschiebt das Fristende deshalb nach § 33 Abs 2 AVG. Dass die Tage des Postlaufs nicht eingerechnet werden (§ 33 Abs 3 AVG), ist
  nicht modelliert: `antrag` ist der Tag, der danach zählt.
* **Antrag vor der Übernahme.** Der Text setzt nur eine Frist nach oben („spätestens“); ob ein Antrag, der vor der vorläufigen
  Übernahme gestellt wird, rechtzeitig ist, sagt er nicht. Die Funktion gibt dafür `offen`.
* **Frühjahr 2020.** Das COVID-19-Verwaltungsverfahrensbegleitgesetz (§§ 1, 2, 6) ist über `GrundverkehrFrist` berücksichtigt,
  weil die Frist ein Verfahren der Behörde betrifft.

## Befunde

* Der Antrag nach § 12 Abs 2 setzt voraus, dass eine Wertänderung durch ein Elementarereignis nach der Bewertung und vor der Übernahme
  eingetreten ist. Steht fest, dass es keine solche gab, ist das Ergebnis `nein`, auch wenn die Frist noch läuft (Satz 1 vor Satz 2).
* Die zwei Monate ergeben sich erst aus dem Tag der vorläufigen Übernahme. Das Fristende wird nicht als `Tag + n` gerechnet.

## Rechtsprechung

Suche im RIS (Vwgh und Lvwg, 2. Jänner 2027): zu § 11 Abs 4 kein Rechtssatz. Ältere Rechtssätze nennen die heutige Regel des § 12 Abs 2
noch als Abs 3.

* VwGH 99/07/0132, 3. 7. 2003 (ECLI:AT:VWGH:2003:1999070132.X02): Eine Neubewertung nach Elementarereignissen kommt nach der Übernahme
  der Abfindungen gesetzlich nicht in Betracht, »worunter die vorläufige Übernahme nach § 22 NÖ FlVfLG 1975 verstanden werden muss«.
* VwGH 85/07/0025, 4. 4. 1989 (ECLI:AT:VWGH:1989:1985070025.X01), zu einer älteren Fassung: Rechtskraft und Anerkennung eines
  besonderen Wertes im Bewertungsplan; zur Frist sagt er nichts.

Lvwg: kein Treffer.

## Nicht modelliert

* § 11 Abs 1 bis 3, 5, 6 (Parteien- und amtliche Bewertung, Bonitätsklassen, Tarifierung in Punkten, Waldwert, Berücksichtigung
  von Mehr- und Minderwerten nur mit Zustimmung des Ausschusses): Bewertungsverfahren, kein Zahlenschwelle.
* § 12 Abs 1 und 2 Satz 3 (Bescheid über den Bewertungsplan und Neubewertungsplan): Verfahrensform.
* § 12 Abs 3 (Nichtigkeit des Bewertungsplans): Rechtsfolge nach § 68 Abs 4 Z 4 AVG, keine Zahl und keine Frist.
* § 11 Abs 4 Satz 2 (Ausnahmen von der Nutzungsbeschränkung aus wichtigen Gründen, Forstschutz, Lebensunterhalt): Wertungen, nicht gebaut.
* Mehrere Anordnungen derselben Nutzungsbeschränkung werden nicht zusammengerechnet (offene Lesart: jede Anordnung für sich).
* @nicht-modelliert 20000625/p11/abs1: Bewertung als Schätzung, Parteien- oder amtliche Bewertung; Verfahrensart, keine Zahl.
* @nicht-modelliert 20000625/p11/abs2: Bonitätsklassen, Tarifierung in Punkten und Einordnung der Grundstücke; die Verhältnisrechnung ist nicht gebaut.
* @nicht-modelliert 20000625/p11/abs3: Verkehrswert und Ertragswert als Ziel der Bewertung; Begriffsbestimmung, keine Zahl.
* @nicht-modelliert 20000625/p11/abs5: Waldbestand nach wissenschaftlichen Erkenntnissen gesondert bewertet; Methode, keine Zahl.
* @nicht-modelliert 20000625/p11/abs6: Berücksichtigung von Mehr- und Minderwerten nur mit Zustimmung des Ausschusses; Wertung ohne Rechenschritt.
* @nicht-modelliert 20000625/p12/abs1: Bewertungsplan als Bescheid, Ausweisung nach Eigentümern und planliche Darstellung; Verfahrensform.
* @nicht-modelliert 20000625/p12/abs2/satz3: Bescheid über die Neubewertung (Neubewertungsplan); Verfahrensform.
* @nicht-modelliert 20000625/p12/abs3: Nichtigkeit des Bewertungsplans bei unrichtiger Bewertung; Rechtsfolge nach § 68 Abs 4 Z 4 AVG, keine Zahl.

-/

-- Modultabelle: § 11 Abs 4, § 12 Abs 2 NÖ FLG (Höchstdauer der Nutzungsbeschränkung, Antrag auf Neubewertung) | `neubewertung_pfingstmontag_verschoben`, `nutzung_zwei_jahre_grenze`

namespace AustrianLawLean.NOeFLG.Bewertung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfristAnhaengig covidNeubeginn beruehrt2020)

/-- Erster Tag der Fassung des § 12 (1. Jänner 2015). -/
def geltungsbeginn12 : Datum := ⟨2015, 1, 1⟩

/-- Erster Tag der Fassung des § 11 Abs 4 (8. Jänner 2016). -/
def geltungsbeginn11Abs4 : Datum := ⟨2016, 1, 8⟩

/-- § 11 Abs 4: Die Nutzungsbeschränkung eines Waldgrundstücks, die am Tag `beginn` angeordnet und am Tag `ende` aufgehoben wird,
    bleibt innerhalb der Höchstdauer von zwei Jahren (Datum vom Beginn aus gerechnet, `Datum.plusJahre`, Klemmregel für den
    29. Februar). Lesart: die Dauer wird in Kalenderjahren ab dem Tag der Anordnung gemessen.
    @key 20000625/p11/abs4
    -/
def hoechstdauerEingehalten (beginn ende : Datum) : Bool :=
  Datum.le ende (Datum.plusJahre beginn 2)

/-- § 11 Abs 4 für den Tag der Anordnung `anordnung`, ob die Höchstdauer `ende` eingehalten ist: `offen` vor der Fassung vom 8. Jänner 2016. -/
def nutzungsbeschraenkung (anordnung ende : Datum) : Wertung :=
  if Datum.lt anordnung geltungsbeginn11Abs4 || Datum.lt ende anordnung then .offen
  else if hoechstdauerEingehalten anordnung ende then .ja
  else .nein

/-- § 12 Abs 2 Satz 1 und 2: Antrag auf Neubewertung nach einer Wertänderung durch ein Elementarereignis. `eintritt` gibt an, ob das
    Ereignis nach der Bewertung und vor der vorläufigen Übernahme eingetreten ist (Tatsache, Eingabe). Gibt das Ereignis nichts her, ist
    der Antrag `nein`; ein Antrag vor der Übernahme, eine Übernahme vor der Fassung 2015 und ein Antrag, dessen Frist sich
    durch die Verschiebung oder durch Frühjahr 2020 nicht entscheiden lässt, sind `offen`. Das Ende der Frist rechnet
    `GrundverkehrFrist` (zwei Monate nach der Übernahme, `Datum.plusMonate`).
    @key 20000625/p12/abs2/satz1
    @key 20000625/p12/abs2/satz2
    -/
def neubewertungAntrag (eintritt : Bool) (uebernahme antrag : Datum) : Wertung :=
  if !eintritt then .nein
  else if Datum.lt uebernahme geltungsbeginn12 then .offen
  else if Datum.lt antrag uebernahme then .offen
  else if beruehrt2020 uebernahme (Datum.plusMonate uebernahme 2) then
    antragsfristAnhaengig uebernahme (Datum.plusMonate uebernahme 2) (Datum.plusMonate covidNeubeginn 2) antrag
  else (Fristende.Regel.avg33.ende Fristende.argKalender (Datum.plusMonate uebernahme 2).toTag).rechtzeitig antrag.toTag

/-! ## Sätze -/

/-- Eine Nutzungsbeschränkung, die am 1. März 2027 angeordnet wird, darf bis zum 1. März 2029 dauern (zwei Jahre), nicht bis zum 2. März 2029. -/
theorem nutzung_zwei_jahre_grenze :
    hoechstdauerEingehalten ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧ hoechstdauerEingehalten ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = false := by
  decide

/-- Beispiel: Die Dauer beginnt am 29. Februar 2028; zwei Jahre später endet sie am 28. Februar 2030 (Klemmregel). -/
example : hoechstdauerEingehalten ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = true ∧ hoechstdauerEingehalten ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = false := by
  decide

/-- Beispiel für `ja`: Anordnung am 1. März 2027, Ende 1. März 2029 (zwei Jahre) ist zulässig. -/
example : nutzungsbeschraenkung ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja := by
  decide

/-- Vor dem 8. Jänner 2016 angeordnete Nutzungsbeschränkungen: die Funktion sagt `offen`, nicht `ja` noch `nein`. -/
example : nutzungsbeschraenkung ⟨2015, 6, 1⟩ ⟨2016, 1, 1⟩ = .offen := by
  decide

/-- Übernahme am 15. März 2027, zwei Monate bis 15. Mai 2027 (Samstag). Die Frist verschiebt sich über Sonntag 16. Mai auf Montag 17. Mai,
    den Pfingstmontag (Feiertag nach dem ARG), also auf Dienstag 18. Mai 2027. Ein Antrag am 18. Mai ist rechtzeitig, am 19. Mai nicht. -/
theorem neubewertung_pfingstmontag_verschoben :
    neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧ neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide

/-- Nach dem AVG (24. Dezember frei): Übernahme am 24. Oktober 2027, zwei Monate bis 24. Dezember, verschoben auf den 27. Dezember. -/
example : neubewertungAntrag true ⟨2027, 10, 24⟩ ⟨2027, 12, 27⟩ = .ja ∧ neubewertungAntrag true ⟨2027, 10, 24⟩ ⟨2027, 12, 28⟩ = .nein := by
  decide +kernel

/-- Ausgewiesen (entfaltet `neubewertungAntrag`): Ohne Elementarereignis (Tatsache, Eingabe `false`) gibt es keinen Antrag: `nein`, auch wenn die Frist noch läuft. -/
theorem neubewertung_ohne_ereignis_nein (u a : Datum) : neubewertungAntrag false u a = .nein := by
  simp [neubewertungAntrag]

example : neubewertungAntrag false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = .nein := neubewertung_ohne_ereignis_nein _ _

/-- Vor der Übernahme gestellt: `offen` (der Text sagt nichts dazu). -/
example : neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 3, 1⟩ = .offen := by
  decide

end AustrianLawLean.NOeFLG.Bewertung
