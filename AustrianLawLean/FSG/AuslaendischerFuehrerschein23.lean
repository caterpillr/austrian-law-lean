import AustrianLawLean.FSG.Mindestalter6

/-!
# Fahren mit einem ausländischen Führerschein (§ 23 Abs 1, 2, 5 und 6 FSG)

Wer mit einem Führerschein aus einem Nicht-EWR-Staat nach Österreich zieht, darf nur sechs Monate ab der Begründung des Wohnsitzes weiterfahren. Ohne Wohnsitz sind es zwölf Monate ab der Einreise.
EWR-Führerscheine stehen in `FSG/Geltung1`, die Umschreibung in `FSG/Umschreibung23`.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 23 (`NOR40277411`), § 1 (`NOR40277397`), Gesetzesnummer `10012723`. Gerechnet wird ab dem 1. September 2023 (§ 43 Abs 34 FSG: Abs 1 und 5 in der
Fassung BGBl. I Nr. 90/2023); davor ist die Antwort `offen`. Die beiden Funktionen zum Nachweis (Abs 6) und `fristVerstrichen` nehmen keine Fassungsgrenze und gelten für den heutigen Text (§ 43 Abs 36: Abs 6 seit
1. September 2026).

§ 23 Abs 1 FSG (Schlussteil, Satz 1): „in einem Nicht-EWR-Staat erteilten Lenkberechtigung durch Personen mit Wohnsitz (§ 5 Abs. 1 Z 1) im Bundesgebiet ist zulässig, wenn seit dessen Begründung nicht mehr als sechs
Monate verstrichen sind und der Besitzer der Lenkberechtigung das 18. Lebensjahr (16. Lebensjahr im Fall der Klasse A1) vollendet hat.“

§ 23 Abs 1 FSG (Satz 2): „Die Behörde hat auf Antrag diese Frist um weitere sechs Monate zu verlängern, wenn sich der Antragsteller nachweislich aus beruflichen Gründen oder zum Zwecke der Ausbildung nicht länger
als ein Jahr in Österreich aufhalten wird.“

§ 23 Abs 1 FSG (Satz 4): „Das Lenken von Kraftfahrzeugen nach Verstreichen der genannten Fristen stellt eine Übertretung nach § 37 Abs. 1 dar.“

§ 1 Abs 3 FSG (Auszug): „nur zulässig mit einer von der Behörde erteilten gültigen Lenkberechtigung für die Klasse (§ 2), in die das Kraftfahrzeug fällt.“

§ 23 Abs 5 FSG (Satz 2): „Das Lenken von Motorfahrrädern und vierrädrigen Leichtkraftfahrzeugen durch Personen ohne Wohnsitz im Bundesgebiet (§ 5 Abs. 1 Z 1) ist nur zulässig, wenn der Lenker zumindest im Besitz der Lenkberechtigung der Klasse AM ist und das 15. Lebensjahr vollendet hat.“

§ 23 Abs 6 FSG (Satz 3): „Wird der vorgeschriebene internationale Führerschein nicht mitgeführt oder nicht vorgewiesen, so stellt dies kein Lenken ohne gültige Lenkberechtigung, sondern eine Übertretung gemäß § 37 Abs. 1 dar.“

Art 3 Abs 1 Verordnung (EU) 2022/1280 (CELEX `32022R1280`): ‚Von der Ukraine ausgestellte gültige Führerscheine werden im Gebiet der Union anerkannt, wenn ihren Inhabern gemäß der Richtlinie 2001/55/EG und dem
Durchführungsbeschluss (EU) 2022/382 vorübergehender Schutz oder angemessener Schutz nach nationalem Recht gewährt wird, und zwar bis zu dem Zeitpunkt, zu dem dieser vorübergehende Schutz endet.‘

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §23“ (38 Rechtssätze, die hier genannten gelesen), LVwG zur selben Norm mit den Suchworten ‚Wohnsitz Monate‘ (56 Treffer), VfGH „FührerscheinG §23“ und „FSG §23“
(je 0 Treffer), OGH „FSG §23“ (0 Treffer). Zur Norm „FSG 1997 §23“ mit ‚Ukraine Führerschein Vertriebene Wohnsitz sechs Monate‘ bei den LVwG und mit ‚Übersetzung internationaler Führerschein‘ beim VwGH: je 0 Treffer.

