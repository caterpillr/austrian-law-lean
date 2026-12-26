import AustrianLawLean.ArbVG.Kuendigungsverfahren

/-!
# Kündigungs- und Entlassungsschutz: ergänzende Regeln (§§ 105, 106 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 105 (`NOR40245727`),
§ 106 (`NOR12097081`), § 107 (`NOR40123098`); dazu §§ 32, 33 AVG. Vorfassung des § 105 (RIS, Stichtag 1. Juni 2016): `NOR40123097`.
Übergang (§ 272 Abs 31 ArbVG): Der neue letzte Satz des § 105 Abs 3b gilt für Arbeitnehmer, die nach dem 30. Juni 2017 eingestellt werden.

Ergänzt `ArbVG.Kuendigungsanfechtung` (Motiv, Sozialwidrigkeit) und `ArbVG.Kuendigungsverfahren` (Verständigung, Fristen) um Beratung, Rechtfertigung
bei Nachtschwerarbeit und höherem Alter, Klagsrücknahme, unzuständiges Gericht und die Anfechtung der Entlassung.

Zitate:
* **§ 105 Abs 3b Satz 1 ArbVG** (Auszug): „[…] dürfen zur Rechtfertigung der Kündigung des älteren Arbeitnehmers nur dann herangezogen werden, wenn durch die Weiterbeschäftigung betriebliche Interessen erheblich nachteilig berührt werden.“
* **§ 105 Abs 3b Satz 3 ArbVG:** „Dies gilt nicht für Arbeitnehmer, die zum Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet haben.“
* **§ 105 Abs 3b letzter Satz ArbVG, Vorfassung** (`NOR40123097`): „Dies gilt für Arbeitnehmer, die im Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet haben, erst ab Vollendung des zweiten Beschäftigungsjahres im Betrieb oder Unternehmen, dem der Betrieb angehört.“
* **§ 105 Abs 4a ArbVG:** „Bringt der Arbeitnehmer die Anfechtungsklage innerhalb offener Frist bei einem örtlich unzuständigen Gericht ein, so gilt die Klage damit als rechtzeitig eingebracht.“
* **§ 106 Abs 2 Satz 1 ArbVG:** „Die Entlassung kann beim Gericht angefochten werden, wenn ein Anfechtungsgrund im Sinne des § 105 Abs. 3 vorliegt und der betreffende Arbeitnehmer keinen Entlassungsgrund gesetzt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung (RIS-Justiz, Stand 26. Dezember 2026)

Suche »ArbVG §105 Abs3b« (Gericht Justiz, Normsuche): 1 Treffer, RS0132898 (ECLI:AT:OGH0002:2019:RS0132898; 9ObA86/19s, 9ObA96/23t,
8ObA46/24h). Er ergeht zur Vorfassung (BGBl I 2010/101) und betrifft Verhältnisse, die in den ersten zwei Beschäftigungsjahren enden:
»Wiedereingliederungsschwierigkeiten sind bei nach dem 50. Lebensjahr eingestellten Arbeitnehmern, deren Dienstverhältnis in den ersten zwei Beschäftigungsjahren endet, nicht in „besonderem“ Ausmaß zu berücksichtigen, womit aber eine „normale“ Berücksichtigung wie auch sonst verbleibt.«

Entscheidungstextsuche nach ‚105 Abs 3b‘ (Justiz): 13 Treffer, davon zwei Entscheidungen des OLG Linz gelesen (Gericht zweiter Instanz, keine Rechtssätze):

* OLG Linz 11 Ra 46/25a, 23. 2. 2026 (ECLI:AT:OLG0459:2026:0110RA00046.25A.0223.000): Bei Einstellung vor dem 1. 7. 2017 komme die Änderung
  »durch BGBl I 2017/37 bewirkte Änderung des letzten Satzes von § 105 Abs 3b ArbVG vorliegend nicht zum Tragen«.
