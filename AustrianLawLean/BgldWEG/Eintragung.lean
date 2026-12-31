import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Wählerevidenz-Gesetz: Eintragung (§§ 2, 3) und Berichtigung (§§ 6, 7)

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026 (Gesetzesnummer 10000426). Dokumentnummern: § 2 (`LBG40021395`),
§ 3 (`LBG40021396`), § 6 (`LBG40028403`, Fassung seit 1. September 2025; geändert nur Abs 3), § 7 (`LBG40016009`, seit 1. Jänner 2014). Der Wortlaut ist
nicht vollständig gegen frühere Fassungen verglichen; die Funktionen antworten vor dem Geltungsbeginn der modellierten Regel `offen`.

Eintragung in die Landes-Wählerevidenz (§ 2 Abs 1) und die Gemeinde-Wählerevidenz (§ 3 Abs 1) als Ja-Nein-Antwort auf
die Voraussetzungen des jeweiligen Absatzes. Unionsbürger: § 3 Abs 1 zweiter Satz, mit der Lesart, dass die Altersregel
und das Gemeinderatswahlrecht auch für sie gelten (der Text nennt Z 2 und Z 3 nicht ausdrücklich für Unionsbürger).

Fristen: Die Entscheidung über den Berichtigungsantrag (§ 6 Abs 5), die Beschwerde und die Stellungnahme der Gegenseite (§ 7 Abs 1) sind Fristen nach dem
Landesgesetz. Das Gesetz verweist für die Fristberechnung nicht auf das AVG (anders als das Vorarlberger Gesetz, § 13).
Für die Beschwerde gilt es trotzdem: § 17 VwGVG macht die §§ 32 und 33 AVG auf das Verfahren über Bescheidbeschwerden anwendbar
(VwGH Fr 2025/20/0024, siehe `VwGVG.Beschwerde`); ein Ende am Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag. Ob das auch für
die Entscheidungsfrist der Gemeindewahlbehörde gilt, ist eine offene Lesart: Zwischen dem rechnerischen Ende und dem
verschobenen Tag bleibt sie `offen`. Die Zählweise der Monatsfrist ist eine Annahme: gezählt wird ab dem Einlangen bzw. der Zustellung, bei kürzeren Monaten am Monatsende.

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 1996 in Kraft (§ 15 Abs 1). Die RIS-Liste führt die modellierten Bestimmungen in der Fassung seit:
§ 2 und § 3 Abs 1 seit 23. Oktober 2019 (LGBl. Nr. 68/2019, § 15 Abs 5), § 6 Abs 5 und § 7 Abs 1 seit 1. Jänner 2014 (§ 15 Abs 3,
LGBl. Nr. 1/2014; die Novelle LGBl. Nr. 58/2025 betraf nur § 6 Abs 3). Gelesen sind einzelne frühere Fassungen (§ 2 von 2005 mit 18 Jahren; § 7 von 2013 mit Berufung; § 6 von 2020 teilweise). Die Funktionen
prüfen den Stichtag (`inFassung`): vor dem Tag, an dem die modellierte Fassung gilt, antworten sie `offen`. Übergangsrecht (§ 16: Übernahme der lokalen Evidenzen in das
Zentrale Wählerregister bis 1. März 2020) betrifft nur Altbestände und ist nicht modelliert.

Nicht modelliert: § 1 (Zweck, Verweise), § 2 Abs 3 bis 7 und § 3 Abs 2 bis 6 (Mehrfachwohnsitze, Streichung, Verständigung,
amtswegige Wahlkarten und Hinweispflichten; jeweils eigene Voraussetzungen oder reine Organisation), § 4 (Führung, Wahlsprengel; Abs 4 Präsenz- und Zivildienst: der Wohnsitz vor der Einberufung ist als Eingabe einzusetzen),
§ 5 (Einsicht, Weitergabe an Parteien), § 6 Abs 1 bis 4 und 6 (Form und Verständigung), § 7a (Datenschutz), § 8 (Amtswegige
Änderungen und Wahlkarten), § 9 und § 9a (Behörden, Auskunft der Landesregierung), § 10 (Strafen, Obergrenzen bis 440 und 25 000
Euro), § 11 (Abgabenfreiheit), § 13 (Zuständigkeit), § 14 (Umsetzungshinweis), § 15 und § 16 (Inkrafttreten, Übergang 2019/2020).
Die Wahlrechtsausschlüsse nach der Landtagswahlordnung 1995 und der Gemeindewahlordnung 1992 sind Eingaben. Die Fiktion des § 3 Abs 5 (Festnahme: der bisherige Wohnsitz bleibt) und des § 2 Abs 7 ist im Wohnsitz-Feld einzusetzen, nicht im Modell gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldWEG

