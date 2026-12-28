import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.NRWO.Wahlrecht

/-!
# Laienrichter am Arbeits- und Sozialgericht: Amt, Amtszeit, Wahlkörper, Voraussetzungen (§§ 15 bis 24 ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 15 (`NOR12011275`), § 16 (`NOR12015027`), § 17 (`NOR12015028`), § 18 (`NOR12011278`), § 19 (`NOR40137608`), § 20 (`NOR40105085`), § 21 (`NOR40137609`), § 22 (`NOR12011282`), § 23 (`NOR12011283`), § 24 (`NOR40078768`), § 24 gerechnet für Wahlen ab dem 27. Juni 2006. Die Wahlkörper (`wahlkoerper`) sind die der geltenden Fassungen: § 20 seit 1. April 2009, §§ 19 und 21 seit 1. Oktober 2012; ältere sind nicht gerechnet.

**Befund** (`asgg_amtszeit_2027`): Die laufende Amtszeit endet am 31. Dezember 2026, die nächste beginnt am 1. Jänner 2027 und dauert bis 31. Dezember 2031.

**Befund** (`asgg_alter_24_bis_65`): Wählbar ist nur, wer 24 Jahre alt ist und noch nicht 65, oder 65 erst in der zuletzt abgelaufenen Amtszeit geworden ist.

Zitate:
* § 15 ASGG: „Das Amt des fachkundigen Laienrichters ist ein Ehrenamt; gerichtlichen Ladungen hat er nachzukommen.“
* § 16 Abs 2 ASGG: „Einem fachkundigen Laienrichter ist auf sein Verlangen eine Ausfertigung der Entscheidung zuzustellen, an deren Fällung er beteiligt war.“
* § 17 Abs 1 ASGG: „Die fachkundigen Laienrichter werden für eine einheitliche Amtsdauer von fünf Jahren gewählt (entsandt); ihre Wiederwahl (Wiederentsendung) ist zulässig.“
* § 17 Abs 2 ASGG: „Die erste einheitliche Amtszeit beginnt mit dem 1. Jänner 1987.“
* § 17 Abs 3 ASGG: „Das Amt von fachkundigen Laienrichtern, die innerhalb der einheitlichen fünfjährigen Amtszeit gewählt (entsandt) worden sind, endet mit deren Ablauf.“
* § 17 Abs 4 ASGG: „Nach Ablauf ihrer Amtszeit haben die fachkundigen Laienrichter ihr Amt jedoch so lange weiter auszuüben, bis die für die nächste Amtszeit Gewählten (Entsandten) ihr Gelöbnis geleistet haben.“
* § 17 Abs 5 ASGG: „Hat ein fachkundiger Laienrichter an einer Tagsatzung zur mündlichen Streitverhandlung teilgenommen, in der auch Beweise aufgenommen worden sind, so verlängert sich seine Amtszeit für dieses Verfahren bis zu dessen Erledigung in dieser Instanz.“
* § 19 Abs 2 ASGG: „Die Wahlkörper der gesetzlichen beruflichen Vertretungen auf Bundesebene sind zur Wahl der fachkundigen Laienrichter für die Oberlandesgerichte und den Obersten Gerichtshof, diejenigen auf Landesebene zur Wahl der fachkundigen Laienrichter für die jeweiligen Landesgerichte berufen.“
* § 19 Abs 3 ASGG: „Soweit Wahlkörper von gesetzlichen beruflichen Vertretungen auf Landesebene nicht vorgesehen sind, sind die Wahlkörper auf Bundesebene auch zur Wahl der fachkundigen Laienrichter für die Landesgerichte berufen.“
* § 19 Abs 4 ASGG: „Es sind zur Wahl der fachkundigen Laienrichter für den Obersten Gerichtshof sowie für diejenigen Gerichtshöfe erster und zweiter Instanz, die für das betreffende Land zuständig sind, berufen:“
* § 22 Abs 1 ASGG: „Die zuständigen Organe der gesetzlichen beruflichen Vertretungen haben den Wahlkörpern Wahlvorschläge vorzulegen; diese haben je Gerichtshof zumindest so viele Bewerber zu enthalten, wie dies der jeweils zu wählenden Anzahl an fachkundigen Laienrichtern entspricht.“
* § 22 Abs 3 ASGG: „Die in die Wahlvorschläge aufgenommenen Personen müssen das passive Wahlrecht nach § 24 besitzen.“
* § 23 ASGG: „Die Wahl der fachkundigen Laienrichter ist von den Wahlkörpern durchzuführen, und zwar nach den Grundsätzen des Verhältniswahlrechts.“ „Wird nur ein Wahlvorschlag vorgelegt, so sind die fachkundigen Laienrichter mit einfacher Mehrheit der abgegebenen Stimmen gewählt.“
* § 24 ASGG: „Zu fachkundigen Laienrichtern dürfen nur Personen gewählt werden, die“
  * Z 1: „das 24. Lebensjahr vollendet und das 65. Lebensjahr noch nicht oder während der zuletzt abgelaufenen einheitlichen Amtszeit vollendet haben;“
  * Z 2: „zur Übernahme des Amtes bereit sind;“
  * Z 3: „der Berufsgruppe, für die die fachkundigen Laienrichter zu wählen sind, angehören oder während der zuletzt abgelaufenen einheitlichen Amtszeit angehört haben und durch Eintritt in den Ruhestand aus dieser ausgeschieden sind; Funktionäre und Arbeitnehmer gesetzlicher Interessenvertretungen und kollektivvertragsfähiger freiwilliger Berufsvereinigungen gelten hiebei als Angehörige der von ihnen vertretenen Berufsgruppe (Berufsgruppen); und im übrigen“
  * Z 4: „die Voraussetzungen für das Wahlrecht zum Nationalrat erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `ris.py judikatur` `ASGG §15` bis `§24` (Justiz): `§16` 1 Treffer (OLG, zum Wechsel der Laienbeisitzer), `§20` 1 (BPGG, nicht zu § 20 ASGG), sonst 0; `ASGG §24` VfGH und LVwG 0, VwGH 1.
