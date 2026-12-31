import AustrianLawLean.SbgSSchG.Schischulbewilligung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Schischulgesetz: Snowboardschulbewilligung, Berufspraxis, Unterlagen, Filiale und Snowboardlehrerprüfungen

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 7
`LSB40019482`, § 9 `LSB40021501`, § 10 `LSB40021502`, § 15a `LSB40021505`, § 15b `LSB12013323`, § 18b `LSB40015438`.

* **§ 7 Abs 5 SSchG (Sätze 2 und 3):** Die Tätigkeit „kann frühestens drei Kalenderjahre nach Absolvierung der staatlichen
  Schilehrerprüfung oder Diplom-Snowboardlehrerprüfung abgeschlossen werden.“ „Liegt die Berufspraxis bereits länger als zehn Jahre zurück,
  hat sich der Bewilligungswerber einer Überprüfung seines technischen Grundkönnens durch ein international anerkanntes Testverfahren zu
  unterziehen.“
* **§ 9 Abs 1 SSchG:** Die Unterlagen zu §§ 7 Abs 1 lit b und c und 8 Abs 1 „dürfen zum Zeitpunkt der Einbringung des Antrages nicht älter
  als drei Monate sein.“
* **§ 10 Abs 1 SSchG:** Aus der Bezeichnung der Schischule „muss ihre Funktion als Schischule, der Standort der Schischule, der Name des
  Schischulleiters und ein Hinweis auf einen allfällig beschränkten Bewilligungsumfang hervorgehen oder der Bezeichnung angefügt sein.“ Sie
  muss die Unterscheidung von den am selben Standort bestehenden Schischulen gewährleisten.
* **§ 10 Abs 5 SSchG:** Die Filiale ist zu bewilligen, „wenn die Voraussetzungen des § 8 Abs 1 lit c sowie des § 8 Abs 2 mit der Maßgabe
  erfüllt sind, dass anstelle des Standortes der Schischule der Standort der Filiale tritt.“
* **§ 15a Abs 2 SSchG:** Für die Snowboardschulbewilligung gelten die §§ 7 und 8 sinngemäß. Befähigung: Diplom-Snowboardlehrer,
  Fortbildung, Schiführerprüfung oder eine für Snowboarding gleichwertige Prüfung, Unternehmerprüfung. Praxis: 25 Wochen als
  Snowboardlehrer „nach Ablegung der Prüfung zum Diplom-Snowboardlehrer oder zum staatlich geprüften Schilehrer“, zwei Drittel alpin, drei
  Saisonen, „frühestens drei Kalenderjahre“ nach dieser Prüfung abschließbar. Die Bewilligung ist unbeschränkt zu erteilen.
* **§ 18b Abs 2 SSchG:** Anwärterprüfung ab Vollendung des 16. Lebensjahres; Snowboardlehrer-Prüfung nach mindestens 12 Arbeitstagen
  Tätigkeit nach der Anwärterprüfung; Diplom-Prüfung nach der Snowboardlehrer-Prüfung und danach mindestens sechs Monaten Praxis, davon zwei
  Drittel in alpinem Gebiet.

## Geltungsbeginn

§ 7 Abs 5 gilt in der heutigen Fassung seit 1. 7. 2017, §§ 9, 10 und 15a seit 1. 12. 2018, § 18b seit 31. 12. 2013; davor geben die
Funktionen `none`. Vor dem 31. 12. 2013 verlangte § 15a keine zwei Drittel der Praxis in alpinem Gebiet.

## Rechtsprechung

Zu den hier modellierten Sätzen wurde in den gelesenen Entscheidungen keine Aussage gefunden. Abfragen im RIS am 28. 12. 2026: VwGH, Norm »Slbg SchischulG 1989«, 21 Einträge zu 8 Geschäftszahlen (gelesen: die
Entscheidungen ab 2002; sie betreffen §§ 8, 11 und 15 und das ASVG). OGH, Suchwort »Snowboardschulbewilligung«: 0 Treffer. VwGH und LVwG
wurden mit diesem Suchwort nicht abgefragt.

