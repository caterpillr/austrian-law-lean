import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# K-AGO: Volksentscheid, Gemeindevolksbegehren, Gemeindevolksbefragung, Bürgerversammlung und Petitionen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Allgemeine Gemeindeordnung (K-AGO), Gesetzesnummer `10000276`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Fassung: § 51 (`LKT40017184`), § 52 (`LKT40009142`), § 53 (`LKT40017186`), § 54 (`LKT40017187`), § 55 (`LKT40017188`), § 56 (`LKT40017189`), § 57 (`LKT40009145`), § 59 (`LKT40017190`), § 60 (`LKT40017191`),
§ 61a (`LKT40017162`).

Zitate (wörtlich, Auszüge):

* **§ 51 Abs 2:** „Der Tag des Volksentscheides ist auf einen Sonntag, der Stichtag auf einen Monatsersten festzusetzen.“
* **§ 54 Abs 1:** „Lautet mehr als die Hälfte der abgegebenen gültigen Stimmen auf „ja“, so erlangt der dem Volksentscheid
  unterzogene Beschluss des Gemeinderates Geltung.“
* **§ 54 Abs 4:** „Lautet die Hälfte oder mehr als die Hälfte der abgegebenen Stimmen auf „nein“, so wird der dem Volksentscheid
  unterzogene Beschluss des Gemeinderates nicht wirksam.“
* **§ 55 Abs 2:** „Zur Stellung eines Gemeindevolksbegehrens sind 5 v. H. der zum Gemeinderat wahlberechtigten Gemeindebürger
  berechtigt.“
* **§ 56:** „Das zuständige Organ der Gemeinde hat über das Gemeindevolksbegehren innerhalb von sechs Monaten nach dessen
  Einlangen zu entscheiden.“
* **§ 60 Abs 2:** „Eine Bürgerversammlung ist innerhalb von sechs Wochen nach dem Einlangen eines Antrages durchzuführen. Der
  Antrag muß von 5 v. H. der zum Gemeinderat wahlberechtigten Gemeindebürger unterstützt sein.“
* **§ 61a Abs 3:** „Eingaben gemäß Abs. 1, die von mindestens fünf Prozent der zum Zeitpunkt des Einlangens zum Gemeinderat
  wahlberechtigten Gemeindebürger unterfertigt sind, sind umgehend in Behandlung zu nehmen und spätestens innerhalb von sechs
  Monaten ab ihrem Einlangen schriftlich zu beantworten.“

## Geltungsbeginn

§§ 51, 53, 54, 55, 56, 59, 60 und 61a gelten in der heutigen Fassung ab 1. Jänner 2023, §§ 52 und 57 ab 1. Jänner 2014. Vor 2023 (`LKT40012593`
u. a.) war die elektronische Einbringung eines Volksbegehrens nicht ausgeschlossen, die Schwellen und die Sechswochenfrist
waren gleich, § 56 nannte keine Frist für die Entscheidung (`LKT12005014`), und das Petitionsrecht des § 61a gab es nicht. Vor 2023 entschied der Volksentscheid über einen noch nicht beschlossenen Antrag (§ 51 alt).
Funktionen mit Stichtag antworten für frühere Tage mit `none`;
das Volksbegehren und die Bürgerversammlung (`versammlungsantragTraegt`, `versammlungRechtzeitig`) antworten auch für die Fassung ab
1. Dezember 2018 (Schwelle und Sechswochenfrist gleich).
LGBl. Nr. 104/2022 Art. IV setzt die Änderungen mit 1. Jänner 2023 in Kraft und nennt für anhängige Verfahren der hier
modellierten Paragraphen keine Übergangsregel.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (RIS-API, VwGH und VfGH): Norm ‚K-AGO‘ §§ 55 und 57 und ‚Allg GdO Krnt 1998‘ §§ 55 und 57:
0 Treffer (ebenso ‚K-AGO‘ § 54, VfGH); Suchworte ‚Gemeindevolksbegehren‘ und ‚Gemeindevolksbefragung‘: keine Entscheidung zur K-AGO.

Beim LVwG ergab die Suche in den Entscheidungstexten (‚Kärntner Allgemeine Gemeindeordnung Volksbefragung‘ und ‚…
Volksbegehren Petition‘): 0 Treffer.

## Befunde