* § 24 Z 4, VwGH 88/01/0138 (`ECLI:AT:VWGH:1988:1988010138.X01`, 1988-07-20, zur Schlichtungsstelle nach dem ArbVG, die auf § 24 verweist, **Analogie**): »Die Beteiligung einer Person ausländischer Staatsangehörigkeit als Beisitzer der Schlichtungsstelle macht deren Entscheidung nichtig.«

## Spannungen

### Für Tirol nennen § 19 und die §§ 20 und 21 verschiedene Wahlkörper in der Land- und Forstwirtschaft
**Art:** Novelle

**Wortlaut:** § 19 Abs 4 Z 1 ASGG: „in Tirol die Sektionsversammlungen der Sektion Dienstgeber und der Sektion Dienstnehmer in der Landwirtschaftskammer;“ (NOR40137608). § 20 Abs 3 Z 1 ASGG: „in Tirol die Kammerversammlung der Bauernkammer“ (NOR40105085), § 21 Abs 3 Z 2 ASGG: „in Tirol die Kammerversammlung der Landarbeiterkammer“ (NOR40137609). In der Fassung von 1990 nannten die drei Bestimmungen dieselben Körperschaften. Die §§ 20 und 21 nennen in der im Jahr 2000 geltenden Fassung (zuletzt geändert durch BGBl. Nr. 624/1994) Bauernkammer und Landarbeiterkammer; § 19 Abs 4 Z 1 blieb unverändert.

**Modell:** folgt als Lesart den jüngeren und auf den einzelnen Wahlkörper bezogenen §§ 20 und 21: `ASGG.Laienrichter15.asgg_wahlkoerper_arbeitgeber` und `ASGG.Laienrichter15.asgg_wahlkoerper_arbeitnehmer`.

## Lesarten