* OLG Linz 11 Ra 27/25g, 23. 7. 2025 (ECLI:AT:OLG0459:2025:0110RA00027.25G.0723.000), Einstellung 2018, als zusätzliche Begründung: Es finde
  »eine besondere Berücksichtigung von zu erwartenden Schwierigkeiten bei der Wiedereingliederung aufgrund des höheren Lebensalters des Klägers nach § 105 Abs 3b Satz 1 und 2 ArbVG nicht statt«.

Der OGH hat die Reichweite für die neue Fassung in den gelesenen Entscheidungen nicht beurteilt; er ist im RIS dazu nicht gefunden.
Suche »ArbVG §105 Abs3a« und »ArbVG §105 Abs4a«: je 0 Treffer.

## Befunde

* **Ältere (`arbvg_alter_beispiele`):** Wer erst mit 50 oder später und nach dem 30. Juni 2017 eingestellt wurde, hat die besondere
  Berücksichtigung nicht. Wer früher eingestellt wurde, hat sie nach dem zweiten Beschäftigungsjahr doch.
* **Entlassung (`arbvg_entlassung_beispiele`):** Zustimmung des Betriebsrats schließt nur die Sozialwidrigkeit aus, nicht den Motivgrund.
* **Unzuständiges Gericht (`arbvg_gericht_beispiele`):** Nur wenn der Arbeitnehmer beim örtlich unzuständigen Gericht klagt, bleibt die Frist gewahrt.

**Annahmen:** Die Zustimmung des Betriebsrats nach § 106 Abs 2 Satz 2 wirkt nur gegen den Grund nach § 105 Abs 3 Z 2 (Wortlaut). Die 14 Tage des § 105
Abs 4 Satz 5 werden nach §§ 32, 33 AVG (§ 169 ArbVG) gerechnet. Für eine sachlich unzuständige Stelle sagt Abs 4a nichts (`offen`). Die
Beschäftigungsjahre der Vorfassung zählen ab der Einstellung bei ununterbrochener Beschäftigung. Kündigungen vor dem 1. Juli 2017 rechnet das Modell
nicht (`offen`).

## Spannungen

### Reichweite von „Dies gilt nicht“ in § 105 Abs 3b
**Art:** Gerichte

**Wortlaut:** § 105 Abs 3b Satz 3 ArbVG: „Dies gilt nicht für Arbeitnehmer, die zum Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet haben.“
Ob „Dies“ nur die besondere Berücksichtigung des Satzes 2 oder auch die Schranke des Satzes 1 meint, sagt der Text nicht (`NOR40245727`).

**Rechtsprechung:** OLG Linz 11 Ra 27/25g, 23. 7. 2025, als zusätzliche Begründung (weite Lesart, kein OGH): Es finde »eine besondere Berücksichtigung von zu erwartenden Schwierigkeiten bei der Wiedereingliederung aufgrund des höheren Lebensalters des Klägers nach § 105 Abs 3b Satz 1 und 2 ArbVG nicht statt«.

**Modell:** `ArbVG.Kuendigungsschutz105.personBeiAlter` antwortet nur, wenn beide Lesarten dasselbe ergeben;
`ArbVG.Kuendigungsschutz105.personBeiAlterNachOlgLinz` rechnet die weite Lesart. Satz `ArbVG.Kuendigungsschutz105.arbvg_alter_beispiele` zeigt den Unterschied.

## Nicht modelliert

* Die Abwägungen selbst (wesentliche Interessen, betriebliche Erfordernisse, erheblicher Schaden, größere soziale Härte): Wertungen als Eingaben.
* Das Verfahren vor Gericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 106 ArbVG | `arbvg_alter_beispiele`, `arbvg_entlassung_beispiele`, `arbvg_gericht_beispiele`, `arbvg_ruecknahme_beispiele`