* Beim Volksentscheid zählt § 54 Abs 1 die gültigen, Abs 4 die abgegebenen Stimmen. Beide Rechtsfolgen treffen nie
  zugleich zu (`volksentscheid_nie_beides`); bei vielen ungültigen Stimmen kann keine der beiden zutreffen (`offen`).
* Dieselbe Schwelle von 5 % gilt für Volksbegehren, Bürgerversammlung und die qualifizierte Petition, die Fristen sind aber
  sechs Monate, sechs Wochen und sechs Monate (`fuenf_prozent_gemeinsam`, `fuenf_prozent_fristen`).

## Lesarten

* „5 v. H. … sind berechtigt“: mindestens 5 %, also `20 · n ≥ w`. Für die Petition sagt das Gesetz „mindestens“.
* Frist in Monaten: derselbe Tag des Monats (Rahmen wie in den übrigen Gemeindeordnungen, Verschiebung offen).

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Unterbrechung und Verlängerung von Fristen) sind nicht berücksichtigt: Für
  Fristen, die zwischen 16. März und 1. Mai 2020 laufen, gibt das Modell keine verlässliche Antwort.
* @nicht-modelliert p51/abs4: entfallen.
* @nicht-modelliert p52/abs1: Wahlbehörden.
* @nicht-modelliert p52/abs2: Stimmberechtigt ist, wer am Stichtag Gemeindebürger war: die Eigenschaft selbst ist eine Tatsache.
* @nicht-modelliert p52/abs3: Stimmliste nach der Wahlordnung.
* @nicht-modelliert p53/abs1: Wortlaut und Gestaltung des Stimmzettels.
* @nicht-modelliert p53/abs2: Größe des Stimmzettels.
* @nicht-modelliert p53/abs3: Kosten des Stimmzettels.
* @nicht-modelliert p53/abs4: Verweis auf Wahlordnung und Volksabstimmungsgesetz.
* @nicht-modelliert p54/abs2: Verlautbarung des Ergebnisses.
* @nicht-modelliert p54/abs3: Berufung auf den Volksentscheid in der Kundmachung.
* § 56 Kundmachung und Zustellung der Entscheidung; § 60 Abs 2 eigenhändige Unterschriften samt Angaben.

* @nicht-modelliert p55/abs5: Bevollmächtigter und Nachrücken in der Antragsliste: Vertretung ohne Zahl oder Frist.
* @nicht-modelliert p55/abs6: Prüfung durch die Gemeindewahlbehörde mit Bescheid.
* @nicht-modelliert p59/abs1: Niederschrift über das Ergebnis.
* @nicht-modelliert p60/abs1: Recht des Bürgermeisters, in einer Versammlung zu berichten; Stellungnahme.
* @nicht-modelliert p61a/abs1: Recht jeder Person auf Eingaben allgemeiner Art (Recht ohne Zahl oder Frist).
* § 58 verweist auf das Kärntner Volksbefragungsgesetz; § 61 (Kundmachung und Vorsitz der Versammlung).
-/

-- Modultabelle: §§ 51 bis 57, 59 bis 61a K-AGO | `volksentscheid_nie_beides`, `fuenf_prozent_gemeinsam`

namespace AustrianLawLean.KtnAGO.Volksrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

def beginnBegehrenAlt : Datum := ⟨2018, 12, 1⟩
def beginn57 : Datum := ⟨2014, 1, 1⟩
def beginnNeu : Datum := ⟨2023, 1, 1⟩

/-- Mindestens 5 v. H. der zum Gemeinderat wahlberechtigten Gemeindebürger. -/
def fuenfProzent (n w : Nat) : Wertung := pruefeZahl n w (decide (w ≤ 20 * n))

theorem fuenfProzent_grenzen : fuenfProzent 50 1000 = .ja ∧ fuenfProzent 49 1000 = .nein ∧ fuenfProzent 1001 1000 = .offen := by
  decide

def beginn51 : Datum := ⟨2023, 1, 1⟩

/-! ## §§ 51 bis 54: Volksentscheid -/

/-- § 51 Abs 1 und 3: Beschluss des Gemeinderates im eigenen Wirkungsbereich; keine Abgaben, Tarife und keine Sachen, die
ausschließlich eine individuelle Entscheidung oder Maßnahme erfordern.
@key 10000276/p51/abs1
@key 10000276/p51/abs3 -/
def volksentscheidZulaessig (beschlussEigenerBereich abgabenOderTarife nurIndividuell : Bool) (stichtag : Datum) :
    Option Wertung :=
  seit beginn51 stichtag (Wertung.ofBool (beschlussEigenerBereich && !abgabenOderTarife && !nurIndividuell))

