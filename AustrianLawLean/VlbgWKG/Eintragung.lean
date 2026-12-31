import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Wählerkartei-Gesetz: Aufnahme (§§ 3, 4), Änderung, Berichtigung und Stellungnahme (§§ 4 Abs 5, 10)

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026 (Gesetzesnummer 20000077). Dokumentnummern: § 3 (`LVB40037721`, seit
3. April 2019), § 4 (`LVB40001119`, seit 14. Mai 2014), § 10 (`LVB40001125`, seit 14. Mai 2014). Der Wortlaut ist nicht gegen frühere
Fassungen verglichen (die RIS-Liste nennt sie, ihr Text ist nicht gelesen); die Modelle gelten nur für die Fassung am 31. Dezember 2026,
ein Stichtag für frühere Fassungen fehlt.

Aufnahme: § 3 Abs 1 verlangt im Einleitungssatz die Vollendung des 14. Lebensjahres vor dem 1. Jänner des laufenden Jahres (er spricht
von ‚nachstehenden Personen‘), in lit a und b, dass die Person nicht vom Wahlrecht ausgeschlossen ist. § 3 Abs 2 (ehemalige
Landesbürger) wiederholt beides nicht. Ob es auch dort gilt, ist offen: Sind Alter und Wahlrecht erfüllt, spielt das keine Rolle;
sonst antwortet `ehemaligeAufnahme` `offen`. Das Jahr ist das des Stichtags.
Die Begriffe „Landesbürger“ und „Hauptwohnsitz“ kommen im Gesetz vor, werden aber hier nicht bestimmt: Sie sind Eingaben.
Unter „Landesbürger“ verstehen wir österreichische Staatsbürger mit Hauptwohnsitz im Land (Lesart).

Fristen: § 13 Abs 1 erklärt die Fristberechnung nach dem AVG 1991 für anwendbar; die Entscheidung über den Berichtigungsantrag
(§ 10 Abs 2) ist daher nach § 33 Abs 2 AVG verschoben, wenn das rechnerische Ende auf einen freien Tag fällt. Das Gesetz nennt für
die Frist keine Rechtsfolge; ob sie eine bloße Ordnungsfrist ist, ist eine Lesart. Deshalb antwortet `bescheidRechtzeitig` nur,
ob der Bescheid innerhalb der Frist ergangen ist. Die Zählweise der Monatsfrist (Monatsende, wo der Monat kürzer ist) ist eine Annahme.

## Geltungsbeginn

Die RIS-Liste führt das Gesetz seit 25. Juni 1999; die modellierten Bestimmungen in der Fassung seit: § 3 Abs 1 und 2 seit 3. April 2019
(LGBl. Nr. 25/2019), § 4 und § 10 seit 14. Mai 2014, § 13 seit 1. Jänner 2014. § 16 Abs 1 (Wahlrechtsausschluss am 1. Oktober 2011, Prüfung
anhand des Strafregisters) ist Übergangsrecht und nicht modelliert; § 16 Abs 2 und 3 und § 17 betreffen Novellen 2014, 2019 und 2022.
Frühere Fassungen sind nicht gelesen. Die Funktionen prüfen den Stichtag (`inFassung`): vor dem Tag, an dem die modellierte Fassung gilt, antworten sie `offen`.

Keine Beschwerde: § 10 Abs 4 schließt eine Beschwerde an das Landesverwaltungsgericht gegen den Bescheid aus. Das ist
im Gegensatz zu § 7 des Burgenländischen Gesetzes (`BgldWEG/Eintragung.lean`) der Wortlaut und wird ausgewiesen.

Nicht modelliert: § 1 (Zweck), § 2 (Form der Wählerkartei), § 3 Abs 3 bis 5 (Festnahme: der letzte Hauptwohnsitz gilt als Hauptwohnsitz, als Eingabe
einzusetzen; Melderegister-Abgleich), § 4 Abs 1 bis 4
(Antragsform, Verständigung, Pflicht zur Mitteilung, amtswegige Wahlkarte), § 5 (Änderungen nur auf Antrag oder Berichtigung),
§ 6 (Wohnsitzverlegung innerhalb des Landes; Streichung durch den Zentralen Wählerregister; Abs 2: die Eintragung bleibt bei
Festnahme, im Feld `hauptwohnsitz` einzusetzen), § 7 (Erfassung durch Verordnung: Anordnung
und Häufigkeit), § 8 (Einsicht, Datenweitergabe an Parteien), § 9 (Berichtigungsantrag: Form, Begründung), die Verständigung binnen zwei Wochen nach § 10 Abs 1 und § 11 Abs 2
(Ordnungsvorschriften ohne Rechtsfolge; die Stellungnahmefrist des § 10 Abs 1 rechnet `stellungnahmeRechtzeitig`), § 11 Abs 1 (amtswegige Änderungen), § 12 (Behörden),
§ 14 (Abgabenfreiheit), § 15 (Strafrahmen 700 Euro), § 16 (Übergang: Wahlrechtsausschluss am 1. Oktober 2011, Prüfung anhand des
Strafregisters), § 17 (Inkrafttreten 2022). Die Wahlrechtsausschlüsse nach dem Landtagswahlgesetz (§ 20) und dem Gemeindewahlgesetz
(§ 8) sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VlbgWKG