* VwGH 23. 4. 2013, 2013/02/0010 (ECLI:AT:VWGH:2013:2013020010.X02): »Der Sachverhalt des Lenkens eines Fahrzeuges mit einer mehr als sechs Monate nach Begründung des Wohnsitzes in Österreich erworbenen ausländischen
  Lenkberechtigung findet im Tatbestand des § 23 Abs. 1 FSG 1997 keine Deckung.«
* VwGH 15. 9. 2026, Ra 2025/11/0188 (ECLI:AT:VWGH:2026:RA2025110188.L07): Die Erteilung nach § 23 Abs 3 lässt die ausländische Berechtigung im Ausstellungsstaat unberührt; eine österreichische Entziehung bringt sie nicht
  zum Erlöschen.
* VwGH 23. 4. 2013, 2013/02/0010 (ECLI:AT:VWGH:2013:2013020010.X01): Abs 1 hat nach den Erläuterungen jene Fälle im Auge, in denen die Berechtigung bei der Begründung des Wohnsitzes schon besessen wurde.
* LVwG Vorarlberg 24. 10. 2024, LVwG-411-77/2024-R19 (ECLI:AT:LVWGVO:2024:LVwG.411.77.2024.R19, Volltext): Wer nach den sechs Monaten weder Umschreibung noch Verlängerung beantragt hat, darf nicht mehr lenken;
  die ausländische Lenkberechtigung erlischt dadurch nicht.
* LVwG Wien 12. 4. 2023, VGW-131/024/4073/2023 (ECLI:AT:LVWGWI:2023:VGW.131.024.4073.2023, Volltext): Für einen EWR-Führerschein ist § 23 Abs 1 nicht einschlägig.

## Befunde

**Befund:** Die sechs Monate zählen ab der Begründung des Wohnsitzes, nicht ab Einreise oder Meldung; der letzte Tag ist der gleiche Monatstag sechs Monate später (`fsg_sechs_monate_grenze`).

**Befund:** Für Staaten ohne eines der vier Übereinkommen gibt Abs 1 keine Erlaubnis; dann bleibt § 1 Abs 3, der eine österreichische Lenkberechtigung verlangt (`fsg_ohne_abkommen`).

**Befund:** Ein Antrag auf Umschreibung verlängert die Frist nicht; verlängern kann nur die Behörde nach Abs 1 Satz 2, und die Bestätigung nach Abs 3c endet spätestens sechs Monate nach Begründung des Wohnsitzes
(`FSG/Umschreibung23`).

## Spannungen

**Wortlautfragen:**

* Abs 5 Satz 2 nennt für Motorfahrräder ohne Wohnsitz nur eine notwendige Bedingung (‚nur zulässig, wenn‘). Ob zusätzlich die zwölf Monate und die Abkommen des Satzes 1 gelten, sagt er nicht; das Modell antwortet `offen`, wenn er erfüllt ist.

## Annahmen

* Die Lenkberechtigung muss gültig sein; Staat, Gültigkeit und Vertragsstaat sind Eingaben, die Staaten der Übereinkommen führt das Modul nicht.
* **Lesart:** Wurde die Berechtigung nach der Begründung, aber innerhalb der sechs Monate erworben, bleibt es `offen` (VwGH oben nennt nur den späteren Erwerb).
* **Lesart:** Die zwölf Monate ab Eintritt enden am gleichen Monatstag; jede neue Einreise wird nicht geprüft.
* Fristen: materielle Frist, bloßer Zeitablauf rückt nicht.

## Nicht modelliert

* Ob jemand vorübergehenden Schutz hat (Eingabe). Die Verordnung (EU) 2022/1280 gilt nur, solange der Schutz dauert (Art 9 Abs 2); nach dem Durchführungsbeschluss (EU) 2025/1460 (CELEX `32025D1460`) ist er bis 4. März 2027
  verlängert, spätere Änderungen sind nicht erfasst.
* § 30 FSG (Entziehung einer ausländischen Berechtigung, Abs 2 etwa bei Wohnsitz in Österreich oder Erwerb während einer österreichischen Entziehung): hier nicht gerechnet. Die Funktionen nehmen nur an, dass die
  Berechtigung gültig ist.