## Befunde

* **Der früheste Abschluss der Praxis hat zwei Lesarten** (`fruehester_abschluss_zwischen`): Wer die Prüfung im März 2024 ablegt und die
  Praxis im Februar 2027 abschließt, hat drei Kalenderjahre (2025 bis 2027) noch nicht hinter sich, ist aber im dritten Kalenderjahr nach
  dem Prüfungsjahr. Das Modell gibt dort `offen`.
* **Die Filialbewilligung hat keine eigene Versagung wegen Beeinträchtigung** (`filiale_voraussetzungen`): § 10 Abs 5 Satz 2 nennt den
  Stellvertreter und die Eignung von Büro und Sammelplatz. Nach Satz 3 gilt aber auch § 9 Abs 2 (ohne den dritten Satz): Anhörung sowie
  Auflagen und Bedingungen zur Aufrechterhaltung eines geordneten Schischulwesens, die das Modell nicht rechnet.

## Nicht modelliert

* § 8 Abs 5 sinngemäß: Ob bei der Snowboardschulbewilligung nur Snowboardschulen oder auch Schischulen als „solche“ Schulen zählen, sagt
  der Verweis nicht; `vorhandeneSchulen` ist Eingabe.
* Die Bedingungen und Auflagen der Bewilligung (§ 9 Abs 2), § 15a Abs 4 (Erlöschen), § 15b Abs 2 und 3 (Lehrkräfte, Unterrichtsgrundsätze),
  § 18b Abs 1 und 3 (Gliederung, Zuständigkeit).
* Ob eine Prüfung für Snowboarding der Schiführerprüfung gleichwertig ist, die Wertungen zur Verläßlichkeit und zu den Einrichtungen.

@nicht-modelliert 10001085/p7/abs1: Voraussetzungen der Bewilligung; stehen in `SbgSSchG.Schischulbewilligung.erteilung`.
@nicht-modelliert 10001085/p7/abs2: Verläßlichkeit, in `SbgSSchG.Schischulbewilligung.erteilung` eine Eingabe.
@nicht-modelliert 10001085/p7/abs3: Nachweis der gesundheitlichen Eignung; Verfahren.
@nicht-modelliert 10001085/p7/abs4: Befähigung zur Schischule; steht in `SbgSSchG.Schischulbewilligung`, für Snowboard gilt § 15a Abs 2 Z 1.
@nicht-modelliert 10001085/p7/abs5/satz1: Praxiswochen der Schischule; stehen in `SbgSSchG.Schischulbewilligung`.
@nicht-modelliert 10001085/p7/abs6: Nachsicht; steht in `SbgSSchG.Schischulbewilligung`.
@nicht-modelliert 10001085/p9/abs1/satz1: Schriftform des Antrags.
@nicht-modelliert 10001085/p9/abs2: Bescheid, Anhörung, Auflagen und Bedingungen; Verfahren und Ermessen.
@nicht-modelliert 10001085/p9/abs2a: Bewilligung durch Zeitablauf; steht in `SbgSSchG.Erloeschen.giltAlsErteilt`.
@nicht-modelliert 10001085/p9/abs3: Verzeichnis und Einsicht.
@nicht-modelliert 10001085/p10/abs2: Begriff des Standorts; der Standort ist in den Eingaben vorausgesetzt.
@nicht-modelliert 10001085/p10/abs3: Anzeige und Untersagung eines Büros oder Sammelplatzes am Standort; steht in `SbgSSchG.Betrieb`.
@nicht-modelliert 10001085/p10/abs4: Vorbehalt der Bezeichnung „Schischule“; ohne weitere Voraussetzung, keine Entscheidung zu rechnen.
@nicht-modelliert 10001085/p10/abs5/satz1: Schriftlicher Antrag und seine Unterlagen; Verfahren.
@nicht-modelliert 10001085/p10/abs5/satz3: Sinngemäße Geltung der Verfahrensregeln des § 9 (Schriftform, Bescheid, Fristablauf).
@nicht-modelliert 10001085/p15a/abs1/satz2: Recht und Pflicht zum Snowboardunterricht; Inhalt der Befugnis.
@nicht-modelliert 10001085/p15a/abs1/satz3: Umfang der Befugnis neben dem Schiunterricht; Inhalt der Befugnis.
@nicht-modelliert 10001085/p15a/abs1/satz4: Bezeichnung des Leiters.
@nicht-modelliert 10001085/p15a/abs3: Sinngemäße Geltung des § 9 (Verfahren, Verzeichnis).
@nicht-modelliert 10001085/p15a/abs4: Erlöschen wie bei der Schischulbewilligung (§ 15); steht für diese in `SbgSSchG.Erloeschen`.
@nicht-modelliert 10001085/p15b/abs2: Lehrkräfte der Snowboardschule; wer unterrichten darf, steht in `SbgSSchG.Betrieb.lehrkraft`.
@nicht-modelliert 10001085/p15b/abs3: Unterrichtsgrundsätze und Hilfeleistung; sinngemäß § 13, keine eigene Zahl.
@nicht-modelliert 10001085/p18b/abs1: Gliederung der Ausbildung (Katalog).
@nicht-modelliert 10001085/p18b/abs3: Zuständigkeit des Verbandes für Ausbildung und Prüfung.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 Abs 5, 9 Abs 1, 10 Abs 1 und 5, 15a, 15b Abs 1, 18b Salzburger Schischulgesetz (Snowboardschule, Praxis, Filiale) | `fruehester_abschluss_zwischen`, `sbg_snowboard_ohne_diplom_ohne_nachsicht`, `filiale_voraussetzungen`