* **Stichtag des Alters (§ 24 Z 1):** Der Text sagt nicht, ob der Tag der Wahl oder der Amtsbeginn zählt. Er ist Eingabe.
* **‚Zuletzt abgelaufene‘ Amtszeit:** Das ist die vor dem gewählten Stichtag abgelaufene (`vorigeAmtszeit`): bei einer Wahl vor Ende der laufenden die davor, beim Amtsbeginn die gerade abgelaufene (`asgg_lesarten_amtszeit`).
* **Wahl zu Beginn (`amtsstatus`):** Angenommen ist, dass die Person vor Beginn der Amtszeit gewählt wurde. Wer erst während der Amtszeit gewählt wird (§ 17 Abs 3), ist vor seiner Wahl nicht im Amt; das rechnet `amtsstatus` nicht.
* **Wahlrecht zum Nationalrat (§ 24 Z 4):** Gerechnet wird das aktive Wahlrecht (`NRWO.Wahlrecht.wahlberechtigt`); wer nur von der Wählbarkeit ausgeschlossen ist, ist offen.

## Nicht modelliert

* @nicht-modelliert p15/t1: Ehrenamt und Pflicht, Ladungen zu folgen: keine Voraussetzung und keine Folge im Gesetz genannt.
* @nicht-modelliert p16/abs1: Unabhängigkeit und volle richterliche Befugnisse, ohne Rechenregel.
* @nicht-modelliert p18/abs1: Aufforderung der Gerichtspräsidenten an die Körperschaften ein Jahr vor Ablauf der Amtszeit: Behördenpflicht ohne Rechtsfolge für die Wahl.
* @nicht-modelliert p18/abs2: Inhalt der Mitteilung über den erwarteten Anfall.
* @nicht-modelliert p19/abs1: Grundsatz, dass Vertretungen und Personalvertretungen wählen; die Körperschaften stehen in den §§ 20 und 21 (`wahlkoerper`).
* @nicht-modelliert p23/t1/satz1: Verhältniswahlrecht bei mehreren Wahlvorschlägen: Das Gesetz sagt nicht, nach welchem Verfahren gerechnet wird.
* @nicht-modelliert p22/abs2: Recht jedes Mitglieds eines Wahlkörpers, einen weiteren Wahlvorschlag vorzulegen.

Die Entsendungen der Gebietskörperschaften (Berufsgruppe 4) und die §§ 25 ff stehen in späteren Paketen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 24 ASGG: Ehrenamt, Amtszeit, Wahlkörper, passives Wahlrecht | `asgg_amtszeit_2027`, `asgg_alter_24_bis_65`, `asgg_wahlkoerper_arbeitnehmer`

namespace AustrianLawLean.ASGG.Laienrichter15

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 16 Abs 2: Ausfertigung der Entscheidung auf Verlangen, für die, an deren Fällung er beteiligt war.
    @key 10000813/p16/abs2 -/
def anspruchAufAusfertigung (verlangt anFaellungBeteiligt : Bool) : Bool :=
  verlangt && anFaellungBeteiligt

/-- Beides ist nötig. -/
theorem asgg_ausfertigung :
    anspruchAufAusfertigung true true = true ∧ anspruchAufAusfertigung false true = false ∧ anspruchAufAusfertigung true false = false := by
  decide

/-- Die erste einheitliche Amtszeit beginnt am 1. Jänner 1987. -/
def ersteAmtszeit : Nat := 1987

/-- Eine Amtszeit: Jahr des Beginns (1. Jänner) und des Endes (31. Dezember). -/
structure Amtszeit where
  von : Datum
  bis_ : Datum
  deriving DecidableEq, Repr

/-- § 17 Abs 1 bis 3: die einheitliche fünfjährige Amtszeit, in die der Tag fällt. Wer in ihr gewählt wird, dessen Amt endet mit ihr.
    `none` vor dem 1. Jänner 1987.
    @key 10000813/p17/abs1
    @key 10000813/p17/abs2
    @key 10000813/p17/abs3 -/
def amtszeit (tag : Datum) : Option Amtszeit :=
  if tag.jahr < ersteAmtszeit then none else
  let beginn := ersteAmtszeit + (tag.jahr - ersteAmtszeit) / 5 * 5
  some ⟨⟨beginn, 1, 1⟩, ⟨beginn + 4, 12, 31⟩⟩

/-- Die Amtszeit, die vor der des Tages abgelaufen ist. -/
def vorigeAmtszeit (tag : Datum) : Option Amtszeit :=
  (amtszeit tag).bind fun a => amtszeit ⟨a.von.jahr - 1, 12, 31⟩