namespace AustrianLawLean.ArbVG.Kuendigungsschutz105

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Kuendigungsverfahren (AnfechtungsFrist Rechtzeitigkeit rechtzeitigAm dritterArbeitstag montagBisFreitag)
open AustrianLawLean.ArbVG.Kuendigungsanfechtung (Anfechtender)

/-- **§ 105 Abs 2 Satz 1:** Ist über die Kündigung zu beraten? Auf Verlangen und innerhalb der Frist zur Stellungnahme.
@key p105/abs2/satz1 -/
def beratungGeschuldet (verlangt innerhalbDerStellungnahmefrist : Bool) : Wertung := ofBool (verlangt && innerhalbDerStellungnahmefrist)

/-- **§ 105 Abs 3a:** Dürfen Umstände in der Person zur Rechtfertigung herangezogen werden, soweit sie an sich tragen? Nicht, wenn sie ihre Ursache in
langjähriger Nachtschwerarbeit haben und eine Weiterbeschäftigung ohne erheblichen Schaden möglich ist.
@key p105/abs3a -/
def personBeiNachtschwerarbeit (personRechtfertigt ursacheNachtschwerarbeit ohneErheblichenSchadenWeiterbeschaeftigbar : Wertung) : Wertung :=
  und personRechtfertigt (nicht (und ursacheNachtschwerarbeit ohneErheblichenSchadenWeiterbeschaeftigbar))

/-- **§ 105 Abs 3b letzter Satz:** Ist die Person von der besonderen Behandlung ausgenommen? Nur bei Vollendung des 50. Lebensjahres bei der
Einstellung: nach dem 30. Juni 2017 eingestellt (§ 272 Abs 31) dauerhaft, früher eingestellt nur bis zur Vollendung des zweiten Beschäftigungsjahres
(Vorfassung `NOR40123097`). Kündigungen vor dem 1. Juli 2017 rechnet das Modell nicht (`offen`).
@key p105/abs3b/satz3 -/
def ausnahmeAlter (einstellung kuendigung : Datum) (beiEinstellung50 : Bool) : Wertung :=
  if kuendigung.lt ⟨2017, 7, 1⟩ then offen
  else if !beiEinstellung50 then nein
  else if (⟨2017, 6, 30⟩ : Datum).lt einstellung then ja
  else ofBool (kuendigung.lt (einstellung.plusJahre 2))

/-- § 105 Abs 3b Satz 1 ohne Ausnahme: Höheres Alter trägt bei langjährig Beschäftigten nur bei erheblicher Beeinträchtigung. -/
def mitSchrankeAlter (personRechtfertigt aelter langjaehrig ursacheHoehesAlter erheblichNachteilig : Wertung) : Wertung :=
  und personRechtfertigt (oder (nicht (und aelter (und langjaehrig ursacheHoehesAlter))) erheblichNachteilig)

/-- **§ 105 Abs 3b Satz 1 (mit dem letzten Satz):** Rechtfertigen die Umstände in der Person, wenn sie auch vom höheren Alter kommen? Ist die Person
ausgenommen, ist unklar, ob auch Satz 1 wegfällt: dann steht das Ergebnis nur fest, wenn beide Lesarten übereinstimmen.
@key p105/abs3b/satz1 -/
def personBeiAlter (personRechtfertigt aelter langjaehrig ursacheHoehesAlter erheblichNachteilig : Wertung)
    (einstellung kuendigung : Datum) (beiEinstellung50 : Bool) : Wertung :=
  let m := mitSchrankeAlter personRechtfertigt aelter langjaehrig ursacheHoehesAlter erheblichNachteilig
  match ausnahmeAlter einstellung kuendigung beiEinstellung50 with
  | nein => m
  | ja => if m = personRechtfertigt then m else offen
  | offen => offen