open AustrianLawLean.Grundlagen


/-- Die Staatsangehörigkeit, die § 3 Abs 1 für Unionsbürger unterscheidet: Der Wohnsitz nach § 17 Abs 1 GemWO genügt, der nach
    § 17 Abs 2 GemWO nur mit Antrag (`abs2`, § 3 Abs 1 zweiter Satz). Ein Wohnsitz nach § 17 Abs 2 ohne Antrag gibt keine Eintragung. -/
inductive EUWohnsitz where
  /-- Kein Wohnsitz in der Gemeinde: keine Eintragung. -/
  | keiner
  /-- Wohnsitz nach § 17 Abs 1 GemWO: Eintragung ohne Antrag. -/
  | abs1
  /-- Wohnsitz nach § 17 Abs 2 GemWO: nur auf Antrag, `antrag` ist gestellt. -/
  | abs2 (antrag : Bool)
  deriving DecidableEq, Repr

/-- Eingaben zu einer Person. Tatsachen sind Pflichtfelder ohne Voreinstellung. Rechtsfragen aus anderen Gesetzen (Wahlrecht,
    Wohnsitz nach LTWO und GemWO) sind `Wertung`-Eingaben ohne Voreinstellung. -/
structure Person where
  /-- Geburtsdatum (§ 2 Abs 1 Z 2, § 3 Abs 1 Z 2). -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (§ 2 Abs 1 Z 1, § 3 Abs 1 Z 1). -/
  oesterreich : Bool
  /-- Angehöriger eines anderen EU-Mitgliedstaates (§ 3 Abs 1 zweiter Satz). Ein Drittstaatsangehöriger ist `false`. -/
  unionsbuerger : Bool
  /-- Nicht vom Wahlrecht zum Burgenländischen Landtag ausgeschlossen (§ 2 Abs 1 Z 3; LTWO 1995 nicht modelliert). -/
  landtagswahlrecht : Grundlagen.Wertung.Wertung
  /-- Wohnsitz in der Gemeinde nach § 24 LTWO 1995 (§ 2 Abs 1 Z 4; nicht modelliert). -/
  wohnsitzLandtag : Grundlagen.Wertung.Wertung
  /-- Nicht vom Wahlrecht zum Gemeinderat ausgeschlossen (§ 3 Abs 1 Z 3; GemWO nicht modelliert). -/
  gemeinderatswahlrecht : Grundlagen.Wertung.Wertung
  /-- Wohnsitz in der Gemeinde nach § 17 GemWO 1992 (§ 3 Abs 1 Z 4, österreichische Staatsbürger). -/
  wohnsitzGemeinde : Grundlagen.Wertung.Wertung
  /-- Eingetragen in der Bundes-Wählerevidenz dieser Gemeinde (§ 2 Abs 2: „jedenfalls einzutragen“), ohne die Auslandsösterreicher nach § 2 Abs 3 WEviG. Eingabe. -/
  inBundesWaehlerevidenz : Grundlagen.Wertung.Wertung

/-- Vollendung des 14. Lebensjahres vor dem 1. Jänner des Jahres `jahr` (§ 2 Abs 1 Z 2, § 3 Abs 1 Z 2).
    Ob die Vollendung am Geburtstag oder mit Ablauf des Vortags liegt, ist in `Grundlagen/Vollendung` als Lesart geführt:
    Stimmen beide überein, gibt es ja oder nein, sonst `offen`. Das betrifft Personen, die am 1. Jänner geboren sind. -/
def vierzehnVorJahr (geburt : Datum) (jahr : Nat) : Grundlagen.Wertung.Wertung :=
  Vollendung.einig (fun l => Datum.lt (Vollendung.tag l geburt 14) ⟨jahr, 1, 1⟩)