/-- **Die Amtszeiten an beiden Randtagen:** 2022 bis 2026 und 2027 bis 2031; die erste beginnt 1987. -/
theorem asgg_amtszeit_2027 :
    amtszeit ⟨2021, 12, 31⟩ = some ⟨⟨2017, 1, 1⟩, ⟨2021, 12, 31⟩⟩ ∧
    amtszeit ⟨2022, 1, 1⟩ = some ⟨⟨2022, 1, 1⟩, ⟨2026, 12, 31⟩⟩ ∧
    amtszeit ⟨2026, 12, 31⟩ = some ⟨⟨2022, 1, 1⟩, ⟨2026, 12, 31⟩⟩ ∧
    amtszeit ⟨2027, 1, 1⟩ = some ⟨⟨2027, 1, 1⟩, ⟨2031, 12, 31⟩⟩ ∧
    amtszeit ⟨1987, 1, 1⟩ = some ⟨⟨1987, 1, 1⟩, ⟨1991, 12, 31⟩⟩ ∧
    amtszeit ⟨1986, 12, 31⟩ = none := by
  decide

/-- Ob das Amt an einem Tag noch ausgeübt wird. -/
inductive Amtsstatus where
  | nochNicht
  | imAmt
  | nichtMehr
  /-- am Tag des Gelöbnisses der Nachfolger -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 4: nach Ablauf der Amtszeit wird das Amt weiter ausgeübt, bis die für die nächste Amtszeit Gewählten ihr Gelöbnis
    geleistet haben (`gelobung`: dieser Tag, `none` solange noch keines geleistet ist). `nachfolger` betrifft nur die Zeit nach dem Ende.
    @key 10000813/p17/abs4 -/
def amtsstatus (a : Amtszeit) (gelobung : Option Datum) (tag : Datum) : Amtsstatus :=
  if Datum.lt tag a.von then .nochNicht
  else if Datum.le tag a.bis_ then .imAmt
  else match gelobung with
    | none => .imAmt
    | some g => if Datum.lt tag g then .imAmt else if tag = g then .offen else .nichtMehr

/-- **Weiter im Amt bis zum Gelöbnis der Nachfolger;** am Tag des Gelöbnisses offen. -/
theorem asgg_bis_zum_geloebnis :
    let a : Amtszeit := ⟨⟨2022, 1, 1⟩, ⟨2026, 12, 31⟩⟩
    amtsstatus a none ⟨2027, 3, 1⟩ = .imAmt ∧
    amtsstatus a (some ⟨2027, 2, 1⟩) ⟨2027, 1, 31⟩ = .imAmt ∧
    amtsstatus a (some ⟨2027, 2, 1⟩) ⟨2027, 2, 1⟩ = .offen ∧
    amtsstatus a (some ⟨2027, 2, 1⟩) ⟨2027, 2, 2⟩ = .nichtMehr ∧
    amtsstatus a (some ⟨2027, 2, 1⟩) ⟨2026, 12, 31⟩ = .imAmt ∧
    amtsstatus a none ⟨2021, 12, 31⟩ = .nochNicht ∧
    amtsstatus a none ⟨2022, 1, 1⟩ = .imAmt ∧
    amtsstatus a (some ⟨2026, 12, 1⟩) ⟨2026, 12, 31⟩ = .imAmt := by
  decide

/-- § 17 Abs 5: verlängert die Amtszeit für ein Verfahren: Teilnahme an einer Tagsatzung zur mündlichen Streitverhandlung, in der auch
    Beweise aufgenommen wurden, bis zur Erledigung in dieser Instanz.
    @key 10000813/p17/abs5 -/
def verlaengertFuerVerfahren (teilgenommen beweiseAufgenommen erledigtInDieserInstanz : Bool) : Bool :=
  teilgenommen && beweiseAufgenommen && !erledigtInDieserInstanz

/-- Beide Voraussetzungen und das Ende mit der Erledigung. -/
theorem asgg_verlaengerung :
    verlaengertFuerVerfahren true true false = true ∧ verlaengertFuerVerfahren false true false = false ∧
    verlaengertFuerVerfahren true false false = false ∧ verlaengertFuerVerfahren true true true = false := by
  decide