/-- § 51 Abs 2: Abstimmung an einem Sonntag, Stichtag ein Monatserster. Ein Stichtag nach dem Abstimmungstag ist unmöglich (`offen`).
@key 10000276/p51/abs2 -/
def volksentscheidTerminZulaessig (tag stichtag : Datum) : Option Wertung :=
  seit beginn51 stichtag
    (if Datum.lt tag stichtag then .offen else Wertung.ofBool (tag.wochentag == 6 && stichtag.tag == 1))

/-- § 54 Abs 1 und 4: `ja` = der Beschluss erlangt Geltung, `nein` = er wird nicht wirksam. Treffen beide Schwellen nicht zu
(nur bei ungültigen Stimmen möglich), sagt das Gesetz nichts (`offen`), ebenso bei unmöglichen Zahlen.
@key 10000276/p54/abs1
@key 10000276/p54/abs4 -/
def beschlussGilt (ja nein gueltig abgegeben : Nat) : Wertung :=
  if ja + nein ≠ gueltig ∨ abgegeben < gueltig ∨ abgegeben = 0 then .offen
  else if gueltig < 2 * ja then .ja
  else if abgegeben ≤ 2 * nein then .nein
  else .offen

/-- Die Voraussetzungen der Abs 1 und 4 können nie zugleich erfüllt sein. -/
theorem volksentscheid_nie_beides (ja nein gueltig abgegeben : Nat) (h1 : ja + nein = gueltig) (h2 : gueltig ≤ abgegeben) :
    ¬ (gueltig < 2 * ja ∧ abgegeben ≤ 2 * nein) := by
  omega

example : beschlussGilt 60 40 100 110 = .ja ∧ beschlussGilt 40 60 100 110 = .nein ∧ beschlussGilt 45 45 90 110 = .offen ∧
    beschlussGilt 50 50 100 100 = .nein ∧ beschlussGilt 0 0 0 0 = .offen := by decide
example : volksentscheidZulaessig true false false ⟨2026, 12, 1⟩ = some .ja ∧
    volksentscheidZulaessig true true false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : volksentscheidTerminZulaessig ⟨2026, 11, 1⟩ ⟨2026, 9, 1⟩ = some .ja ∧
    volksentscheidTerminZulaessig ⟨2026, 11, 2⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    volksentscheidTerminZulaessig ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ = some .offen := by decide +kernel

/-! ## §§ 55 und 56: Gemeindevolksbegehren -/

