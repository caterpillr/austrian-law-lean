import AustrianLawLean.Grundlagen.DatumOrdnung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.TilgungAnsprueche55

/-!
# Kärnten: K-TBWG, Zuverlässigkeit, fachliche Befähigung, Kreditwürdigkeit, Anzeige (§§ 1, 4, 5, 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000213, geltende Fassung am 29. Dezember 2026.
§ 1 (`LKT40011976`), § 4 (`LKT40011240`), § 5 (`LKT40011978`), § 6 (`LKT40014416`); in Kraft seit 1. Jänner 2018 (§§ 1 und 5),
1. Jänner 2017 (§ 4) und 17. Dezember 2019 (§ 6).

Zitate:
* **§ 4 Abs 1 Z 3**: „er wegen Übertretung der Bestimmungen dieses Gesetzes, des Kärntner Spiel- und Glücksspielautomatengesetzes oder des Glücksspielgesetzes, BGBl. Nr. 620/1989, mehr als zweimal bestraft worden ist und seit der letzten Bestrafung noch nicht fünf Jahre vergangen sind“
* **§ 5 Abs 2**: „erlischt die Bewilligung auch mit dem Zeitpunkt des Auslaufens der Bestätigung der Kreditwürdigkeit, wenn diese nicht zuvor um mindestens ein weiteres Jahr erneuert und der Landesregierung vorgelegt wird.“
* **§ 6 Abs 2**: „Die gemäß Abs. 1 lit. b bis e geforderte fachliche Tätigkeit muß in einem Wettbüro oder in einer vergleichbaren Tätigkeit, die geeignet ist, Erfahrungen und Kenntnisse zu vermitteln, die zur selbständigen Ausübung dieser Tätigkeit erforderlich sind, absolviert worden sein.“
* **§ 1 Abs 4**: „Sie ist der Landesregierung spätestens eine Woche vor Beginn unter Vorlage der Bewilligung, einer Bestätigung gemäß § 5 Abs. 1 lit. a, der Zustimmung des Veranstalters sowie der Angabe der Veranstaltungen, des Veranstaltungsortes und der Zeit anzuzeigen.“

## Geltungsbeginn

Jede Funktion nimmt den Tag, nach dem sie urteilt, und gibt vor dem Beginn der genannten Fassung `none`. Frühere
Fassungen und die Übergangsbestimmungen des § 14 (Bewilligungen aus dem Gesetz von 1919) sind nicht modelliert.

## Lesarten

* **Fünf Jahre.** Am fünften Jahrestag der letzten Bestrafung ist offen, ob sie schon vergangen sind.
* **Tilgung.** § 4 Abs 1 Z 3 zählt die Bestrafungen ab der letzten. Die Tilgung nach § 55 Abs 1 VStG rechnet
  `VStG.TilgungAnsprueche55.getilgt`; wo diese keine Antwort hat (Rechtskraft vor dem 1. März 2013), gilt die Strafe nicht als
  sicher ungetilgt. Ob eine schon getilgte Strafe noch mitzählt, sagt das Gesetz nicht (§ 55 Abs 2 VStG schließt nur die Erwähnung in Auskünften für ein Strafverfahren
  und die Strafbemessung aus): Stehen mehr als zwei Strafen nur unter Einrechnung getilgter fest, ist das
  Ergebnis `offen`. Der Tag der Bestrafung ist der Tag der Rechtskraft (Eingabe).
* **Anzeigefrist.** ‚Eine Woche vor Beginn‘ ist eine rückwärts gerechnete Frist. Fällt der letzte Tag auf ein
  Wochenende oder einen Feiertag, ordnet das Gesetz keine Verschiebung an: Zwischen dem letzten Werktag davor und dem
  ersten danach ist das Ergebnis `offen`.
* **Erneuerte Bestätigung.** Nach dem Ende der erneuerten Bestätigung hängt es an der nächsten, die das Modell nicht
  kennt: `offen`.
* **Kreditwürdigkeit.** Eine Vorlage am Tag des Auslaufens selbst ist vielleicht nicht „zuvor“: `offen`.

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (29. Dezember 2026, VwGH, LVwG, VfGH, Justiz) fand 5 Rechtssätze beim LVwG
Kärnten; sie betreffen die Bewilligungspflicht und Straferkenntnisse, keine davon §§ 4 bis 6. Eine Wortsuche
‚K-TBWG Zuverlässigkeit‘ (30. Dezember 2026, VwGH und LVwG) hatte keine Treffer.