/-- Die Ebene des Gerichts, für das gewählt wird. -/
inductive Ebene where
  | landesgericht
  | oberlandesgerichtOderOgh
  deriving DecidableEq, Repr

/-- Die neun freien Berufe der Berufsgruppe 2 (§ 20 Abs 1 Z 2 lit a bis i). -/
inductive FreierBeruf where
  | aerzte
  | apotheker
  | zahnaerzte
  | rechtsanwaelte
  | notare
  | patentanwaelte
  | wirtschaftstreuhaender
  | architektenIngenieurkonsulenten
  | tieraerzte
  deriving DecidableEq, Repr

/-- § 20 Abs 2 Z 2: nur für Ärzte, Rechtsanwälte, Notare, Architekten und Ingenieurkonsulenten ist ein Wahlkörper auf Landesebene
    vorgesehen. -/
def hatLandesWahlkoerper : FreierBeruf → Bool
  | .aerzte | .rechtsanwaelte | .notare | .architektenIngenieurkonsulenten => true
  | .apotheker | .zahnaerzte | .patentanwaelte | .wirtschaftstreuhaender | .tieraerzte => false

/-- Die Kammern und Vertretungen der §§ 20 und 21, die die Laienrichter wählen. -/
inductive Koerper where
  | wirtschaftskammerBund
  | wirtschaftskammerLand
  /-- Berufsgruppe 2 auf Bundesebene: die neun Vertretungen der freien Berufe des § 20 Abs 1 Z 2 lit a bis i -/
  | freieBerufeBund
  /-- Berufsgruppe 2 auf Landesebene: Ärzte, Rechtsanwälte, Notare, Architekten und Ingenieurkonsulenten -/
  | freieBerufeLand
  | bauernkammerTirol
  | sektionLandwirteVorarlberg
  | landwirtschaftskammer
  | bundesarbeiterkammer
  | arbeiterkammer
  | landarbeiterkammerTirol
  | sektionLandarbeiterVorarlberg
  | landarbeiterkammer
  /-- Zentralausschüsse und Personalvertretungen (§ 19 Abs 5) -/
  | personalvertretung
  deriving DecidableEq, Repr

/-- §§ 19 bis 21: wer die Laienrichter der Berufsgruppe wählt. Die Berufsgruppen 3 und 8 (Land- und Forstwirtschaft) wählen in den
    Ländern (§ 19 Abs 4), auch für den OGH. Berufsgruppe 4 (Gebietskörperschaften) wird nicht gewählt, sondern entsendet: `none`.
    `beruf` zählt nur für die Berufsgruppe 2 beim Landesgericht: Ohne Wahlkörper auf Landesebene wählt der auf Bundesebene auch für
    das Landesgericht (§ 19 Abs 3); ist der Beruf nicht angegeben (`none`), ist die Antwort `none`.
    @key 10000813/p19/abs2
    @key 10000813/p19/abs3
    @key 10000813/p19/abs4
    @key 10000813/p19/abs5
    @key 10000813/p20/abs1
    @key 10000813/p20/abs2
    @key 10000813/p20/abs3
    @key 10000813/p21 -/
def wahlkoerper (berufsgruppe : Nat) (ebene : Ebene) (land : Bundesland) (beruf : Option FreierBeruf) : Option Koerper :=
  match berufsgruppe, ebene with
  | 1, .oberlandesgerichtOderOgh => some .wirtschaftskammerBund
  | 1, .landesgericht => some .wirtschaftskammerLand
  | 2, .oberlandesgerichtOderOgh => some .freieBerufeBund
  | 2, .landesgericht => beruf.map fun b => if hatLandesWahlkoerper b then .freieBerufeLand else .freieBerufeBund
  | 3, _ => some (match land with
      | .tirol => .bauernkammerTirol
      | .vorarlberg => .sektionLandwirteVorarlberg
      | _ => .landwirtschaftskammer)
  | 5, .oberlandesgerichtOderOgh | 6, .oberlandesgerichtOderOgh | 7, .oberlandesgerichtOderOgh => some .bundesarbeiterkammer
  | 5, .landesgericht | 6, .landesgericht | 7, .landesgericht => some .arbeiterkammer
  | 8, _ => some (match land with
      | .burgenland | .wien => .arbeiterkammer
      | .tirol => .landarbeiterkammerTirol
      | .vorarlberg => .sektionLandarbeiterVorarlberg
      | _ => .landarbeiterkammer)
  | 9, _ => some .personalvertretung
  | _, _ => none