/-- § 55 Abs 1: eigener Wirkungsbereich; keine Abgaben, Tarife und keine Sachen, die ausschließlich eine individuelle
Entscheidung oder Maßnahme erfordern.
@key 10000276/p55/abs1 -/
def begehrenGegenstandZulaessig (eigenerBereich abgabenOderTarife nurIndividuell : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginnBegehrenAlt stichtag (Wertung.ofBool (eigenerBereich && !abgabenOderTarife && !nurIndividuell))

/-- § 55 Abs 2.
@key 10000276/p55/abs2 -/
def begehrenGenugUnterstuetzt (unterschriften w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnBegehrenAlt stichtag (fuenfProzent unterschriften w)

/-- § 55 Abs 3 und 4: schriftlich beim Bürgermeister (Annahme: dort eingebracht; seit 2023 ausdrücklich nicht elektronisch), mit Antrag samt Wortlaut des
Beschlusses, Organ, Bevollmächtigtem, Begründung und Antragslisten.
@key 10000276/p55/abs3
@key 10000276/p55/abs4 -/
def begehrenFormgerecht (schriftlich elektronisch wortlaut organ bevollmaechtigter begruendung listen : Bool)
    (einbringung : Datum) : Option Wertung :=
  seit beginnBegehrenAlt einbringung <|
    Wertung.und (Wertung.ofBool (schriftlich && wortlaut && organ && bevollmaechtigter && begruendung && listen))
      (if !elektronisch then .ja else if Datum.le beginnNeu einbringung then .nein else .offen)

/-- § 56: Entscheidung innerhalb von sechs Monaten nach dem Einlangen. Die Fassung bis 2022 (`LKT12005014`) kannte keine
Entscheidungsfrist (`none`).
@key 10000276/p56/t1 -/
def begehrenEntscheidungRechtzeitig (einlangen entscheidung : Datum) : Option Wertung :=
  seit beginnNeu einlangen (binnenMonaten einlangen entscheidung 6)

/-! ## §§ 57 und 59: Gemeindevolksbefragung -/

/-- § 57 Abs 1: eigener Wirkungsbereich und besondere Bedeutung (Wertung); Anordnung durch Verordnung des Gemeinderates.
@key 10000276/p57/abs1 -/
def befragungAnordnungZulaessig (besondereBedeutung : Wertung) (eigenerBereich abgabenOderTarife nurIndividuell : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit beginn57 stichtag <|
    Wertung.und (Wertung.ofBool (eigenerBereich && !abgabenOderTarife && !nurIndividuell)) besondereBedeutung

/-- § 57 Abs 2: für die ganze Gemeinde oder Teile, mindestens im Bereich eines Wahlsprengels.
@key 10000276/p57/abs2 -/
def gebietZulaessig (ganzeGemeinde mindestensEinWahlsprengel : Bool) : Bool := ganzeGemeinde || mindestensEinWahlsprengel

/-- § 59 Abs 2: Kundmachung an der Amtstafel zwei Wochen lang.
@key 10000276/p59/abs2 -/
def aushangLangGenug (beginn ende : Datum) : Option Wertung :=
  seit beginnNeu beginn (Wertung.ofBool (Datum.le (beginn.plusTage 14) ende))

/-! ## § 60: Bürgerversammlung -/

/-- § 60 Abs 2: Antrag mit 5 v. H. Unterschriften.
@key 10000276/p60/abs2 -/
def versammlungsantragTraegt (unterschriften w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnBegehrenAlt stichtag (fuenfProzent unterschriften w)

/-- § 60 Abs 2: innerhalb von sechs Wochen nach Einlangen des Antrags. -/
def versammlungRechtzeitig (einlangen versammlung : Datum) : Option Wertung :=
  seit beginnBegehrenAlt einlangen (binnenTagen einlangen versammlung 42)

/-! ## § 61a: Petitionen -/

/-- § 61a Abs 2: Anonyme Eingaben und solche ohne erkennbares Begehren müssen nicht behandelt werden; Begehren oder Anregung
allgemeiner Art, nach Abs 1 in Angelegenheiten des eigenen Wirkungsbereiches.
@key 10000276/p61a/abs2 -/
def petitionZuBehandeln (eigenerBereich anonym begehrenErkennbar : Bool) (einlangen : Datum) : Option Wertung :=
  seit beginnNeu einlangen (Wertung.ofBool (eigenerBereich && !anonym && begehrenErkennbar))

/-- § 61a Abs 1 und 3: eigener Wirkungsbereich, mindestens 5 % der Wahlberechtigten unterfertigt, dazu Einbringer und Zustelladresse („ist … zu benennen“,
ohne ausdrückliche Rechtsfolge: fehlt das, `offen`).
@key 10000276/p61a/abs3 -/
def qualifiziertePetition (unterschriften w : Nat) (eigenerBereich einbringerBenannt : Bool) (einlangen : Datum) :
    Option Wertung :=
  seit beginnNeu einlangen <|
    Wertung.und (Wertung.ofBool eigenerBereich)
      (Wertung.und (fuenfProzent unterschriften w) (if einbringerBenannt then .ja else .offen))

/-- § 61a Abs 3: schriftliche Antwort innerhalb von sechs Monaten ab Einlangen. -/
def petitionAntwortRechtzeitig (einlangen antwort : Datum) : Option Wertung :=
  seit beginnNeu einlangen (binnenMonaten einlangen antwort 6)

/-- § 61a Abs 4: Bericht des Bürgermeisters über das vorige Kalenderjahr bis 30. Juni. Ein Bericht vor Ablauf des
Berichtsjahres ist `offen`, ebenso ein Tag zwischen dem 30. Juni und dem nächsten Werktag; Berichtsjahre vor 2023 `none`.
@key 10000276/p61a/abs4 -/
def berichtRechtzeitig (jahrDerEingaben : Nat) (bericht : Datum) : Option Wertung :=
  seit beginnNeu ⟨jahrDerEingaben, 1, 1⟩ <|
    if Datum.lt bericht ⟨jahrDerEingaben + 1, 1, 1⟩ then .offen
    else binnenTagen ⟨jahrDerEingaben + 1, 6, 30⟩ (if Datum.lt bericht ⟨jahrDerEingaben + 1, 6, 30⟩ then
      ⟨jahrDerEingaben + 1, 6, 30⟩ else bericht) 0

/-- Volksbegehren, Bürgerversammlung und qualifizierte Petition haben dieselbe Schwelle. -/
theorem fuenf_prozent_gemeinsam (n w : Nat) :
    begehrenGenugUnterstuetzt n w ⟨2026, 12, 1⟩ = versammlungsantragTraegt n w ⟨2026, 12, 1⟩ ∧
    qualifiziertePetition n w true true ⟨2026, 12, 1⟩ = versammlungsantragTraegt n w ⟨2026, 12, 1⟩ := by
  refine ⟨rfl, ?_⟩
  have h : ∀ x : Wertung, Wertung.und (Wertung.ofBool true) (Wertung.und x .ja) = x := by
    intro x; cases x <;> rfl
  simp only [qualifiziertePetition, versammlungsantragTraegt, ↓reduceIte, h]
  rfl

/-- Gleiche Schwelle, verschiedene Fristen: sechs Monate, sechs Wochen, sechs Monate. -/
theorem fuenf_prozent_fristen :
    begehrenEntscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    versammlungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    petitionAntwortRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

example : begehrenGegenstandZulaessig true false false ⟨2026, 12, 1⟩ = some .ja ∧
    begehrenGegenstandZulaessig true true false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : begehrenGenugUnterstuetzt 100 2000 ⟨2026, 12, 1⟩ = some .ja ∧
    begehrenGenugUnterstuetzt 99 2000 ⟨2026, 12, 1⟩ = some .nein ∧
    begehrenGenugUnterstuetzt 100 2000 ⟨2018, 11, 30⟩ = none := by decide +kernel
example : begehrenFormgerecht true false true true true true true ⟨2026, 12, 1⟩ = some .ja ∧
    begehrenFormgerecht true true true true true true true ⟨2026, 12, 1⟩ = some .nein ∧
    begehrenFormgerecht true true true true true true true ⟨2022, 12, 1⟩ = some .offen := by decide +kernel
example : begehrenEntscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    begehrenEntscheidungRechtzeitig ⟨2022, 9, 1⟩ ⟨2023, 9, 1⟩ = none := by decide +kernel
example : befragungAnordnungZulaessig .offen true false false ⟨2026, 12, 1⟩ = some .offen ∧
    befragungAnordnungZulaessig .ja true false false ⟨2026, 12, 1⟩ = some .ja ∧
    befragungAnordnungZulaessig .ja true true false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : gebietZulaessig false true = true ∧ gebietZulaessig false false = false := by decide
example : aushangLangGenug ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = some .ja ∧ aushangLangGenug ⟨2026, 9, 1⟩ ⟨2026, 9, 14⟩ = some .nein := by
  decide +kernel
example : versammlungsantragTraegt 50 1000 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : versammlungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 13⟩ = some .ja ∧
    versammlungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 14⟩ = some .nein := by decide +kernel
example : petitionZuBehandeln true false true ⟨2026, 12, 1⟩ = some .ja ∧
    petitionZuBehandeln true true true ⟨2026, 12, 1⟩ = some .nein ∧
    petitionZuBehandeln false false true ⟨2026, 12, 1⟩ = some .nein ∧
    petitionZuBehandeln true false true ⟨2022, 12, 1⟩ = none := by decide +kernel
example : qualifiziertePetition 100 2000 true true ⟨2026, 12, 1⟩ = some .ja ∧
    qualifiziertePetition 100 2000 true false ⟨2026, 12, 1⟩ = some .offen ∧
    qualifiziertePetition 99 2000 true false ⟨2026, 12, 1⟩ = some .nein ∧
    qualifiziertePetition 100 2000 false true ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : berichtRechtzeitig 2026 ⟨2027, 6, 30⟩ = some .ja ∧ berichtRechtzeitig 2026 ⟨2027, 7, 1⟩ = some .nein ∧
    berichtRechtzeitig 2028 ⟨2029, 7, 2⟩ = some .offen ∧ berichtRechtzeitig 2026 ⟨2026, 12, 1⟩ = some .offen ∧
    berichtRechtzeitig 2022 ⟨2023, 3, 1⟩ = none := by decide +kernel

end AustrianLawLean.KtnAGO.Volksrechte