/-- Eine Regel gilt in der modellierten Fassung erst ab dem Tag `gilt`. Liegt der Stichtag davor, ist die Antwort `offen`:
    die frühere Fassung ist nicht gelesen (ihre Unterschiede, etwa beim Alter oder bei den Rechtsmitteln, sind im RIS sichtbar). -/
def inFassung (gilt stichtag : Datum) (w : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  if Datum.lt stichtag gilt then .offen else w

/-- § 2 Abs 1: Die Voraussetzungen für die Landes-Wählerevidenz einer Gemeinde (vier Voraussetzungen, alle nötig).
    Abs 4 (nur eine Landes-Wählerevidenz, Vorrang des Hauptwohnsitzes im Burgenland) ist nicht modelliert; `ja` bedeutet
    also nur ‚die Voraussetzungen des Abs 1 oder 2 sind erfüllt‘. Wer in der Bundes-Wählerevidenz steht (Abs 2, nur Österreicher), ist
    ‚jedenfalls‘ einzutragen: Lesart, dass es dann auf Z 2 bis 4 nicht ankommt, auch nicht auf den Wahlrechtsausschluss.
    Jahr: das Jahr der Eintragung. -/
def landesVoraussetzungen (p : Person) (eintragung : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2019, 10, 23⟩ eintragung
    (Grundlagen.Wertung.Wertung.oder
      (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.oesterreich)
        (Grundlagen.Wertung.Wertung.und (vierzehnVorJahr p.geburt eintragung.jahr)
          (Grundlagen.Wertung.Wertung.und p.landtagswahlrecht p.wohnsitzLandtag)))
      (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.oesterreich) p.inBundesWaehlerevidenz))

/-- § 3 Abs 1 erster Satz: Die Voraussetzungen für die Gemeinde-Wählerevidenz eines österreichischen Staatsbürgers
    (vier Voraussetzungen, alle nötig). Jahr: das Jahr der Eintragung. -/
def gemeindeVoraussetzungenStaatsbuerger (p : Person) (eintragung : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2019, 10, 23⟩ eintragung
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.oesterreich)
      (Grundlagen.Wertung.Wertung.und (vierzehnVorJahr p.geburt eintragung.jahr)
        (Grundlagen.Wertung.Wertung.und p.gemeinderatswahlrecht p.wohnsitzGemeinde)))

/-- § 3 Abs 1 zweiter Satz: Die Voraussetzungen für die Gemeinde-Wählerevidenz eines Unionsbürgers. Lesart: Altersregel und
    Gemeinderatswahlrecht gelten wie für österreichische Staatsbürger; an die Stelle von Staatsbürgerschaft und Z 4 tritt der
    Wohnsitz nach § 17 GemWO (`EUWohnsitz`). Nur Antrag: ohne Antrag `nein`, mit Antrag `ja` (das Wort „nur“ nennt die
    notwendige Bedingung). -/
def gemeindeVoraussetzungenUnion (p : Person) (eintragung : Datum) (w : EUWohnsitz) : Grundlagen.Wertung.Wertung :=
  let wohnsitz : Grundlagen.Wertung.Wertung :=
    match w with
    | .keiner => .nein
    | .abs1 => .ja
    | .abs2 antrag => Grundlagen.Wertung.Wertung.ofBool antrag
  inFassung ⟨2019, 10, 23⟩ eintragung
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.unionsbuerger)
      (Grundlagen.Wertung.Wertung.und (vierzehnVorJahr p.geburt eintragung.jahr)
        (Grundlagen.Wertung.Wertung.und p.gemeinderatswahlrecht wohnsitz)))

/-- COVID-19-Fristen (22. März bis 30. April 2020): Die Hemmung verlängert eine Frist nur. Ein `nein` nach einer Frist, die diesen
    Zeitraum berührt (Beginn bis Ende, mit der möglichen Verschiebung nach § 33 Abs 2 AVG als spätestem Ende), wird deshalb `offen`;
    ein `ja` bleibt. Die Rechtsgrundlage der Hemmung für Verwaltungsverfahren (COVID-19-VwBG) ist nicht gelesen und nicht gerechnet. -/