/-- **Arbeitnehmer:** Arbeiterkammer für die Berufsgruppen 5 bis 7, Landarbeiterkammer für 8 (in Wien und im Burgenland die
    Arbeiterkammer), Personalvertretung für 9; die Gebietskörperschaften wählen nicht. -/
theorem asgg_wahlkoerper_arbeitnehmer :
    [5, 6, 7].map (wahlkoerper · .oberlandesgerichtOderOgh .wien none) = List.replicate 3 (some .bundesarbeiterkammer) ∧
    [5, 6, 7].map (wahlkoerper · .landesgericht .wien none) = List.replicate 3 (some .arbeiterkammer) ∧
    [Bundesland.burgenland, .wien, .tirol, .vorarlberg, .kaernten].map (wahlkoerper 8 .landesgericht · none) =
      [some .arbeiterkammer, some .arbeiterkammer, some .landarbeiterkammerTirol, some .sektionLandarbeiterVorarlberg,
        some .landarbeiterkammer] ∧
    wahlkoerper 9 .landesgericht .salzburg none = some .personalvertretung ∧
    wahlkoerper 4 .landesgericht .wien none = none ∧ wahlkoerper 10 .landesgericht .wien none = none := by
  decide

/-- **Arbeitgeber:** Wirtschaftskammer (Bund für die höheren Gerichte), freie Berufe, Land- und Forstwirtschaft. -/
theorem asgg_wahlkoerper_arbeitgeber :
    wahlkoerper 1 .oberlandesgerichtOderOgh .wien none = some .wirtschaftskammerBund ∧
    wahlkoerper 1 .landesgericht .wien none = some .wirtschaftskammerLand ∧
    wahlkoerper 2 .oberlandesgerichtOderOgh .wien none = some .freieBerufeBund ∧
    wahlkoerper 2 .landesgericht .wien (some .aerzte) = some .freieBerufeLand ∧
    [Bundesland.tirol, .vorarlberg, .niederoesterreich].map (wahlkoerper 3 .landesgericht · none) =
      [some .bauernkammerTirol, some .sektionLandwirteVorarlberg, some .landwirtschaftskammer] := by
  decide

/-- **Freie Berufe (§ 19 Abs 3):** Für Apotheker, Zahnärzte, Patentanwälte, Wirtschaftstreuhänder und Tierärzte wählt der
    Wahlkörper auf Bundesebene auch für das Landesgericht, für die vier anderen der auf Landesebene; ohne Angabe des Berufs keine
    Antwort. -/
theorem asgg_freie_berufe_ohne_landesvertretung :
    [FreierBeruf.apotheker, .zahnaerzte, .patentanwaelte, .wirtschaftstreuhaender, .tieraerzte].map
      (fun b => wahlkoerper 2 .landesgericht .wien (some b)) = List.replicate 5 (some .freieBerufeBund) ∧
    [FreierBeruf.aerzte, .rechtsanwaelte, .notare, .architektenIngenieurkonsulenten].map
      (fun b => wahlkoerper 2 .landesgericht .wien (some b)) = List.replicate 4 (some .freieBerufeLand) ∧
    wahlkoerper 2 .landesgericht .wien none = none := by
  decide

/-- § 22 Abs 1: der Wahlvorschlag des zuständigen Organs hat je Gericht mindestens so viele Bewerber, wie zu wählen sind.
    @key 10000813/p22/abs1 -/
def wahlvorschlagAusreichend (bewerber zuWaehlen : Nat) : Bool := decide (zuWaehlen ≤ bewerber)

/-- § 23 Satz 2: wird nur ein Wahlvorschlag vorgelegt, sind die Bewerber mit einfacher Mehrheit der abgegebenen Stimmen gewählt
    (mehr als die Hälfte). Bei mehreren Vorschlägen gilt das Verhältniswahlrecht, dessen Berechnung § 23 nicht sagt: `none`. Mehr
    Ja-Stimmen als abgegebene gibt es nicht: `none`.
    @key 10000813/p23/t1/satz2 -/