* Übertretungen nach § 14 (Mitführen) und bilaterale Staatsverträge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 1, 2, 5, 6 FSG (ausländischer Führerschein: sechs Monate, zwölf Monate, Verlängerung, Übersetzung) | `fsg_sechs_monate_grenze`, `fsg_sechs_monate_monatsende`, `fsg_ohne_abkommen`, `fsg_ohne_wohnsitz_grenze`, `fsg_nachweis_faelle`

set_option autoImplicit false

namespace AustrianLawLean.FSG.AuslaendischerFuehrerschein23

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 23 Abs 1 Satz 1: das Alter, 18 Jahre, bei der Klasse A1 16. -/
def mindestalterJahre (klasseA1 : Bool) : Nat := if klasseA1 then 16 else 18

/-- § 23 Abs 1: der letzte Tag der Frist, sechs Monate nach der Begründung des Wohnsitzes, verlängert um weitere sechs.

* @key 10012723/p23/abs1/s1/satz1 -/
def letzterTag (begruendung : Datum) (verlaengert : Bool) : Datum :=
  Datum.plusMonate begruendung (if verlaengert then 12 else 6)

/-- § 23 Abs 1 Satz 2: Muss die Behörde die Frist auf Antrag verlängern? Nur wenn der Aufenthalt nachweislich beruflich oder zur Ausbildung ist und höchstens ein Jahr dauern wird.

* @key 10012723/p23/abs1/s1/satz2 -/
def verlaengerungZuGewaehren (antrag beruflichOderAusbildung hoechstensEinJahr : Wertung) : Wertung :=
  und antrag (und beruflichOderAusbildung hoechstensEinJahr)

/-- § 23 Abs 1 Satz 3: Ist eine gewährte Verlängerung zu widerrufen? Wenn Gründe für eine Entziehung vorliegen.

* @key 10012723/p23/abs1/s1/satz3 -/
def verlaengerungZuWiderrufen (verlaengert entziehungsgruende : Wertung) : Wertung := und verlaengert entziehungsgruende

/-- Die Lage beim Fahren mit einem Führerschein aus einem Nicht-EWR-Staat (mit Wohnsitz in Österreich). -/
structure MitWohnsitz where
  /-- Der Staat ist Vertragspartei eines der vier Übereinkommen. -/
  abkommen : Wertung
  /-- Die ausländische Lenkberechtigung ist gültig. -/
  gueltig : Wertung
  /-- Geburtstag. -/
  geburt : Datum
  /-- Gelenkte Klasse ist A1. -/
  klasseA1 : Bool
  /-- Tag, an dem der Wohnsitz begründet wurde. -/
  begruendung : Datum
  /-- Tag, an dem die ausländische Berechtigung erworben wurde. -/
  erworben : Datum
  /-- Die Behörde hat die Frist verlängert und nicht widerrufen. -/
  verlaengert : Bool

/-- War die Berechtigung bei der Begründung des Wohnsitzes schon da? Später als sechs Monate danach erworben: nein; dazwischen offen. -/
def erwerbPasst (begruendung erworben : Datum) : Wertung :=
  if Datum.le erworben begruendung then .ja
  else if Datum.lt (Datum.plusMonate begruendung 6) erworben then .nein
  else .offen

/-- § 23 Abs 1 mit § 1 Abs 3: Darf man am `tag` mit diesem Führerschein fahren? Vor dem 1. September 2023 `offen`.

* @key 10012723/p23/abs1/satz1
* @key 10012723/p23/abs1/z1
* @key 10012723/p23/abs1/z2
* @key 10012723/p23/abs1/z3
* @key 10012723/p23/abs1/z4
* @key 10012723/p23/abs1/s1/satz4 -/
def darfMitWohnsitz (l : MitWohnsitz) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2023, 9, 1⟩ tag
    (und l.abkommen (und l.gueltig (und (erwerbPasst l.begruendung l.erworben)
      (ofBool (Datum.le tag (letzterTag l.begruendung l.verlaengert) && Datum.vollendetAmAnfang l.geburt tag (mindestalterJahre l.klasseA1))))))

