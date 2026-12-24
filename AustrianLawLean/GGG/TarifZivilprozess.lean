import AustrianLawLean.GGG.TarifBetraege
import AustrianLawLean.GGG.Pauschalgebuehr
import AustrianLawLean.GGG.Zahlungspflicht

/-!
# Tarifposten 1 bis 3: Zivilprozess in erster, zweiter und dritter Instanz (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`);
frühere Fassungen der Tarifposten 1 bis 3: `NOR40254325`, `NOR40260993`, `NOR40273743`, `NOR40280378`.

Zitate:
* **TP 1 Anm 3 GGG:** „Wird die Klage oder ein in den Anmerkungen 1 oder 2 zur Tarifpost 1 angeführter Antrag vor Zustellung an den
  Verfahrensgegner zurückgezogen, so ermäßigen sich die Pauschalgebühren auf ein Viertel.“
* **TP 1 Anm 5 GGG:** „Für Verfahren erster Instanz über Klagen mit einem auf die Abwehr oder Unterlassung einer störenden Handlung
  mittels eines Kraftfahrzeugs gerichteten Rechtsschutzziel betragen die Pauschalgebühren 70 Euro … . Die Anmerkung 3 ist mit der
  Maßgabe anzuwenden, dass sich die Pauschalgebühren auf die Hälfte ermäßigen. Die Anmerkung 4 ist nicht anzuwenden.“
* **TP 1 Anm 9 GGG:** „Für Verfahren erster Instanz, die sich auf die in § 49 Abs. 2 Z 2a bis 2d JN angeführten Streitigkeiten
  beziehen, betragen die Pauschalgebühren 410 Euro.“
* **TP 3 lit b GGG:** „für Klagen, die gemäß § 615 ZPO in die Zuständigkeit des Obersten Gerichtshofs fallen 5% vom jeweiligen
  Streitwert, mindestens jedoch 5 884 Euro“.

## Anmerkung 9 (TP 1) und 6 (TP 2 und 3): Zeit

BGBl. II Nr. 227/2026 hob den Betrag von 410 auf 433 Euro (TP 2: 449 auf 475, TP 3: 671 auf 709) für Ansprüche, die nach dem
31. Juli 2026 entstehen. BGBl. I Nr. 62/2026 (kundgemacht am 29. Juli 2026, also einen Tag vor der Verordnung) hat die Anmerkungen
mit 410, 449 und 671 Euro neu gefasst, für Fälle, in denen die Gebührenpflicht nach dem 30. September 2026 entsteht (Art. VI Z 85
lit a, `NOR40279825`), und für die neu geregelten Tatbestände den März 2026 als Ausgangsindex bestimmt (lit f). Das Modell nimmt für
diese Fälle den Gesetzestext; für den 1. August bis 30. September 2026 die Verordnungsbeträge.
Vor dem 1. Oktober 2026 galt Anmerkung 9 nur für die Z 2a und 2b, und für die Gewaltschutzverfügungen (§§ 382b bis 382d EO) fiel
keine Gebühr an.

## Befunde

**Befund:** Wird eine einstweilige Verfügung in einer Scheidungssache nach § 49 Abs 2 Z 2a bis 2d JN beantragt, kostet sie die
Hälfte der Scheidungsgebühr, nicht die volle (`ggg32_par49_einstweilige_haelfte`).

* Der Anhebung der Gebühr für die Streitigkeiten nach § 49 Abs 2 Z 2a bis 2d JN durch BGBl. II Nr. 227/2026 (433 Euro) folgte die
  Neufassung mit 410 Euro: ab 1. Oktober 2026 ist die Gebühr um 23 Euro niedriger als im August (`ggg32_ehesache_ab_oktober_niedriger`).

## Annahmen

* Anmerkung 5 (Besitzstörung mit Kraftfahrzeug, BGBl. I Nr. 112/2025) ist auf Verfahren anzuwenden, „bei denen die Klage nach dem
  31. Dezember 2025 und vor dem 1. Jänner 2031 bei Gericht eingebracht wird“ (Art. VI Z 84, `NOR40279825`); `tag` ist dort der Tag
  der Klage. Aus dem Tarif verschwindet sie erst mit 31. Dezember 2033 (`NOR40280380` enthält sie nicht mehr).

## Rechtsprechung

* VwGH 23. Mai 2025, Ra 2023/16/0066: Werden Rechtsmittel im Haupt- und im Provisorialverfahren in einem Schriftsatz erhoben,
  fallen zwei Pauschalgebühren an; das Gesetz enthält nach dem Erkenntnis keine Regelung, »wonach bei Erhebung von Rechtsmitteln
  sowohl im Haupt- als auch im Provisorialverfahren, wenn sie in einem einzigen Schriftsatz eingebracht (somit verbunden) werden,
  die Pauschalgebühr nur einmal (in einfacher Höhe) anfallen soll«. Entspricht zwei Aufrufen von `rechtsmittel`.
* VwGH 28. Dezember 2023, Ra 2023/16/0103: »Eine Entscheidung über die Pauschalgebühr nach TP 1 GGG für das erstinstanzliche
  Verfahren entfaltet deshalb keine Bindungswirkung für die Vorschreibung der Pauschalgebühren nach TP 2 GGG oder nach TP 3 GGG für
  die anschließenden Rechtsmittelverfahren«. Die Bemessungsgrundlage im Rechtsmittelverfahren ist der Wert des angefochtenen Teils
  (§ 18 Abs 2 Z 3). `wert` in `rechtsmittel` ist dieses Interesse.

Abfrage beim RIS am 24. Dezember 2026: `GGG TP1` beim VwGH 159 Treffer, die ersten 10 im Volltext gelesen; die übrigen nicht.
Alle zitierten Entscheidungen ergingen zu früheren Fassungen der Anmerkungen (vor BGBl. I Nr. 62/2026).

* VwGH 17. Juni 2024, Ra 2023/16/0117: Ein Viertel (Anm 3) setzt voraus, dass die Klage vor Zustellung zurückgezogen oder
  von vornherein zurückgewiesen wird; dass noch keine Streitanhängigkeit besteht, genügt allein nicht. Trägt `Ende.vorZustellung`.
* VwGH 17. Juni 2024, Ra 2023/16/0117: Die Gebühr entsteht bei der Klagsausdehnung schon mit der Überreichung des
  Schriftsatzes, ob die Ausdehnung wirksam wird oder nicht.
* VwGH 17. Juni 2024, Ro 2022/16/0022: Die »erste Verhandlung« nach Anm 2 idF BGBl. I Nr. 81/2019 ist die erste Tagsatzung;
  ein außergerichtlicher Vergleich ermäßigt nicht, und die Anmerkungen 2 und 3 sind nicht analog anzuwenden (Ruhen nach
  Zustellung). Entspricht den abgeschlossenen Fällen von `Ende`: alles andere gibt die volle Gebühr.
* VwGH 29. Februar 2024, Ro 2022/16/0021: Die Pauschalgebühr ist ohne Rücksicht darauf zu entrichten, ob das Verfahren bis zum
  Ende durchgeführt wird (Anm 1); `ausgetragen` ermäßigt nicht.

* Bundesverwaltungsgericht, Gegenproben (Beispiele am Ende): W208 2331146-1 (13. März 2026), W108 2332131-1 (30. März 2026),
  W208 2343264-1 (29. Oktober 2026), W116 2328942-1 (22. Juni 2026). Das letzte Erkenntnis nennt für 1 544 000 Euro Streitwert
  22 851 Euro; aus dem Tariftext folgen 22 731 Euro (vermutlich ein Rechenfehler, sofern dort kein anderer Streitwert gilt).

## Lesarten

* Anmerkung 4 (Hälfte bei Rückzug bis zur ersten Tagsatzung oder Vergleich darin) spricht von der Klage und der Rechtssache; auf
  Anträge und Vergleiche der Anmerkung 2 wird sie nicht angewendet.