namespace AustrianLawLean.SbgSSchG.Snowboard

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgSSchG.Schischulbewilligung

/-- Inkrafttreten der Fassungen von § 9, § 10 und § 15a (LGBl Nr 76/2018). -/
def inkraft2018 : Datum := ⟨2018, 12, 1⟩

/-- Inkrafttreten der Fassung des § 18b (LGBl Nr 103/2013). -/
def inkraft2013 : Datum := ⟨2013, 12, 31⟩

/-- Inkrafttreten der geltenden Fassung des § 7. -/
def inkraft2017 : Datum := ⟨2017, 7, 1⟩

/-! ## Berufspraxis: Zeitregeln (§ 7 Abs 5 Sätze 2 und 3, § 15a Abs 2 Z 2) -/

/-- § 7 Abs 5 Satz 2 (ebenso § 15a Abs 2 Z 2 Satz 2): Ist der Abschluss der Praxis am `abschluss` frühestens drei Kalenderjahre nach der
    Prüfung am `pruefung`? Vor dem Kalenderjahr `Prüfungsjahr + 3` `nein`; ab dem 1. Jänner `Prüfungsjahr + 4` sind drei volle Kalenderjahre
    verstrichen: `ja`; dazwischen `offen` (dritte Lesart: drei Jahre nach dem Prüfungstag). `none` vor dem 1. 7. 2017.

    @key 10001085/p7/abs5/satz2 -/
def fruehesterAbschluss (pruefung abschluss : Datum) : Option Wertung :=
  if Datum.lt abschluss inkraft2017 then none
  else some (if pruefung.jahr + 4 ≤ abschluss.jahr then ja
    else if abschluss.jahr < pruefung.jahr + 3 then nein
    else offen)

/-- § 7 Abs 5 Satz 3: Muss sich der Bewerber am `tag` einer Überprüfung des technischen Grundkönnens unterziehen, weil die Praxis länger als
    zehn Jahre zurückliegt (gerechnet ab ihrem Abschluss, **Lesart**)? `none` vor dem 1. 7. 2017.

    @key 10001085/p7/abs5/satz3 -/
