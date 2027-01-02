import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Weiterbildungskurse für Jagdaufsichtsorgane (Gesetzesnummer 20001256)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001256, Stand 2. Januar 2027 (abgerufen am 1. Januar 2027). Die Verordnung gilt
seit dem 7. Juli 2015 (§ 7, Kundmachung). Dokumentnummern: § 1 (`LST40018941`), § 2 (`LST40018942`), § 3 (`LST40018943`),
§ 4 (`LST40018944`), § 5 (`LST40018945`), § 6 (`LST40018946`), § 7 (`LST40018947`), § 7a (`LST40027207`).
Der frühere § 6a (2020 bis 2021) ist nicht in Kraft; er hat keine Dokumentnummer im Modell.

Die Verordnung beruht auf § 34 Abs 10 des Steiermärkischen Jagdgesetzes 1986 (LGBl. Nr. 23/1986, zuletzt LGBl. Nr. 9/2015).
Dessen Abs 5 Satz 3 (Kursbestätigung nach fünf Jahren) ist in `AustrianLawLean/StmkJagdG/Jagdschutz.lean` modelliert (`kurs_grenze`).
Die Verordnung selbst legt in § 1 Abs 2 fest, wer als Jagdaufsichtsorgan „im Sinne dieser Verordnung“ gilt.

Zitate (wörtlich):
* **§ 1 Abs 2:** „Als Jagdaufsichtsorgane im Sinne dieser Verordnung gelten bestellte und beeidete Jagdaufsichtsorgane und zu bestellende
  Jagdaufsichtsorgane, deren steirische Aufsichtsjägerprüfung oder deren Ersatzprüfung gemäß § 34 Abs. 6 Jagdgesetz länger als 5 Jahre
  vom Zeitpunkt der beabsichtigten Bestellung zurückliegt.“
* **§ 3 Abs 2:** „Die Dauer des Weiterbildungskurses darf vier Stunden nicht unterschreiten.“
* **§ 6:** „Der Kostenbeitrag einschließlich der Kursunterlagen für den Weiterbildungskurs darf höchstens 80 Euro betragen. Die Höhe
  des Kursbeitrages wird durch die Steirische Landesjägerschaft festgesetzt.“
* **§ 2 Abs 3:** „Die am Kurs teilnehmenden Personen haben vor Beginn des Kurses den Kursbeitrag zu entrichten und ihre Identität
  nachzuweisen.“

## Geltungsbeginn

Inkrafttreten am 7. Juli 2015 (§ 7). Die Fassungen von 2020 und 2021 (§ 6a, § 7a Abs 1 und 2) sind nicht in Kraft. Covid: Fristen im
März bis April 2020 werden hier nicht berührt. Vor dem 7. Juli 2015 geben `imSinneDerVerordnung`, `hoechstbetragCent` und `kostenbeitragZulaessig` `none`; Dauer und Zahlung prüfen kein
Datum und setzen die Geltung voraus.

## Annahmen

* Die Prüfung ist die Aufsichtsjägerprüfung oder die Ersatzprüfung nach § 34 Abs 6; beide Tage sind eine Eingabe (dasselbe Datum).
* Fünf Jahre sind Kalenderjahre ab dem Tag der Prüfung (`Datum.plusJahre`, Klemmung am 29. Februar). Wie im Jagdgesetz gilt: am
  fünften Jahrestag liegt die Prüfung noch nicht „länger als 5 Jahre“ zurück.
* Der Höchstbetrag gilt in ganzen Cent. Eine feste Festsetzung durch die Landesjägerschaft unter dem Höchstbetrag ist nicht geprüft.

## Befunde

* **Für zu bestellende Organe gehört der Kurs nur dann zum Geltungsbereich, wenn die Prüfung mehr als fünf Jahre zurückliegt (`stmkjagdkursv_geltungsbereich_grenze`); für bestellte Organe ist es bei jüngerer Prüfung offen (§ 1 Abs 2).** Der Grenzwert
  ist derselbe wie in § 34 Abs 5 des Jagdgesetzes (`kurs_grenze` im Modul `StmkJagdG/Jagdschutz`).
* **Die Mindestdauer ist vier Stunden (`stmkjagdkursv_dauer_grenze`).**

## Nicht modelliert