/-- § 23 Abs 1 Satz 4: Sind die Fristen am `tag` verstrichen? Dann ist das Lenken eine Verwaltungsübertretung nach § 37 Abs 1. `false` sagt nicht, dass das Lenken erlaubt ist: Abkommen, Gültigkeit, Alter und Zeitpunkt
    des Erwerbs prüft `darfMitWohnsitz`. -/
def fristVerstrichen (l : MitWohnsitz) (tag : Datum) : Bool := Datum.lt (letzterTag l.begruendung l.verlaengert) tag

/-- § 23 Abs 2: Diplomaten, Konsularbeamte, Verwaltungs- und technisches Personal der Vertretungen und Angestellte internationaler Organisationen mit gültiger Legitimationskarte dürfen während des ganzen
    Aufenthaltes fahren. `ohneKarte`: keine Aussage (`offen`).

* @key 10012723/p23/abs2 -/
def darfMitLegitimationskarte (berechtigtePerson : Bool) (karteGueltig gueltig : Wertung) : Wertung :=
  if berechtigtePerson then und karteGueltig gueltig else .offen

/-- § 23 Abs 5 Satz 1: Ohne Wohnsitz darf man zwölf Monate ab dem Eintritt in das Bundesgebiet fahren, mit 18 (A1: 16).