def einzigerVorschlagGewaehlt (vorschlaege fuer abgegeben : Nat) : Option Bool :=
  if vorschlaege = 1 ∧ fuer ≤ abgegeben then some (decide (abgegeben < 2 * fuer)) else none

/-- Genügend Bewerber; einfache Mehrheit genau an der Grenze. -/
theorem asgg_wahlgrenzen :
    wahlvorschlagAusreichend 3 3 = true ∧ wahlvorschlagAusreichend 2 3 = false ∧
    einzigerVorschlagGewaehlt 1 51 100 = some true ∧ einzigerVorschlagGewaehlt 1 50 100 = some false ∧
    einzigerVorschlagGewaehlt 2 99 100 = none ∧ einzigerVorschlagGewaehlt 1 100 100 = some true ∧
    einzigerVorschlagGewaehlt 1 101 100 = none := by
  decide

/-- Wie die Person zur Berufsgruppe steht (§ 24 Z 3). -/
inductive Berufsstellung where
  /-- gehört der Berufsgruppe an, für die gewählt wird -/
  | angehoerig
  /-- Funktionär oder Arbeitnehmer einer gesetzlichen Interessenvertretung oder kollektivvertragsfähigen Berufsvereinigung der
      Berufsgruppe -/
  | funktionaerDerVertretung
  /-- früher angehört; `inVorigerAmtszeit` und `durchRuhestandAusgeschieden` müssen beide gelten -/
  | ausgeschieden (inVorigerAmtszeit durchRuhestandAusgeschieden : Bool)
  | nie
  deriving DecidableEq, Repr

/-- § 24 Z 3.
    @key 10000813/p24/z3 -/
def berufsgruppenBezug : Berufsstellung → Bool
  | .angehoerig | .funktionaerDerVertretung => true
  | .ausgeschieden inVoriger ruhestand => inVoriger && ruhestand
  | .nie => false

/-- § 24 Z 1: das 24. Lebensjahr vollendet, das 65. noch nicht oder während der zuletzt abgelaufenen Amtszeit vollendet.
    Der Stichtag ist Eingabe (siehe Lesarten); die abgelaufene Amtszeit folgt aus ihm (`vorigeAmtszeit`). Das Jahr ist mit dem
    Beginn des Geburtstags vollendet.
    @key 10000813/p24/z1 -/
