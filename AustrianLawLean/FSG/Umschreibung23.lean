import AustrianLawLean.FSG.AuslaendischerFuehrerschein23
import AustrianLawLean.FSG.Klassen

/-!
# Den ausländischen Führerschein umschreiben (§ 23 Abs 3 bis 4 FSG, § 9 FSG-DV)

Aus einem Nicht-EWR-Staat: Umschreibung auf Antrag, mit Nachweis, Wohnsitz, Verkehrszuverlässigkeit, Gesundheit und entweder Fahrprüfung oder gleichwertigem Staat. Bis dahin gilt die Frist aus `FSG/AuslaendischerFuehrerschein23`.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 23 FSG (`NOR40277411`), Gesetzesnummer `10012723`. Gerechnet ab dem 1. September 2023; das
Mindestalter gilt ab dem 1. September 2026 nach Klasse, davor 18 Jahre (Vorfassung `NOR40277348`). Die Liste des § 9 FSG-DV wird ab dem 1. März 2025 gerechnet (ältester gelesener Stand dieser Liste).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 9 FSG-DV (`NOR40268439`), Gesetzesnummer `10012724`.

§ 23 Abs 3 FSG (Anfang): „Dem Besitzer einer in einem Nicht-EWR-Staat oder sonstigem Gebiet erteilten Lenkberechtigung ist ab Vollendung des Mindestalters, zu dem die jeweilige Klasse gemäß § 6 Abs. 1 frühestmöglich
erteilt werden kann, auf Antrag eine Lenkberechtigung im gleichen Berechtigungsumfang zu erteilen, wenn:“

§ 23 Abs 3a FSG (Satz 1): „Wird in einem Verfahren gemäß Abs. 3 ein Nicht-EWR-Führerschein vorgelegt, dessen Frist bereits abgelaufen ist, so hat der Antragsteller eine praktische Fahrprüfung abzulegen, es sei denn,
der Antragsteller kann nachweisen, dass die Lenkberechtigung trotz Ablauf der Frist im Führerschein nach wie vor gültig ist.“

§ 23 Abs 3c FSG (Satz 3): „Diese Bestätigung berechtigt zum Lenken von Kraftfahrzeugen der entsprechenden Klasse bis zur Ausstellung eines österreichischen Führerscheines, maximal aber bis sechs Monate nach Begründung
des Wohnsitzes (§ 5 Abs. 1 Z 1) innerhalb Österreichs.“

§ 9 Abs 1 FSG-DV: „Die Lenkberechtigung folgender Nicht-EWR-Staaten gilt gemäß § 23 Abs. 3 Z 5 FSG als unter den gleichen Voraussetzungen erteilt wie in Österreich:“

## Rechtsprechung

Die Suchen stehen in `FSG/AuslaendischerFuehrerschein23`.

* VwGH 10. 6. 2015, Ra 2015/11/0019 (ECLI:AT:VWGH:2015:RA2015110019.L03): »Die wesentliche Voraussetzung für die Erteilung einer österreichischen Lenkberechtigung ("Umschreibung") ist die in § 23 Abs. 3 Z. 1 FSG 1997 umschriebene«
* VwGH 24. 3. 2026, Ra 2025/11/0129 (ECLI:AT:VWGH:2026:RA2025110129.L06): Die Voraussetzungen der Z 1 müssen für die gültige Berechtigung vorliegen, auf die sich der Antrag stützt.
* VwGH 24. 3. 2026, Ra 2025/11/0129 (ECLI:AT:VWGH:2026:RA2025110129.L01), Fälschung: Die Behörde hat andere Unterlagen zu verlangen; der Besitz kann auch auf andere Weise bewiesen werden.
* VwGH 15. 9. 2026, Ra 2025/11/0188 (ECLI:AT:VWGH:2026:RA2025110188.L07): Die Umschreibung lässt die ausländische Berechtigung im Ausstellungsstaat unberührt; auch eine österreichische Entziehung bringt sie nicht zum
  Erlöschen.
* VwGH 23. 11. 2010, 2009/11/0272 (ECLI:AT:VWGH:2010:2009110272.X02), Russische Föderation: nicht in § 9 FSG-DV genannt, daher Fahrprüfung; fehlt der Nachweis im Antrag, ist ein Verbesserungsauftrag zu erteilen.
* LVwG Tirol 21. 8. 2026, LVwG-2025/41/3333-5 (ECLI:AT:LVWGTI:2026:LVwG.2025.41.3333.5, Volltext): Kein Austausch eines 2023 ausgestellten irakischen Führerscheins ohne sechs Monate Aufenthalt und ohne Nachweis
  einer schon früher besessenen Berechtigung.