def fruehjahr2020Offen (beginn ende : Datum) (w : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  match w with
  | .nein => if Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen else .nein
  | w => w

/-- § 6 Abs 5 Satz 1: Die Gemeindewahlbehörde entscheidet über den Berichtigungsantrag innerhalb von drei Monaten. Der
    Monat wird ab dem Einlangen gezählt (Annahme: Monatsende, wo der Monat kürzer ist). Ob ein freier Tag das Ende verschiebt,
    regelt das Gesetz nicht; `rechtzeitig` antwortet deshalb `offen` zwischen dem rechnerischen und dem verschobenen Tag. -/
def entscheidungRechtzeitig (einlangen tag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2014, 1, 1⟩ einlangen
    (fruehjahr2020Offen einlangen (Fristende.fristendeAvg33 (Datum.plusMonate einlangen 3))
      (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen 3) tag))

/-- § 7 Abs 1: Die Beschwerde an das Landesverwaltungsgericht ist innerhalb von zwei Wochen nach der Zustellung einzubringen.
    Ein Ende an einem freien Tag rückt nach § 33 Abs 2 AVG (über § 17 VwGVG) auf den nächsten Werktag; die Zustellung selbst
    (Zustellgesetz) ist Eingabe. -/
def beschwerdeRechtzeitig (zustellung tag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2014, 1, 1⟩ zustellung
    (let ende := Fristende.fristendeAvg33 (Datum.plusTage zustellung 14)
     if Datum.le tag ende then .ja else fruehjahr2020Offen zustellung ende .nein)

/-- § 7 Abs 1 Satz 3: Nach der Verständigung von der Beschwerde kann die Gegenseite zwei Wochen lang Einsicht nehmen und
    Stellung nehmen. Ob ein freier Tag das Ende verschiebt, sagt das Gesetz nicht: zwischen dem rechnerischen und dem
    verschobenen Tag `offen`. Eine Folge des Fristablaufs nennt das Gesetz nicht. -/
def stellungnahmeRechtzeitig (verstaendigung tag : Datum) : Grundlagen.Wertung.Wertung :=
  inFassung ⟨2014, 1, 1⟩ verstaendigung
    (fruehjahr2020Offen verstaendigung (Fristende.fristendeAvg33 (Datum.plusTage verstaendigung 14))
      (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage verstaendigung 14) tag))

/-! ## Beispiele und Sätze -/

/-- Eine Entscheidung in der Frühjahrs-Hemmung (Einlangen 1. April 2020, rechnerisches Ende 1. Juli 2020): Nach dem Ende ist
    die Antwort `offen`, nicht `nein`, weil die Hemmung die Frist verlängern kann. -/
theorem entscheidung_fruehjahr2020_offen :
    fruehjahr2020Offen ⟨2020, 4, 1⟩ ⟨2020, 7, 1⟩ .nein = .offen ∧ fruehjahr2020Offen ⟨2020, 4, 1⟩ ⟨2020, 7, 1⟩ .ja = .ja := by
  decide +kernel

/-- Muster: eine österreichische Staatsbürgerin mit Wohnsitz, die alle Voraussetzungen erfüllt; Geburt am 3. Mai 1990. -/
def musterOesterreicherin : Person :=
  { geburt := ⟨1990, 5, 3⟩, oesterreich := true, unionsbuerger := false, landtagswahlrecht := .ja, wohnsitzLandtag := .ja,
    gemeinderatswahlrecht := .ja, wohnsitzGemeinde := .ja, inBundesWaehlerevidenz := .nein }

/-- Muster: eine Person, die am 1. Jänner 2000 geboren ist. Sie vollendet ihr 14. Lebensjahr am 1. Jänner 2014. -/
def musterNeujahrsgeburt : Person :=
  { musterOesterreicherin with geburt := ⟨2000, 1, 1⟩ }

/-- Muster: ein Unionsbürger mit Wohnsitz nach § 17 Abs 2 GemWO, geboren am 1. Juni 1990 (für die Gemeindewahl). -/
def musterUnionsbuerger : Person :=
  { musterOesterreicherin with geburt := ⟨1990, 6, 1⟩, oesterreich := false, unionsbuerger := true }

/-- Das Ergebnis `ja` der Landes-Voraussetzungen tritt auch ein, wenn alle Voraussetzungen erfüllt sind (Nicht-Leerheit). -/
theorem landes_nicht_leer : landesVoraussetzungen musterOesterreicherin ⟨2026, 3, 1⟩ = .ja := by decide +kernel

/-- Nicht-Leerheit: eine Person, die einen Wohnsitz nicht hat, ist nicht einzutragen (`nein`). -/
theorem landes_wohnsitz_fehlt : landesVoraussetzungen { musterOesterreicherin with wohnsitzLandtag := .nein } ⟨2026, 3, 1⟩ = .nein := by
  decide +kernel

/-- Vor dem 23. Oktober 2019 ist die Fassung nicht gelesen (dort stand noch das 18. Lebensjahr, Stand 2005): `offen`. -/
theorem vor_fassung_2019_offen : landesVoraussetzungen musterOesterreicherin ⟨2015, 3, 1⟩ = .offen := by decide +kernel

/-- Grenze der Altersregel für einen Geburtstag am 1. Jänner: Im Jahr 2014 ist die Vollendung des 14. Lebensjahres
    nach der einen Lesart am 31. Dezember 2013 (ja), nach der anderen am 1. Jänner 2014 (nein): `offen`. -/
theorem vierzehn_neujahr_offen : vierzehnVorJahr ⟨2000, 1, 1⟩ 2014 = .offen := by decide +kernel

/-- Am 2. Jänner geboren: 14 Jahre vollendet am 2. Jänner 2014, nach beiden Lesarten nicht vor dem 1. Jänner 2014. -/
theorem vierzehn_zweiter_jaenner_nein : vierzehnVorJahr ⟨2000, 1, 2⟩ 2014 = .nein := by decide +kernel

/-- Am 31. Dezember geboren: 14 Jahre vollendet am 31. Dezember 2013 (vor dem 1. Jänner 2014), nach beiden Lesarten `ja`. -/
theorem vierzehn_letzter_dezember_ja : vierzehnVorJahr ⟨1999, 12, 31⟩ 2014 = .ja := by decide +kernel

/-- Die Altersregel gilt für Unionsbürger ebenso (Lesart): ohne Antrag bei § 17 Abs 2 GemWO `nein`, mit Antrag `ja`. -/
theorem union_ohne_antrag_nein :
    gemeindeVoraussetzungenUnion musterUnionsbuerger ⟨2026, 3, 1⟩ (.abs2 false) = .nein := by decide +kernel

/-- Mit Antrag ist ein Unionsbürger mit Wohnsitz nach § 17 Abs 2 GemWO einzutragen (Nicht-Leerheit). -/
theorem union_mit_antrag_ja :
    gemeindeVoraussetzungenUnion musterUnionsbuerger ⟨2026, 3, 1⟩ (.abs2 true) = .ja := by decide +kernel

/-- Ein Unionsbürger mit Wohnsitz nach § 17 Abs 1 GemWO ist ohne Antrag einzutragen (Nicht-Leerheit). -/
theorem union_abs1_ja :
    gemeindeVoraussetzungenUnion musterUnionsbuerger ⟨2026, 3, 1⟩ .abs1 = .ja := by decide +kernel

/-- Die Entscheidung über einen Berichtigungsantrag, der am 1. September 2026 einlangt, ist bis zum 1. Dezember 2026
    rechtzeitig (drei Monate, kein freier Tag am rechnerischen Ende). Am 2. Dezember 2026 ist sie verspätet (`nein`). -/
theorem entscheidung_ende_ja : entscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = .ja := by decide +kernel

/-- Dasselbe Einlangen, eine Entscheidung am 2. Dezember 2026: verspätet (`nein`), weil das rechnerische Ende dieser
    Monatsfrist (1. Dezember 2026, ein Dienstag) kein freier Tag ist. -/
theorem entscheidung_nach_ende_nein : entscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = .nein := by decide +kernel

/-- Abs 2: Wer in der Bundes-Wählerevidenz dieser Gemeinde steht, ist einzutragen, auch ohne Wohnsitz nach § 24 LTWO (`ja`). -/
theorem landes_bundes_wohnsitz_ja :
    landesVoraussetzungen { musterOesterreicherin with wohnsitzLandtag := .nein, inBundesWaehlerevidenz := .ja } ⟨2026, 3, 1⟩ = .ja := by
  decide +kernel

/-- Ein Unionsbürger unter 14 Jahren wird nicht eingetragen (Lesart: Altersregel gilt auch für ihn). -/
theorem union_unter_vierzehn_nein :
    gemeindeVoraussetzungenUnion { musterUnionsbuerger with geburt := ⟨2015, 6, 1⟩ } ⟨2026, 3, 1⟩ .abs1 = .nein := by
  decide +kernel

/-- Vor dem 1. Jänner 2014 ist die Fassung von § 6 Abs 5 nicht gelesen: für ein Einlangen davor `offen`. -/
theorem entscheidung_vor_2014_offen : entscheidungRechtzeitig ⟨2013, 6, 1⟩ ⟨2013, 8, 1⟩ = .offen := by decide +kernel

/-- Freier Tag am Ende: Zustellung am 12. September 2026, zwei Wochen enden am Samstag, 26. September. Am Montag, 28. September,
    ist die Beschwerde noch rechtzeitig (§ 33 Abs 2 AVG); am 29. September ist sie verspätet. -/
theorem beschwerde_samstag_verschoben :
    beschwerdeRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 28⟩ = .ja ∧ beschwerdeRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 29⟩ = .nein := by
  decide +kernel

/-- Bei der Entscheidung der Gemeindewahlbehörde bleibt derselbe Fall offen: Einlangen am 26. Juni 2026, rechnerisches Ende am
    Samstag, 26. September; am Montag, 28. September, `offen`, am 29. September `nein`. -/
theorem entscheidung_samstag_offen :
    entscheidungRechtzeitig ⟨2026, 6, 26⟩ ⟨2026, 9, 28⟩ = .offen ∧ entscheidungRechtzeitig ⟨2026, 6, 26⟩ ⟨2026, 9, 29⟩ = .nein := by
  decide +kernel

/-- Der Wahlrechtsausschluss hindert die Eintragung nach Abs 2 nicht (Lesart, ‚jedenfalls‘). -/
theorem landes_bundes_trotz_ausschluss :
    landesVoraussetzungen { musterOesterreicherin with landtagswahlrecht := .nein, inBundesWaehlerevidenz := .ja } ⟨2026, 3, 1⟩ = .ja := by
  decide +kernel

/-- Beschwerde: zwei Wochen nach der Zustellung am 1. September 2026 (Dienstag) endet die Frist am 15. September 2026. -/
theorem beschwerde_ende_ja : beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = .ja := by decide +kernel

/-- Gegenseite: Verständigung am 1. September 2026 (Dienstag), bis 15. September `ja`, am 16. `nein`; fällt das Ende auf
    einen Samstag (Verständigung am 12. September), ist der Montag danach `offen`. -/
theorem stellungnahme_frist :
    stellungnahmeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = .nein ∧
    stellungnahmeRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 28⟩ = .offen ∧ stellungnahmeRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 29⟩ = .nein ∧
    stellungnahmeRechtzeitig ⟨2013, 6, 1⟩ ⟨2013, 6, 5⟩ = .offen := by
  decide +kernel

/-- Die Fassung gilt ab 1. Jänner 2014. Endete die Frist am 20. März 2020, blieb die Hemmung ab 22. März ohne Wirkung
    (`nein`); reichte sie in die Hemmung, ist ein verspäteter Tag `offen`. -/
theorem stellungnahme_grenze :
    stellungnahmeRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 10⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 10⟩ = .offen ∧
    stellungnahmeRechtzeitig ⟨2020, 3, 6⟩ ⟨2020, 4, 1⟩ = .nein ∧ stellungnahmeRechtzeitig ⟨2020, 3, 7⟩ ⟨2020, 4, 1⟩ = .offen := by
  decide +kernel

/-- Am 16. September 2026 ist die Beschwerde verspätet (`nein`). -/
theorem beschwerde_nach_ende_nein : beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.BgldWEG