* § 1 Abs 1 (Gegenstand der Verordnung): Überschrift und Aufzählung.
* § 2 Abs 1 (Anmeldung bei den Bezirksjägermeistern, Vorlage einer Kopie des Dienstausweises oder Zeugnisses): Verfahrensangaben; die
  Kurstermine stehen nicht im Text.
* § 2 Abs 2 (Kursunterlagen der Landesjägerschaft) und § 4 (Inhalte, Pflichtinhalte und weitere Themen): **Katalog** im Sinne
  des Regelungsgehalts (was zu vermitteln ist). Die Themen „können“ angeboten werden: keine Pflicht.
* § 3 Abs 1 (Bestellung der Vortragenden, formlos) und § 5 (Kursbestätigung; Angaben): keine Rechtsfolge, die man rechnen könnte.
* § 6a (2020 bis 2021): nicht in Kraft.

## Nebenvorschriften (nicht gelesen)

* Steiermärkisches Jagdgesetz 1986 (20000850): die Grundlage der Verordnung (§ 34 Abs 10). Die Bestellungsregeln der §§ 34 und 35
  sind im Modul `StmkJagdG/Jagdschutz` modelliert, § 34 Abs 10 selbst nur als Grundlage.
* Aufsichtsjägerprüfungsverordnung (20000926): regelt die Prüfung, deren Alter § 1 Abs 2 dieser Verordnung bestimmt. Nicht gelesen.

## Fragen: siehe `AustrianLawLean/Fragen/AufsichtsorganeKurse.lean`.
-/

namespace AustrianLawLean.StmkJagdKursV.Kurs

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

-- Modultabelle: § 1 Abs 2, § 3 Abs 2, § 6 Steiermark Weiterbildungskurse Jagdaufsichtsorgane (Gesetzesnummer 20001256) | `stmkjagdkursv_geltungsbereich_grenze`, `stmkjagdkursv_dauer_grenze`

/-- Inkrafttreten der Verordnung (§ 7): der Tag nach der Kundmachung, der 7. Juli 2015.
    @key 20001256/p7 -/
def inkraft : Datum := ⟨2015, 7, 7⟩

/-- § 1 Abs 2: Ein bestelltes oder zu bestellendes Jagdaufsichtsorgan gilt als Jagdaufsichtsorgan „im Sinne dieser Verordnung“,
    wenn seine steirische Aufsichtsjägerprüfung (oder Ersatzprüfung) am Tag der beabsichtigten Bestellung länger als fünf Jahre
    zurückliegt. Nach dem Satzbau bezieht sich ‚deren … länger als 5 Jahre‘ auf zu bestellende Organe (Lesart); für bereits bestellte
    Organe ist die Bezugnahme offen. Ist die Prüfung älter als fünf Jahre, gilt die Verordnung in beiden Lesarten (`ja`). Ist sie
    jünger oder genau fünf Jahre alt, gilt sie für zu bestellende Organe nicht (`nein`), für bestellte offen (`offen`).
    Eingaben: ob bestellt, Tag der Prüfung, Tag der beabsichtigten Bestellung. `none`, wenn die Verordnung an dem Tag noch nicht gilt.
    @key 20001256/p1/abs2 -/
def imSinneDerVerordnung (bestellt : Bool) (pruefung bestellung : Datum) : Option Wertung :=
  if Datum.lt bestellung inkraft then none
  else if Datum.lt (Datum.plusJahre pruefung 5) bestellung then some ja
  else if bestellt then some offen
  else some nein

/-- § 3 Abs 2: Die Dauer des Weiterbildungskurses darf vier Stunden nicht unterschreiten (240 Minuten; Module nennt der Text hier nicht).
    @key 20001256/p3/abs2 -/
def dauerZulaessig (minuten : Nat) : Bool := decide (240 ≤ minuten)

/-- § 6: Höchstbetrag des Kostenbeitrags einschließlich der Kursunterlagen: 80 Euro (8 000 Cent). Vor dem Inkrafttreten: `none`.
    @key 20001256/p6 -/
def hoechstbetragCent (tag : Datum) : Option Nat :=
  if Datum.lt tag inkraft then none else some 8000

/-- Der Kostenbeitrag übersteigt den Höchstbetrag nicht (§ 6).
    @key 20001256/p6 -/
def kostenbeitragZulaessig (tag : Datum) (betragCent : Nat) : Option Bool :=
  (hoechstbetragCent tag).map (fun h => decide (betragCent ≤ h))