/-- Die weite Lesart der Zusatzbegründung von OLG Linz 11 Ra 27/25g für nach dem 30. Juni 2017 Eingestellte: Auch Satz 1 gilt nicht. Ein OGH-Entscheid
dazu fehlt; für die Vorfassung sagt die Entscheidung nichts, dort bleibt es bei `personBeiAlter`. -/
def personBeiAlterNachOlgLinz (personRechtfertigt aelter langjaehrig ursacheHoehesAlter erheblichNachteilig : Wertung)
    (einstellung kuendigung : Datum) (beiEinstellung50 : Bool) : Wertung :=
  if decide (ausnahmeAlter einstellung kuendigung beiEinstellung50 = ja) && (⟨2017, 6, 30⟩ : Datum).lt einstellung then personRechtfertigt
  else personBeiAlter personRechtfertigt aelter langjaehrig ursacheHoehesAlter erheblichNachteilig einstellung kuendigung beiEinstellung50

/-- Gewicht der Beschäftigungsdauer und der Wiedereingliederungsschwierigkeiten (§ 105 Abs 3b Satz 2 und 3). -/
inductive Beruecksichtigung where
  /-- Besonders zu berücksichtigen. -/
  | besonders
  /-- Wie bei jüngeren Arbeitnehmern (RS0132898). -/
  | gewoehnlich
  /-- Nicht älter: die Regel des Abs 3b greift nicht. -/
  | nichtAelter
  | offen
  deriving DecidableEq, Repr

/-- **§ 105 Abs 3b Satz 2 und letzter Satz:** Wie werden lange Beschäftigung und Wiedereingliederungsschwierigkeiten gewichtet? Wer bei der Einstellung
50 war, aber nicht älter sein soll, ist eine widersprüchliche Eingabe (`offen`).
@key p105/abs3b/satz2 -/
def beruecksichtigungAlter (aelter : Wertung) (einstellung kuendigung : Datum) (beiEinstellung50 : Bool) : Beruecksichtigung :=
  if beiEinstellung50 && decide (aelter = nein) then .offen
  else match ausnahmeAlter einstellung kuendigung beiEinstellung50, aelter with
    | ja, _ => .gewoehnlich
    | offen, _ => .offen
    | nein, ja => .besonders
    | nein, nein => .nichtAelter
    | nein, offen => .offen

/-- **§ 105 Abs 4 Satz 1:** Steht die Verständigung des Betriebsrats vom Ausspruch der Kündigung noch aus?
@key p105/abs4/satz1 -/
def verstaendigungVomAusspruchOffen (ausgesprochen verstaendigt : Bool) : Bool := ausgesprochen && !verstaendigt

/-- **§ 105 Abs 4 Satz 5:** Wirkt die Rücknahme der Klage des Betriebsrats am Tag `heute`? Mit Zustimmung sofort; sonst erst, wenn der verständigte
Arbeitnehmer nicht binnen 14 Tagen ab Verständigung eintritt.
@key p105/abs4/satz5 -/
def klagsruecknahmeWirkt (k : AVG.Fristen.Kalender) (zugestimmt : Bool) (verstaendigt : Datum) (eingetreten : Option Datum) (heute : Datum) : Bool :=
  let bis := Datum.ofTag (AVG.Fristen.fristEndeTage k verstaendigt.toTag 14)
  zugestimmt || (bis.lt heute && (match eingetreten with
    | none => true
    | some d => bis.lt d))

/-- Zuständigkeit des angerufenen Gerichts. -/
inductive Gericht where
  | zustaendig
  | oertlichUnzustaendig
  | andersUnzustaendig
  deriving DecidableEq, Repr