Zu getilgten Strafen gibt es Rechtsprechung des VwGH zur Gewerbeordnung (**Analogie**, nicht zum K-TBWG): Bei der
Beurteilung der Zuverlässigkeit dürfen auch getilgte Verwaltungsstrafen herangezogen werden (19. März 1982, 81/04/0044, ECLI:AT:VWGH:1982:1981040044.X01;
25. September 1990, 90/04/0053, ECLI:AT:VWGH:1990:1990040053.X02); aus ihnen allein folgt die mangelnde Zuverlässigkeit aber nicht zwingend (9. April 2013,
2012/04/0151, ECLI:AT:VWGH:2013:2012040151.X02). Das betrifft die Würdigung des Gesamtbilds, hier also die Wertung `zweifel` (Z 2). Ob getilgte Strafen
zur Zahl der Z 3 gehören, entscheidet keine dieser Entscheidungen.

## Befunde

* Die Vorstrafenregel des § 4 Abs 1 Z 3 greift erst bei der dritten Bestrafung (`mehrAlsZweimal`).

## Nicht modelliert

* § 1 Abs 3 (Bewilligung aus anderen Ländern, EWR) und die Belege zu § 1 Abs 4 Satz 2. § 1 Abs 4 Satz 1 (zwei Wochen oder
  drei Veranstaltungen) steht in `KrntTBWG.Bewilligung`.
* § 4 Abs 1 Z 1 (§ 13 GewO 1994) als eigene Prüfung: Eingabe. § 4 Abs 2 und 4 (Bescheinigungen für Staaten mit Hauptwohnsitz).
* § 6 Abs 3 (Anerkennung nach dem K-BQAG) als eigene Prüfung: Eingabe.
* § 5 Abs 1a (Sammelgrenze): in `KrntTBWG.Bewilligung`.
* § 3 (Voraussetzungen der Bewilligung: Geschäftsfähigkeit, Staatsangehörigkeit, Wettreglement, Präventionsbeauftragter): die
  Bankbestätigung steht in `KrntTBWG.Bewilligung`, das übrige ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 5, 6 K-TBWG (Zuverlässigkeit, Befähigung, Erlöschen, Anzeige) | `drei_frische_strafen`, `befaehigung_studium`

namespace AustrianLawLean.KrntTBWG.Voraussetzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender frei verschiebe maxVerschiebung kalender2026)

/-- Beginn der Fassung des § 4. -/
def zuverlaessigkeitAb : Datum := ⟨2017, 1, 1⟩

/-- § 4 Abs 1 Z 3 K-TBWG: Schließt die Vorstrafenlage am Tag `tag` die Zuverlässigkeit aus? `strafen`: Tage der
    Rechtskraft aller einschlägigen Bestrafungen (auch vergleichbare aus anderen Ländern), bis zum Tag `tag`.
    `ja` nur, wenn mehr als zwei sicher nicht getilgte (`VStG.TilgungAnsprueche55.getilgt`) und die letzte weniger als fünf Jahre
    alt ist.
    @key 10000213/p4/abs1/z3 -/
def mehrAlsZweimal (stichtag : Datum) (strafen : List Datum) : Option Wertung :=
  if Datum.lt stichtag zuverlaessigkeitAb ∨ strafen.any (fun s => Datum.lt stichtag s) then none
  else some (
    if strafen.length ≤ 2 then .nein
    else if strafen.all (fun s => Datum.lt (s.plusJahre 5) stichtag) then .nein
    else if 2 < (strafen.filter (fun s => VStG.TilgungAnsprueche55.getilgt s stichtag = some false)).length ∧
        strafen.any (fun s => Datum.lt stichtag (s.plusJahre 5)) then .ja
    else .offen)

/-- Die Gründe des § 4 Abs 1: `gewerbeausschluss` (Z 1, § 13 Abs 1 bis 7 GewO 1994), `zweifel` (Z 2, Tatsachen, die die
    Zuverlässigkeit zweifelhaft machen), `strafen` (Z 3). -/
structure Person where
  gewerbeausschluss : Wertung
  zweifel : Wertung
  strafen : List Datum

/-- § 4 Abs 1 K-TBWG: Liegt ein Ausschlussgrund vor (`ja`: nicht als zuverlässig anzusehen)? `nein` nur, wenn alle drei
    Gründe verneint sind.
    @key 10000213/p4/abs1 -/