## Befunde

**Befund:** Mit dem Führerschein aus den USA entfällt die Prüfung nur für die Klasse B, mit dem aus der Schweiz für alle Klassen (`fsg_gleichartig_faelle`).

**Befund:** Der Antrag allein erlaubt kein Weiterfahren. Die Bestätigung bei einbehaltenem Führerschein endet spätestens sechs Monate nach Begründung des Wohnsitzes, nicht sechs Monate nach ihrer Ausstellung
(`fsg_bestaetigung_grenze`).

## Annahmen

* Die Zuordnung einer Klasse zu einem Staat folgt dem Wortlaut von § 9 Abs 1 FSG-DV; ein nicht genannter Staat ist nicht gleichwertig.
* Die Liste ist die der gelesenen Fassung; frühere Fassungen nannten weniger Staaten oder knüpften Korea an ein Erteilungsdatum.

## Nicht modelliert

* @nicht-modelliert 10012723/p23/abs4/satz1: Eintrag im Führerschein, ohne Voraussetzung.
* @nicht-modelliert 10012723/p23/abs4/satz2: unbedingte Ablieferungspflicht bei Ausfolgung; die Folgen beim Rückzug regelt § 9 Abs 2 FSG-DV.
* @nicht-modelliert 10012723/p23/abs3c/s1/satz2: Inhalt der Bestätigung (alle Klassen).
* @nicht-modelliert 10012723/p23/abs3c/s1/satz4: Vermerk des Enddatums auf der Bestätigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 3 bis 4 FSG, § 9 FSG-DV (Umschreibung aus Nicht-EWR-Staaten) | `fsg_umschreibung_faelle`, `fsg_gleichartig_faelle`, `fsg_bestaetigung_grenze`, `fsg_umschreibung_alter`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Umschreibung23

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Mindestalter (Klasse Ausnahmen)

/-- Die Staaten und Gebiete des § 9 Abs 1 FSG-DV; `anderer` für alle nicht genannten. -/
inductive Staat where
  | albanien | andorra | gibraltar | guernsey | inselMan | japan | jersey | kosovo | monaco | montenegro | sanMarino | schweiz | serbien | vereinigtesKoenigreich
  | australien | bosnienHerzegowina | hongKong | israel | kanada | neuseeland | nordmazedonien | suedafrika | korea | emirate | usa
  | anderer
  deriving DecidableEq, Repr

/-- Die Staaten der Z 1: gleichwertig für alle Klassen. -/
def Staat.alleKlassen : Staat → Bool
  | .albanien | .andorra | .gibraltar | .guernsey | .inselMan | .japan | .jersey | .kosovo | .monaco | .montenegro | .sanMarino | .schweiz | .serbien
  | .vereinigtesKoenigreich => true
  | _ => false

/-- Die Staaten der Z 2: gleichwertig nur für die Klasse B. -/
def Staat.nurB : Staat → Bool
  | .australien | .bosnienHerzegowina | .hongKong | .israel | .kanada | .neuseeland | .nordmazedonien | .suedafrika | .korea | .emirate | .usa => true
  | _ => false

/-- § 23 Abs 3 Z 5 mit § 9 Abs 1 FSG-DV: Gilt die Berechtigung dieser Klasse aus diesem Staat als gleichwertig? Vor dem 1. März 2025 `offen`.

* @key 10012723/p23/abs3/z5/satz1
* @key 10012723/p23/abs3/z5/satz2 -/
def gleichartig (s : Staat) (klasseB : Bool) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2025, 3, 1⟩ tag (ofBool (s.alleKlassen || (s.nurB && klasseB)))

/-- § 23 Abs 3: ‚frühestmöglich‘ heißt mit allen Herabsetzungen des § 6 Abs 1. -/
def fruehesteAusnahmen : Ausnahmen := { vorbesitzA2ZweiJahre := true, l17 := true, qualifikationCD := true, landwirtschaftlichBeschraenkt := true }

/-- § 23 Abs 3 (Anfang): Ist das Alter erreicht? Ab dem 1. September 2026 das früheste Mindestalter der Klasse, davor 18 Jahre.