open AustrianLawLean.Grundlagen

/-- Eingaben zu einer Person am Stichtag. Tatsachen sind Pflichtfelder ohne Voreinstellung. -/
structure Person where
  /-- Geburtsdatum (§ 3 Abs 1: Alter). -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (Grundlage des Begriffs Landesbürger). -/
  oesterreich : Bool
  /-- Angehöriger eines anderen EU-Mitgliedstaats (§ 3 Abs 1 lit b, Unionsbürger). -/
  unionsbuerger : Bool
  /-- Hauptwohnsitz in der Gemeinde (§ 3 Abs 1 lit a und b). -/
  hauptwohnsitz : Bool
  /-- Nicht vom Wahlrecht ausgeschlossen: nach § 20 LTWG (Landesbürger) bzw. § 8 GemWG (Unionsbürger); nicht modelliert. -/
  wahlrecht : Grundlagen.Wertung.Wertung

/-- Vollendung des 14. Lebensjahres vor dem 1. Jänner des Jahres `jahr` (§ 3 Abs 1 Einleitung). Die Lesarten der Vollendung
    (`Grundlagen/Vollendung`) sind verbunden: bei einer Geburt am 1. Jänner ist das Ergebnis `offen`. -/
def vierzehnVorJahr (geburt : Datum) (jahr : Nat) : Grundlagen.Wertung.Wertung :=
  Vollendung.einig (fun l => Datum.lt (Vollendung.tag l geburt 14) ⟨jahr, 1, 1⟩)

/-- Eine Regel gilt in der modellierten Fassung erst ab dem Tag `gilt`. Liegt der Stichtag davor, ist die Antwort `offen`:
    die frühere Fassung ist nicht gelesen (ihre Unterschiede, etwa beim Alter oder bei den Rechtsmitteln, sind im RIS sichtbar). -/
def inFassung (gilt stichtag : Datum) (w : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  if Datum.lt stichtag gilt then .offen else w

/-- § 3 Abs 1 lit a: Aufnahme eines Landesbürgers mit Hauptwohnsitz in der Gemeinde. Jahr des Stichtags. -/
def landesbuergerAufnahme (p : Person) (stichtag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2019, 4, 3⟩ stichtag
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.oesterreich)
      (Grundlagen.Wertung.Wertung.und (vierzehnVorJahr p.geburt stichtag.jahr)
        (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.hauptwohnsitz) p.wahlrecht)))

/-- § 3 Abs 1 lit b: Aufnahme eines ausländischen Unionsbürgers mit Hauptwohnsitz in der Gemeinde. Jahr des Stichtags. -/
def unionsbuergerAufnahme (p : Person) (stichtag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2019, 4, 3⟩ stichtag
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.unionsbuerger)
      (Grundlagen.Wertung.Wertung.und (vierzehnVorJahr p.geburt stichtag.jahr)
        (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.hauptwohnsitz) p.wahlrecht)))

/-- Höchstens zehn Jahre seit der Verlegung des Hauptwohnsitzes ins Ausland (§ 3 Abs 2 lit b, § 4 Abs 5 lit c).
    Lesart: Am zehnten Jahrestag selbst liegt die Verlegung noch „nicht mehr als zehn Jahre“ zurück. -/
def hoechstensZehnJahre (verlegung stichtag : Datum) : Bool :=
  Datum.le stichtag (Datum.plusJahre verlegung 10)

/-- § 3 Abs 2 und § 4 Abs 1: Aufnahme eines ehemaligen Landesbürgers auf Antrag. Voraussetzungen: Staatsbürger, unmittelbar vor der
    Verlegung Landesbürger (`warLandesbuerger`), Hauptwohnsitz im Ausland nach wie vor (`auslandHauptwohnsitz`), Verlegung nicht
    länger als zehn Jahre her (§ 3 Abs 2 lit b) und der Antrag. Alter und Wahlrecht nennt nur § 3 Abs 1: Sind beide erfüllt, stört
    das nicht; sonst ist die Antwort `offen`, nicht `nein`. -/