/-- **§ 105 Abs 4a, § 107 Satz 2:** Ist die bei diesem Gericht eingebrachte Klage rechtzeitig? Abs 4a nennt nur die Klage des Arbeitnehmers beim örtlich
unzuständigen Gericht. Für die Klage des Betriebsrats und für andere Unzuständigkeit sagt das Gesetz nichts, nur eine verspätete Klage bleibt verspätet.
@key p105/abs4a
@key p107/t1/satz2 -/
def rechtzeitigBeiGericht (f : AnfechtungsFrist) (wer : Anfechtender) (g : Gericht) (tag : Datum) : Rechtzeitigkeit :=
  let ungeregelt : Rechtzeitigkeit := match rechtzeitigAm f tag with
    | .innerhalbDerFrist => .offen
    | r => r
  match g, wer with
  | .zustaendig, _ => rechtzeitigAm f tag
  | .oertlichUnzustaendig, .arbeitnehmer => rechtzeitigAm f tag
  | .oertlichUnzustaendig, .betriebsrat => ungeregelt
  | .andersUnzustaendig, _ => ungeregelt

/-- **§ 106 Abs 1:** Ist eine Pflicht offen oder versäumt? Verständigt ist unverzüglich (Wertung `unverzueglich`), und auf Verlangen ist innerhalb von drei
Arbeitstagen nach der Verständigung zu beraten.
@key p106/abs1 -/
def entlassungPflichtOffen (istArbeitstag : Datum → Bool) (verstaendigt : Option Datum) (unverzueglich : Wertung) (beratungVerlangt : Bool)
    (beraten : Option Datum) : Wertung :=
  match verstaendigt with
  | none => ja
  | some v => oder (nicht unverzueglich) (ofBool (beratungVerlangt && (match beraten with
    | none => true
    | some b => (dritterArbeitstag istArbeitstag v).lt b)))

/-- **§ 106 Abs 2 Satz 1 und 2:** Ist die Entlassung anfechtbar? Ein Grund nach § 105 Abs 3 (Motiv oder Sozialwidrigkeit, letztere ohne Zustimmung des
Betriebsrats) und kein gesetzter Entlassungsgrund.
@key p106/abs2/satz1
@key p106/abs2/satz2 -/
def entlassungAnfechtbar (motivGrund sozialwidrig : Wertung) (betriebsratZugestimmt : Bool) (entlassungsgrundGesetzt : Wertung) : Wertung :=
  und (oder motivGrund (und sozialwidrig (ofBool (!betriebsratZugestimmt)))) (nicht entlassungsgrundGesetzt)

/-- Rechtzeitigkeit als Wertung: `ja` in der Frist. -/
def inDerFrist : Rechtzeitigkeit → Wertung
  | .innerhalbDerFrist => ja
  | .nachFristende => nein
  | .keinAnfechtungsrecht => nein
  | .offen => offen

/-- **§ 106 Abs 2 Satz 3 mit § 105 Abs 4a, 5 und 7:** Wird die Entlassung rechtsunwirksam? Die Klage muss rechtzeitig sein (Abs 4 und 4a; die Fristen
rechnet `Kuendigungsverfahren.anfechtungsfrist`), ein Motivgrund muss glaubhaft gemacht und darf nicht von einem wahrscheinlicheren anderen Motiv
verdrängt sein (Abs 5), Abs 6 steht in Satz 2; mit Stattgabe ist die Entlassung rechtsunwirksam (Abs 7).
@key p106/abs2/satz3 -/
def entlassungRechtsunwirksam (frist : AnfechtungsFrist) (wer : Anfechtender) (g : Gericht) (tag : Datum)
    (motivGlaubhaft anderesMotivWahrscheinlicher sozialwidrig : Wertung) (betriebsratZugestimmt : Bool) (entlassungsgrundGesetzt : Wertung) : Wertung :=
  und (inDerFrist (rechtzeitigBeiGericht frist wer g tag))
    (entlassungAnfechtbar (und motivGlaubhaft (nicht anderesMotivWahrscheinlicher)) sozialwidrig betriebsratZugestimmt entlassungsgrundGesetzt)

/-! ## Beispiele -/

theorem arbvg_beratung105_beispiele :
    beratungGeschuldet true true = ja ∧ beratungGeschuldet true false = nein ∧ beratungGeschuldet false true = nein ∧
    verstaendigungVomAusspruchOffen true false = true ∧ verstaendigungVomAusspruchOffen true true = false ∧
    verstaendigungVomAusspruchOffen false false = false := by
  decide