* @key 10012723/p23/abs3/satz1 -/
def alterErreicht (geburt tag : Datum) (k : Klasse) : Wertung :=
  FSG.Stichtag.seit ⟨2023, 9, 1⟩ tag
    (ofBool (if Datum.le ⟨2026, 9, 1⟩ tag then Mindestalter6.alterErfuellt geburt tag k fruehesteAusnahmen else Datum.vollendetAmAnfang geburt tag 18))

/-- Die Umstände des Antrags auf Umschreibung. -/
structure Antrag where
  /-- Gültige Lenkberechtigung aus einem Nicht-EWR-Staat oder Gebiet. -/
  besitz : Wertung
  /-- Aufenthalt oder Wohnsitz von mindestens sechs Monaten im Ausstellungsstaat beim Erwerb. -/
  sechsMonate : Wertung
  /-- Staatsbürgerschaft des Ausstellungsstaates. -/
  staatsbuerger : Bool
  /-- Die Berechtigung bestand schon bei Begründung des Wohnsitzes in Österreich. -/
  schonBeiWohnsitz : Wertung
  /-- Die Behörde hat keine Zweifel am Wohnsitz oder Aufenthalt beim Erwerb. -/
  keineZweifel : Wertung
  /-- Wohnsitz nach Österreich verlegt oder während des Auslandsaufenthaltes behalten. -/
  wohnsitz : Wertung
  /-- Keine Bedenken an der Verkehrszuverlässigkeit. -/
  zuverlaessig : Wertung
  /-- Gesundheitliche Eignung nach § 8 nachgewiesen. -/
  gesund : Wertung
  /-- Praktische Fahrprüfung nach § 11 Abs 4 bestanden. -/
  pruefung : Wertung
  /-- Gleichwertigkeit nach § 9 FSG-DV (`gleichartig`). -/
  gleichwertig : Wertung
  /-- Die Frist im ausländischen Führerschein ist abgelaufen. -/
  abgelaufen : Bool
  /-- Nachweis, dass die Berechtigung trotzdem gültig ist. -/
  gueltigTrotzdem : Wertung

/-- § 23 Abs 3 Z 1: Nachweis des Aufenthalts oder die Ausnahme (Staatsbürgerschaft, Berechtigung schon bei Wohnsitzbegründung, keine Zweifel).

* @key 10012723/p23/abs3/z1 -/
def ziffer1 (a : Antrag) : Wertung := oder a.sechsMonate (und (ofBool a.staatsbuerger) (und a.schonBeiWohnsitz a.keineZweifel))

/-- § 23 Abs 3 Z 4 und 5 mit Abs 3a: Ist die Befähigung nachgewiesen? Bei abgelaufener Frist braucht es die Prüfung, außer die Gültigkeit ist nachgewiesen und der Staat ist gleichwertig.

* @key 10012723/p23/abs3/z4
* @key 10012723/p23/abs3a/satz1
* @key 10012723/p23/abs3a/satz2 -/
def befaehigung (a : Antrag) : Wertung :=
  oder a.pruefung (if a.abgelaufen then und a.gueltigTrotzdem a.gleichwertig else a.gleichwertig)

/-- § 23 Abs 3: Ist die Lenkberechtigung zu erteilen (‚ist ... zu erteilen‘)? Alle Voraussetzungen zusammen; unbekannt bleibt offen. Vor dem 1. September 2023 `offen`.

* @key 10012723/p23/abs3/satz1
* @key 10012723/p23/abs3/z2
* @key 10012723/p23/abs3/z3 -/
def zuErteilen (a : Antrag) (geburt tag : Datum) (k : Klasse) : Wertung :=
  FSG.Stichtag.seit ⟨2023, 9, 1⟩ tag
    (und (alterErreicht geburt tag k) (und a.besitz (und (ziffer1 a) (und a.wohnsitz (und a.zuverlaessig (und a.gesund (befaehigung a)))))))

/-- § 23 Abs 3b: Darf der Antrag bei jeder Behörde im Bundesgebiet gestellt werden? Seit dem 1. August 2022 (§ 43 Abs 33 FSG), davor `offen`.

* @key 10012723/p23/abs3b/satz1
* @key 10012723/p23/abs3b/satz2 -/
def behoerdeNachWahl (antragstag : Datum) : Wertung := FSG.Stichtag.seit ⟨2022, 8, 1⟩ antragstag .ja