def alterPasst (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag 24 &&
    (!Datum.vollendetAmAnfang geburt stichtag 65 ||
      (vorigeAmtszeit stichtag).any fun v =>
        Datum.le v.von (Datum.geburtstag geburt 65) && Datum.le (Datum.geburtstag geburt 65) v.bis_)

/-- § 24 Z 4: die Voraussetzungen des Wahlrechts zum Nationalrat. Fehlt das aktive Wahlrecht, fehlt die Voraussetzung; ein bloßer
    Ausschluss von der Wählbarkeit ist offen.
    @key 10000813/p24/z4 -/
def nationalratsVoraussetzung (p : AustrianLawLean.NRWO.Wahlrecht.Person) (vonWaehlbarkeitAusgeschlossen : Bool) : Wertung :=
  if !AustrianLawLean.NRWO.Wahlrecht.wahlberechtigt p then .nein
  else if vonWaehlbarkeitAusgeschlossen then .offen else .ja

/-- Die Person, die gewählt werden soll. -/
structure Bewerber where
  geburt : Datum
  bereit : Bool
  beruf : Berufsstellung
  nationalrat : AustrianLawLean.NRWO.Wahlrecht.Person
  vonWaehlbarkeitAusgeschlossen : Bool

/-- Ab wann § 24 in dieser Fassung gerechnet wird. -/
def fassung24Ab : Datum := ⟨2006, 6, 27⟩

/-- § 24: ob alle vier Voraussetzungen erfüllt sind (‚dürfen nur … gewählt werden‘: `ja` heißt Voraussetzungen erfüllt, nicht gewählt).
    `none` vor der gelesenen Fassung.
    @key 10000813/p24/t1/satz1
    @key 10000813/p24/z2
    @key 10000813/p22/abs3 -/
def voraussetzungen24 (stichtag : Datum) (b : Bewerber) : Option Wertung :=
  if Datum.lt stichtag fassung24Ab then none else
  if alterPasst b.geburt stichtag && b.bereit && berufsgruppenBezug b.beruf then
    some (nationalratsVoraussetzung b.nationalrat b.vonWaehlbarkeitAusgeschlossen)
  else some .nein

def musterWahlperson : AustrianLawLean.NRWO.Wahlrecht.Person := ⟨true, 40, false⟩

def musterBewerber : Bewerber := ⟨⟨1980, 5, 10⟩, true, .angehoerig, musterWahlperson, false⟩

/-- Die abgelaufene Amtszeit 2022 bis 2026 und die davor. -/
def amtszeit2022 : Amtszeit := ⟨⟨2022, 1, 1⟩, ⟨2026, 12, 31⟩⟩
def amtszeit2017 : Amtszeit := ⟨⟨2017, 1, 1⟩, ⟨2021, 12, 31⟩⟩

/-- **Alter 24 bis 65:** am 24. Geburtstag erfüllt, am Vortag nicht; am 65. Geburtstag nur, wenn dieser in der abgelaufenen Amtszeit
    liegt. -/
theorem asgg_alter_24_bis_65 :
    alterPasst ⟨2003, 1, 1⟩ ⟨2027, 1, 1⟩ = true ∧
    alterPasst ⟨2003, 1, 2⟩ ⟨2027, 1, 1⟩ = false ∧
    alterPasst ⟨1962, 1, 2⟩ ⟨2027, 1, 1⟩ = true ∧
    alterPasst ⟨1962, 1, 1⟩ ⟨2027, 1, 1⟩ = false ∧
    alterPasst ⟨1961, 6, 1⟩ ⟨2027, 1, 1⟩ = true ∧
    alterPasst ⟨1961, 12, 31⟩ ⟨2027, 1, 1⟩ = true ∧
    alterPasst ⟨1957, 1, 1⟩ ⟨2027, 1, 1⟩ = true ∧
    alterPasst ⟨1956, 12, 31⟩ ⟨2027, 1, 1⟩ = false := by
  decide +kernel

/-- **Die Lesarten der abgelaufenen Amtszeit:** Bei einer Wahl im Oktober 2026 ist es 2017 bis 2021, am 1. Jänner 2027 schon 2022
    bis 2026. Wer im Juni 2026 65 wurde, besteht nur nach der zweiten. -/
theorem asgg_lesarten_amtszeit :
    vorigeAmtszeit ⟨2026, 10, 1⟩ = some amtszeit2017 ∧ vorigeAmtszeit ⟨2027, 1, 1⟩ = some amtszeit2022 ∧
    alterPasst ⟨1961, 6, 1⟩ ⟨2026, 10, 1⟩ = false ∧ alterPasst ⟨1961, 6, 1⟩ ⟨2027, 1, 1⟩ = true := by
  decide +kernel

/-- Alle vier Voraussetzungen, jede einzeln verfehlt; vor der gelesenen Fassung keine Antwort. -/
theorem asgg_voraussetzungen_faelle :
    voraussetzungen24 ⟨2027, 1, 1⟩ musterBewerber = some .ja ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with bereit := false } = some .nein ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with beruf := .nie } = some .nein ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with beruf := .funktionaerDerVertretung } = some .ja ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with beruf := .ausgeschieden true true } = some .ja ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with beruf := .ausgeschieden true false } = some .nein ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with beruf := .ausgeschieden false true } = some .nein ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with geburt := ⟨2010, 1, 1⟩ } = some .nein ∧
    voraussetzungen24 ⟨2027, 1, 1⟩
      { musterBewerber with nationalrat := { musterWahlperson with staatsbuergerAmStichtag := false } } = some .nein ∧
    voraussetzungen24 ⟨2027, 1, 1⟩ { musterBewerber with vonWaehlbarkeitAusgeschlossen := true } = some .offen ∧
    voraussetzungen24 ⟨2006, 6, 26⟩ musterBewerber = none ∧
    voraussetzungen24 ⟨2006, 6, 27⟩ musterBewerber = some .ja := by
  decide +kernel

end AustrianLawLean.ASGG.Laienrichter15