theorem arbvg_alter_beispiele :
    personBeiNachtschwerarbeit ja ja ja = nein ∧ personBeiNachtschwerarbeit ja nein ja = ja ∧ personBeiNachtschwerarbeit ja ja nein = ja ∧
    personBeiNachtschwerarbeit nein nein nein = nein ∧ personBeiNachtschwerarbeit ja offen ja = offen ∧
    -- eingestellt 2018, mit 50 oder älter: nur offen, wenn die Lesarten auseinandergehen
    personBeiAlter ja ja ja ja nein ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = nein ∧ personBeiAlter ja ja ja ja ja ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = ja ∧
    personBeiAlter ja ja nein ja nein ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = ja ∧ personBeiAlter ja nein ja ja nein ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = ja ∧
    personBeiAlter ja ja ja ja nein ⟨2018, 1, 1⟩ ⟨2026, 3, 1⟩ true = offen ∧ personBeiAlter ja ja ja ja ja ⟨2018, 1, 1⟩ ⟨2026, 3, 1⟩ true = ja ∧
    personBeiAlter nein ja ja ja nein ⟨2018, 1, 1⟩ ⟨2026, 3, 1⟩ true = nein ∧
    personBeiAlterNachOlgLinz ja ja ja ja nein ⟨2018, 1, 1⟩ ⟨2026, 3, 1⟩ true = ja ∧
    -- Stichtag der Einstellung: 30. 6. 2017 alt (nach zwei Jahren volle Regel), 1. 7. 2017 neu
    personBeiAlter ja ja ja ja nein ⟨2017, 6, 30⟩ ⟨2026, 3, 1⟩ true = nein ∧ personBeiAlter ja ja ja ja nein ⟨2017, 7, 1⟩ ⟨2026, 3, 1⟩ true = offen ∧
    personBeiAlterNachOlgLinz ja ja ja ja nein ⟨2017, 6, 30⟩ ⟨2026, 3, 1⟩ true = nein ∧
    -- in den ersten zwei Jahren: die weite Lesart gilt nur für die neue Fassung
    personBeiAlterNachOlgLinz ja ja ja ja nein ⟨2017, 6, 30⟩ ⟨2018, 1, 1⟩ true = offen ∧
    personBeiAlterNachOlgLinz ja ja ja ja nein ⟨2017, 7, 1⟩ ⟨2018, 1, 1⟩ true = ja ∧
    personBeiAlterNachOlgLinz ja ja ja ja nein ⟨2016, 3, 1⟩ ⟨2017, 8, 1⟩ true = offen ∧
    personBeiAlterNachOlgLinz ja ja ja ja nein ⟨2018, 1, 1⟩ ⟨2026, 3, 1⟩ false = nein ∧
    personBeiAlter ja ja ja ja nein ⟨2010, 3, 1⟩ ⟨2016, 3, 1⟩ false = offen ∧
    -- Vorfassung: 2015 mit 52 eingestellt, heute (2026) gilt die volle Regel; in den ersten zwei Jahren nicht
    beruecksichtigungAlter ja ⟨2015, 3, 1⟩ ⟨2026, 3, 1⟩ true = .besonders ∧
    beruecksichtigungAlter ja ⟨2017, 3, 1⟩ ⟨2019, 2, 28⟩ true = .gewoehnlich ∧ beruecksichtigungAlter ja ⟨2017, 3, 1⟩ ⟨2019, 3, 1⟩ true = .besonders ∧
    ausnahmeAlter ⟨2015, 3, 1⟩ ⟨2017, 6, 30⟩ true = offen ∧ ausnahmeAlter ⟨2016, 3, 1⟩ ⟨2017, 7, 1⟩ true = ja ∧
    beruecksichtigungAlter ja ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = .besonders ∧ beruecksichtigungAlter ja ⟨2018, 1, 1⟩ ⟨2026, 3, 1⟩ true = .gewoehnlich ∧
    beruecksichtigungAlter nein ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = .nichtAelter ∧ beruecksichtigungAlter offen ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = .offen ∧
    beruecksichtigungAlter nein ⟨2015, 3, 1⟩ ⟨2026, 3, 1⟩ true = .offen ∧
    beruecksichtigungAlter ja ⟨2010, 3, 1⟩ ⟨2016, 3, 1⟩ false = .offen := by
  decide +kernel