/-- § 23 Abs 3c Satz 1: Muss die Bestätigung über den Besitz ausgestellt werden? Bei einem Führerschein aus einem Vertragsstaat, gestelltem Antrag und Einbehaltung zur kriminaltechnischen Untersuchung.

* @key 10012723/p23/abs3c/satz1
* @key 10012723/p23/abs3c/z1
* @key 10012723/p23/abs3c/z2
* @key 10012723/p23/abs3c/z3
* @key 10012723/p23/abs3c/z4
* @key 10012723/p23/abs3c/s1/satz1 -/
def bestaetigungAuszustellen (abkommen antrag einbehalten : Wertung) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2026, 9, 1⟩ tag (und abkommen (und antrag einbehalten))

/-- § 23 Abs 3c Satz 3 und 5: Berechtigt die Bestätigung am `tag` zum Lenken? Bis zum österreichischen Führerschein, längstens sechs Monate nach Begründung des Wohnsitzes, und nicht mehr, wenn die Untersuchung
    die Umschreibung ausschließt.

* @key 10012723/p23/abs3c/s1/satz3
* @key 10012723/p23/abs3c/s1/satz5 -/
def bestaetigungBerechtigt (begruendung tag : Datum) (oesterreichischerAusgestellt umschreibungUnmoeglich : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2026, 9, 1⟩ tag
    (ofBool (Datum.le tag (Datum.plusMonate begruendung 6) && !oesterreichischerAusgestellt && !umschreibungUnmoeglich))

/-- Ein vollständiger Antrag ohne Prüfung aus einem gleichwertigen Staat. -/
def beispiel : Antrag := ⟨.ja, .ja, false, .nein, .nein, .ja, .ja, .ja, .nein, .ja, false, .nein⟩

/-- Jede Voraussetzung ist nötig; Ausnahme von Z 1 nur mit allen dreien; abgelaufener Führerschein ohne Nachweis braucht die Prüfung. -/
theorem fsg_umschreibung_faelle :
    let g : Datum := ⟨1990, 1, 1⟩
    let t : Datum := ⟨2026, 10, 1⟩
    zuErteilen beispiel g t .B = .ja ∧
    zuErteilen { beispiel with besitz := .nein } g t .B = .nein ∧ zuErteilen { beispiel with sechsMonate := .nein } g t .B = .nein ∧
    zuErteilen { beispiel with sechsMonate := .nein, staatsbuerger := true, schonBeiWohnsitz := .ja, keineZweifel := .ja } g t .B = .ja ∧
    zuErteilen { beispiel with sechsMonate := .nein, staatsbuerger := false, schonBeiWohnsitz := .ja, keineZweifel := .ja } g t .B = .nein ∧
    zuErteilen { beispiel with sechsMonate := .nein, staatsbuerger := true, schonBeiWohnsitz := .nein, keineZweifel := .ja } g t .B = .nein ∧
    zuErteilen { beispiel with sechsMonate := .nein, staatsbuerger := true, schonBeiWohnsitz := .ja, keineZweifel := .nein } g t .B = .nein ∧
    zuErteilen { beispiel with wohnsitz := .nein } g t .B = .nein ∧ zuErteilen { beispiel with zuverlaessig := .nein } g t .B = .nein ∧
    zuErteilen { beispiel with gesund := .nein } g t .B = .nein ∧ zuErteilen { beispiel with gleichwertig := .nein } g t .B = .nein ∧
    zuErteilen { beispiel with gleichwertig := .nein, pruefung := .ja } g t .B = .ja ∧ zuErteilen { beispiel with gleichwertig := .offen } g t .B = .offen ∧
    zuErteilen { beispiel with abgelaufen := true } g t .B = .nein ∧ zuErteilen { beispiel with abgelaufen := true, gueltigTrotzdem := .ja } g t .B = .ja ∧
    zuErteilen { beispiel with abgelaufen := true, gueltigTrotzdem := .ja, gleichwertig := .nein } g t .B = .nein ∧
    zuErteilen { beispiel with abgelaufen := true, pruefung := .ja } g t .B = .ja ∧
    zuErteilen beispiel g ⟨2023, 9, 1⟩ .B = .ja ∧ zuErteilen beispiel g ⟨2023, 8, 31⟩ .B = .offen ∧ zuErteilen { beispiel with besitz := .nein } g ⟨2023, 8, 31⟩ .B = .offen := by
  decide +kernel

/-- Gleichwertig für alle Klassen: Schweiz und Vereinigtes Königreich; nur für B: USA; Russland und Türkei nicht. -/
theorem fsg_gleichartig_faelle :
    gleichartig .schweiz false ⟨2026, 10, 1⟩ = .ja ∧ gleichartig .vereinigtesKoenigreich false ⟨2026, 10, 1⟩ = .ja ∧ gleichartig .usa true ⟨2026, 10, 1⟩ = .ja ∧
    gleichartig .usa false ⟨2026, 10, 1⟩ = .nein ∧ gleichartig .anderer true ⟨2026, 10, 1⟩ = .nein ∧
    gleichartig .albanien false ⟨2025, 3, 1⟩ = .ja ∧ gleichartig .albanien false ⟨2025, 2, 28⟩ = .offen := by
  decide

/-- Kein Staat steht in beiden Listen. -/
theorem fsg_listen_getrennt (s : Staat) : ¬(s.alleKlassen = true ∧ s.nurB = true) := by
  cases s <;> decide

/-- Ab 1. September 2026 das früheste Alter der Klasse (B 17, A 20), davor 18 Jahre. -/
theorem fsg_umschreibung_alter :
    alterErreicht ⟨2009, 9, 1⟩ ⟨2026, 9, 1⟩ .B = .ja ∧ alterErreicht ⟨2009, 9, 2⟩ ⟨2026, 9, 1⟩ .B = .nein ∧
    alterErreicht ⟨2009, 8, 31⟩ ⟨2026, 8, 31⟩ .B = .nein ∧ alterErreicht ⟨2006, 9, 1⟩ ⟨2026, 9, 1⟩ .A = .ja ∧
    alterErreicht ⟨2006, 9, 2⟩ ⟨2026, 9, 1⟩ .A = .nein ∧ alterErreicht ⟨2000, 1, 1⟩ ⟨2023, 8, 31⟩ .B = .offen := by
  decide +kernel

/-- Bestätigung bis sechs Monate nach Wohnsitzbegründung; jede der drei Voraussetzungen ist nötig. -/
theorem fsg_bestaetigung_grenze :
    bestaetigungBerechtigt ⟨2026, 9, 10⟩ ⟨2027, 3, 10⟩ false false = .ja ∧ bestaetigungBerechtigt ⟨2026, 9, 10⟩ ⟨2027, 3, 11⟩ false false = .nein ∧
    bestaetigungBerechtigt ⟨2026, 9, 10⟩ ⟨2026, 10, 1⟩ true false = .nein ∧ bestaetigungBerechtigt ⟨2026, 9, 10⟩ ⟨2026, 10, 1⟩ false true = .nein ∧
    bestaetigungBerechtigt ⟨2026, 3, 10⟩ ⟨2026, 8, 31⟩ false false = .offen ∧
    bestaetigungAuszustellen .ja .ja .ja ⟨2026, 9, 1⟩ = .ja ∧ bestaetigungAuszustellen .nein .ja .ja ⟨2026, 9, 1⟩ = .nein ∧
    bestaetigungAuszustellen .ja .nein .ja ⟨2026, 9, 1⟩ = .nein ∧ bestaetigungAuszustellen .ja .ja .nein ⟨2026, 9, 1⟩ = .nein ∧
    behoerdeNachWahl ⟨2022, 8, 1⟩ = .ja ∧ behoerdeNachWahl ⟨2022, 7, 31⟩ = .offen := by
  decide +kernel

/-- Vor dem 1. September 2026 genügen genau 18 Jahre; ab dann zählen alle Herabsetzungen des Mindestalters (C mit 18, F mit 16). -/
theorem fsg_umschreibung_stichtage :
    alterErreicht ⟨2005, 9, 1⟩ ⟨2023, 9, 1⟩ .B = .ja ∧ alterErreicht ⟨2008, 9, 1⟩ ⟨2026, 9, 1⟩ .C = .ja ∧ alterErreicht ⟨2010, 9, 1⟩ ⟨2026, 9, 1⟩ .F = .ja ∧
    bestaetigungAuszustellen .ja .ja .ja ⟨2026, 8, 31⟩ = .offen ∧ bestaetigungBerechtigt ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ false false = .ja := by
  decide +kernel

end AustrianLawLean.FSG.Umschreibung23