def nichtZuverlaessig (stichtag : Datum) (p : Person) : Option Wertung :=
  (mehrAlsZweimal stichtag p.strafen).map fun z3 => Wertung.oder p.gewerbeausschluss (Wertung.oder p.zweifel z3)

/-- Die Belege des § 6 Abs 1. -/
inductive Zeugnis where
  /-- lit a: wirtschaftswissenschaftliche Studienrichtung oder Handelsakademie. -/
  | wirtschaftsstudiumOderHak
  /-- lit b: Lehrabschluss in einem Handelsgewerbe entsprechenden Lehrberuf. -/
  | lehrabschlussHandel
  /-- lit c: mindestens dreijährige Schule mit gleichwertigen Kenntnissen. -/
  | einschlaegigeSchule
  /-- lit d: Unternehmerprüfung. -/
  | unternehmerpruefung
  /-- lit e: sonstige Studienrichtung, AHS oder sonstige Schule. -/
  | sonstigeAusbildung
  deriving DecidableEq, Repr

/-- Mindestdauer der fachlichen Tätigkeit in Monaten (lit a keine, lit b bis d ein Jahr, lit e zwei Jahre). -/
def praxisMonate : Zeugnis → Nat
  | .wirtschaftsstudiumOderHak => 0
  | .sonstigeAusbildung => 24
  | _ => 12

/-- § 6 K-TBWG: Ist die fachliche Befähigung nachgewiesen? `monate`: Monate fachlicher Tätigkeit; `geeignet`: die
    Tätigkeit war in einem Wettbüro oder vergleichbar (Abs 2); `anerkannt`: Anerkennung nach Abs 3. Nur die Belege und
    die Anerkennung führen zum Nachweis (Abs 1: „durch folgende Belege“).
    @key 10000213/p6/abs1 @key 10000213/p6/abs2 -/