theorem arbvg_ruecknahme_beispiele :
    klagsruecknahmeWirkt kalender2026 true ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = true ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 3⟩ none ⟨2026, 3, 17⟩ = false ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 3⟩ none ⟨2026, 3, 18⟩ = true ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ = false ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ none ⟨2026, 3, 17⟩ = true ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 16⟩) ⟨2026, 3, 17⟩ = false ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) ⟨2026, 3, 18⟩ = true := by
  decide +kernel

theorem arbvg_gericht_beispiele :
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .oertlichUnzustaendig ⟨2026, 3, 16⟩ = .innerhalbDerFrist ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .oertlichUnzustaendig ⟨2026, 3, 17⟩ = .nachFristende ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .betriebsrat .oertlichUnzustaendig ⟨2026, 3, 16⟩ = .offen ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .betriebsrat .oertlichUnzustaendig ⟨2026, 3, 17⟩ = .nachFristende ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .betriebsrat .zustaendig ⟨2026, 3, 1⟩ = .innerhalbDerFrist ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .andersUnzustaendig ⟨2026, 3, 16⟩ = .offen ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .andersUnzustaendig ⟨2026, 3, 17⟩ = .nachFristende ∧
    rechtzeitigBeiGericht .keinAnfechtungsrecht .arbeitnehmer .oertlichUnzustaendig ⟨2026, 3, 1⟩ = .keinAnfechtungsrecht := by
  decide

theorem arbvg_entlassung_beispiele :
    entlassungAnfechtbar ja nein true nein = ja ∧ entlassungAnfechtbar nein ja false nein = ja ∧ entlassungAnfechtbar nein ja true nein = nein ∧
    entlassungAnfechtbar ja ja false ja = nein ∧ entlassungAnfechtbar nein nein false nein = nein ∧ entlassungAnfechtbar ja nein false offen = offen ∧
    entlassungPflichtOffen montagBisFreitag none ja false none = ja ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) ja false none = nein ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) nein false none = ja ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) offen false none = offen ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) ja true (some ⟨2026, 3, 5⟩) = nein ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) ja true (some ⟨2026, 3, 6⟩) = ja ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) ja true none = ja ∧
    entlassungRechtsunwirksam (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .zustaendig ⟨2026, 3, 16⟩ ja nein nein false nein = ja ∧
    entlassungRechtsunwirksam (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .zustaendig ⟨2026, 3, 17⟩ ja nein nein false nein = nein ∧
    entlassungRechtsunwirksam (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .zustaendig ⟨2026, 3, 16⟩ ja ja nein false nein = nein ∧
    entlassungRechtsunwirksam (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .zustaendig ⟨2026, 3, 16⟩ nein nein ja false nein = ja ∧
    entlassungRechtsunwirksam (.bis ⟨2026, 3, 16⟩) .arbeitnehmer .zustaendig ⟨2026, 3, 16⟩ nein nein ja true nein = nein ∧
    entlassungRechtsunwirksam (.bis ⟨2026, 3, 16⟩) .betriebsrat .oertlichUnzustaendig ⟨2026, 3, 16⟩ ja nein nein false nein = offen ∧
    entlassungRechtsunwirksam .keinAnfechtungsrecht .arbeitnehmer .zustaendig ⟨2026, 3, 16⟩ ja nein nein false nein = nein := by
  decide +kernel

end AustrianLawLean.ArbVG.Kuendigungsschutz105