/-- § 2 Abs 3: „vor Beginn des Kurses den Kursbeitrag zu entrichten“. Zahlung am Kurstag vor Beginn gilt als rechtzeitig (Lesart:
    die Uhrzeit ist nicht erfasst). Den Identitätsnachweis im selben Satz modelliert die Funktion nicht.
    @key 20001256/p2/abs3
    @nicht-modelliert 20001256/p1/abs1: Gegenstand der Verordnung, Aufzählung.
    @nicht-modelliert 20001256/p2/abs1: Anmeldung bei den Bezirksjägermeistern und Vorlage von Dienstausweis oder Zeugnis, Verfahrensangaben.
    @nicht-modelliert 20001256/p2/abs2: Kursunterlagen der Landesjägerschaft.
    @nicht-modelliert 20001256/p3/abs1: Bestellung der Vortragenden, formlos.
    @nicht-modelliert 20001256/p4: Inhalte des Kurses; die Pflichtinhalte sind Katalog, die weiteren Themen „können“ angeboten werden.
    @nicht-modelliert 20001256/p5: Angaben der Kursteilnahmebestätigung, ohne Rechtsfolge.
    @nicht-modelliert 20001256/p7a: Übergangsregeln (§ 7a Abs 1 und 2 zu § 6a, nicht in Kraft). -/
def zahlungRechtzeitig (bezahltAm : Option Datum) (kursbeginn : Datum) : Bool :=
  match bezahltAm with
  | none => false
  | some b => Datum.le b kursbeginn

/-- Der Tag des fünften Jahrestags genügt (die Prüfung liegt noch nicht länger zurück), am Tag danach ist die Verordnung anzuwenden. -/
theorem stmkjagdkursv_geltungsbereich_grenze :
    imSinneDerVerordnung false ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = some nein ∧
    imSinneDerVerordnung false ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some ja ∧
    imSinneDerVerordnung true ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = some offen ∧
    imSinneDerVerordnung true ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some ja ∧
    imSinneDerVerordnung false ⟨2021, 3, 1⟩ ⟨2015, 7, 6⟩ = none := by
  decide +kernel

/-- Ausgewiesen (entfaltet `dauerZulaessig`): 239 Minuten sind zu kurz, 240 genügen. -/
theorem stmkjagdkursv_dauer_grenze : dauerZulaessig 239 = false ∧ dauerZulaessig 240 = true := by
  decide +kernel

/-- Für zu bestellende Organe gehört der Kurs genau dann zum Geltungsbereich, wenn die Prüfung länger als fünf Jahre zurückliegt
(Bestellung ab dem Inkrafttreten). -/
theorem stmkjagd_zu_bestellen_gdw (pruefung bestellung : Datum) (h : Datum.lt bestellung inkraft = false) :
    imSinneDerVerordnung false pruefung bestellung = some ja ↔ Datum.lt (Datum.plusJahre pruefung 5) bestellung = true := by
  unfold imSinneDerVerordnung
  cases hc : Datum.lt (Datum.plusJahre pruefung 5) bestellung <;> simp [h]

example : imSinneDerVerordnung false ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some ja :=
  (stmkjagd_zu_bestellen_gdw _ _ (by decide)).2 (by decide)

/-- Beispiel zum Höchstbetrag: 80 Euro sind zulässig, 80,01 Euro nicht; vor dem Inkrafttreten gibt es keinen Höchstbetrag. -/
theorem stmkjagdkursv_kostenbeitrag_beispiele :
    kostenbeitragZulaessig ⟨2026, 1, 1⟩ 8000 = some true ∧
    kostenbeitragZulaessig ⟨2026, 1, 1⟩ 8001 = some false ∧
    hoechstbetragCent ⟨2015, 7, 6⟩ = none := by
  decide +kernel

/-- Zahlung vor Beginn: am Tag des Kursbeginns zulässig, am Tag danach nicht. -/
theorem stmkjagdkursv_zahlung_beispiele :
    zahlungRechtzeitig (some ⟨2026, 2, 10⟩) ⟨2026, 2, 10⟩ = true ∧
    zahlungRechtzeitig (some ⟨2026, 2, 11⟩) ⟨2026, 2, 10⟩ = false ∧
    zahlungRechtzeitig none ⟨2026, 2, 10⟩ = false := by
  decide +kernel

end AustrianLawLean.StmkJagdKursV.Kurs