def ehemaligeAufnahme (p : Person) (warLandesbuerger auslandHauptwohnsitz antrag : Bool) (verlegung stichtag : Datum) :
    Grundlagen.Wertung.Wertung :=
  let abs1 := Grundlagen.Wertung.Wertung.und p.wahlrecht (vierzehnVorJahr p.geburt stichtag.jahr)
  inFassung ⟨2019, 4, 3⟩ stichtag
    (Grundlagen.Wertung.Wertung.und
      (Grundlagen.Wertung.Wertung.ofBool
        (p.oesterreich && warLandesbuerger && auslandHauptwohnsitz && antrag && hoechstensZehnJahre verlegung stichtag))
      (if abs1 = .ja then .ja else .offen))

/-- § 4 Abs 5: Streichung eines ehemaligen Landesbürgers aus der Wählerkartei. Die drei Fälle (lit a Antrag, lit b Hauptwohnsitz
    in Österreich, lit c mehr als zehn Jahre seit der Verlegung) sind Fälle des Wortes „wenn“. Liegt keiner vor, sagt das Gesetz nichts
    ausdrücklich: deshalb `offen` und nicht `nein`. -/
def ehemaligeStreichung (antragStreich hauptwohnsitzOesterreich : Bool) (verlegung stichtag : Datum) :
    Grundlagen.Wertung.Wertung :=
  inFassung ⟨2014, 5, 14⟩ stichtag
    (if antragStreich || hauptwohnsitzOesterreich || !hoechstensZehnJahre verlegung stichtag then .ja else .offen)

/-- COVID-19-Fristen (22. März bis 30. April 2020): Die Hemmung verlängert eine Frist nur. Ein `nein` nach einer Frist, die diesen
    Zeitraum berührt, wird deshalb `offen`; ein `ja` bleibt. Die Hemmung ist nicht im Modell gerechnet. -/