* @key 10012723/p23/abs5/satz1
* @key 10012723/p23/abs5/z1
* @key 10012723/p23/abs5/z2
* @key 10012723/p23/abs5/z3
* @key 10012723/p23/abs5/z4
* @key 10012723/p23/abs5/s1/satz1 -/
def darfOhneWohnsitz (abkommen gueltig : Wertung) (geburt : Datum) (klasseA1 : Bool) (eintritt tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2023, 9, 1⟩ tag
    (und abkommen (und gueltig (ofBool (Datum.le tag (Datum.plusMonate eintritt 12) && Datum.vollendetAmAnfang geburt tag (mindestalterJahre klasseA1)))))

/-- § 23 Abs 5 Satz 2: Motorfahrrad und vierrädriges Leichtkraftfahrzeug ohne Wohnsitz. Ohne Klasse AM oder unter 15 nein; sonst sagt der Satz nur die Bedingung (`offen`).

* @key 10012723/p23/abs5/s1/satz2 -/
def mopedOhneWohnsitz (klasseAM : Bool) (geburt tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2023, 9, 1⟩ tag (if klasseAM && Datum.vollendetAmAnfang geburt tag 15 then .offen else .nein)

/-- Art 3 Abs 1 Verordnung (EU) 2022/1280: Ein gültiger ukrainischer Führerschein wird bei vorübergehendem Schutz anerkannt. Ohne diesen Schutz sagt die Verordnung nichts. -/
def ukraineMitSchutz (ukrainischerFuehrerschein gueltig schutz : Wertung) : Wertung :=
  if und ukrainischerFuehrerschein (und gueltig schutz) = .ja then .ja else .offen

/-- Sprache und Form des nationalen Führerscheins (§ 23 Abs 6 Satz 2). -/
structure Form where
  deutsch : Bool
  genferMuster : Bool
  richtlinie91 : Bool
  wienerMuster : Bool

/-- § 23 Abs 6 Satz 1 und 2: Genügt der Nachweis? Der nationale Führerschein muss vorliegen; ist er nicht deutsch und nicht in einem der drei Muster, braucht es dazu einen internationalen Führerschein oder eine
    Übersetzung.

* @key 10012723/p23/abs6/satz1
* @key 10012723/p23/abs6/satz2 -/
def nachweisGenuegt (nationaler : Bool) (f : Form) (internationaler uebersetzung : Bool) : Bool :=
  nationaler && (f.deutsch || f.genferMuster || f.richtlinie91 || f.wienerMuster || internationaler || uebersetzung)

/-- Die Folge eines fehlenden Nachweises. -/
inductive Folge where
  | keine
  | uebertretung
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 23 Abs 6 Satz 3: Fehlt der vorgeschriebene internationale Führerschein, ist es eine Übertretung nach § 37 Abs 1 und kein Lenken ohne Lenkberechtigung. Zum fehlenden nationalen Führerschein sagt der Satz nichts.

* @key 10012723/p23/abs6/satz3 -/
def folgeFehlenderNachweis (nationaler internationalerVorgeschrieben internationalerFehlt : Bool) : Folge :=
  if !nationaler then .nichtGeregelt
  else if internationalerVorgeschrieben && internationalerFehlt then .uebertretung
  else .keine

/-- Die Beispiellage: 1990 geboren, Vertragsstaat, Wohnsitz seit 10. März 2026, Führerschein von 2015. -/
def beispiel : MitWohnsitz := ⟨.ja, .ja, ⟨1990, 1, 1⟩, false, ⟨2026, 3, 10⟩, ⟨2015, 1, 1⟩, false⟩

/-- Sechs Monate ab Begründung: am 10. September 2026 noch ja, am 11. nein; verlängert bis 10. März 2027. -/
theorem fsg_sechs_monate_grenze :
    darfMitWohnsitz beispiel ⟨2026, 9, 10⟩ = .ja ∧ darfMitWohnsitz beispiel ⟨2026, 9, 11⟩ = .nein ∧
    fristVerstrichen beispiel ⟨2026, 9, 10⟩ = false ∧ fristVerstrichen beispiel ⟨2026, 9, 11⟩ = true ∧
    darfMitWohnsitz { beispiel with verlaengert := true } ⟨2027, 3, 10⟩ = .ja ∧ darfMitWohnsitz { beispiel with verlaengert := true } ⟨2027, 3, 11⟩ = .nein ∧
    darfMitWohnsitz { beispiel with begruendung := ⟨2023, 1, 1⟩ } ⟨2023, 8, 31⟩ = .offen := by
  decide +kernel

/-- Begründung am 31. August: sechs Monate enden am 28. Februar (im Schaltjahr am 29.), verlängert am 31. August. -/
theorem fsg_sechs_monate_monatsende :
    darfMitWohnsitz { beispiel with begruendung := ⟨2026, 8, 31⟩ } ⟨2027, 2, 28⟩ = .ja ∧ darfMitWohnsitz { beispiel with begruendung := ⟨2026, 8, 31⟩ } ⟨2027, 3, 1⟩ = .nein ∧
    letzterTag ⟨2027, 8, 31⟩ false = ⟨2028, 2, 29⟩ ∧ letzterTag ⟨2026, 8, 31⟩ true = ⟨2027, 8, 31⟩ := by
  decide +kernel

/-- Ohne Abkommen oder ohne gültige Berechtigung nein, unbekannt offen; Alter 18, bei A1 16; später erworben nein, dazwischen offen. -/
theorem fsg_ohne_abkommen :
    darfMitWohnsitz { beispiel with abkommen := .nein } ⟨2026, 4, 1⟩ = .nein ∧ darfMitWohnsitz { beispiel with abkommen := .offen } ⟨2026, 4, 1⟩ = .offen ∧
    darfMitWohnsitz { beispiel with abkommen := .offen } ⟨2026, 10, 1⟩ = .nein ∧ darfMitWohnsitz { beispiel with gueltig := .nein } ⟨2026, 4, 1⟩ = .nein ∧
    darfMitWohnsitz { beispiel with geburt := ⟨2008, 4, 2⟩ } ⟨2026, 4, 1⟩ = .nein ∧ darfMitWohnsitz { beispiel with geburt := ⟨2008, 4, 1⟩ } ⟨2026, 4, 1⟩ = .ja ∧
    darfMitWohnsitz { beispiel with geburt := ⟨2010, 4, 1⟩, klasseA1 := true } ⟨2026, 4, 1⟩ = .ja ∧
    darfMitWohnsitz { beispiel with geburt := ⟨2010, 4, 2⟩, klasseA1 := true } ⟨2026, 4, 1⟩ = .nein ∧
    erwerbPasst ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧ erwerbPasst ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = .offen ∧
    erwerbPasst ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = .offen ∧ erwerbPasst ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = .nein := by
  decide +kernel

/-- Verlängerung nur mit allen drei Punkten; Widerruf nur bei Entziehungsgründen. -/
theorem fsg_verlaengerung_faelle :
    verlaengerungZuGewaehren .ja .ja .ja = .ja ∧ verlaengerungZuGewaehren .nein .ja .ja = .nein ∧ verlaengerungZuGewaehren .ja .nein .ja = .nein ∧
    verlaengerungZuGewaehren .ja .ja .nein = .nein ∧ verlaengerungZuGewaehren .ja .offen .ja = .offen ∧
    verlaengerungZuWiderrufen .ja .ja = .ja ∧ verlaengerungZuWiderrufen .ja .nein = .nein ∧ verlaengerungZuWiderrufen .nein .ja = .nein := by
  decide

/-- Ohne Wohnsitz: zwölf Monate ab Eintritt; Moped nur ab 15 mit AM, sonst nein. -/
theorem fsg_ohne_wohnsitz_grenze :
    darfOhneWohnsitz .ja .ja ⟨1990, 1, 1⟩ false ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    darfOhneWohnsitz .ja .ja ⟨1990, 1, 1⟩ false ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
    darfOhneWohnsitz .nein .ja ⟨1990, 1, 1⟩ false ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein ∧
    darfOhneWohnsitz .ja .ja ⟨2008, 4, 2⟩ false ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = .nein ∧
    mopedOhneWohnsitz true ⟨2011, 4, 1⟩ ⟨2026, 4, 1⟩ = .offen ∧ mopedOhneWohnsitz true ⟨2011, 4, 2⟩ ⟨2026, 4, 1⟩ = .nein ∧
    mopedOhneWohnsitz false ⟨1990, 4, 2⟩ ⟨2026, 4, 1⟩ = .nein ∧
    darfMitLegitimationskarte true .ja .ja = .ja ∧ darfMitLegitimationskarte true .nein .ja = .nein ∧ darfMitLegitimationskarte false .ja .ja = .offen ∧
    ukraineMitSchutz .ja .ja .ja = .ja ∧ ukraineMitSchutz .ja .ja .nein = .offen ∧ ukraineMitSchutz .ja .nein .ja = .offen ∧ ukraineMitSchutz .nein .ja .ja = .offen := by
  decide +kernel

/-- Deutsch oder eines der Muster genügt allein; sonst braucht es internationalen Führerschein oder Übersetzung; der nationale ist immer nötig. -/
theorem fsg_nachweis_faelle :
    nachweisGenuegt true ⟨true, false, false, false⟩ false false = true ∧ nachweisGenuegt true ⟨false, true, false, false⟩ false false = true ∧
    nachweisGenuegt true ⟨false, false, true, false⟩ false false = true ∧ nachweisGenuegt true ⟨false, false, false, true⟩ false false = true ∧
    nachweisGenuegt true ⟨false, false, false, false⟩ true false = true ∧ nachweisGenuegt true ⟨false, false, false, false⟩ false true = true ∧
    nachweisGenuegt true ⟨false, false, false, false⟩ false false = false ∧ nachweisGenuegt false ⟨true, true, true, true⟩ true true = false ∧
    folgeFehlenderNachweis true true true = .uebertretung ∧ folgeFehlenderNachweis true true false = .keine ∧ folgeFehlenderNachweis true false true = .keine ∧
    folgeFehlenderNachweis false true true = .nichtGeregelt := by
  decide

/-- Die Antworten beginnen mit dem 1. September 2023. -/
theorem fsg_ausland_stichtage :
    darfMitWohnsitz { beispiel with begruendung := ⟨2023, 6, 1⟩ } ⟨2023, 9, 1⟩ = .ja ∧ darfMitWohnsitz { beispiel with begruendung := ⟨2023, 6, 1⟩ } ⟨2023, 8, 31⟩ = .offen ∧
    darfOhneWohnsitz .ja .ja ⟨1990, 1, 1⟩ false ⟨2023, 6, 1⟩ ⟨2023, 9, 1⟩ = .ja ∧ darfOhneWohnsitz .ja .ja ⟨1990, 1, 1⟩ false ⟨2023, 6, 1⟩ ⟨2023, 8, 31⟩ = .offen ∧
    mopedOhneWohnsitz false ⟨1990, 1, 1⟩ ⟨2023, 9, 1⟩ = .nein ∧ mopedOhneWohnsitz false ⟨1990, 1, 1⟩ ⟨2023, 8, 31⟩ = .offen := by
  decide +kernel

end AustrianLawLean.FSG.AuslaendischerFuehrerschein23