def befaehigt (stichtag : Datum) (z : Option Zeugnis) (monate : Nat) (geeignet anerkannt : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2019, 12, 17⟩ then none
  else some (Wertung.oder anerkannt (
    match z with
    | none => .nein
    | some .wirtschaftsstudiumOderHak => .ja
    | some b => if praxisMonate b ≤ monate then geeignet else .nein))

/-- § 5 Abs 2 K-TBWG: Ist die Bewilligung am Tag `tag` erloschen, weil die Bankbestätigung mit Ablauf des Tages
    `ablauf` ausgelaufen ist? `erneuert`: Tag der Vorlage der Erneuerung und ihre Dauer in Monaten. Ein Ablauf vor 2018 (frühere Fassung) gibt `none`.
    @key 10000213/p5/abs2 -/
def erloschen (ablauf stichtag : Datum) (erneuert : Option (Datum × Nat)) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ || Datum.lt ablauf ⟨2018, 1, 1⟩ then none
  else some (
    if Datum.le stichtag ablauf then .nein
    else match erneuert with
    | some (vorlage, monate) =>
        if monate < 12 ∨ Datum.lt ablauf vorlage then .ja
        else if Datum.lt (ablauf.plusMonate monate) stichtag then .offen
        else if vorlage = ablauf then .offen else .nein
    | none => .ja)

/-- Der letzte Tag bis `t`, der kein Samstag, Sonntag oder freier Tag des Kalenders ist. -/
def werktagBis (k : Kalender) : Nat → Nat → Nat
  | 0, t => t
  | n + 1, t => if frei k t then werktagBis k n (t - 1) else t

/-- § 1 Abs 4 Satz 2 K-TBWG: Ist die vorübergehende Tätigkeit mit Beginn `beginn` am Tag `anzeige` rechtzeitig angezeigt?
    `ja` bis zum letzten Werktag, der höchstens auf den Tag eine Woche vor Beginn fällt, `nein` nach dem ersten Werktag ab
    diesem Tag, dazwischen `offen`. Nur die Frist; die Belege sind nicht geprüft.
    @key 10000213/p1/abs4/satz2 -/
def anzeigeRechtzeitig (k : Kalender) (anzeige beginn : Datum) : Option Wertung :=
  if Datum.lt anzeige ⟨2018, 1, 1⟩ ∨ Datum.lt beginn ⟨2018, 1, 8⟩ then none
  else
    let w := Datum.toTag beginn - 7
    some (if anzeige.toTag ≤ werktagBis k maxVerschiebung w then .ja
      else if verschiebe k maxVerschiebung w < anzeige.toTag then .nein else .offen)

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 10000213/p1/abs1: Grundregel der Bewilligungspflicht; dieses Modul behandelt die persönlichen
Voraussetzungen einer Bewilligung, nicht die Frage, wann eine nötig ist.
@nicht-modelliert 10000213/p1/abs2: Begriff des Wettunternehmers; ‚gewerbsmäßig‘ ist eine Wertung.
@nicht-modelliert 10000213/p1/abs3: Befreiung für Inhaber vergleichbarer Bewilligungen; die Herkunft der Befugnis ist eine
Rechtsfrage, die Dauergrenze des Abs 4 Satz 1 steht in `KrntTBWG.Bewilligung`.
@nicht-modelliert 10000213/p1/abs4/satz1: Dauergrenze der vorübergehenden Tätigkeit; in `KrntTBWG.Bewilligung`.
@nicht-modelliert 10000213/p1/abs4/satz3: Sinngemäße Geltung des § 8 (Wettreglement); Verhaltenspflicht ohne Rechnung.
@nicht-modelliert 10000213/p1/abs5: Kompetenzvorbehalt ohne Rechenergebnis.
@nicht-modelliert 10000213/p4/abs2: Welche Staaten eine Bescheinigung abdecken muss (Hauptwohnsitz in den fünf Jahren vor
der Antragstellung); Nachweisregel des Antragsverfahrens, nicht Teil dieses Pakets.
@nicht-modelliert 10000213/p4/abs3: Entfallen.
@nicht-modelliert 10000213/p4/abs4: Verweis für die Form der Bescheinigungen auf das K-BQAG.
@nicht-modelliert 10000213/p6/abs3: Anerkennung nach dem K-BQAG; ihr Ergebnis ist die Eingabe `anerkannt`.
@nicht-modelliert 10000213/p5/abs1: Mindestbeträge; in `KrntTBWG.Bewilligung`.
@nicht-modelliert 10000213/p5/abs1a: Sammelgrenze; in `KrntTBWG.Bewilligung`.
-/

/-! ## Sätze und Beispiele -/

/-- § 6 Abs 1 lit a: Mit Wirtschaftsstudium oder Handelsakademie braucht es keine Praxis. -/
theorem befaehigung_studium (tag : Datum) (m : Nat) (g a : Wertung) (h : Datum.lt tag ⟨2019, 12, 17⟩ = false) :
    befaehigt tag (some .wirtschaftsstudiumOderHak) m g a = some .ja := by
  cases a <;> simp [befaehigt, h, Wertung.oder]

example : befaehigt ⟨2026, 6, 1⟩ (some .wirtschaftsstudiumOderHak) 0 .nein .nein = some .ja := by decide

/-- Zwölf Monate genügen mit Lehrabschluss, elf nicht; die sonstige Ausbildung braucht 24. -/
example : befaehigt ⟨2026, 6, 1⟩ (some .lehrabschlussHandel) 12 .ja .nein = some .ja ∧
    befaehigt ⟨2026, 6, 1⟩ (some .lehrabschlussHandel) 11 .ja .nein = some .nein ∧
    befaehigt ⟨2026, 6, 1⟩ (some .einschlaegigeSchule) 12 .offen .nein = some .offen ∧
    befaehigt ⟨2026, 6, 1⟩ (some .unternehmerpruefung) 12 .nein .nein = some .nein ∧
    befaehigt ⟨2026, 6, 1⟩ (some .sonstigeAusbildung) 23 .ja .nein = some .nein ∧
    befaehigt ⟨2026, 6, 1⟩ (some .sonstigeAusbildung) 24 .ja .nein = some .ja ∧
    befaehigt ⟨2026, 6, 1⟩ none 120 .ja .nein = some .nein ∧
    befaehigt ⟨2026, 6, 1⟩ none 0 .nein .ja = some .ja ∧
    befaehigt ⟨2019, 12, 16⟩ (some .wirtschaftsstudiumOderHak) 0 .ja .ja = none := by decide

/-- Drei nicht getilgte Strafen mit einer jungen letzten schließen die Zuverlässigkeit aus. -/
theorem drei_frische_strafen (tag a b c : Datum) (hab : Datum.lt tag zuverlaessigkeitAb = false)
    (ha : Datum.lt tag a = false) (hb : Datum.lt tag b = false) (hc : Datum.lt tag c = false)
    (ta : VStG.TilgungAnsprueche55.getilgt a tag = some false) (tb : VStG.TilgungAnsprueche55.getilgt b tag = some false)
    (tc : VStG.TilgungAnsprueche55.getilgt c tag = some false)
    (hc' : Datum.lt (c.plusJahre 5) tag = false) (hj : Datum.lt tag (c.plusJahre 5) = true) :
    mehrAlsZweimal tag [a, b, c] = some .ja := by
  simp [mehrAlsZweimal, hab, ha, hb, hc, ta, tb, tc, hj, hc']

example : mehrAlsZweimal ⟨2026, 6, 1⟩ [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩] = some .ja ∧
    mehrAlsZweimal ⟨2026, 6, 1⟩ [⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩] = some .nein ∧
    mehrAlsZweimal ⟨2026, 6, 1⟩ [⟨2018, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩] = some .offen ∧
    mehrAlsZweimal ⟨2026, 6, 1⟩ [⟨2018, 1, 1⟩, ⟨2019, 1, 1⟩, ⟨2026, 1, 1⟩] = some .offen ∧
    mehrAlsZweimal ⟨2026, 6, 1⟩ [⟨2019, 1, 1⟩, ⟨2020, 1, 1⟩, ⟨2021, 5, 31⟩] = some .nein ∧
    mehrAlsZweimal ⟨2026, 6, 1⟩ [⟨2019, 1, 1⟩, ⟨2020, 1, 1⟩, ⟨2021, 6, 1⟩] = some .offen ∧
    mehrAlsZweimal ⟨2016, 6, 1⟩ [] = none := by decide

/-- Drei Strafen mit Rechtskraft vor dem 1. März 2013, noch keine fünf Jahre alt: Ob sie getilgt sind, ist nicht sicher. -/
example : mehrAlsZweimal ⟨2017, 6, 1⟩ [⟨2012, 6, 1⟩, ⟨2012, 8, 1⟩, ⟨2012, 9, 1⟩] = some .offen := by decide

/-- § 4 Abs 1: Ein Gewerbeausschluss reicht, ohne alle Gründe gibt es `nein`. -/
example : nichtZuverlaessig ⟨2026, 6, 1⟩ ⟨.ja, .nein, []⟩ = some .ja ∧
    nichtZuverlaessig ⟨2026, 6, 1⟩ ⟨.nein, .nein, []⟩ = some .nein ∧
    nichtZuverlaessig ⟨2026, 6, 1⟩ ⟨.nein, .offen, []⟩ = some .offen := by decide

/-- § 5 Abs 2: Am letzten Tag besteht sie noch, am Tag danach nicht ohne rechtzeitige Erneuerung. -/
example : erloschen ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ none = some .nein ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ none = some .ja ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ (some (⟨2026, 3, 30⟩, 12)) = some .nein ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ (some (⟨2026, 3, 30⟩, 11)) = some .ja ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ (some (⟨2026, 3, 31⟩, 12)) = some .offen ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ (some (⟨2026, 4, 1⟩, 12)) = some .ja ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2027, 3, 31⟩ (some (⟨2026, 3, 30⟩, 12)) = some .nein ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩ (some (⟨2026, 3, 30⟩, 12)) = some .offen ∧
    erloschen ⟨2017, 6, 30⟩ ⟨2026, 4, 1⟩ none = none := by decide

/-- § 1 Abs 4: Beginn Montag, 15. Juni 2026; eine Woche davor ist Montag, der 8. Juni. -/
example : anzeigeRechtzeitig kalender2026 ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    anzeigeRechtzeitig kalender2026 ⟨2026, 6, 9⟩ ⟨2026, 6, 15⟩ = some .nein ∧
    anzeigeRechtzeitig kalender2026 ⟨2017, 6, 1⟩ ⟨2017, 7, 1⟩ = none := by decide +kernel

/-- Beginn Sonntag, 14. Juni 2026: Die Woche davor endet rechnerisch am Sonntag, dem 7. Juni. -/
example : anzeigeRechtzeitig kalender2026 ⟨2026, 6, 5⟩ ⟨2026, 6, 14⟩ = some .ja ∧
    anzeigeRechtzeitig kalender2026 ⟨2026, 6, 8⟩ ⟨2026, 6, 14⟩ = some .offen ∧
    anzeigeRechtzeitig kalender2026 ⟨2026, 6, 9⟩ ⟨2026, 6, 14⟩ = some .nein := by decide +kernel

end AustrianLawLean.KrntTBWG.Voraussetzungen