def ueberpruefungNoetig (abschluss tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft2017 then none else some (Datum.lt (abschluss.plusJahre 10) tag)

/-! ## Snowboardschulbewilligung (§ 15a Abs 2) -/

/-- Die Voraussetzungen der Snowboardschulbewilligung: die allgemeinen Angaben als `Bewerber` (dessen Felder zur Befähigung, Praxis,
    Bewilligung und zum Umfang werden hier überschrieben) und die abweichenden Nachweise. -/
structure SnowboardBewerber where
  allgemein : Bewerber
  /-- § 15a Abs 2 Z 1: Prüfung zum Diplom-Snowboardlehrer. -/
  diplomSnowboard : Bool
  /-- § 15a Abs 2 Z 1: Fortbildungskurse (§ 21 Abs 1). -/
  fortbildung : Bool
  /-- § 15a Abs 2 Z 1: Schiführerprüfung oder eine für Snowboarding gleichwertig anerkannte. -/
  fuehrerpruefung : Bool
  /-- § 15a Abs 2 Z 1: Unternehmerprüfung. -/
  unternehmer : Bool
  /-- § 15a Abs 2 Z 2: Wochen der Tätigkeit als Snowboardlehrer nach der Prüfung. -/
  wochen : Nat
  alpin : Bool
  dreiSaisonen : Bool
  /-- § 15a Abs 2 Z 2 Satz 2: Der frühestens zulässige Abschluss ist eingehalten (`fruehesterAbschluss`, kann `offen` sein). Ob die
      Überprüfung nach zehn Jahren (§ 7 Abs 5 Satz 3) sinngemäß bleibt, sagt § 15a nicht; wer davon ausgeht, trägt sie hier mit ein. -/
  zeitregel : Wertung
  /-- § 7 Abs 1 lit e sinngemäß: noch keine Snowboardschulbewilligung (**Lesart**). -/
  keineSnowboardBewilligung : Bool

/-- § 15a Abs 2 mit §§ 7 und 8: Wird der Bewerber als `Bewerber` der §§ 7 und 8 gelesen? Die Diplom-Snowboardlehrerprüfung steht an der
    Stelle der staatlichen Schilehrerprüfung. Ob auch sie von der Nachsicht nach § 7 Abs 6 ausgenommen ist, sagt der Text nicht; bei
    vorliegenden Nachsichtgründen antwortet `snowboardErteilung` ohne Diplom `offen`. Die
    Bewilligung ist stets unbeschränkt (§ 15a Abs 2 Z 3). -/
def SnowboardBewerber.alsBewerber (s : SnowboardBewerber) : Bewerber :=
  { s.allgemein with
    schilehrerpruefung := s.diplomSnowboard
    uebrigeBefaehigung := s.fortbildung && s.fuehrerpruefung && s.unternehmer
    praxisWochen := s.wochen
    praxisAlpin := s.alpin
    praxisDreiSaisonen := s.dreiSaisonen
    praxisZeitregel := true
    keineSchischulbewilligung := s.keineSnowboardBewilligung
    unbeschraenkt := true }

/-- § 15a Abs 1 und 2: Ist die Snowboardschulbewilligung zu erteilen? `none` vor dem 1. 12. 2018. War das Verfahren an diesem Tag schon
    anhängig (`allgemein.altverfahren`), gilt nach § 37 Abs 9 das frühere Recht: `offen`.

    @key 10001085/p15a/abs1/satz1 10001085/p15a/abs2 -/
def snowboardErteilung (stichtag : Datum) (s : SnowboardBewerber) : Option Wertung :=
  if Datum.lt stichtag inkraft2018 then none
  else
    let ein := erteilungGeltend s.alsBewerber stichtag
    let nicht_ein := erteilungGeltend { s.alsBewerber with praxisZeitregel := false } stichtag
    let haupt := match s.zeitregel with
      | .ja => ein
      | .nein => nicht_ein
      | .offen => if ein = nicht_ein then ein else offen
    some <|
      if s.diplomSnowboard then haupt
      else if und (absehenBefaehigung s.alsBewerber)
          (erteilungGeltend { s.alsBewerber with schilehrerpruefung := true } stichtag) = nein then haupt
      else offen

/-! ## Unterlagen, Name, Filiale -/

/-- § 9 Abs 1 Satz 2 (sinngemäß auch § 15a Abs 3): Ist eine am `ausgestellt` ausgestellte Unterlage beim Einbringen am `antrag` nicht älter
    als drei Monate? Gilt nur für die Unterlagen zu den §§ 7 Abs 1 lit b und c und 8 Abs 1. `none` vor dem 1. 12. 2018.

    @key 10001085/p9/abs1/satz2 -/
def unterlageAktuell (ausgestellt antrag : Datum) : Option Bool :=
  if Datum.lt antrag inkraft2018 then none else some (Datum.le antrag (ausgestellt.plusMonate 3))

/-- Die Bestandteile der Bezeichnung einer Schischule. -/
structure Bezeichnung where
  funktion : Bool
  standort : Bool
  leiter : Bool
  beschraenkungsHinweis : Bool
  unterscheidbar : Bool

/-- § 10 Abs 1: Entspricht die Bezeichnung am `tag`? Der Hinweis auf den beschränkten Umfang ist nur bei beschränkter Bewilligung nötig.
    `none` vor dem 1. 12. 2018 (bis 31. 12. 2003 lautete Abs 1 anders: ‚Schischule‘ mit unterscheidendem Zusatz).

    @key 10001085/p10/abs1 -/
def bezeichnungVollstaendig (tag : Datum) (beschraenkt : Bool) (b : Bezeichnung) : Option Bool :=
  if Datum.lt tag inkraft2018 then none
  else some (b.funktion && b.standort && b.leiter && (!beschraenkt || b.beschraenkungsHinweis) && b.unterscheidbar)

/-- § 15b Abs 1: Die Snowboardschule heißt „Snowboardschule“ mit unterscheidendem Zusatz (`b.unterscheidbar`); nach Satz 2 gilt § 10 über
    den Namen sinngemäß: Funktion, Standort und Leiter müssen hervorgehen oder angefügt sein (ein Hinweis auf einen beschränkten Umfang
    entfällt, die Bewilligung ist unbeschränkt). `none` vor dem 1. 12. 2018.

    @key 10001085/p15b/abs1/satz1 10001085/p15b/abs1/satz2 -/
def snowboardBezeichnung (tag : Datum) (heisstSnowboardschule : Bool) (b : Bezeichnung) : Option Bool :=
  (bezeichnungVollstaendig tag false b).map (heisstSnowboardschule && ·)

/-- Eine Filiale: Büro oder Sammelplatz außerhalb des Standortes. `andereGemeinde`: dort in einer anderen Gemeinde. -/
structure Filiale where
  /-- § 37 Abs 9: Das Verfahren war am 1. Dezember 2018 schon anhängig. -/
  altverfahren : Bool
  andereGemeinde : Bool
  stellvertreter : Bool
  /-- § 8 Abs 2: Lage des Büros (falls eines entsteht) geeignet. -/
  bueroGeeignet : Wertung
  /-- § 8 Abs 2: Sammelplatz (falls einer entsteht) geeignet, am Standort der Filiale. -/
  sammelplatzGeeignet : Wertung
  /-- § 8 Abs 2 Satz 4: Lage, Größe und Benützungsrecht durch geeignete Urkunden nachgewiesen (ein Mitbenützungsrecht genügt, wenn es dem
      geordneten Schischulwesen nicht entgegensteht). -/
  benuetzungsrechtNachgewiesen : Wertung

/-- § 10 Abs 5: Ist die Filialbewilligung zu erteilen? § 8 Abs 1 lit c (Stellvertreter bei anderer Gemeinde) und § 8 Abs 2 am Standort der
    Filiale. `none` vor dem 1. 12. 2018; ein damals anhängiges Verfahren (§ 37 Abs 9): `offen`.

    @key 10001085/p10/abs5/satz2 -/
def filialeZuBewilligen (stichtag : Datum) (f : Filiale) : Option Wertung :=
  if Datum.lt stichtag inkraft2018 then none
  else if f.altverfahren then some offen
  else some (und (ofBool (!f.andereGemeinde || f.stellvertreter))
    (und (und f.bueroGeeignet f.sammelplatzGeeignet) f.benuetzungsrechtNachgewiesen))

/-! ## Snowboardlehrer-Prüfungen (§ 18b Abs 2) -/

/-- § 18b Abs 2 Satz 1: Alter für die Snowboardlehrer-Anwärterprüfung (16). `none` vor dem 31. 12. 2013.

    @key 10001085/p18b/abs2/satz1 -/
def alterAnwaerter (geburt tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft2013 then none else some (Datum.vollendetAmAnfang geburt tag 16)

/-- § 18b Abs 2 Satz 2: Ist die **Voraussetzung** der Zulassung zur Snowboardlehrer-Prüfung erfüllt (weitere Prüfungsvorschriften
    nach § 19 sind nicht geprüft): nach der Anwärterprüfung mindestens 12 Arbeitstage als Snowboardlehrer an
    einer Schi- oder Snowboardschule.

    @key 10001085/p18b/abs2/satz2 -/
def zulassungSnowboardlehrerVoraussetzung (tag : Datum) (anwaerter : Bool) (arbeitstageDanach : Nat) : Option Bool :=
  if Datum.lt tag inkraft2013 then none else some (anwaerter && 12 ≤ arbeitstageDanach)

/-- § 18b Abs 2 Satz 3: Ist die **Voraussetzung** der Zulassung zur Diplom-Prüfung erfüllt (nicht schon die Zulassung): Snowboardlehrer-Prüfung und danach mindestens sechs Monate Praxis, „wobei
    mindestens zwei Drittel“ davon in alpinem Gebiet. Praxis in Monaten.

    @key 10001085/p18b/abs2/satz3 -/
def zulassungDiplomVoraussetzung (tag : Datum) (snowboardlehrer : Bool) (monateDanach monateAlpin : Nat) : Option Bool :=
  if Datum.lt tag inkraft2013 || decide (monateDanach < monateAlpin) then none
  else some (snowboardlehrer && 6 ≤ monateDanach && 2 * monateDanach ≤ 3 * monateAlpin)

/-! ## Sätze und Beispiele -/

/-- Drei Kalenderjahre nach der Prüfung im März 2024: 2026 zu früh, 2028 sicher, 2027 offen. -/
theorem fruehester_abschluss_zwischen :
    fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2026, 12, 31⟩ = some nein ∧ fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2027, 2, 28⟩ = some offen ∧
    fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2028, 1, 1⟩ = some ja ∧ fruehesterAbschluss ⟨2014, 3, 1⟩ ⟨2017, 6, 30⟩ = none := by
  decide

/-- Genau zehn Jahre sind noch nicht „länger“, ein Tag mehr schon. -/
theorem sbg_snowboard_ueberpruefung_grenze :
    ueberpruefungNoetig ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = some false ∧ ueberpruefungNoetig ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = some true ∧
    ueberpruefungNoetig ⟨2000, 3, 1⟩ ⟨2017, 6, 30⟩ = none := by
  decide

/-- Beispiel eines Bewerbers, der alle Voraussetzungen erfüllt. -/
def beispielSnowboard : SnowboardBewerber :=
  { allgemein := beispielBewerber, diplomSnowboard := true, fortbildung := true, fuehrerpruefung := true, unternehmer := true,
    wochen := 25, alpin := true, dreiSaisonen := true, zeitregel := ja, keineSnowboardBewilligung := true }

theorem snowboard_beispiel :
    snowboardErteilung ⟨2026, 1, 1⟩ beispielSnowboard = some ja ∧
    snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with wochen := 24 } = some nein ∧
    snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with unternehmer := false } = some nein ∧
    snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with fuehrerpruefung := false } = some nein ∧
    snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with keineSnowboardBewilligung := false } = some nein ∧
    snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with fortbildung := false } = some nein ∧
    snowboardErteilung ⟨2018, 11, 30⟩ beispielSnowboard = none := by
  decide