def fruehjahr2020Offen (beginn ende : Datum) (w : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  match w with
  | .nein => if Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen else .nein
  | w => w

/-- § 10 Abs 2 Satz 1: Die Gemeindewahlbehörde entscheidet über den Berichtigungsantrag innerhalb von drei Monaten mit Bescheid.
    Das rechnerische Ende ist drei Monate nach dem Einlangen (Annahme: Monatsende), verschoben nach § 33 Abs 2 AVG (§ 13 Abs 1).
    Antwort: `ja`, wenn der Bescheid am Tag `tag` oder davor ergeht.

    @key 20000077/p10/abs2/satz1
    @nicht-modelliert 20000077/p10/abs2/satz2: Zurückweisungsgründe, Tatsachenfragen.
    @nicht-modelliert 20000077/p10/abs2/satz3: Entscheidung in der Sache, keine Frist.
    @nicht-modelliert 20000077/p10/abs2/satz4: Ausfertigung und Zustellung.
    @nicht-modelliert 20000077/p10/abs3: Richtigstellung durch die Gemeinde, keine Frist. -/
def bescheidRechtzeitig (einlangen tag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2014, 5, 14⟩ einlangen
    (let ende := Fristende.fristendeAvg33 (Datum.plusMonate einlangen 3)
     if Datum.le tag ende then .ja else fruehjahr2020Offen einlangen ende .nein)

/-- § 10 Abs 1: Die Person, gegen deren Aufnahme ein Berichtigungsantrag gestellt wurde, kann innerhalb von zwei Wochen nach der
    Verständigung Stellung nehmen. Das Ende rechnet sich nach dem AVG (§ 13 Abs 1): ein freier Tag verschiebt es. Eine Folge
    des Ablaufs nennt das Gesetz nicht.

    @key 20000077/p10/abs1 -/
def stellungnahmeRechtzeitig (verstaendigung tag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2014, 5, 14⟩ verstaendigung
    (let ende := Fristende.fristendeAvg33 (Datum.plusTage verstaendigung 14)
     if Datum.le tag ende then .ja else fruehjahr2020Offen verstaendigung ende .nein)

/-- Verständigung am 12. September 2026: die zwei Wochen enden am Samstag, 26. September; am Montag noch rechtzeitig. -/
theorem stellungnahme_frist :
    stellungnahmeRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 28⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 29⟩ = .nein ∧
    stellungnahmeRechtzeitig ⟨2014, 5, 13⟩ ⟨2014, 5, 20⟩ = .offen ∧ stellungnahmeRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 4⟩ = .offen := by
  decide +kernel

/-- Die zwei Wochen enden am Dienstag, 16. März 2027; die Fassung gilt ab 14. Mai 2014. -/
theorem stellungnahme_grenze :
    stellungnahmeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    stellungnahmeRechtzeitig ⟨2014, 5, 14⟩ ⟨2014, 5, 20⟩ = .ja := by decide +kernel

/-- § 10 Abs 4: Gegen einen Bescheid nach § 10 Abs 2 ist eine Beschwerde an das Landesverwaltungsgericht nicht zulässig.
    Ausgewiesen: der Wortlaut selbst, keine Rechtsfrage.

    @key 20000077/p10/abs4 -/
def beschwerdeZulaessig : Grundlagen.Wertung.Wertung := .nein

/-! ## Beispiele und Sätze -/

/-- Muster: eine österreichische Staatsbürgerin mit Hauptwohnsitz, Geburt am 3. Mai 1990, alle Voraussetzungen erfüllt. -/
def musterLandesbuerger : Person :=
  { geburt := ⟨1990, 5, 3⟩, oesterreich := true, unionsbuerger := false, hauptwohnsitz := true, wahlrecht := .ja }

/-- Muster: eine Person, die am 1. Jänner 2000 geboren ist. -/
def musterNeujahr : Person := { musterLandesbuerger with geburt := ⟨2000, 1, 1⟩ }

/-- Nicht-Leerheit: eine Landesbürgerin mit Hauptwohnsitz wird aufgenommen (`ja`). -/
theorem landesbuerger_nicht_leer : landesbuergerAufnahme musterLandesbuerger ⟨2026, 3, 1⟩ = .ja := by decide +kernel

/-- Nicht-Leerheit: ohne Hauptwohnsitz in der Gemeinde keine Aufnahme (`nein`). -/
theorem landesbuerger_ohne_hauptwohnsitz : landesbuergerAufnahme { musterLandesbuerger with hauptwohnsitz := false } ⟨2026, 3, 1⟩ = .nein := by
  decide +kernel

/-- Der Hauptwohnsitz eines Unionsbürgers reicht allein nicht: ohne das Wahlrecht ist keine Aufnahme, ausgeschlossen (`nein`). -/
theorem unionsbuerger_ausgeschlossen :
    unionsbuergerAufnahme { musterLandesbuerger with oesterreich := false, unionsbuerger := true, wahlrecht := .nein } ⟨2026, 3, 1⟩ = .nein := by
  decide +kernel

/-- Grenze der Altersregel bei einer Geburt am 1. Jänner: Im Jahr 2014 ist die Vollendung am 31. Dezember 2013 (eine Lesart) oder
    am 1. Jänner 2014 (die andere): `offen`. -/
theorem vlbg_vierzehn_neujahr_offen : vierzehnVorJahr ⟨2000, 1, 1⟩ 2014 = .offen := by decide +kernel

/-- Vor dem 3. April 2019 ist die Fassung von § 3 nicht gelesen (die Aufnahme dort: `offen`). -/
theorem vlbg_vor_fassung_offen : landesbuergerAufnahme musterLandesbuerger ⟨2015, 3, 1⟩ = .offen := by decide +kernel

/-- Zehn Jahre seit der Verlegung (1. März 2016) am 1. März 2026: noch im Rahmen, eine Aufnahme auf Antrag ist `ja`. -/
theorem ehemalige_zehnter_jahrestag_ja :
    ehemaligeAufnahme musterLandesbuerger true true true ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide +kernel

/-- Am 2. März 2026, einen Tag nach dem zehnten Jahrestag: `nein`. -/
theorem ehemalige_nach_zehn_jahren_nein :
    ehemaligeAufnahme musterLandesbuerger true true true ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = .nein := by decide +kernel

/-- Offene Lesart: Eine ehemalige Landesbürgerin, die vom Wahlrecht ausgeschlossen ist, bekommt weder `ja` noch `nein`. -/
theorem ehemalige_ausgeschlossen_offen :
    ehemaligeAufnahme { musterLandesbuerger with wahlrecht := .nein } true true true ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen := by
  decide +kernel

/-- Streichung nach § 4 Abs 5 lit c erst einen Tag nach dem zehnten Jahrestag (`ja`); am Jahrestag selbst ohne weiteren Grund `offen`. -/
theorem ehemalige_streichung_grenze :
    ehemaligeStreichung false false ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = .ja ∧
    ehemaligeStreichung false false ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen := by
  decide +kernel

/-- Der Bescheid über einen Antrag, der am 30. Mai 2026 einlangt, ist am Sonntag 30. August 2026 fällig; die Frist endet (§ 33 Abs 2 AVG)
    am Montag 31. August 2026. Ergeht er am 31. August, ist er rechtzeitig (`ja`); am 1. September verspätet (`nein`). -/
theorem bescheid_sonntag_verschoben :
    bescheidRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 8, 31⟩ = .ja ∧ bescheidRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 9, 1⟩ = .nein := by
  decide +kernel

/-- Ausgewiesen: keine Beschwerde gegen den Bescheid (§ 10 Abs 4). -/
theorem beschwerde_ausgeschlossen : beschwerdeZulaessig = .nein := rfl

end AustrianLawLean.VlbgWKG
