import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.AngG.Entgeltfortzahlung

/-!
# Krankengeld (§§ 138, 139, 141, 143 ASVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Abfrage am 5. Dezember 2026; mit `--datum
2027-07-01` kommt derselbe Text, eine künftige abweichende Fassung ist nicht kundgemacht).
Allgemeines Sozialversicherungsgesetz (ASVG, Gesetzesnummer 10008147) § 138 (`NOR40276435`),
§ 139 (`NOR40276436`), § 141 (`NOR40188781`), § 143 (`NOR40206228`).

Zitate:
* **§ 138 Abs 1 Satz 1 ASVG:** „Pflichtversicherte, sowie aus der Pflichtversicherung ausgeschiedene
  nach § 122 Anspruchsberechtigte, diese jedoch nur bei Eintritt des Versicherungsfalles innerhalb
  der ersten drei Wochen dieser Anspruchsberechtigung, haben aus dem Versicherungsfall der
  Arbeitsunfähigkeit infolge Krankheit vom vierten Tag der Arbeitsunfähigkeit an Anspruch auf
  Krankengeld.“
* **§ 138 Abs 2 ASVG** (Auszug): „Vom Anspruch auf Krankengeld sind ausgeschlossen: a) Lehrlinge ohne
  Entgelt, […] c) in der Krankenversicherung der Pensionisten Bezieher einer Pension aus der
  Pensionsversicherung gemäß § 8 Abs. 1 Z 1, […]“
* **§ 139 Abs 1 ASVG:** „Krankengeldanspruch besteht für ein und denselben Versicherungsfall bis zur
  Dauer von 26 Wochen, auch wenn während dieser Zeit zu der Krankheit, die die Arbeitsunfähigkeit
  zuerst verursachte, eine neue Krankheit hinzugetreten ist. Wenn der (die) Anspruchsberechtigte
  innerhalb der letzten zwölf Monate vor dem Eintritt des Versicherungsfalles mindestens sechs
  Monate in der Krankenversicherung versichert war, verlängert sich für diese Personen, ausgenommen
  für die nach § 122 Abs. 2 Z 2 und 3 Anspruchsberechtigten, die Dauer auf bis zu 52 Wochen.“
* **§ 139 Abs 2 ASVG:** „Durch die Satzung kann die Höchstdauer des Krankengeldanspruches bis auf 78
  Wochen erhöht werden.“
* **§ 141 Abs 1 und 2 ASVG:** „Als gesetzliche Mindestleistung wird das Krankengeld im Ausmaß von 50
  v. H. der Bemessungsgrundlage für den Kalendertag gewährt.“ „Ab dem 43. Tag einer mit
  Arbeitsunfähigkeit verbundenen Erkrankung erhöht sich das Krankengeld auf 60 v. H. der
  Bemessungsgrundlage für den Kalendertag.“
* **§ 143 Abs 1 Z 1 und 3 ASVG:** „Der Anspruch auf Krankengeld ruht: 1. solange die
  Arbeitsunfähigkeit dem Versicherungsträger nicht gemeldet ist; […] 3. solange der Versicherte auf
  Grund gesetzlicher oder vertraglicher Bestimmungen Anspruch auf Weiterleistung von mehr als 50 v.
  H. der vollen Geld- und Sachbezüge (§ 49 Abs. 1) vor dem Eintritt der Arbeitsunfähigkeit hat;
  besteht ein Anspruch auf Weiterleistung von 50 v. H. dieser Bezüge, so ruht das Krankengeld zur
  Hälfte; Folgeprovisionen gelten nicht als weitergeleistete Bezüge;“
* **§ 143 Abs 2 ASVG:** „Das Ruhen nach Abs. 1 Z. 1 tritt nicht ein, wenn die
  Arbeitsunfähigkeit innerhalb einer Woche nach Beginn gemeldet wird. In Fällen, in denen die
  persönlichen Verhältnisse des Anspruchsberechtigten oder das Vorliegen besonderer Gründe für die
  nicht rechtzeitige Meldung der Arbeitsunfähigkeit es gerechtfertigt erscheinen lassen, ist das
  Krankengeld auch für die zurückliegende Zeit zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH (Justiz) zu ASVG § 138 (17 Treffer), § 139 (12 Treffer) und § 143 (18 Treffer) am
5. Dezember 2026. Nur Rechtssätze, deren Wortlaut zum Modell passt:
* **OGH RS0083975** (10ObS126/04h u. a.): »Für das Ruhen des Krankengeldanspruchs nach § 143 Abs 1 Z 3
  ASVG kommt es nur auf das Bestehen eines gesetzlichen oder vertraglichen (Rechtsanspruchs)
  Anspruchs auf Weiterleistung der Geldbezüge und Sachbezüge in entsprechender Höhe, nicht aber
  darauf an, in welcher Höhe dieser Anspruch verglichen oder gar liquidiert wurde.« Das Modell
  knüpft daher an den *Anspruch* auf Fortzahlung (Prozentsatz) an, nicht an die tatsächliche
  Zahlung.
* **OGH RS0106773** (10ObS47/26y u. a.): Das Krankengeld »soll den durch die Arbeitsunfähigkeit
  erlittenen Entgeltverlust (zumindest teilweise) ersetzen […] - Lohnersatzfunktion. Das
  Krankengeld steht daher nur für die Dauer der Arbeitsunfähigkeit infolge Krankheit zu.«
* **OGH RS0135345** (10ObS123/24x): Aus § 139 Abs 5 folgt im Umkehrschluss, dass ein Pensionsbezug
  einen über 26 Wochen hinausgehenden Krankengeldbezug nach § 139 Abs 1 Satz 2 ausschließt (nicht
  modelliert).
* **OGH RS0107520** (10ObS16/07m): Abschlussprovisionen für vor dem Versicherungsfall vermittelte
  Verträge, die erst nach Eintritt der Arbeitsunfähigkeit ausgezahlt werden, sind keine
  weitergeleisteten Bezüge im Sinn des § 143 Abs 1 Z 3 (nicht modelliert: Welche Zahlungen
  „Weiterleistung“ sind, ist ein Parameter, der Prozentsatz).

## Befunde

* **Fortzahlung und Krankengeld greifen ineinander (`efzg_voll_ruht_ganz`, `efzg_halb_ruht_haelfte`,
  `efzg_keiner_kein_ruhen`):** Solange das Entgelt voll fortgezahlt wird (§ 2 EFZG, § 8 AngG), ruht
  das Krankengeld ganz; bei halbem Entgelt ruht es zur Hälfte (genau 50 Prozent, § 143 Abs 1 Z 3
  Halbsatz 2); danach läuft es voll. Das Krankengeld wird mit zunehmender Fortzahlung nie höher
  (`krankengeld_antiton_in_fortzahlung`).
* **Langer Krankenstand (`krankengeld_nach_ende_der_fortzahlung`):** Ist die Fortzahlung nach § 2
  EFZG zu Ende (nach 6 plus 4 Wochen oder mehr, je nach Dienstjahren), steht das Krankengeld mit 60
  Prozent der Bemessungsgrundlage (der gesetzlichen Mindestleistung) zu, solange die Höchstdauer
  nach § 139 nicht erreicht ist. Der
  Satz von 60 Prozent gilt dann immer schon, weil der 43. Tag vor dem Ende der kürzesten Fortzahlung
  liegt (`satz_ab_43`, `fortzahlung_endet_nach_wochen`).
* **26 oder 52 Wochen (`hoechstdauer_52_iff`, `hoechstdauer_monoton`):** 52 Wochen bei mindestens sechs
  Versicherungsmonaten in den letzten zwölf und keiner Ausnahme nach § 122 Abs 2 Z 2 und 3, sonst 26.
* **Wartezeit:** Das Krankengeld beginnt erst am 4. Tag (`wartetage_kein_krankengeld`). Die
  Fortzahlung deckt diese Tage in der Regel; das Krankengeld ruht dann ohnehin.
* **Angestellte wie Arbeiter (`angestellte_gleiche_fortzahlungsdauer`,
  `angestellte_gleiche_fortzahlungsdauer_unfall`):** Die Dauer des vollen Entgelts nach § 8 AngG
  (Abs 1 bei Krankheit, Abs 2a bei Arbeitsunfall) ist die nach § 2 EFZG (Abs 1, Abs 5); das Ruhen
  folgt daher denselben Wochen. Das Modell rechnet nur mit dem EFZG-Krankenstand, der AngG-Weg ist
  über diese Gleichheit angeschlossen.
* **Verspätete Meldung ruht nur bis zur Meldung (`meldung_ruht_nur_bis_zur_meldung`,
  `rechtzeitige_meldung_ruht_nie`):** § 143 Abs 1 Z 1 lässt den Anspruch nur ruhen, „solange“ die
  Arbeitsunfähigkeit nicht gemeldet ist. Wird sie später als eine Woche nach Beginn gemeldet, ruht das
  Krankengeld bis zum Tag der Meldung und läuft danach (die rückwirkende Gewährung nach Abs 2 Satz 2
  ist Ermessen und nicht modelliert).

**Annahmen:** Der Krankenstand wird in Kalendertagen ab 1 gezählt; Woche `n` der Fortzahlung
umfasst die Tage `7 (n - 1) + 1` bis `7 n`. Die Bemessungsgrundlage für den Kalendertag
(§§ 125, 126 ASVG) ist ein Parameter in Cent; der Tagessatz wird auf ganze Cent abgerundet (das
Gesetz sagt nichts zur Rundung). „Weiterleistung von mehr als 50 v. H.“ ist ein Prozentsatz je Tag;
eine Fortzahlung des Entgelts nach EFZG oder AngG wird als 100, 50 oder 0 Prozent angesetzt.
Die Höchstdauer wird in vollen Wochen (7 Tage) gezählt. „Innerhalb einer Woche nach Beginn“ (§ 143
Abs 2) ist als: Meldung spätestens am 8. Tag des Krankenstands (Beginn = Tag 1) angesetzt, der Tag
des Beginns zählt nicht mit (Annahme; das Gesetz nennt keine Berechnungsregel). Das Modell rechnet die
gesetzliche Mindestleistung (§ 141 Abs 1 und 2); Satzungsmehrleistungen (Abs 3 und 4) sind nicht
modelliert.

## Nicht modelliert

* Die Bemessungsgrundlage selbst (§§ 125, 126 ASVG) und der Satzungszuschlag für Sonderzahlungen: Sie
  ist hier Eingabe; berechnet wird sie in `ASVG/BemessungKrankengeld` (`bemessung`; das Modul baut auf
  diesem auf, daher kein Import).
* Erhöhung für Angehörige und Selbstversicherte (§ 141 Abs 3 und 5), Krankengeld bei abgelehntem Pensionsantrag,
  bei stationärem Aufenthalt, Zusammenrechnung und neuer Anspruch (§ 139 Abs 2a bis 4), die Ruhensgründe des § 143
  Abs 1 Z 5 bis 8, rückwirkende Gewährung und die Abs 4 bis 6: in `ASVG/KrankengeldLuecken138`.
* Verlängerung der Höchstdauer durch Satzung bis 78 Wochen (§ 139 Abs 2), Deckel der Satzungszuschläge (§ 141 Abs 4),
  Übergangsgeld (§ 143 Abs 1 Z 4).
* Ob jemand „Pflichtversicherter“ oder nach § 122 anspruchsberechtigt ist, und ob ein Ausschluss
  nach Abs 2 vorliegt, sind Parameter (`anspruchsberechtigt`, `ausgeschlossen`).
* Arbeitsunfähigkeit selbst (ärztliche Feststellung); Anstaltspflege (§§ 144 ff) in `ASVG/Anstaltspflege144`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 138, 139, 141, 143 ASVG, OGH RS0083975, RS0106773 | `efzg_voll_ruht_ganz`, `efzg_halb_ruht_haelfte`, `krankengeld_antiton_in_fortzahlung`, `krankengeld_nach_ende_der_fortzahlung`

namespace AustrianLawLean.ASVG.Krankengeld

open EFZG.Krankenstand (Anspruch Krankenstand anspruchInWoche)

/-- Tage, für die noch kein Krankengeld gebührt: Es gebührt „vom vierten Tag der
    Arbeitsunfähigkeit an“ (§ 138 Abs 1). -/
def wartetage : Nat := 3

/-- Höchstdauer des Krankengeldanspruchs in Wochen (§ 139 Abs 1): 26 Wochen; 52 Wochen, wenn der
    Anspruchsberechtigte in den letzten zwölf Monaten vor dem Versicherungsfall mindestens sechs
    Monate krankenversichert war und nicht nach § 122 Abs 2 Z 2 oder 3 anspruchsberechtigt ist
    (`ausgenommenZ2Z3`). Ohne Satzungserhöhung (Abs 2).
    @key 10008147/p139/abs1/satz1
    @key 10008147/p139/abs1/satz2 -/
def hoechstdauerWochen (monateVersichert12 : Nat) (ausgenommenZ2Z3 : Bool) : Nat :=
  if 6 ≤ monateVersichert12 && !ausgenommenZ2Z3 then 52 else 26

/-- Prozentsatz der Bemessungsgrundlage am `tag` (ab 1) der Erkrankung: 50 (§ 141 Abs 1), ab dem
    43. Tag 60 (§ 141 Abs 2).
    @key 10008147/p141/abs1
    @key 10008147/p141/abs2 -/
def prozentsatz (tag : Nat) : Nat := if 43 ≤ tag then 60 else 50

/-- Tagessatz des Krankengeldes in Cent bei Bemessungsgrundlage `bgl` je Kalendertag (§ 141 Abs 1
    und 2), abgerundet. -/
def tagessatz (bgl tag : Nat) : Nat := bgl * prozentsatz tag / 100

/-- Wie weit das Krankengeld ruht (§ 143 Abs 1 Z 3). -/
inductive Ruhen where
  | nein
  | zurHaelfte
  | ganz
  deriving DecidableEq, Repr

/-- § 143 Abs 1 Z 3: Bei Anspruch auf Weiterleistung von mehr als 50 Prozent der vollen Bezüge
    ruht das Krankengeld ganz, bei genau 50 Prozent zur Hälfte, sonst gar nicht.
    @key 10008147/p143/abs1/z3 -/
def ruhen (fortzahlungProzent : Nat) : Ruhen :=
  if 50 < fortzahlungProzent then .ganz
  else if fortzahlungProzent = 50 then .zurHaelfte
  else .nein

/-- Fortzahlungsanspruch nach EFZG oder AngG als Prozentsatz der Bezüge: voll 100, halb 50. -/
def anspruchProzent : Anspruch → Nat
  | .voll => 100
  | .halb => 50
  | .keiner => 0

/-- Fortzahlungsprozentsatz am `tag` (ab 1) des Krankenstands nach § 2 EFZG: Der Tag liegt in der
    Woche `(tag - 1) / 7 + 1`. -/
def fortzahlungProzentEfzg (k : Krankenstand) (tag : Nat) : Nat :=
  anspruchProzent (anspruchInWoche k ((tag - 1) / 7 + 1))

/-- § 143 Abs 1 Z 1 und Abs 2 Satz 1: Das Krankengeld ruht am `tag`, solange die Arbeitsunfähigkeit
    nicht gemeldet ist, es sei denn, sie wird innerhalb einer Woche nach Beginn (bis Tag 8)
    gemeldet. Wird später gemeldet (`meldetag` > 8), ruht es an den Tagen vor dem Meldetag.
    @key 10008147/p143/abs1/z1
    @key 10008147/p143/abs2/satz1 -/
def ruhtWegenMeldungAm (meldetag tag : Nat) : Bool :=
  decide (8 < meldetag) && decide (tag < meldetag)

/-- Die Person und ihr Versicherungsfall (Parameter). -/
structure Versicherter where
  /-- Bemessungsgrundlage für den Kalendertag in Cent (§§ 125, 126 ASVG; nicht berechnet). -/
  bemessungsgrundlage : Nat
  /-- § 138 Abs 1: pflichtversichert oder nach § 122 anspruchsberechtigt (innerhalb der ersten drei
      Wochen). -/
  anspruchsberechtigt : Bool := true
  /-- § 138 Abs 2: vom Anspruch ausgeschlossen (etwa Lehrling ohne Entgelt, Pensionist). -/
  ausgeschlossen : Bool := false
  /-- § 139 Abs 1 Satz 2: Monate in der Krankenversicherung in den letzten zwölf Monaten. -/
  monateVersichert12 : Nat := 12
  /-- § 139 Abs 1 Satz 2: nach § 122 Abs 2 Z 2 oder 3 anspruchsberechtigt. -/
  ausgenommenZ2Z3 : Bool := false
  /-- § 143 Abs 1 Z 1, Abs 2: Tag, an dem die Arbeitsunfähigkeit dem Versicherungsträger gemeldet
      wurde (gezählt wie die Krankenstandstage, Beginn = Tag 1). -/
  meldetag : Nat := 1
  /-- Ist der achte Tag (rechnerisch letzter Tag der Meldewoche) ein Samstag, Sonntag oder Feiertag: der Tag, bis zu dem eine
      Meldung nach Verschiebung noch nicht sicher verspätet ist (`KrankengeldLuecken138.verschobenBis`). Sonst 8. -/
  verschobenBis : Nat := 8

/-- Ergebnis für einen Tag. Jeder Nicht-Anspruch hat einen eigenen Grund. -/
inductive Ergebnis where
  /-- Nicht anspruchsberechtigt oder ausgeschlossen (§ 138 Abs 1 und 2). -/
  | keinAnspruch
  /-- Einer der ersten drei Tage (§ 138 Abs 1). -/
  | wartetag
  /-- Höchstdauer nach § 139 Abs 1 erreicht. -/
  | hoechstdauerErreicht
  /-- Ruht, weil die Arbeitsunfähigkeit noch nicht gemeldet ist (§ 143 Abs 1 Z 1). -/
  | ruhtWegenMeldung
  /-- Gemeldet nach dem achten, aber bis zum verschobenen Tag: ob das Ruhen eintritt, ist nicht sicher (§ 143 Abs 2). -/
  | meldungUngeklaert
  /-- Ruht ganz wegen Weiterleistung von mehr als 50 Prozent (§ 143 Abs 1 Z 3). -/
  | ruhtGanz
  /-- Es gebührt der Tagessatz in Cent. -/
  | gebuehrt (cent : Nat)
  /-- Ruht zur Hälfte (genau 50 Prozent Weiterleistung); es gebührt die Hälfte, in Cent. -/
  | gebuehrtZurHaelfte (cent : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis am `tag` (ab 1) der Arbeitsunfähigkeit bei Anspruch auf Weiterleistung von
    `fortzahlungProzent` Prozent der Bezüge (§§ 138, 139, 141, 143).
    @key 10008147/p138/abs1/satz1 -/
def tagesErgebnis (v : Versicherter) (fortzahlungProzent tag : Nat) : Ergebnis :=
  if !v.anspruchsberechtigt || v.ausgeschlossen then .keinAnspruch
  else if tag ≤ wartetage then .wartetag
  else if 7 * hoechstdauerWochen v.monateVersichert12 v.ausgenommenZ2Z3 < tag then
    .hoechstdauerErreicht
  else if ruhtWegenMeldungAm v.meldetag tag then
    if v.meldetag ≤ v.verschobenBis then .meldungUngeklaert else .ruhtWegenMeldung
  else match ruhen fortzahlungProzent with
    | .ganz => .ruhtGanz
    | .zurHaelfte => .gebuehrtZurHaelfte (tagessatz v.bemessungsgrundlage tag / 2)
    | .nein => .gebuehrt (tagessatz v.bemessungsgrundlage tag)

/-- Der Betrag in Cent, der am Tag tatsächlich gebührt. -/
def betrag : Ergebnis → Nat
  | .gebuehrt c => c
  | .gebuehrtZurHaelfte c => c
  | _ => 0

/-- Krankengeld in Cent für die Tage 1 bis `bis` bei Fortzahlung nach EFZG (`k`). -/
def summeEfzg (v : Versicherter) (k : Krankenstand) (bis : Nat) : Nat :=
  (List.range bis).foldl
    (fun acc i => acc + betrag (tagesErgebnis v (fortzahlungProzentEfzg k (i + 1)) (i + 1))) 0

/-- Alle sieben Ausgänge von `tagesErgebnis` kommen vor. -/
example :
    tagesErgebnis { bemessungsgrundlage := 8000, anspruchsberechtigt := false } 0 10
      = .keinAnspruch ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } 0 3 = .wartetag ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } 0 365 = .hoechstdauerErreicht ∧
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 20 } 0 10
      = .ruhtWegenMeldung ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } 100 10 = .ruhtGanz ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } 0 10 = .gebuehrt 4000 ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } 50 10 = .gebuehrtZurHaelfte 2000 := by
  decide

/-- Nach der verspäteten Meldung (Meldetag 20) läuft das Krankengeld: an Tag 19 ruht es, an Tag 20
    und danach nicht mehr. -/
example :
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 20 } 0 19 = .ruhtWegenMeldung ∧
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 20 } 0 20 = .gebuehrt 4000 ∧
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 8 } 0 4 = .gebuehrt 4000 := by
  decide

/-- Freier achter Tag, verschoben bis Tag 10 (§ 143 Abs 2): Meldung am Tag 10 ungeklärt, am Tag 11 verspätet. -/
theorem meldung_freier_achter_tag :
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 10, verschobenBis := 10 } 0 9 = .meldungUngeklaert ∧
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 11, verschobenBis := 10 } 0 9 = .ruhtWegenMeldung ∧
    tagesErgebnis { bemessungsgrundlage := 8000, meldetag := 9 } 0 5 = .ruhtWegenMeldung := by decide

/-- Der Satz springt am 43. Tag von 50 auf 60 Prozent (§ 141 Abs 1 und 2). -/
theorem satz_ab_43 :
    prozentsatz 1 = 50 ∧ prozentsatz 42 = 50 ∧ prozentsatz 43 = 60 ∧ prozentsatz 182 = 60 := by
  decide

/-- Der Prozentsatz wird mit den Tagen nie niedriger. -/
theorem prozentsatz_monoton (a b : Nat) (h : a ≤ b) : prozentsatz a ≤ prozentsatz b := by
  unfold prozentsatz
  split <;> split <;> omega

/-- Befund (§ 139 Abs 1): 52 Wochen genau bei mindestens sechs Versicherungsmonaten und ohne
    Ausnahme nach § 122 Abs 2 Z 2 und 3; sonst 26. -/
theorem hoechstdauer_52_iff (m : Nat) (a : Bool) :
    hoechstdauerWochen m a = 52 ↔ (6 ≤ m ∧ a = false) := by
  unfold hoechstdauerWochen
  cases a <;> simp <;> split <;> omega

/-- Befund: Mehr Versicherungsmonate verkürzen die Höchstdauer nie. -/
theorem hoechstdauer_monoton (m m' : Nat) (a : Bool) (h : m ≤ m') :
    hoechstdauerWochen m a ≤ hoechstdauerWochen m' a := by
  unfold hoechstdauerWochen
  cases a <;> simp <;> split <;> split <;> omega

/-- Nicht-Leerheit: 26 und 52 Wochen kommen beide vor. -/
example : hoechstdauerWochen 5 false = 26 ∧ hoechstdauerWochen 6 false = 52 ∧
    hoechstdauerWochen 12 true = 26 := by decide

/-- Befund (§ 143 Abs 1 Z 1, Abs 2): Das Ruhen wegen fehlender Meldung endet mit dem Meldetag. -/
theorem meldung_ruht_nur_bis_zur_meldung (m tag : Nat) (h : m ≤ tag) :
    ruhtWegenMeldungAm m tag = false := by
  unfold ruhtWegenMeldungAm
  simp
  omega

/-- Befund (§ 143 Abs 2 Satz 1): Bei Meldung innerhalb einer Woche (bis Tag 8) tritt das Ruhen nie
    ein. -/
theorem rechtzeitige_meldung_ruht_nie (m tag : Nat) (h : m ≤ 8) :
    ruhtWegenMeldungAm m tag = false := by
  unfold ruhtWegenMeldungAm
  simp
  omega

/-- Befund (§ 138 Abs 1): An den ersten drei Tagen gebührt nie Krankengeld. -/
theorem wartetage_kein_krankengeld (v : Versicherter) (p tag : Nat) (h : tag ≤ wartetage) :
    betrag (tagesErgebnis v p tag) = 0 := by
  unfold tagesErgebnis
  simp only [h]
  split <;> simp [betrag]

/-- Befund (§ 143 Abs 1 Z 3): Bei voller Fortzahlung (mehr als 50 Prozent) gebührt kein
    Krankengeld, weder für einen Anspruchsberechtigten noch sonst. -/
theorem efzg_voll_ruht_ganz (v : Versicherter) (tag : Nat) :
    betrag (tagesErgebnis v (anspruchProzent .voll) tag) = 0 := by
  unfold tagesErgebnis
  repeat' split
  all_goals simp [betrag, ruhen, anspruchProzent] at *

/-- Befund (§ 143 Abs 1 Z 3 Halbsatz 2): Bei halbem Entgelt gebührt, wenn alle übrigen
    Voraussetzungen vorliegen, genau der halbe Tagessatz. -/
theorem efzg_halb_ruht_haelfte (v : Versicherter) (tag : Nat)
    (hb : v.anspruchsberechtigt = true) (ha : v.ausgeschlossen = false) (hw : wartetage < tag)
    (hd : tag ≤ 7 * hoechstdauerWochen v.monateVersichert12 v.ausgenommenZ2Z3)
    (hm : ruhtWegenMeldungAm v.meldetag tag = false) :
    tagesErgebnis v (anspruchProzent .halb) tag
      = .gebuehrtZurHaelfte (tagessatz v.bemessungsgrundlage tag / 2) := by
  unfold tagesErgebnis
  have h1 : ¬ tag ≤ wartetage := by omega
  have h2 : ¬ 7 * hoechstdauerWochen v.monateVersichert12 v.ausgenommenZ2Z3 < tag := by omega
  simp [hb, ha, h1, h2, hm, ruhen, anspruchProzent]

/-- Befund: Ohne Anspruch auf Fortzahlung ruht das Krankengeld nicht; es gebührt der volle
    Tagessatz. -/
theorem efzg_keiner_kein_ruhen (v : Versicherter) (tag : Nat)
    (hb : v.anspruchsberechtigt = true) (ha : v.ausgeschlossen = false) (hw : wartetage < tag)
    (hd : tag ≤ 7 * hoechstdauerWochen v.monateVersichert12 v.ausgenommenZ2Z3)
    (hm : ruhtWegenMeldungAm v.meldetag tag = false) :
    tagesErgebnis v (anspruchProzent .keiner) tag
      = .gebuehrt (tagessatz v.bemessungsgrundlage tag) := by
  unfold tagesErgebnis
  have h1 : ¬ tag ≤ wartetage := by omega
  have h2 : ¬ 7 * hoechstdauerWochen v.monateVersichert12 v.ausgenommenZ2Z3 < tag := by omega
  simp [hb, ha, h1, h2, hm, ruhen, anspruchProzent]

/-- Hilfssatz: Mehr Fortzahlung ruht nie weniger. -/
theorem ruhen_stufen (p p' : Nat) (h : p ≤ p') :
    ruhen p' = .ganz ∨ (ruhen p' = .zurHaelfte ∧ ruhen p ≠ .ganz) ∨
    (ruhen p' = .nein ∧ ruhen p = .nein) := by
  by_cases a : 50 < p' <;> by_cases b : p' = 50 <;> by_cases c : 50 < p <;>
    by_cases d : p = 50 <;> simp [ruhen, a, b, c, d] <;> omega

/-- Befund (§ 143 Abs 1 Z 3): Je mehr Entgelt fortgezahlt wird, desto weniger (nie mehr)
    Krankengeld gebührt an einem Tag. -/
theorem krankengeld_antiton_in_fortzahlung (v : Versicherter) (tag p p' : Nat) (h : p ≤ p') :
    betrag (tagesErgebnis v p' tag) ≤ betrag (tagesErgebnis v p tag) := by
  unfold tagesErgebnis
  rcases ruhen_stufen p p' h with h1 | ⟨h2, h3⟩ | ⟨h2, h3⟩
  · simp only [h1]
    repeat' split
    all_goals simp [betrag]
  · simp only [h2]
    cases hp : ruhen p
    · (repeat' split) <;> simp_all [betrag] <;> omega
    · exact Nat.le_refl _
    · exact absurd hp h3
  · simp only [h2, h3]
    repeat' split
    all_goals simp [betrag]

/-- Befund: Bei Krankheit endet die Fortzahlung nach § 2 EFZG spätestens nach 12 plus 4 Wochen;
    nach den vollen und halben Wochen der Staffel (sie hängt von den Dienstjahren ab) beträgt sie
    0 Prozent, wenn der Krankenstand mit neuem Vorrat beginnt und nicht selbstverschuldet ist. -/
theorem fortzahlung_endet_nach_wochen (k : Krankenstand) (tag : Nat)
    (hu : k.ursache = .krankheit) (hs : k.selbstverschuldet = false) (hv : k.bereitsVerbraucht = 0)
    (ht : 7 * (EFZG.Krankenstand.volleWochenKrankheit k.dienstjahre + 4) < tag) :
    fortzahlungProzentEfzg k tag = 0 := by
  unfold fortzahlungProzentEfzg anspruchInWoche
  simp only [hu, hs, hv, EFZG.Krankenstand.volleWochen, EFZG.Krankenstand.halbeWochen]
  have h1 : ¬ ((tag - 1) / 7 + 1 ≤ EFZG.Krankenstand.volleWochenKrankheit k.dienstjahre) := by omega
  have h2 : ¬ ((tag - 1) / 7 + 1 ≤ EFZG.Krankenstand.volleWochenKrankheit k.dienstjahre + 4) := by
    omega
  simp [h1, h2, anspruchProzent]

/-- Die Staffel nach § 2 Abs 1 EFZG hat mindestens 6 volle Wochen. -/
theorem volleWochenKrankheit_ge_6 (dj : Nat) : 6 ≤ EFZG.Krankenstand.volleWochenKrankheit dj := by
  unfold EFZG.Krankenstand.volleWochenKrankheit
  repeat' split
  all_goals omega

/-- Befund (langer Krankenstand): Nach Ende der Fortzahlung nach § 2 EFZG gebührt das Krankengeld
    voll, und zwar mit 60 Prozent der Bemessungsgrundlage, solange die Höchstdauer nach § 139
    nicht erreicht ist und die übrigen Voraussetzungen vorliegen. -/
theorem krankengeld_nach_ende_der_fortzahlung (v : Versicherter) (k : Krankenstand) (tag : Nat)
    (hu : k.ursache = .krankheit) (hs : k.selbstverschuldet = false) (hv : k.bereitsVerbraucht = 0)
    (ht : 7 * (EFZG.Krankenstand.volleWochenKrankheit k.dienstjahre + 4) < tag)
    (hb : v.anspruchsberechtigt = true) (ha : v.ausgeschlossen = false)
    (hd : tag ≤ 7 * hoechstdauerWochen v.monateVersichert12 v.ausgenommenZ2Z3)
    (hm : ruhtWegenMeldungAm v.meldetag tag = false) :
    tagesErgebnis v (fortzahlungProzentEfzg k tag) tag = .gebuehrt (v.bemessungsgrundlage * 60 / 100) := by
  have h6 := volleWochenKrankheit_ge_6 k.dienstjahre
  have h0 := fortzahlung_endet_nach_wochen k tag hu hs hv ht
  have h43 : 43 ≤ tag := by omega
  have := efzg_keiner_kein_ruhen v tag hb ha (by unfold wartetage; omega) hd hm
  rw [h0]
  have e : anspruchProzent .keiner = 0 := rfl
  rw [← e, this]
  simp [tagessatz, prozentsatz, h43]

/-- Befund: Die Dauer des vollen Entgelts bei Krankheit nach § 8 Abs 1 AngG ist die der Arbeiter
    (§ 2 Abs 1 EFZG), das Ruhen des Krankengeldes folgt daher für beide denselben Wochen. -/
theorem angestellte_gleiche_fortzahlungsdauer (dj : Nat) :
    AngG.Entgeltfortzahlung.volleWochenKrankheit dj = EFZG.Krankenstand.volleWochenKrankheit dj :=
  AngG.Entgeltfortzahlung.angleichung_krankheit dj

/-- Dasselbe bei Arbeitsunfall oder Berufskrankheit (§ 8 Abs 2a AngG gegen § 2 Abs 5 EFZG). -/
theorem angestellte_gleiche_fortzahlungsdauer_unfall (dj : Nat) :
    AngG.Entgeltfortzahlung.volleWochenUnfall dj = EFZG.Krankenstand.volleWochenUnfall dj :=
  AngG.Entgeltfortzahlung.angleichung_unfall dj

end AustrianLawLean.ASVG.Krankengeld