/-- Ohne Diplom-Snowboardlehrerprüfung und ohne Nachsichtgrund (§ 7 Abs 6 lit a bis c, Ermessen) wird in einem nicht anhängigen
    Verfahren ab dem 1. 12. 2018 nicht erteilt. Von der Bewilligung durch Fristablauf (§ 9 Abs 2a) sagt der Satz nichts. -/
theorem sbg_snowboard_ohne_diplom_ohne_nachsicht (s : SnowboardBewerber) (tag : Datum) (h : s.diplomSnowboard = false)
    (hn : absehenBefaehigung s.alsBewerber = nein)
    (ha : s.allgemein.altverfahren = false) (ht : Datum.lt tag inkraft2018 = false) : snowboardErteilung tag s = some nein := by
  have kette : ∀ a b c d : Wertung, und a (und b (und c (und nein d))) = nein := by
    intro a b c d
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
  have hp : persoenlich s.alsBewerber = nein := by
    have hs : s.alsBewerber.schilehrerpruefung = false := h
    unfold persoenlich
    rw [hs]
    exact kette _ _ _ _
  have alle : ∀ z : Bool, erteilung { s.alsBewerber with praxisZeitregel := z } = nein := by
    intro z
    have leer : ∀ a b : Wertung, und (und nein a) b = nein := by
      intro a b
      cases a <;> cases b <;> rfl
    have hp' : persoenlich { s.alsBewerber with praxisZeitregel := z } = nein := by
      have hs : s.alsBewerber.schilehrerpruefung = false := h
      unfold persoenlich
      simp only [hs]
      exact kette _ _ _ _
    unfold erteilung
    simp only [hp']
    split
    · exact leer _ _
    · cases (und (verlaesslich s.alsBewerber.verurteilt s.alsBewerber.entzogenOderUntersagt s.alsBewerber.verlaesslichSonst)
        (und s.alsBewerber.gesundheitlichGeeignet (und (sachlich { s.alsBewerber with praxisZeitregel := z })
          (einrichtungen { s.alsBewerber with praxisZeitregel := z })))) <;> rfl
  have hf : Datum.lt tag fassungSeit = false := ht
  have ha' : s.alsBewerber.altverfahren = false := ha
  have e1 : erteilungGeltend s.alsBewerber tag = nein := by
    have : erteilung s.alsBewerber = nein := alle true
    simp [erteilungGeltend, hf, ha', this]
  have e2 : erteilungGeltend { s.alsBewerber with praxisZeitregel := false } tag = nein := by
    have ha2 : ({ s.alsBewerber with praxisZeitregel := false } : Bewerber).altverfahren = false := ha
    unfold erteilungGeltend
    rw [hf, ha2, alle false]
    rfl
  unfold snowboardErteilung
  simp only [ht, e1, e2]
  have hu : ∀ x : Wertung, und nein x = nein := by intro x; cases x <;> rfl
  cases s.zeitregel <;> simp [h, hn, hu]

example : snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with diplomSnowboard := false } = some nein :=
  sbg_snowboard_ohne_diplom_ohne_nachsicht _ _ rfl (by decide) rfl (by decide)

/-- Die beiden Lesarten von § 7 Abs 6 sinngemäß: Liegen die Nachsichtgründe vor, ist die Bewilligung ohne Diplom offen. -/
theorem sbg_snowboard_ohne_diplom_mit_nachsicht :
    snowboardErteilung ⟨2026, 1, 1⟩ { beispielSnowboard with allgemein := beispielAbsehen, diplomSnowboard := false } = some offen := by
  decide

/-- Die Dreimonatsgrenze der Unterlagen. -/
theorem unterlage_grenze :
    unterlageAktuell ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some true ∧ unterlageAktuell ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some false ∧
    unterlageAktuell ⟨2018, 9, 1⟩ ⟨2018, 11, 30⟩ = none := by
  decide

theorem bezeichnung_beschraenkt :
    bezeichnungVollstaendig ⟨2026, 1, 1⟩ true ⟨true, true, true, false, true⟩ = some false ∧
    bezeichnungVollstaendig ⟨2026, 1, 1⟩ false ⟨true, true, true, false, true⟩ = some true ∧
    bezeichnungVollstaendig ⟨2026, 1, 1⟩ false ⟨true, true, false, true, true⟩ = some false ∧
    bezeichnungVollstaendig ⟨2026, 1, 1⟩ false ⟨true, true, true, true, false⟩ = some false ∧
    bezeichnungVollstaendig ⟨2026, 1, 1⟩ false ⟨false, true, true, true, true⟩ = some false ∧
    bezeichnungVollstaendig ⟨2026, 1, 1⟩ false ⟨true, false, true, true, true⟩ = some false ∧
    bezeichnungVollstaendig ⟨2018, 11, 30⟩ false ⟨true, true, true, true, true⟩ = none ∧
    bezeichnungVollstaendig ⟨2018, 12, 1⟩ false ⟨true, true, true, true, true⟩ = some true ∧
    snowboardBezeichnung ⟨2026, 1, 1⟩ true ⟨true, true, true, false, true⟩ = some true ∧
    snowboardBezeichnung ⟨2026, 1, 1⟩ false ⟨true, true, true, false, true⟩ = some false ∧
    snowboardBezeichnung ⟨2026, 1, 1⟩ true ⟨true, false, true, false, true⟩ = some false ∧
    snowboardBezeichnung ⟨2026, 1, 1⟩ true ⟨true, true, true, false, false⟩ = some false := by
  decide

/-- Büro und Sammelplatz geeignet: in derselben Gemeinde ohne Stellvertreter, in einer anderen nur mit. -/
theorem filiale_voraussetzungen :
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, false, false, ja, ja, ja⟩ = some ja ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, true, false, ja, ja, ja⟩ = some nein ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, true, true, ja, ja, ja⟩ = some ja ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, true, true, offen, ja, ja⟩ = some offen ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, false, false, ja, nein, ja⟩ = some nein ∧
    filialeZuBewilligen ⟨2018, 11, 30⟩ ⟨false, false, false, ja, ja, ja⟩ = none ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨true, false, false, ja, ja, ja⟩ = some offen ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, false, false, ja, ja, nein⟩ = some nein ∧
    filialeZuBewilligen ⟨2026, 1, 1⟩ ⟨false, false, false, ja, ja, offen⟩ = some offen := by
  decide

theorem snowboard_pruefungen_grenzen :
    alterAnwaerter ⟨2010, 3, 1⟩ ⟨2026, 2, 28⟩ = some false ∧ alterAnwaerter ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    zulassungSnowboardlehrerVoraussetzung ⟨2026, 1, 1⟩ true 11 = some false ∧ zulassungSnowboardlehrerVoraussetzung ⟨2026, 1, 1⟩ true 12 = some true ∧
    zulassungSnowboardlehrerVoraussetzung ⟨2026, 1, 1⟩ false 40 = some false ∧
    zulassungDiplomVoraussetzung ⟨2026, 1, 1⟩ true 6 4 = some true ∧ zulassungDiplomVoraussetzung ⟨2026, 1, 1⟩ true 6 3 = some false ∧
    zulassungDiplomVoraussetzung ⟨2026, 1, 1⟩ true 5 5 = some false ∧ zulassungDiplomVoraussetzung ⟨2026, 1, 1⟩ false 12 12 = some false ∧
    zulassungDiplomVoraussetzung ⟨2026, 1, 1⟩ true 6 100 = none ∧
    zulassungDiplomVoraussetzung ⟨2013, 12, 30⟩ true 6 6 = none := by
  decide

example : filialeZuBewilligen inkraft2018 ⟨false, false, false, ja, ja, ja⟩ = some ja := by decide

end AustrianLawLean.SbgSSchG.Snowboard