* Anmerkung 3 bei diesen Anträgen: Ob das Viertel von der halbierten oder von der vollen Gebühr zu nehmen ist, sagt der Text nicht;
  `viertelVomTarif` wählt, offen bleiben beide Beträge (`Hoehe.offen`).
* Die Gebühr für die Gewaltschutzverfügung entfällt nach § 7 Abs 1 Z 1a, wenn sie nicht erlassen wird oder der Rechtsmittelwerber
  ganz durchdringt (seit 1. Oktober 2026, `Zahlungspflicht.schuldner7`).

## Nicht modelliert

* Anmerkung 5 letzter Satz: nur der Erhöhungsbetrag wird gerechnet (`kfzErhoehungsbetrag`), nicht die Fälligkeit mit Ende der
  ersten Tagsatzung (§ 2 gehört zum Modul `Gebuehrenpflicht`).
* Welche Verfahren unter TP 1, 2 und 3 fallen (Anmerkung 1 jeweils) und § 16 (Werte): Der Aufrufer gibt Verfahren und Wert an.
* Die Anmerkung 2 zur TP 1 deckt prätorische, Mediations- und ASt-Vergleiche sowie einstweilige Verfügungen außerhalb eines
  Zivilprozesses zusammen ab (`halbierterTatbestand`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifposten 1 bis 3 | `ggg32_tp1_passt_zur_pauschalgebuehr`, `ggg32_ehesache_ab_oktober_niedriger`, `ggg32_par49_einstweilige_haelfte`

namespace AustrianLawLean.GGG.TarifZivilprozess

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.GGG AustrianLawLean.GGG.TarifBetraege

/-- § 49 Abs 2 Z 2a bis 2d JN: die Ziffer. -/
inductive Ziffer49 where
  | z2a | z2b | z2c | z2d
  deriving DecidableEq, Repr

/-- Gilt die Sonderpauschale für diese Ziffer am Tag? Bis 30. September 2026 nur Z 2a und 2b. -/
def anm9Erfasst (z : Ziffer49) (tag : Datum) : Bool :=
  if Datum.lt tag ⟨2026, 10, 1⟩ then z == .z2a || z == .z2b else true

/-- Die Sonderpauschale nach Anmerkung 9 (`instanz` 1), Anmerkung 6 zur TP 2 (2) oder TP 3 (3). -/
def sonderpauschale (instanz : Nat) (tag : Datum) : Option Nat :=
  if instanz ≠ 1 ∧ instanz ≠ 2 ∧ instanz ≠ 3 then none
  else
    let b : Betrag := if instanz = 1 then ⟨33300, 41000, 43300⟩ else if instanz = 2 then ⟨36500, 44900, 47500⟩ else ⟨54500, 67100, 70900⟩
    if Datum.lt tag ⟨2026, 10, 1⟩ then b.am tag else some b.ab2025

/-- TP 1 Z I: die Stufen bis 350 000 Euro (Obergrenzen und Beträge in Cent). -/
def tp1Stufen : List (Nat × Betrag) :=
  [(15000, ⟨2500, 3100, 3300⟩), (30000, ⟨4800, 5900, 6200⟩), (70000, ⟨6800, 8400, 8900⟩), (200000, ⟨11400, 14000, 14800⟩),
   (350000, ⟨18200, 22400, 23700⟩), (700000, ⟨33500, 41200, 43600⟩), (3500000, ⟨79200, 97400, 103000⟩),
   (7000000, ⟨155600, 191400, 202300⟩), (14000000, ⟨311200, 382900, 404800⟩), (21000000, ⟨467000, 574600, 607400⟩),
   (28000000, ⟨622700, 766100, 809800⟩), (35000000, ⟨778300, 957600, 1012300⟩)]

/-- TP 2: die Stufen der zweiten Instanz. -/
def tp2Stufen : List (Nat × Betrag) :=
  [(15000, ⟨2000, 2500, 2600⟩), (30000, ⟨4400, 5400, 5700⟩), (70000, ⟨7500, 9200, 9700⟩), (200000, ⟨15400, 18900, 20000⟩),
   (350000, ⟨30400, 37400, 39500⟩), (700000, ⟨60900, 74900, 79200⟩), (3500000, ⟨121900, 150000, 158600⟩),
   (7000000, ⟨228800, 281500, 297600⟩), (14000000, ⟨457900, 563400, 595600⟩), (21000000, ⟨686700, 844900, 893100⟩),
   (28000000, ⟨915600, 1126500, 1190800⟩), (35000000, ⟨1144600, 1408300, 1488700⟩)]

/-- TP 3 lit a: die Stufen der dritten Instanz. -/
def tp3Stufen : List (Nat × Betrag) :=
  [(200000, ⟨22800, 28100, 29700⟩), (350000, ⟨38100, 46900, 49600⟩), (700000, ⟨76200, 93800, 99200⟩),
   (3500000, ⟨152600, 187800, 198500⟩), (7000000, ⟨305100, 375400, 396800⟩), (14000000, ⟨610400, 751000, 793900⟩),
   (21000000, ⟨915600, 1126500, 1190800⟩), (28000000, ⟨1221100, 1502400, 1588100⟩), (35000000, ⟨1526300, 1877900, 1985100⟩)]

/-- Grundgebühr einer Instanz (1, 2, 3) nach den Stufen; über 350 000 Euro Prozentsatz vom Wert (1,2 / 1,8 / 2,4) zuzüglich Fixbetrag.
    @key 10002667/art1p32/t1/satz2 -/
def grundgebuehr (instanz wert : Nat) (tag : Datum) : Option Nat :=
  if instanz ≠ 1 ∧ instanz ≠ 2 ∧ instanz ≠ 3 then none
  else
    let stufen := if instanz = 1 then tp1Stufen else if instanz = 2 then tp2Stufen else tp3Stufen
    let fix : Betrag := if instanz = 1 then ⟨420300, 696400, 790800⟩ else if instanz = 2 then ⟨607100, 1010600, 1148700⟩
      else ⟨809600, 1347700, 1531800⟩
    let promille := if instanz = 1 then 12 else if instanz = 2 then 18 else 24
    if 35000000 < wert then (fix.am tag).map (· + anteil wert promille 1000)
    else (staffel stufen ⟨0, 0, 0⟩ wert).am tag

/-- TP 1 Z II: die Gebühr je Sprache für den Dolmetscher im sozialgerichtlichen Verfahren (`sprachen`).
    @key 10002667/art1p32/lita/satz1 -/
def sozialgerichtlicherDolmetscher (sprachen : Nat) (tag : Datum) : Option Nat :=
  ((⟨19600, 24100, 25500⟩ : Betrag).am tag).map (· * sprachen)

/-- Das Verfahren erster Instanz. -/
inductive Verfahren where
  /-- Klage oder Antrag nach Anm 1 (auch Mahnklage, Europäischer Zahlungsbefehl, Beweissicherung). -/
  | klage
  /-- Anm 2 und 2a: prätorischer, Mediations-, ASt-Vergleich, Vergleich über streitige Leistung im Außerstreitverfahren,
      einstweilige Verfügung oder Kontenpfändung außerhalb eines Zivilprozesses. -/
  | halbierterTatbestand
  /-- Anm 8: arbeitsrechtliche Streitigkeit. -/
  | arbeitsrecht
  /-- Anm 9 dritter Satz: Verfügung nach §§ 382b bis 382d EO außerhalb eines Zivilprozesses; `erlassen`: sie wurde erlassen. -/
  | gewaltschutz (erlassen : Option Bool)
  /-- Anm 5: Klage gegen eine Störung mittels Kraftfahrzeugs. -/
  | kfzStoerung
  deriving DecidableEq, Repr

/-- Wie das Verfahren endet. -/
inductive Ende where
  /-- Streit ausgetragen, ohne Ermäßigung. -/
  | ausgetragen
  /-- Anm 3: vor Zustellung zurückgezogen oder von vornherein zurückgewiesen (nicht bei Überweisung nach § 230a ZPO). -/
  | vorZustellung
  /-- Anm 4 lit a: nach Zustellung, aber vor oder in der ersten Tagsatzung zurückgezogen. -/
  | rueckzugBisErsteTagsatzung
  /-- Anm 4 lit b: rechtswirksamer Vergleich in der ersten oder (nach angeregter Mediation) zu Beginn der zweiten Tagsatzung. -/
  | vergleichErsteTagsatzung
  /-- Anm 5: Versäumungs- oder Anerkenntnisurteil oder -endbeschluss spätestens in der ersten Tagsatzung. -/
  | versaeumnisOderAnerkenntnis
  deriving DecidableEq, Repr

/-- Die Anmerkungen 3 und 4: ein Viertel bzw. die Hälfte. Vorausgesetzt (`vergleichErsteTagsatzung` nach Mediation): Die
    Durchführung der Mediation ist schriftlich nachgewiesen.
    @key 10002667/art1p32/t1/satz5, art1p32/t1/satz6, art1p32/t1/satz8, art1p32/litb/satz1, art1p32/s1/satz2 -/
def ermaessigt (g : Nat) : Ende → Nat
  | .vorZustellung => g / 4
  | .rueckzugBisErsteTagsatzung => g / 2
  | .vergleichErsteTagsatzung => g / 2
  | _ => g

/-- Anm 2 (mit 2a): Hälfte. -/
def haelfte (g : Option Nat) : Option Nat := g.map (· / 2)

/-- Die Gebühr erster Instanz nach TP 1 mit den Anmerkungen 2, 3, 4, 5, 8 und 9. `wert` ist der Wert des Streitgegenstands.
    `par49`: die Ziffer des § 49 Abs 2 JN, wenn die Sache darunter fällt; sie verbindet sich nur mit `klage` und
    `halbierterTatbestand` (Anm 9 zweiter Satz), sonst keine Antwort. `viertelVomTarif` siehe Lesarten.
    Vor dem 1. Oktober 2026 fällt bei `gewaltschutz` nichts an; danach entscheidet `erlassen`, ob die Verfügung erlassen wurde
    (`none`: unbekannt, keine Antwort). Anm 5 gilt für Klagen vom 1. Jänner 2026 bis 31. Dezember 2030 (sonst gewöhnlicher Tarif).
    @key 10002667/art1p32/t1/satz3, art1p32/t1/satz4, art1p32/t1/satz7, art1p32/t1/satz9, art1p32/t1/satz10 -/
def tp1 (v : Verfahren) (par49 : Option Ziffer49) (e : Ende) (wert : Nat) (tag : Datum)
    (viertelVomTarif : Wertung := .offen) : Option Hoehe :=
  if Datum.lt tag beginn then none
  else
    let basis : Option Nat := match par49 with
      | some z => if anm9Erfasst z tag then sonderpauschale 1 tag else grundgebuehr 1 wert tag
      | none => grundgebuehr 1 wert tag
    match v, par49 with
    | .klage, _ => basis.map (fun g => .fest (ermaessigt g e))
    | .halbierterTatbestand, _ => basis.map (fun g =>
        match e with
        | .vorZustellung => Hoehe.ausLesart viertelVomTarif (g / 4) (g / 8)
        | _ => .fest (g / 2))
    | _, some _ => none
    | .arbeitsrecht, none => if wert ≤ 250000 then some (.fest 0) else basis.map (fun g => .fest (ermaessigt g e))
    | .gewaltschutz erlassen, none =>
      if Datum.lt tag Zahlungspflicht.z1aAb then some (.fest 0)
      else erlassen.map (fun b =>
        if Zahlungspflicht.schuldner7 (.verfuegungAnm9 b) tag = some [] then .fest 0 else .fest 20500)
    | .kfzStoerung, none =>
      if Datum.lt tag ⟨2026, 1, 1⟩ ∨ Datum.le ⟨2031, 1, 1⟩ tag then basis.map (fun g => .fest (ermaessigt g e))
      else
        let pauschale : Nat := if Datum.lt tag ⟨2026, 8, 1⟩ then 7000 else 7400
        match e with
        | .vorZustellung => some (.fest (pauschale / 2))
        | .rueckzugBisErsteTagsatzung | .vergleichErsteTagsatzung | .versaeumnisOderAnerkenntnis => some (.fest pauschale)
        | .ausgetragen => basis.map .fest

/-- Anm 2a: Der Vergleich über eine im streitigen Verfahren zu begehrende Leistung im Außerstreitverfahren kostet die halbe
    Pauschalgebühr; die dort entrichtete Gebühr ist „nicht einzurechnen“, beide fallen an. -/
def vergleichImAusserstreit (wert ausserstreitGebuehr : Nat) (tag : Datum) : Option Nat :=
  (haelfte (grundgebuehr 1 wert tag)).map (· + ausserstreitGebuehr)

/-- Anm 5 letzter Satz: Der Erhöhungsbetrag (Differenz zur Tarifgebühr) wird mit Beendigung der ersten Tagsatzung fällig.
    @key 10002667/art1p32/t1/satz1 -/
def kfzErhoehungsbetrag (wert : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2026, 1, 1⟩ ∨ Datum.le ⟨2031, 1, 1⟩ tag then none
  else match tp1 .kfzStoerung none .ausgetragen wert tag, tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis wert tag with
    | some (.fest voll), some (.fest pauschal) => some (voll - pauschal)
    | _, _ => none

/-- Anm 3 und 4 letzte Sätze: Bei Rückzug, Zurückweisung oder Vergleich sind bereits entrichtete Mehrbeträge zurückzuzahlen.
    @key 10002667/art1p32/s1/satz1 -/
def mehrbetragZurueck (v : Verfahren) (e : Ende) : Bool :=
  match v, e with
  | _, .vorZustellung => true
  | .kfzStoerung, _ => false
  | _, .rueckzugBisErsteTagsatzung => true
  | _, .vergleichErsteTagsatzung => true
  | _, _ => false

/-- Anm 7 (TP 1) und 8 (TP 3 lit b): Bei Nichtigkeits- oder Wiederaufnahmsklage ist die Gebühr nur einmal zu entrichten; das
    weitere Verfahren nach Aufhebung oder Bewilligung kostet nichts.
    @key 10002667/art1p32/t1/satz6 -/
def wiederaufnahmeGebuehr (weiteresVerfahren : Bool) (gebuehr : Nat) : Nat := if weiteresVerfahren then 0 else gebuehr

/-- Die Art des Rechtsmittelverfahrens. -/
inductive Rechtsmittel where
  | berufungOderRevision
  /-- Anm 1a: einstweilige Verfügung oder Kontenpfändung (in oder außerhalb eines Zivilprozesses): Hälfte. -/
  | einstweiligeVerfuegung
  /-- Anm 6 dritter Satz: §§ 382b bis 382d EO; `ganzDurchgedrungen`: der Rechtsmittelwerber dringt zur Gänze durch. -/
  | gewaltschutz (ganzDurchgedrungen : Option Bool)
  /-- Anm 5: arbeitsrechtliches Verfahren. -/
  | arbeitsrecht
  deriving DecidableEq, Repr

/-- TP 2 (`instanz` 2) und TP 3 lit a (3): Gebühr mit den Anmerkungen 1a, 5 und 6; `wert` ist das Berufungs- oder Revisionsinteresse.
    @key 10002667/art1p32/t1/satz12, art1p32/t1/satz13, art1p32/t1/satz14, art1p32/t1/satz15, art1p32/t1/satz16, art1p32/t1/satz17, art1p32/t1/satz18, art1p32/t1/satz19, art1p32/t1/satz20, art1p32/t1/satz21, art1p32/t1/satz22, art1p32/t1/satz23, art1p32/t1/satz24 -/
def rechtsmittel (instanz : Nat) (r : Rechtsmittel) (par49 : Option Ziffer49) (wert : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn ∨ (instanz ≠ 2 ∧ instanz ≠ 3) then none
  else
    let basis : Option Nat := match par49 with
      | some z => if anm9Erfasst z tag then sonderpauschale instanz tag else grundgebuehr instanz wert tag
      | none => grundgebuehr instanz wert tag
    match r, par49 with
    | .berufungOderRevision, _ => basis
    | .einstweiligeVerfuegung, _ => haelfte basis
    | _, some _ => none
    | .arbeitsrecht, none => if wert ≤ 250000 then some 0 else basis
    | .gewaltschutz durch, none =>
      if Datum.lt tag Zahlungspflicht.z1aAb then some 0
      else durch.map (fun b =>
        if Zahlungspflicht.schuldner7 (.rechtsmittelAnm6 (if b then .zurGaenzeDurchgedrungen else .ganzErfolglos)) tag = some []
        then 0 else if instanz = 2 then 22400 else 33500)

/-- TP 3 lit b: Klage nach § 615 ZPO beim Obersten Gerichtshof, 5 % vom Streitwert, mindestens 5 884 Euro (Fußnoten 7 239 und
    7 652 Euro), mit den Anmerkungen 3 und 4 zur TP 1 (Anm 7). -/
def schiedsklageOgh (e : Ende) (wert : Nat) (tag : Datum) : Option Nat :=
  ((⟨588400, 723900, 765200⟩ : Betrag).am tag).map (fun mindest => ermaessigt (max (anteil wert 5 100) mindest) e)

theorem ggg32_tp1_stufen (w : Nat) (h : w ≤ 35000000) :
    (staffel tp1Stufen ⟨0, 0, 0⟩ w).ab2026 = AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif w := by
  by_cases c0 : w ≤ 15000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = False by simp; omega,
      show (30000 < w) = False by simp; omega,
      show (70000 < w) = False by simp; omega,
      show (200000 < w) = False by simp; omega,
      show (350000 < w) = False by simp; omega,
      show (700000 < w) = False by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = True by simp; omega,
      show (w ≤ 30000) = True by simp; omega,
      show (w ≤ 70000) = True by simp; omega,
      show (w ≤ 200000) = True by simp; omega,
      show (w ≤ 350000) = True by simp; omega,
      show (w ≤ 700000) = True by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c1 : w ≤ 30000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = False by simp; omega,
      show (70000 < w) = False by simp; omega,
      show (200000 < w) = False by simp; omega,
      show (350000 < w) = False by simp; omega,
      show (700000 < w) = False by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = True by simp; omega,
      show (w ≤ 70000) = True by simp; omega,
      show (w ≤ 200000) = True by simp; omega,
      show (w ≤ 350000) = True by simp; omega,
      show (w ≤ 700000) = True by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c2 : w ≤ 70000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = False by simp; omega,
      show (200000 < w) = False by simp; omega,
      show (350000 < w) = False by simp; omega,
      show (700000 < w) = False by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = True by simp; omega,
      show (w ≤ 200000) = True by simp; omega,
      show (w ≤ 350000) = True by simp; omega,
      show (w ≤ 700000) = True by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c3 : w ≤ 200000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = False by simp; omega,
      show (350000 < w) = False by simp; omega,
      show (700000 < w) = False by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = True by simp; omega,
      show (w ≤ 350000) = True by simp; omega,
      show (w ≤ 700000) = True by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c4 : w ≤ 350000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = False by simp; omega,
      show (700000 < w) = False by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = True by simp; omega,
      show (w ≤ 700000) = True by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c5 : w ≤ 700000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = True by simp; omega,
      show (700000 < w) = False by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = False by simp; omega,
      show (w ≤ 700000) = True by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c6 : w ≤ 3500000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = True by simp; omega,
      show (700000 < w) = True by simp; omega,
      show (3500000 < w) = False by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = False by simp; omega,
      show (w ≤ 700000) = False by simp; omega,
      show (w ≤ 3500000) = True by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c7 : w ≤ 7000000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = True by simp; omega,
      show (700000 < w) = True by simp; omega,
      show (3500000 < w) = True by simp; omega,
      show (7000000 < w) = False by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = False by simp; omega,
      show (w ≤ 700000) = False by simp; omega,
      show (w ≤ 3500000) = False by simp; omega,
      show (w ≤ 7000000) = True by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c8 : w ≤ 14000000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = True by simp; omega,
      show (700000 < w) = True by simp; omega,
      show (3500000 < w) = True by simp; omega,
      show (7000000 < w) = True by simp; omega,
      show (14000000 < w) = False by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = False by simp; omega,
      show (w ≤ 700000) = False by simp; omega,
      show (w ≤ 3500000) = False by simp; omega,
      show (w ≤ 7000000) = False by simp; omega,
      show (w ≤ 14000000) = True by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c9 : w ≤ 21000000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = True by simp; omega,
      show (700000 < w) = True by simp; omega,
      show (3500000 < w) = True by simp; omega,
      show (7000000 < w) = True by simp; omega,
      show (14000000 < w) = True by simp; omega,
      show (21000000 < w) = False by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = False by simp; omega,
      show (w ≤ 700000) = False by simp; omega,
      show (w ≤ 3500000) = False by simp; omega,
      show (w ≤ 7000000) = False by simp; omega,
      show (w ≤ 14000000) = False by simp; omega,
      show (w ≤ 21000000) = True by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  by_cases c10 : w ≤ 28000000
  · simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
      show (15000 < w) = True by simp; omega,
      show (30000 < w) = True by simp; omega,
      show (70000 < w) = True by simp; omega,
      show (200000 < w) = True by simp; omega,
      show (350000 < w) = True by simp; omega,
      show (700000 < w) = True by simp; omega,
      show (3500000 < w) = True by simp; omega,
      show (7000000 < w) = True by simp; omega,
      show (14000000 < w) = True by simp; omega,
      show (21000000 < w) = True by simp; omega,
      show (28000000 < w) = False by simp; omega,
      show (w ≤ 15000) = False by simp; omega,
      show (w ≤ 30000) = False by simp; omega,
      show (w ≤ 70000) = False by simp; omega,
      show (w ≤ 200000) = False by simp; omega,
      show (w ≤ 350000) = False by simp; omega,
      show (w ≤ 700000) = False by simp; omega,
      show (w ≤ 3500000) = False by simp; omega,
      show (w ≤ 7000000) = False by simp; omega,
      show (w ≤ 14000000) = False by simp; omega,
      show (w ≤ 21000000) = False by simp; omega,
      show (w ≤ 28000000) = True by simp; omega,
      show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]
  simp only [tp1Stufen, staffel, AustrianLawLean.GGG.Pauschalgebuehr.stufenTarif, AustrianLawLean.GGG.Pauschalgebuehr.stufe,
    show (15000 < w) = True by simp; omega,
    show (30000 < w) = True by simp; omega,
    show (70000 < w) = True by simp; omega,
    show (200000 < w) = True by simp; omega,
    show (350000 < w) = True by simp; omega,
    show (700000 < w) = True by simp; omega,
    show (3500000 < w) = True by simp; omega,
    show (7000000 < w) = True by simp; omega,
    show (14000000 < w) = True by simp; omega,
    show (21000000 < w) = True by simp; omega,
    show (28000000 < w) = True by simp; omega,
    show (w ≤ 15000) = False by simp; omega,
    show (w ≤ 30000) = False by simp; omega,
    show (w ≤ 70000) = False by simp; omega,
    show (w ≤ 200000) = False by simp; omega,
    show (w ≤ 350000) = False by simp; omega,
    show (w ≤ 700000) = False by simp; omega,
    show (w ≤ 3500000) = False by simp; omega,
    show (w ≤ 7000000) = False by simp; omega,
    show (w ≤ 14000000) = False by simp; omega,
    show (w ≤ 21000000) = False by simp; omega,
    show (w ≤ 28000000) = False by simp; omega,
    show (w ≤ 35000000) = True by simp; omega, ite_true, ite_false]

/-- Die ältere Darstellung `Pauschalgebuehr` (Beträge ab 1. August 2026) folgt aus diesem Tarif. -/
theorem ggg32_tp1_passt_zur_pauschalgebuehr (w : Nat) (tag : Datum) (h1 : Datum.lt tag beginn = false)
    (h2 : Datum.lt tag ⟨2025, 4, 1⟩ = false) (h3 : Datum.lt tag ⟨2026, 8, 1⟩ = false) :
    grundgebuehr 1 w tag = some (AustrianLawLean.GGG.Pauschalgebuehr.grundgebuehr w) := by
  have am : ∀ b : Betrag, b.am tag = some b.ab2026 := by
    intro b; simp [Betrag.am, h1, h2, h3]
  unfold grundgebuehr AustrianLawLean.GGG.Pauschalgebuehr.grundgebuehr
  by_cases h : 35000000 < w
  · simp [h, am, anteil, Nat.add_comm]
  · simp [h, am]
    exact ggg32_tp1_stufen w (by omega)

theorem ggg32_par49_einstweilige_haelfte :
    tp1 .halbierterTatbestand (some .z2a) .ausgetragen 0 ⟨2026, 12, 24⟩ = some (.fest 20500) ∧
      tp1 .klage (some .z2a) .ausgetragen 0 ⟨2026, 12, 24⟩ = some (.fest 41000) := by decide

theorem ggg32_ehesache_ab_oktober_niedriger :
    sonderpauschale 1 ⟨2026, 9, 30⟩ = some 43300 ∧ sonderpauschale 1 ⟨2026, 10, 1⟩ = some 41000 := by decide

/-! ## Beispiele: jede Stufe mit ihren drei Betragsständen und die Grenzen -/

example : grundgebuehr 1 15000 ⟨2023, 8, 1⟩ = some 2500 := by decide
example : grundgebuehr 1 15000 ⟨2025, 4, 1⟩ = some 3100 := by decide
example : grundgebuehr 1 15000 ⟨2026, 8, 1⟩ = some 3300 := by decide
example : grundgebuehr 1 15001 ⟨2026, 8, 1⟩ = some 6200 := by decide
example : grundgebuehr 1 30000 ⟨2023, 8, 1⟩ = some 4800 := by decide
example : grundgebuehr 1 30000 ⟨2025, 4, 1⟩ = some 5900 := by decide
example : grundgebuehr 1 30000 ⟨2026, 8, 1⟩ = some 6200 := by decide
example : grundgebuehr 1 30001 ⟨2026, 8, 1⟩ = some 8900 := by decide
example : grundgebuehr 1 70000 ⟨2023, 8, 1⟩ = some 6800 := by decide
example : grundgebuehr 1 70000 ⟨2025, 4, 1⟩ = some 8400 := by decide
example : grundgebuehr 1 70000 ⟨2026, 8, 1⟩ = some 8900 := by decide
example : grundgebuehr 1 70001 ⟨2026, 8, 1⟩ = some 14800 := by decide
example : grundgebuehr 1 200000 ⟨2023, 8, 1⟩ = some 11400 := by decide
example : grundgebuehr 1 200000 ⟨2025, 4, 1⟩ = some 14000 := by decide
example : grundgebuehr 1 200000 ⟨2026, 8, 1⟩ = some 14800 := by decide
example : grundgebuehr 1 200001 ⟨2026, 8, 1⟩ = some 23700 := by decide
example : grundgebuehr 1 350000 ⟨2023, 8, 1⟩ = some 18200 := by decide
example : grundgebuehr 1 350000 ⟨2025, 4, 1⟩ = some 22400 := by decide
example : grundgebuehr 1 350000 ⟨2026, 8, 1⟩ = some 23700 := by decide
example : grundgebuehr 1 350001 ⟨2026, 8, 1⟩ = some 43600 := by decide
example : grundgebuehr 1 700000 ⟨2023, 8, 1⟩ = some 33500 := by decide
example : grundgebuehr 1 700000 ⟨2025, 4, 1⟩ = some 41200 := by decide
example : grundgebuehr 1 700000 ⟨2026, 8, 1⟩ = some 43600 := by decide
example : grundgebuehr 1 700001 ⟨2026, 8, 1⟩ = some 103000 := by decide
example : grundgebuehr 1 3500000 ⟨2023, 8, 1⟩ = some 79200 := by decide
example : grundgebuehr 1 3500000 ⟨2025, 4, 1⟩ = some 97400 := by decide
example : grundgebuehr 1 3500000 ⟨2026, 8, 1⟩ = some 103000 := by decide
example : grundgebuehr 1 3500001 ⟨2026, 8, 1⟩ = some 202300 := by decide
example : grundgebuehr 1 7000000 ⟨2023, 8, 1⟩ = some 155600 := by decide
example : grundgebuehr 1 7000000 ⟨2025, 4, 1⟩ = some 191400 := by decide
example : grundgebuehr 1 7000000 ⟨2026, 8, 1⟩ = some 202300 := by decide
example : grundgebuehr 1 7000001 ⟨2026, 8, 1⟩ = some 404800 := by decide
example : grundgebuehr 1 14000000 ⟨2023, 8, 1⟩ = some 311200 := by decide
example : grundgebuehr 1 14000000 ⟨2025, 4, 1⟩ = some 382900 := by decide
example : grundgebuehr 1 14000000 ⟨2026, 8, 1⟩ = some 404800 := by decide
example : grundgebuehr 1 14000001 ⟨2026, 8, 1⟩ = some 607400 := by decide
example : grundgebuehr 1 21000000 ⟨2023, 8, 1⟩ = some 467000 := by decide
example : grundgebuehr 1 21000000 ⟨2025, 4, 1⟩ = some 574600 := by decide
example : grundgebuehr 1 21000000 ⟨2026, 8, 1⟩ = some 607400 := by decide
example : grundgebuehr 1 21000001 ⟨2026, 8, 1⟩ = some 809800 := by decide
example : grundgebuehr 1 28000000 ⟨2023, 8, 1⟩ = some 622700 := by decide
example : grundgebuehr 1 28000000 ⟨2025, 4, 1⟩ = some 766100 := by decide
example : grundgebuehr 1 28000000 ⟨2026, 8, 1⟩ = some 809800 := by decide
example : grundgebuehr 1 28000001 ⟨2026, 8, 1⟩ = some 1012300 := by decide
example : grundgebuehr 1 35000000 ⟨2023, 8, 1⟩ = some 778300 := by decide
example : grundgebuehr 1 35000000 ⟨2025, 4, 1⟩ = some 957600 := by decide
example : grundgebuehr 1 35000000 ⟨2026, 8, 1⟩ = some 1012300 := by decide
example : grundgebuehr 2 15000 ⟨2023, 8, 1⟩ = some 2000 := by decide
example : grundgebuehr 2 15000 ⟨2025, 4, 1⟩ = some 2500 := by decide
example : grundgebuehr 2 15000 ⟨2026, 8, 1⟩ = some 2600 := by decide
example : grundgebuehr 2 15001 ⟨2026, 8, 1⟩ = some 5700 := by decide
example : grundgebuehr 2 30000 ⟨2023, 8, 1⟩ = some 4400 := by decide
example : grundgebuehr 2 30000 ⟨2025, 4, 1⟩ = some 5400 := by decide
example : grundgebuehr 2 30000 ⟨2026, 8, 1⟩ = some 5700 := by decide
example : grundgebuehr 2 30001 ⟨2026, 8, 1⟩ = some 9700 := by decide
example : grundgebuehr 2 70000 ⟨2023, 8, 1⟩ = some 7500 := by decide
example : grundgebuehr 2 70000 ⟨2025, 4, 1⟩ = some 9200 := by decide
example : grundgebuehr 2 70000 ⟨2026, 8, 1⟩ = some 9700 := by decide
example : grundgebuehr 2 70001 ⟨2026, 8, 1⟩ = some 20000 := by decide
example : grundgebuehr 2 200000 ⟨2023, 8, 1⟩ = some 15400 := by decide
example : grundgebuehr 2 200000 ⟨2025, 4, 1⟩ = some 18900 := by decide
example : grundgebuehr 2 200000 ⟨2026, 8, 1⟩ = some 20000 := by decide
example : grundgebuehr 2 200001 ⟨2026, 8, 1⟩ = some 39500 := by decide
example : grundgebuehr 2 350000 ⟨2023, 8, 1⟩ = some 30400 := by decide
example : grundgebuehr 2 350000 ⟨2025, 4, 1⟩ = some 37400 := by decide
example : grundgebuehr 2 350000 ⟨2026, 8, 1⟩ = some 39500 := by decide
example : grundgebuehr 2 350001 ⟨2026, 8, 1⟩ = some 79200 := by decide
example : grundgebuehr 2 700000 ⟨2023, 8, 1⟩ = some 60900 := by decide
example : grundgebuehr 2 700000 ⟨2025, 4, 1⟩ = some 74900 := by decide
example : grundgebuehr 2 700000 ⟨2026, 8, 1⟩ = some 79200 := by decide
example : grundgebuehr 2 700001 ⟨2026, 8, 1⟩ = some 158600 := by decide
example : grundgebuehr 2 3500000 ⟨2023, 8, 1⟩ = some 121900 := by decide
example : grundgebuehr 2 3500000 ⟨2025, 4, 1⟩ = some 150000 := by decide
example : grundgebuehr 2 3500000 ⟨2026, 8, 1⟩ = some 158600 := by decide
example : grundgebuehr 2 3500001 ⟨2026, 8, 1⟩ = some 297600 := by decide
example : grundgebuehr 2 7000000 ⟨2023, 8, 1⟩ = some 228800 := by decide
example : grundgebuehr 2 7000000 ⟨2025, 4, 1⟩ = some 281500 := by decide
example : grundgebuehr 2 7000000 ⟨2026, 8, 1⟩ = some 297600 := by decide
example : grundgebuehr 2 7000001 ⟨2026, 8, 1⟩ = some 595600 := by decide
example : grundgebuehr 2 14000000 ⟨2023, 8, 1⟩ = some 457900 := by decide
example : grundgebuehr 2 14000000 ⟨2025, 4, 1⟩ = some 563400 := by decide
example : grundgebuehr 2 14000000 ⟨2026, 8, 1⟩ = some 595600 := by decide
example : grundgebuehr 2 14000001 ⟨2026, 8, 1⟩ = some 893100 := by decide
example : grundgebuehr 2 21000000 ⟨2023, 8, 1⟩ = some 686700 := by decide
example : grundgebuehr 2 21000000 ⟨2025, 4, 1⟩ = some 844900 := by decide
example : grundgebuehr 2 21000000 ⟨2026, 8, 1⟩ = some 893100 := by decide
example : grundgebuehr 2 21000001 ⟨2026, 8, 1⟩ = some 1190800 := by decide
example : grundgebuehr 2 28000000 ⟨2023, 8, 1⟩ = some 915600 := by decide
example : grundgebuehr 2 28000000 ⟨2025, 4, 1⟩ = some 1126500 := by decide
example : grundgebuehr 2 28000000 ⟨2026, 8, 1⟩ = some 1190800 := by decide
example : grundgebuehr 2 28000001 ⟨2026, 8, 1⟩ = some 1488700 := by decide
example : grundgebuehr 2 35000000 ⟨2023, 8, 1⟩ = some 1144600 := by decide
example : grundgebuehr 2 35000000 ⟨2025, 4, 1⟩ = some 1408300 := by decide
example : grundgebuehr 2 35000000 ⟨2026, 8, 1⟩ = some 1488700 := by decide
example : grundgebuehr 3 200000 ⟨2023, 8, 1⟩ = some 22800 := by decide
example : grundgebuehr 3 200000 ⟨2025, 4, 1⟩ = some 28100 := by decide
example : grundgebuehr 3 200000 ⟨2026, 8, 1⟩ = some 29700 := by decide
example : grundgebuehr 3 200001 ⟨2026, 8, 1⟩ = some 49600 := by decide
example : grundgebuehr 3 350000 ⟨2023, 8, 1⟩ = some 38100 := by decide
example : grundgebuehr 3 350000 ⟨2025, 4, 1⟩ = some 46900 := by decide
example : grundgebuehr 3 350000 ⟨2026, 8, 1⟩ = some 49600 := by decide
example : grundgebuehr 3 350001 ⟨2026, 8, 1⟩ = some 99200 := by decide
example : grundgebuehr 3 700000 ⟨2023, 8, 1⟩ = some 76200 := by decide
example : grundgebuehr 3 700000 ⟨2025, 4, 1⟩ = some 93800 := by decide
example : grundgebuehr 3 700000 ⟨2026, 8, 1⟩ = some 99200 := by decide
example : grundgebuehr 3 700001 ⟨2026, 8, 1⟩ = some 198500 := by decide
example : grundgebuehr 3 3500000 ⟨2023, 8, 1⟩ = some 152600 := by decide
example : grundgebuehr 3 3500000 ⟨2025, 4, 1⟩ = some 187800 := by decide
example : grundgebuehr 3 3500000 ⟨2026, 8, 1⟩ = some 198500 := by decide
example : grundgebuehr 3 3500001 ⟨2026, 8, 1⟩ = some 396800 := by decide
example : grundgebuehr 3 7000000 ⟨2023, 8, 1⟩ = some 305100 := by decide
example : grundgebuehr 3 7000000 ⟨2025, 4, 1⟩ = some 375400 := by decide
example : grundgebuehr 3 7000000 ⟨2026, 8, 1⟩ = some 396800 := by decide
example : grundgebuehr 3 7000001 ⟨2026, 8, 1⟩ = some 793900 := by decide
example : grundgebuehr 3 14000000 ⟨2023, 8, 1⟩ = some 610400 := by decide
example : grundgebuehr 3 14000000 ⟨2025, 4, 1⟩ = some 751000 := by decide
example : grundgebuehr 3 14000000 ⟨2026, 8, 1⟩ = some 793900 := by decide
example : grundgebuehr 3 14000001 ⟨2026, 8, 1⟩ = some 1190800 := by decide
example : grundgebuehr 3 21000000 ⟨2023, 8, 1⟩ = some 915600 := by decide
example : grundgebuehr 3 21000000 ⟨2025, 4, 1⟩ = some 1126500 := by decide
example : grundgebuehr 3 21000000 ⟨2026, 8, 1⟩ = some 1190800 := by decide
example : grundgebuehr 3 21000001 ⟨2026, 8, 1⟩ = some 1588100 := by decide
example : grundgebuehr 3 28000000 ⟨2023, 8, 1⟩ = some 1221100 := by decide
example : grundgebuehr 3 28000000 ⟨2025, 4, 1⟩ = some 1502400 := by decide
example : grundgebuehr 3 28000000 ⟨2026, 8, 1⟩ = some 1588100 := by decide
example : grundgebuehr 3 28000001 ⟨2026, 8, 1⟩ = some 1985100 := by decide
example : grundgebuehr 3 35000000 ⟨2023, 8, 1⟩ = some 1526300 := by decide
example : grundgebuehr 3 35000000 ⟨2025, 4, 1⟩ = some 1877900 := by decide
example : grundgebuehr 3 35000000 ⟨2026, 8, 1⟩ = some 1985100 := by decide
example : grundgebuehr 1 40000000 ⟨2023, 8, 1⟩ = some 900300 := by decide
example : grundgebuehr 1 40000000 ⟨2025, 4, 1⟩ = some 1176400 := by decide
example : grundgebuehr 1 40000000 ⟨2026, 8, 1⟩ = some 1270800 := by decide
example : grundgebuehr 1 35000001 ⟨2026, 8, 1⟩ = some 1210900 := by decide
example : grundgebuehr 2 40000000 ⟨2023, 8, 1⟩ = some 1327100 := by decide
example : grundgebuehr 2 40000000 ⟨2025, 4, 1⟩ = some 1730600 := by decide
example : grundgebuehr 2 40000000 ⟨2026, 8, 1⟩ = some 1868700 := by decide
example : grundgebuehr 2 35000001 ⟨2026, 8, 1⟩ = some 1778800 := by decide
example : grundgebuehr 3 40000000 ⟨2023, 8, 1⟩ = some 1769600 := by decide
example : grundgebuehr 3 40000000 ⟨2025, 4, 1⟩ = some 2307700 := by decide
example : grundgebuehr 3 40000000 ⟨2026, 8, 1⟩ = some 2491800 := by decide
example : grundgebuehr 3 35000001 ⟨2026, 8, 1⟩ = some 2371900 := by decide
example : grundgebuehr 4 100 ⟨2026, 8, 1⟩ = none := by decide

/-! ## Beispiele: Verfahren und Anmerkungen -/

example : tp1 .klage none .ausgetragen 480000 ⟨2026, 12, 24⟩ = some (.fest 43600) := by decide
example : tp1 .klage none .vorZustellung 480000 ⟨2026, 12, 24⟩ = some (.fest 10900) := by decide
example : tp1 .klage none .rueckzugBisErsteTagsatzung 480000 ⟨2026, 12, 24⟩ = some (.fest 21800) := by decide
example : tp1 .klage none .vergleichErsteTagsatzung 480000 ⟨2026, 12, 24⟩ = some (.fest 21800) := by decide
example : tp1 .klage none .versaeumnisOderAnerkenntnis 480000 ⟨2026, 12, 24⟩ = some (.fest 43600) := by decide
example : tp1 .klage none .ausgetragen 480000 ⟨2023, 7, 31⟩ = none := by decide
example : tp1 .halbierterTatbestand none .ausgetragen 480000 ⟨2026, 12, 24⟩ = some (.fest 21800) := by decide
example : tp1 .halbierterTatbestand none .vorZustellung 480000 ⟨2026, 12, 24⟩ = some (.offen 10900 5450) := by decide
example : tp1 .halbierterTatbestand none .vorZustellung 480000 ⟨2026, 12, 24⟩ .ja = some (.fest 10900) := by decide
example : tp1 .halbierterTatbestand none .vorZustellung 480000 ⟨2026, 12, 24⟩ .nein = some (.fest 5450) := by decide
example : tp1 .halbierterTatbestand none .rueckzugBisErsteTagsatzung 480000 ⟨2026, 12, 24⟩ = some (.fest 21800) := by decide
example : tp1 .halbierterTatbestand (some .z2b) .ausgetragen 480000 ⟨2026, 9, 30⟩ = some (.fest 21650) := by decide
example : tp1 .halbierterTatbestand (some .z2d) .ausgetragen 480000 ⟨2026, 12, 24⟩ = some (.fest 20500) := by decide
example : tp1 .arbeitsrecht (some .z2a) .ausgetragen 480000 ⟨2026, 12, 24⟩ = none := by decide
example : tp1 .kfzStoerung (some .z2a) .ausgetragen 480000 ⟨2026, 12, 24⟩ = none := by decide
example : tp1 (.gewaltschutz (some false)) none .ausgetragen 0 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : tp1 (.gewaltschutz none) none .ausgetragen 0 ⟨2026, 12, 24⟩ = none := by decide
example : vergleichImAusserstreit 480000 41000 ⟨2026, 12, 24⟩ = some 62800 := by decide
example : tp1 .arbeitsrecht none .ausgetragen 250000 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : tp1 .arbeitsrecht none .ausgetragen 250001 ⟨2026, 12, 24⟩ = some (.fest 23700) := by decide
example : tp1 .klage (some .z2a) .ausgetragen 480000 ⟨2026, 12, 24⟩ = some (.fest 41000) := by decide
example : tp1 .klage (some .z2d) .ausgetragen 480000 ⟨2026, 12, 24⟩ = some (.fest 41000) := by decide
example : tp1 .klage (some .z2b) .ausgetragen 480000 ⟨2026, 9, 30⟩ = some (.fest 43300) := by decide
example : tp1 .klage (some .z2c) .ausgetragen 480000 ⟨2026, 9, 30⟩ = some (.fest 43600) := by decide
example : tp1 .klage (some .z2a) .ausgetragen 480000 ⟨2025, 4, 1⟩ = some (.fest 41000) := by decide
example : tp1 .klage (some .z2a) .ausgetragen 480000 ⟨2025, 3, 31⟩ = some (.fest 33300) := by decide
example : tp1 .klage (some .z2a) .vorZustellung 480000 ⟨2026, 12, 24⟩ = some (.fest 10250) := by decide
example : tp1 (.gewaltschutz (some true)) none .ausgetragen 0 ⟨2026, 12, 24⟩ = some (.fest 20500) := by decide
example : tp1 (.gewaltschutz (some true)) none .ausgetragen 0 ⟨2026, 9, 30⟩ = some (.fest 0) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2026, 12, 24⟩ = some (.fest 7400) := by decide
example : tp1 .kfzStoerung none .vergleichErsteTagsatzung 100000 ⟨2026, 12, 24⟩ = some (.fest 7400) := by decide
example : tp1 .kfzStoerung none .rueckzugBisErsteTagsatzung 100000 ⟨2026, 12, 24⟩ = some (.fest 7400) := by decide
example : tp1 .kfzStoerung none .vorZustellung 100000 ⟨2026, 12, 24⟩ = some (.fest 3700) := by decide
example : tp1 .kfzStoerung none .ausgetragen 100000 ⟨2026, 12, 24⟩ = some (.fest 14800) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2026, 7, 31⟩ = some (.fest 7000) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2025, 12, 31⟩ = some (.fest 14000) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2026, 1, 1⟩ = some (.fest 7000) := by decide
example : tp1 .kfzStoerung none .vorZustellung 100000 ⟨2031, 1, 1⟩ = some (.fest 3700) := by decide
example : kfzErhoehungsbetrag 100000 ⟨2026, 12, 24⟩ = some 7400 := by decide
example : kfzErhoehungsbetrag 100000 ⟨2025, 12, 31⟩ = none := by decide
example : kfzErhoehungsbetrag 100000 ⟨2031, 1, 1⟩ = none := by decide
example : sozialgerichtlicherDolmetscher 2 ⟨2026, 12, 24⟩ = some 51000 := by decide
example : sozialgerichtlicherDolmetscher 1 ⟨2025, 4, 1⟩ = some 24100 := by decide
example : sozialgerichtlicherDolmetscher 1 ⟨2024, 1, 1⟩ = some 19600 := by decide
example : rechtsmittel 2 .berufungOderRevision none 480000 ⟨2026, 12, 24⟩ = some 79200 := by decide
example : rechtsmittel 2 .einstweiligeVerfuegung none 480000 ⟨2026, 12, 24⟩ = some 39600 := by decide
example : rechtsmittel 2 .arbeitsrecht none 250000 ⟨2026, 12, 24⟩ = some 0 := by decide
example : rechtsmittel 3 .arbeitsrecht none 250001 ⟨2026, 12, 24⟩ = some 49600 := by decide
example : rechtsmittel 1 .arbeitsrecht none 1000 ⟨2026, 12, 24⟩ = none := by decide
example : rechtsmittel 2 .berufungOderRevision (some .z2a) 480000 ⟨2026, 12, 24⟩ = some 44900 := by decide
example : rechtsmittel 3 .berufungOderRevision (some .z2a) 480000 ⟨2026, 12, 24⟩ = some 67100 := by decide
example : rechtsmittel 3 .berufungOderRevision (some .z2a) 480000 ⟨2026, 9, 30⟩ = some 70900 := by decide
example : rechtsmittel 2 .berufungOderRevision (some .z2d) 480000 ⟨2026, 9, 30⟩ = some 79200 := by decide
example : rechtsmittel 2 .berufungOderRevision (some .z2b) 480000 ⟨2024, 1, 1⟩ = some 36500 := by decide
example : rechtsmittel 3 .berufungOderRevision (some .z2b) 480000 ⟨2025, 4, 1⟩ = some 67100 := by decide
example : rechtsmittel 2 .berufungOderRevision (some .z2a) 480000 ⟨2026, 8, 1⟩ = some 47500 := by decide
example : rechtsmittel 2 (.gewaltschutz (some false)) none 0 ⟨2026, 12, 24⟩ = some 22400 := by decide
example : rechtsmittel 3 (.gewaltschutz (some false)) none 0 ⟨2026, 12, 24⟩ = some 33500 := by decide
example : rechtsmittel 3 (.gewaltschutz (some false)) none 0 ⟨2026, 9, 30⟩ = some 0 := by decide
example : rechtsmittel 3 (.gewaltschutz (some true)) none 0 ⟨2026, 12, 24⟩ = some 0 := by decide
example : rechtsmittel 3 (.gewaltschutz none) none 0 ⟨2026, 12, 24⟩ = none := by decide
example : rechtsmittel 2 .einstweiligeVerfuegung (some .z2a) 480000 ⟨2026, 12, 24⟩ = some 22450 := by decide
example : rechtsmittel 2 .arbeitsrecht (some .z2a) 480000 ⟨2026, 12, 24⟩ = none := by decide
/-- VwGH Ra 2023/16/0066: Revision im Haupt- und Revisionsrekurs im Provisorialverfahren, zwei Gebühren (Hälfte für die zweite). -/
example : (rechtsmittel 3 .berufungOderRevision none 480000 ⟨2026, 12, 24⟩).bind (fun a =>
    (rechtsmittel 3 .einstweiligeVerfuegung none 480000 ⟨2026, 12, 24⟩).map (a + ·)) = some 148800 := by decide
example : schiedsklageOgh .ausgetragen 1000000 ⟨2026, 12, 24⟩ = some 765200 := by decide
example : schiedsklageOgh .ausgetragen 20000000 ⟨2026, 12, 24⟩ = some 1000000 := by decide
example : schiedsklageOgh .vorZustellung 1000000 ⟨2026, 12, 24⟩ = some 191300 := by decide
example : schiedsklageOgh .ausgetragen 1000000 ⟨2025, 4, 1⟩ = some 723900 := by decide
example : schiedsklageOgh .ausgetragen 1000000 ⟨2024, 1, 1⟩ = some 588400 := by decide
example : mehrbetragZurueck .klage .vorZustellung = true := by decide
example : mehrbetragZurueck .klage .rueckzugBisErsteTagsatzung = true := by decide
example : mehrbetragZurueck .klage .vergleichErsteTagsatzung = true := by decide
example : mehrbetragZurueck .klage .ausgetragen = false := by decide
example : mehrbetragZurueck .kfzStoerung .vorZustellung = true := by decide
example : mehrbetragZurueck .kfzStoerung .rueckzugBisErsteTagsatzung = false := by decide
example : mehrbetragZurueck .kfzStoerung .vergleichErsteTagsatzung = false := by decide
example : mehrbetragZurueck .klage .versaeumnisOderAnerkenntnis = false := by decide
example : wiederaufnahmeGebuehr true 100 = 0 := by decide
example : wiederaufnahmeGebuehr false 100 = 100 := by decide
/-! ### Gegenproben mit dem Bundesverwaltungsgericht -/

/-- W208 2331146-1 (13. März 2026): Klage vom 7. April 2025 über 11 400 Euro, 974 Euro; nach Zurückweisung ein Viertel. -/
example : tp1 .klage none .ausgetragen 1140000 ⟨2025, 4, 7⟩ = some (.fest 97400) := by decide
example : tp1 .klage none .vorZustellung 1140000 ⟨2025, 4, 7⟩ = some (.fest 24350) := by decide
/-- W108 2332131-1 (30. März 2026): Mahnklage vom 27. Mai 2025 über 47 000 Euro, 1 914 Euro (ohne Streitgenossenzuschlag). -/
example : tp1 .klage none .ausgetragen 4700000 ⟨2025, 5, 27⟩ = some (.fest 191400) := by decide
/-- W208 2343264-1 (29. Oktober 2026): Mahnklage vom 26. Oktober 2025 über 3 000 Euro, 224 Euro. -/
example : tp1 .klage none .ausgetragen 300000 ⟨2025, 10, 26⟩ = some (.fest 22400) := by decide
/-- W116 2328942-1 (22. Juni 2026): Widerklage vom 12. April 2024 über 1 544 000 Euro. Das Modell rechnet 22 731 Euro, das
    Erkenntnis 22 851 Euro (1,2 % von 1 544 000 sind 18 528, nicht 18 648 Euro); Viertel 5 682,75 statt 5 712,75 Euro. -/
example : tp1 .klage none .ausgetragen 154400000 ⟨2024, 4, 12⟩ = some (.fest 2273100) := by decide
example : tp1 .klage none .vorZustellung 154400000 ⟨2024, 4, 12⟩ = some (.fest 568275) := by decide

/-! ### Grenzfälle -/

example : anm9Erfasst .z2c ⟨2026, 10, 1⟩ = true := by decide
example : sonderpauschale 1 ⟨2023, 8, 1⟩ = some 33300 := by decide
example : sonderpauschale 1 ⟨2025, 4, 1⟩ = some 41000 := by decide
example : sonderpauschale 1 ⟨2026, 9, 30⟩ = some 43300 := by decide
example : sonderpauschale 1 ⟨2026, 10, 1⟩ = some 41000 := by decide
example : sonderpauschale 2 ⟨2023, 8, 1⟩ = some 36500 := by decide
example : sonderpauschale 2 ⟨2025, 4, 1⟩ = some 44900 := by decide
example : sonderpauschale 2 ⟨2026, 9, 30⟩ = some 47500 := by decide
example : sonderpauschale 2 ⟨2026, 10, 1⟩ = some 44900 := by decide
example : sonderpauschale 3 ⟨2023, 8, 1⟩ = some 54500 := by decide
example : sonderpauschale 3 ⟨2025, 4, 1⟩ = some 67100 := by decide
example : sonderpauschale 3 ⟨2026, 9, 30⟩ = some 70900 := by decide
example : sonderpauschale 3 ⟨2026, 10, 1⟩ = some 67100 := by decide
example : tp1 .klage none .ausgetragen 0 ⟨2023, 8, 1⟩ = some (.fest 2500) := by decide
example : tp1 (.gewaltschutz (some true)) none .ausgetragen 0 ⟨2026, 10, 1⟩ = some (.fest 20500) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2026, 8, 1⟩ = some (.fest 7400) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2030, 12, 31⟩ = some (.fest 7400) := by decide
example : tp1 .kfzStoerung none .versaeumnisOderAnerkenntnis 100000 ⟨2031, 1, 1⟩ = some (.fest 14800) := by decide
example : kfzErhoehungsbetrag 100000 ⟨2025, 12, 31⟩ = none := by decide
example : kfzErhoehungsbetrag 100000 ⟨2026, 1, 1⟩ = some 7000 := by decide
example : kfzErhoehungsbetrag 100000 ⟨2030, 12, 31⟩ = some 7400 := by decide
example : kfzErhoehungsbetrag 100000 ⟨2031, 1, 1⟩ = none := by decide
example : rechtsmittel 2 .berufungOderRevision none 0 ⟨2023, 8, 1⟩ = some 2000 := by decide
example : rechtsmittel 2 (.gewaltschutz (some false)) none 0 ⟨2026, 9, 30⟩ = some 0 := by decide
example : rechtsmittel 2 (.gewaltschutz (some false)) none 0 ⟨2026, 10, 1⟩ = some 22400 := by decide

end AustrianLawLean.GGG.TarifZivilprozess
