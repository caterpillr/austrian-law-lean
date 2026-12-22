import AustrianLawLean.EO.Gemeinschaft351
import AustrianLawLean.EO.Zuschlag182
import AustrianLawLean.EO.Ueberbot195
import AustrianLawLean.EO.Lasten200
import AustrianLawLean.EO.Schaetzung140
import AustrianLawLean.EO.Versteigerung84a
import AustrianLawLean.EO.Ausfolgung235
import AustrianLawLean.ABGB.SchuldUebernahme
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung

/-!
# Versteigerungsbedingungen und Versteigerung einer gemeinschaftlichen Liegenschaft (§§ 352a, 352b EO)

Wer abweichende Versteigerungsbedingungen vorlegen kann und wann sie zu genehmigen sind, welche Rechte an der Liegenschaft unberührt bleiben, das geringste Gebot und der Ausrufpreis statt des Schätzwerts (§ 352a); Termin und Bieten, die Frist für schriftliche Anbote, ihre Höhe und Form, Öffnung, Aufforderung zum Vadium und Zuschlag (§ 352b). Drei Viertel des Schätzwerts rechnet `Zuschlag182.unterDreiViertel195`, das Vadium `Termin177.hoehe179` und `Termin177.erlagGenuegt180`, die Fristen `Saeumnis55a.fristEnde56`, den Verweis auf §§ 168 und 170 Abs 3 `Zuschlag182.verweis183`, die öffentliche Bekanntmachung `Edikt167.bekanntmachung170`, die Löschung des Wiederkaufsrechts `Lasten200.loeschung200`, das Bietverbot `Versteigerung84a.vomBietenAusgeschlossen85`, den Vorrang der Abweichung `Gemeinschaft351.sinngemaess352`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 352a (`NOR40009620`), § 352b (`NOR40233871`).

Zitierte Normen außerhalb der Fassung: EO § 71 (in `Ediktsdatei71`), § 85 Abs 4 (`NOR40233627`, in `Versteigerung84a`), § 140 Abs 1 (`NOR40233695`, in `Schaetzung140`), § 167 Abs 2 (`NOR40233719`, in `Edikt167`), § 168 (`NOR40233720`, in `Edikt167`), § 170 (`NOR40233722`, in `Edikt167`), § 179 (`NOR40233698`, in `Termin177`), § 183 Abs 3 (`NOR40237090`, in `Zuschlag182`), § 195 Abs 1 (`NOR40234082`, in `Ueberbot195`), § 200 (`NOR40233701`, in `Lasten200`), § 239 Abs 2 (`NOR40233750`, in `Ausfolgung235`), §§ 351, 352 (in `Gemeinschaft351`); ABGB § 1408 (`NOR12019153`, in `ABGB.SchuldUebernahme`), § 1121 (in `ABGB.BestandAufhebung`); ZPO § 41 (`NOR12020172`, in `ZPO.Kostenersatz41`, nur im Rechtssatz), § 144 (`NOR12020277`, in `ZPO.VersaeumungWiedereinsetzung`).


Zitate:
* **§ 352a EO:**
  * § 352a Abs 1 Satz 1: „Die betreibende Partei kann mit dem Exekutionsantrag, die verpflichtete Partei innerhalb von 14 Tagen nach Zustellung der Exekutionsbewilligung von den gesetzlichen Bestimmungen bei der Zwangsversteigerung abweichende Versteigerungsbedingungen vorlegen.“
  * § 352a Abs 1 Satz 2: „Hierüber ist eine Tagsatzung abzuhalten, zu der alle Miteigentümer zu laden sind.“
  * § 352a Abs 1 Satz 3: „Diese Versteigerungsbedingungen hat das Gericht zu genehmigen, wenn alle übrigen Miteigentümer zustimmen und sie keine unerlaubten oder ungültigen Bestimmungen enthalten.“
  * § 352a Abs 2 Satz 1: „Die Rechte dinglich Berechtigter bleiben von der Versteigerung unberührt.“
  * § 352a Abs 2 Satz 2: „Diese Lasten sind vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen, auch wenn sie durch das Meistbot nicht gedeckt sind.“
  * § 352a Abs 2 Satz 3: „Auch ein eingetragenes Wiederkaufsrecht bleibt unberührt.“
  * § 352a Abs 2 Satz 4: „§ 1408 ABGB gilt.“
  * § 352a Abs 2 Satz 5: „Abweichungen hievon sind unzulässig.“
  * § 352a Abs 3 Satz 1: „Das geringste Gebot ist der Schätzwert.“
  * § 352a Abs 3 Satz 2: „Die Versteigerungsbedingungen können anderes vorsehen, nicht jedoch weniger als drei Viertel des Schätzwerts.“
  * § 352a Abs 4 Satz 1: „Einer Schätzung bedarf es nicht, wenn sich die Miteigentümer vor dem Schätzungstermin auf einen Ausrufpreis einigen.“
  * § 352a Abs 4 Satz 2: „Im Versteigerungsedikt ist darauf hinzuweisen, dass keine Schätzung erfolgt ist.“
  * § 352a Abs 4 Satz 3: „Im Übrigen tritt der Ausrufpreis, soweit in gesetzlichen Bestimmungen auf den Schätzwert abgestellt wird, an dessen Stelle.“
* **§ 352b EO:**
  * § 352b Satz 1: „Bei der Versteigerung gilt Folgendes:“
  * § 352b Z 1: „Die Frist des § 167 Abs. 2 gilt nicht.“
  * § 352b Z 2: „Der Verpflichtete ist vom Bieten nicht ausgeschlossen.“
  * § 352b Z 3 Satz 1: „Wird im Versteigerungstermin kein Bietanbot abgegeben, so hat das Gericht eine Frist, die mindestens vier, höchstens jedoch acht Wochen betragen soll, festzulegen, innerhalb der schriftliche Anbote an das Gericht zu richten sind.“
  * § 352b Z 3 Satz 2: „Dies ist in der Tagsatzung bekannt zu geben und öffentlich bekannt zu machen.“
  * § 352b Z 3 Satz 3: „§§ 168 und 170 Abs. 3 sind anzuwenden.“
  * § 352b Z 4 Satz 1: „Die schriftlichen Anbote dürfen den Schätzwert um ein Viertel unterschreiten.“
  * § 352b Z 4 Satz 2: „Das schriftliche Anbot ist in einem verschlossenen Kuvert abzugeben.“
  * § 352b Z 4 Satz 3: „Dessen Inhalt ist bis zur Öffnung durch den Richter von der Akteneinsicht ausgenommen.“
  * § 352b Z 4 Satz 4: „Unverzüglich nach Ablauf der Frist, keinesfalls jedoch vor diesem Zeitpunkt, hat der Richter in einer öffentlichen Tagsatzung eigenhändig sämtliche eingelangte Kuverts zu öffnen und den Bieter mit dem höchsten Anbot zum Erlag des Vadiums binnen 14 Tagen aufzufordern.“
  * § 352b Z 4 Satz 5: „Bei rechtzeitigem Erlag des Vadiums ist diesem Bieter mit Beschluss der Zuschlag zu erteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 352a (1 Treffer), § 352b (1 Treffer). Beide sind gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 352a, OGH **RS0002188** (`ECLI:AT:OGH0002:1973:RS0002188`, 3Ob143/73; 3Ob188/88; 3Ob86/94; 3Ob267/97d; 3Ob231/00t; 2001-04-25): »Wenn auch das Verfahren nach § 351 EO kein reines Exekutionsverfahren ist und daher die mit der Teilung verbundenen Kosten von den Parteien nach Maßgabe ihrer Anteile zu bestreiten sind, gilt auch für dieses Verfahren bei allen von einer Partei ausgelösten Zwischenstreitigkeiten die Bestimmung der §§ 78 EO, 41 f ZPO.« Einordnung: **Ergänzung** (siehe Spannungen): `zwischenstreit352a`. Der Rechtssatz betrifft die Kosten nach § 351 Abs 3, die über § 352 Z 6 auch hier gelten.
* § 352b, OGH **RS0125446** (`ECLI:AT:OGH0002:2009:RS0125446`, 3Ob197/09f; 2009-10-22): »Der im Verfahren zur Versteigerung einer gemeinschaftlichen Liegenschaft in der Tagsatzung zur Öffnung der schriftlichen Anbote (§ 352b Z 4 EO) erteilte Auftrag zum Erlag des Vadiums ist in sinngemäßer Anwendung des § 239 Abs 2 EO nicht abgesondert anfechtbar.« Einordnung: **Ergänzung** (siehe Spannungen): `anfechtung352b`.

## Spannungen

### Kosten in Zwischenstreitigkeiten
**Art:** Ergänzung

**Wortlaut:** § 352a Abs 1 Satz 2 EO (`NOR40009620`): „Hierüber ist eine Tagsatzung abzuhalten, zu der alle Miteigentümer zu laden sind.“ Wer die Kosten eines Streits darüber trägt, sagt § 352a nicht.

**Rechtsprechung:** OGH RS0002188, 3Ob231/00t, 2001-04-25: »Wenn auch das Verfahren nach § 351 EO kein reines Exekutionsverfahren ist und daher die mit der Teilung verbundenen Kosten von den Parteien nach Maßgabe ihrer Anteile zu bestreiten sind, gilt auch für dieses Verfahren bei allen von einer Partei ausgelösten Zwischenstreitigkeiten die Bestimmung der §§ 78 EO, 41 f ZPO.«

**Modell:** `zwischenstreit352a` gibt nach dem Wortlaut nichts, nach der Rechtsprechung das Ergebnis nach §§ 41 f ZPO (`zwischenstreit352a_beispiele`).

### Anfechtung des Auftrags zum Erlag des Vadiums
**Art:** Ergänzung

**Wortlaut:** § 352b Z 4 Satz 4 EO (`NOR40233871`): „Unverzüglich nach Ablauf der Frist, keinesfalls jedoch vor diesem Zeitpunkt, hat der Richter in einer öffentlichen Tagsatzung eigenhändig sämtliche eingelangte Kuverts zu öffnen und den Bieter mit dem höchsten Anbot zum Erlag des Vadiums binnen 14 Tagen aufzufordern.“

**Rechtsprechung:** OGH RS0125446, 3Ob197/09f, 2009-10-22: »Der im Verfahren zur Versteigerung einer gemeinschaftlichen Liegenschaft in der Tagsatzung zur Öffnung der schriftlichen Anbote (§ 352b Z 4 EO) erteilte Auftrag zum Erlag des Vadiums ist in sinngemäßer Anwendung des § 239 Abs 2 EO nicht abgesondert anfechtbar.«

**Modell:** `anfechtung352b` wendet nach der Rechtsprechung `Ausfolgung235.abgesondert239` an (`zuschlag352b_feiertag`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die Frist des § 167 Abs. 2 gilt nicht‘ (§ 352b Z 1):** § 167 Abs 2 enthält zwei Vorgaben. Der Mindestzeitraum von drei Monaten gilt nicht; ob auch der Rahmen von ein bis zwei Monaten entfällt, ist offen (`terminHindernis352b`).
* **Vertreter des Verpflichteten (§ 352b Z 2):** § 85 Abs 4 Satz 2 schließt auch ihn vom Bieten aus; Z 2 nennt nur den Verpflichteten: offen (`bietverbot352b`).
* **‚betragen soll‘ (§ 352b Z 3 Satz 1):** Die Folge einer kürzeren oder längeren Frist regelt der Satz nicht (`frist352b`).
* **Offenes statt verschlossenes Anbot, Gleichstand, befreite Bieter (§ 352b Z 4):** offen (`form352b`, `aufforderung352b`, `zuschlag352b`).

## Befunde

* **§ 352a Abs 3 und § 352b Z 4 (`anbotHoehe352b_wie_geringstes`):** ‚nicht weniger als drei Viertel‘ und ‚um ein Viertel unterschreiten‘ ziehen für alle Beträge und beide Wertgrundlagen dieselbe Grenze.
* **§ 352b Z 4 mit § 195 Abs 1 (`anbotHoehe352b_kein_ueberbot`):** Ein zulässiges schriftliches Anbot liegt für alle Beträge außerhalb der Überbotsschwelle.
* **§ 352a Abs 1 und 2 (`genehmigung352a_gegenAbs2`):** Eine Abweichung von Abs 2 ist auch mit Zustimmung aller Miteigentümer nie zu genehmigen.
* **§ 352a Abs 2 mit § 200 (`bestand352a_immer`, `lasten352a_beispiele`):** Ein eingetragenes Bestandrecht wirkt hier unabhängig von Wert und Deckung wie eine Dienstbarkeit; das eingetragene Wiederkaufsrecht wird anders als nach § 200 Abs 2 nicht gelöscht.
* **§ 352b Z 4 Satz 4 (`aufforderung352b_hoechstens_einer`):** Von zwei Bietern besteht die Aufforderung höchstens für einen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Zulässigkeit = ‚besteht‘; ausdrückliche Verneinung (‚bedarf es nicht‘, ‚unzulässig‘, ‚keinesfalls‘, ‚von der Akteneinsicht ausgenommen‘) = ‚ausgeschlossen‘; ‚wenn‘ ohne ‚nur‘ und Schweigen = ‚nicht geregelt‘.
* Fristen: Der Tag des Ereignisses zählt nicht; ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Verfahrensfristen, `Fristart78.ende78`). Vier und acht Wochen sind 28 und 56 Tage; die Frist für schriftliche Anbote läuft ab der Bekanntgabe in der Tagsatzung (§ 352b Z 3 Satz 2).
* Ob ein Anbot am Tag der Aufgabe oder des Einlangens ‚an das Gericht gerichtet‘ ist, sagt § 352b nicht: Eingabe ist der für die Frist maßgebliche Tag.
* Zustimmungen, Einigung, Tagsatzung, eigenhändige Öffnung und verschlossenes Kuvert sind Tatsachen; Unerlaubtheit einer Bedingung ist eine Wertung ohne Voreinstellung. Die Einigung auf den Ausrufpreis ist die aller Miteigentümer.
* Der Vorrang des § 352b Z 2 vor § 85 Abs 4 setzt voraus, dass § 85 Abs 4 für die Versteigerung der Liegenschaft gilt.
* Beträge in Cent, Drei-Viertel-Vergleich ohne Rundung.

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf: 117 Mutanten, 90 gültig, 88 getötet, 2 überlebt, 27 ungültig. Gleichwertige Überlebende: Argumente von `Wertung.und` vertauscht in `zaehlt352b`; `fristEnde352a` statt `erlagEnde352b` in `zuschlag352b` (beide rechnen 14 Tage).

Ohne gültigen Mutanten des Werkzeugs: `wert352a`, `unberuehrt352a`, `hinweis352a`, `vadium352a`, `fristEnde352b`; sieben Handmutanten, alle getötet.

## Nicht modelliert

* @nicht-modelliert p352b/t1: Einleitungssatz ohne eigenen Inhalt; der Inhalt steht in Z 1 bis 4
* Alle übrigen Stellen der §§ 352a und 352b sind zugeordnet (`stellen.py`).
* ‚Unverzüglich‘ (§ 352b Z 4 Satz 4): kein Zeitpunkt nach dem Fristende.
* Was geschieht, wenn der Aufgeforderte das Vadium nicht erlegt oder kein zulässiges Anbot einlangt: § 352b sagt es nicht.
* Welche Bestimmungen in Versteigerungsbedingungen unerlaubt oder ungültig sind, außer Abs 2 und 3; die Einwilligung des Gläubigers nach § 1408 Satz 2 und 3 ABGB (`ABGB.SchuldUebernahme`).
* Bescheinigung und Verwahrung des Vadiums (`Termin177`), Rechtsmittel gegen den Zuschlag (`Zuschlag182`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 352a, 352b EO, OGH RS0002188, RS0125446 | `anbotHoehe352b_wie_geringstes`, `anbotHoehe352b_kein_ueberbot`, `genehmigung352a_gegenAbs2`, `bestand352a_immer`, `aufforderung352b_hoechstens_einer`, `vorlage352a_feiertag`, `zuschlag352b_feiertag`

namespace AustrianLawLean.EO.Gemeinschaftsversteigerung352a

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Zuschlag182 (unterDreiViertel195 Verweis183 verweis183)
open AustrianLawLean.EO.Termin177 (Termin177 Bieter179 Sicherheit179 befreit179 hoehe179 erlagGenuegt180)
open AustrianLawLean.EO.Edikt167 (dreiMonate167 rahmen167)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)
open AustrianLawLean.EO.Versteigerung84a (Person85 vomBietenAusgeschlossen85)
open AustrianLawLean.EO.Gemeinschaft351 (sinngemaess352)

/-! ## Abweichende Versteigerungsbedingungen (§ 352a Abs 1) -/

/-- Wer abweichende Versteigerungsbedingungen vorlegt und wann (§ 352a Abs 1 Satz 1). -/
inductive Vorlage352a where
  /-- Die betreibende Partei; ob mit dem Exekutionsantrag. -/
  | betreibender (mitExekutionsantrag : Bool)
  /-- Die verpflichtete Partei; Tag der Zustellung der Exekutionsbewilligung und Tag der Vorlage. -/
  | verpflichteter (zustellung vorlage : KalenderTag)
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 352a Abs 1 Satz 1 (Fristende):** ‚innerhalb von 14 Tagen nach Zustellung der Exekutionsbewilligung‘: der Tag der Zustellung zählt nicht; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (`Saeumnis55a.fristEnde56`).
    * @key p352a/abs1/satz1 -/
def fristEnde352a (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k zustellung 14

/-- **§ 352a Abs 1 Satz 1:** Können abweichende Versteigerungsbedingungen vorgelegt werden? Die betreibende Partei mit dem Exekutionsantrag: besteht; später sagt Satz 1 nichts. Die verpflichtete Partei bis zum Ende der Frist (`fristEnde352a`): besteht; danach ist sie von der Handlung ausgeschlossen (§ 144 ZPO über § 78 EO, `ZPO.VersaeumungWiedereinsetzung.ausschlussVonDerHandlung`); vor der Zustellung sagt Satz 1 nichts. Andere nennt er nicht.
    * @key p352a/abs1/satz1 -/
def vorlage352a (k : Fristkalender) : Vorlage352a → Ausgang
  | .betreibender mit => if mit then .besteht else .nichtGeregelt
  | .verpflichteter z v =>
    if v.val.toTag < z.val.toTag then .nichtGeregelt
    else match (fristEnde352a k z).rechtzeitig v.val.toTag with
      | .ja => .besteht
      | .nein => if ZPO.VersaeumungWiedereinsetzung.ausschlussVonDerHandlung .nichtRechtzeitig = .besteht then .ausgeschlossen else .nichtGeregelt
      | .offen => .offen
  | .anderer => .nichtGeregelt

/-- Was über vorgelegte Bedingungen stattfindet (§ 352a Abs 1 Satz 2). -/
inductive Schritt352a where
  /-- Eine Tagsatzung abhalten. -/
  | tagsatzung
  /-- Eine Person zur Tagsatzung laden; ob sie Miteigentümer ist. -/
  | ladung (miteigentuemer : Bool)
  deriving DecidableEq, Repr

/-- **§ 352a Abs 1 Satz 2:** Hat das Gericht den Schritt zu setzen? Über vorgelegte Bedingungen (Tatsache) eine Tagsatzung abhalten und alle Miteigentümer laden: besteht. Die Ladung anderer regelt Satz 2 nicht (dinglich Berechtigte: `Gemeinschaft351.handlung352`).
    * @key p352a/abs1/satz2 -/
def schritt352a (vorgelegt : Bool) (s : Schritt352a) : Ausgang :=
  if vorgelegt && s != .ladung false then .besteht else .nichtGeregelt

/-- Eine abweichende Versteigerungsbedingung (§ 352a Abs 1 bis 3). -/
inductive Bedingung352a where
  /-- Sie weicht von Abs 2 ab (Rechte dinglich Berechtigter, Übernahme der Lasten, Wiederkaufsrecht, § 1408 ABGB). -/
  | gegenAbs2
  /-- Sie setzt ein geringstes Gebot in Cent fest (Abs 3). -/
  | geringstesGebot (betrag : Nat)
  /-- Eine andere; ob sie unerlaubt oder ungültig ist (Wertung). -/
  | andere (unerlaubtOderUngueltig : Wertung)
  deriving DecidableEq, Repr

/-- Woran sich die Beträge der Versteigerung ausrichten, in Cent (§ 352a Abs 3 und 4). -/
inductive Wertgrundlage352a where
  /-- Der Schätzwert auf Grund einer Schätzung. -/
  | schaetzwert (cent : Nat)
  /-- Der Ausrufpreis, auf den sich die Miteigentümer geeinigt haben. -/
  | ausrufpreis (cent : Nat)
  deriving DecidableEq, Repr

/-- **§ 352a Abs 4 Satz 3:** Der Betrag, auf den gesetzliche Bestimmungen abstellen, die den Schätzwert nennen: der Schätzwert oder an dessen Stelle der Ausrufpreis.
    * @key p352a/abs4/satz3 -/
def wert352a : Wertgrundlage352a → Nat
  | .schaetzwert c => c
  | .ausrufpreis c => c

/-- **§ 352a Abs 2 Satz 5 und Abs 3 Satz 2:** Ist die Bedingung nach § 352a selbst unzulässig? Abweichungen von Abs 2 immer; ein geringstes Gebot unter drei Vierteln des Schätzwerts oder Ausrufpreises (`Zuschlag182.unterDreiViertel195`); über andere Bedingungen sagen diese Sätze nichts.
    * @key p352a/abs2/satz5
    * @key p352a/abs3/satz2 -/
def unzulaessig352a (w : Wertgrundlage352a) : Bedingung352a → Bool
  | .gegenAbs2 => true
  | .geringstesGebot b => unterDreiViertel195 b (wert352a w)
  | .andere _ => false

/-- **§ 352a Abs 1 Satz 3:** Hat das Gericht die Versteigerungsbedingungen zu genehmigen? ‚wenn alle übrigen Miteigentümer zustimmen und sie keine unerlaubten oder ungültigen Bestimmungen enthalten‘ (Zustimmung je übrigem Miteigentümer als Liste von Tatsachen): besteht. Enthalten sie eine nach Abs 2 oder 3 unzulässige Bedingung (`unzulaessig352a`), ausgeschlossen. Fehlt eine Zustimmung oder ist eine andere Bestimmung unerlaubt, sagt Satz 3 nichts (‚wenn‘). Eine Gemeinschaft hat mindestens einen übrigen Miteigentümer: leere Liste der Zustimmungen none.
    * @key p352a/abs1/satz3 -/
def genehmigung352a (w : Wertgrundlage352a) (zustimmungen : List Bool) (bedingungen : List Bedingung352a) : Option Ausgang :=
  if zustimmungen.isEmpty then none
  else if bedingungen.any (unzulaessig352a w) then some .ausgeschlossen
  else some <| folgeWenn (Wertung.und (Wertung.ofBool (zustimmungen.all id))
    (Wertung.nicht (bedingungen.foldr (fun b x => Wertung.oder (match b with
      | .andere u => u
      | _ => .nein) x) .nein)))

/-! ## Rechte an der Liegenschaft (§ 352a Abs 2) -/

/-- Ein Recht an der versteigerten Liegenschaft (§ 352a Abs 2). -/
inductive Recht352a where
  /-- Eine Last eines dinglich Berechtigten (etwa Pfandrecht, Dienstbarkeit, Reallast). -/
  | dinglicheLast
  /-- Ein Wiederkaufsrecht; ob es eingetragen ist. -/
  | wiederkaufsrecht (eingetragen : Bool)
  /-- Ein nicht dingliches Recht. -/
  | nichtDinglich
  deriving DecidableEq, Repr

/-- **§ 352a Abs 2 Satz 1 und 3:** Bleibt das Recht von der Versteigerung unberührt? Die Rechte dinglich Berechtigter und ein eingetragenes Wiederkaufsrecht: besteht. Über andere Rechte sagt Abs 2 nichts.
    * @key p352a/abs2/satz1
    * @key p352a/abs2/satz3 -/
def unberuehrt352a : Recht352a → Ausgang
  | .dinglicheLast | .wiederkaufsrecht true => .besteht
  | _ => .nichtGeregelt

/-- **§ 352a Abs 2 Satz 2:** Hat der Ersteher die Last ohne Anrechnung auf das Meistbot zu übernehmen? ‚Diese Lasten‘ sind die der dinglich Berechtigten: besteht, ‚auch wenn sie durch das Meistbot nicht gedeckt sind‘; Rang und Deckung sind daher keine Eingaben (anders § 200, `Lasten200.ohneAnrechnung200`).
    * @key p352a/abs2/satz2 -/
def ohneAnrechnung352a (r : Recht352a) : Ausgang :=
  if r = .dinglicheLast then unberuehrt352a r else .nichtGeregelt

/-- **§ 352a Abs 2 Satz 3 mit § 200 Abs 2:** Ist ein nicht rechtzeitig ausgeübtes Wiederkaufsrecht nach der Versteigerung zu löschen? In der Zwangsversteigerung nach `Lasten200.loeschung200`; bei der Versteigerung einer gemeinschaftlichen Liegenschaft bleibt das eingetragene Wiederkaufsrecht unberührt, die Löschung ist ausgeschlossen (`Gemeinschaft351.sinngemaess352`).
    * @key p352a/abs2/satz3 -/
def loeschung352a (g : Gegenstand97) (eingetragen rechtzeitigAusgeuebt durchgefuehrt : Bool) : Ausgang :=
  sinngemaess352 (if unberuehrt352a (.wiederkaufsrecht eingetragen) = .besteht then .ausgeschlossen else .nichtGeregelt)
    (Lasten200.loeschung200 g rechtzeitigAusgeuebt durchgefuehrt)

/-- **§ 352a Abs 2 Satz 4 mit § 1408 Satz 1 ABGB:** Gilt die Übernahme eines haftenden Pfandrechts durch den Ersteher im Zweifel als Schuldübernahme? Über `ABGB.SchuldUebernahme.liegenschaftSchuldUebernahme` (Übernahme des Pfandrechts, andere Vereinbarung: Tatsachen).
    * @key p352a/abs2/satz4 -/
def schuldUebernahme352a (pfandrechtUebernommen anderesVereinbart : Bool) : Ausgang :=
  if ABGB.SchuldUebernahme.liegenschaftSchuldUebernahme pfandrechtUebernommen anderesVereinbart = some true then .besteht else .nichtGeregelt

/-! ## Geringstes Gebot, Schätzung und Ausrufpreis (§ 352a Abs 3 und 4) -/

/-- **§ 352a Abs 3 mit Abs 4 Satz 3:** Das geringste Gebot in Cent: der Schätzwert oder Ausrufpreis, wenn die Versteigerungsbedingungen nichts anderes vorsehen; sonst der dort festgesetzte Betrag, ‚nicht jedoch weniger als drei Viertel‘ (`unzulaessig352a`): ein niedrigerer ist unzulässig (none).
    * @key p352a/abs3/satz1
    * @key p352a/abs3/satz2
    * @key p352a/abs4/satz3 -/
def geringstes352a (w : Wertgrundlage352a) (bedingung : Option Nat) : Option Nat :=
  match bedingung with
  | none => some (wert352a w)
  | some b => if unzulaessig352a w (.geringstesGebot b) then none else some b

/-- **§ 352a Abs 4 Satz 1:** Entfällt die Schätzung? ‚bedarf es nicht, wenn sich die Miteigentümer vor dem Schätzungstermin auf einen Ausrufpreis einigen‘ (Tag der Einigung aller, falls es eine gibt): Die Anordnung nach § 140 (`Schaetzung140.anordnung140`) ist ausgeschlossen; am Tag des Termins selbst offen (Reihenfolge am selben Tag); ohne Einigung oder nachher bleibt es sinngemäß bei § 140.
    * @key p352a/abs4/satz1 -/
def schaetzung352a (g : Gegenstand97) (einigung : Option KalenderTag) (schaetzungstermin : KalenderTag) : Ausgang :=
  sinngemaess352 (match einigung with
    | none => .nichtGeregelt
    | some e =>
      if e.val.toTag < schaetzungstermin.val.toTag then .ausgeschlossen
      else if e.val.toTag = schaetzungstermin.val.toTag then .offen
      else .nichtGeregelt) (Schaetzung140.anordnung140 g)

/-- **§ 352a Abs 4 Satz 2:** Ist im Versteigerungsedikt darauf hinzuweisen, dass keine Schätzung erfolgt ist? Beim Ausrufpreis: besteht; bei einer Schätzung nichts.
    * @key p352a/abs4/satz2 -/
def hinweis352a : Wertgrundlage352a → Ausgang
  | .ausrufpreis _ => .besteht
  | .schaetzwert _ => .nichtGeregelt

/-- **§ 352a Abs 4 Satz 3 mit § 179 Abs 1:** Die Höhe des Vadiums in Cent (`Termin177.hoehe179`), beim Ausrufpreis von diesem gerechnet.
    * @key p352a/abs4/satz3 -/
def vadium352a (w : Wertgrundlage352a) : Nat :=
  hoehe179 (wert352a w)

/-- **§§ 351, 352a mit § 78 EO und §§ 41 f ZPO (je Sicht; OGH RS0002188):** Nach welcher Regel sind Kosten in einem Zwischenstreit zu ersetzen, den eine Partei ausgelöst hat (Tatsache)? Der **Wortlaut** des § 351 Abs 3, auf den § 352 Z 6 verweist, macht keine Ausnahme: nicht geregelt. Nach der **Rechtsprechung** gelten in diesem Zwischenstreit §§ 41 f ZPO (deren Ergebnis als Ausgang, etwa `ZPO.Kostenersatz41.anspruch41`); sonst sagt der Rechtssatz nichts über den Ersatz.
    * Keine Stelle des § 352a; Rechtsprechung zu §§ 351, 352a. -/
def zwischenstreit352a (s : Sicht5b) (vonParteiAusgeloest : Bool) (nach41 : Ausgang) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if vonParteiAusgeloest then nach41 else .nichtGeregelt

/-! ## Der Versteigerungstermin (§ 352b Z 1 und 2) -/

/-- Welche Vorgabe des § 167 Abs 2 geprüft wird. -/
inductive Vorgabe352b where
  /-- Satz 1: Anberaumung ‚auf ein bis zwei Monate hinaus‘; Tag der Anberaumung. -/
  | rahmen (anberaumung : KalenderTag)
  /-- Satz 2: mindestens drei Monate zwischen Bewilligung und Termin. -/
  | dreiMonate
  deriving DecidableEq, Repr

/-- **§ 352b Z 1:** Steht § 167 Abs 2 dem Termin entgegen? ‚Die Frist … gilt nicht‘: der Mindestzeitraum von drei Monaten (`Edikt167.dreiMonate167`) nie. Ob auch der Rahmen des Satzes 1 (`Edikt167.rahmen167`) eine ‚Frist‘ in diesem Sinn ist, sagt Z 1 nicht: Liegt der Termin außerhalb, offen, sonst nicht geregelt. Termin vor der Anberaumung: none.
    * @key p352b/z1 -/
def terminHindernis352b (t : Termin177) : Vorgabe352b → Option Ausgang
  | .rahmen a => (rahmen167 a t.tag).map fun x => if x then .nichtGeregelt else .offen
  | .dreiMonate => some .nichtGeregelt

/-- **§ 352b Z 2 mit § 85 Abs 4:** Ist die Person vom Bieten ausgeschlossen? Nach `Versteigerung84a.vomBietenAusgeschlossen85`, der Verpflichtete aber nicht. Der Vertreter des Verpflichteten (§ 85 Abs 4 Satz 2): Z 2 nennt nur den Verpflichteten; ob sein Vertreter für ihn bieten darf, ist offen.
    * @key p352b/z2 -/
def bietverbot352b (p : Person85) : Ausgang :=
  match p with
  | .verpflichteter => .nichtGeregelt
  | .vertreterDesVerpflichteten => .offen
  | _ => if vomBietenAusgeschlossen85 p then .ausgeschlossen else .nichtGeregelt

/-! ## Schriftliche Anbote (§ 352b Z 3 und 4) -/

/-- **§ 352b Z 3 Satz 1:** Hat das Gericht eine Frist von so vielen Tagen für schriftliche Anbote festzulegen? Wurde im Termin kein Bietanbot abgegeben (Liste der Gebote leer): eine Frist von mindestens vier und höchstens acht Wochen (28 bis 56 Tage): besteht. ‚betragen soll‘: Eine kürzere oder längere Frist verfehlt die Vorgabe, die Folge regelt der Satz nicht. Wurde geboten, sagt Satz 1 nichts.
    * @key p352b/z3/satz1 -/
def frist352b (gebote : List Nat) (fristTage : Nat) : Ausgang :=
  if gebote.isEmpty && decide (28 ≤ fristTage) && decide (fristTage ≤ 56) then .besteht else .nichtGeregelt

/-- **§ 352b Z 3 Satz 1 (Fristende):** Das Ende der gesetzten Frist ab der Bekanntgabe in der Tagsatzung (der Tag zählt nicht); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (`Saeumnis55a.fristEnde56`).
    * @key p352b/z3/satz1 -/
def fristEnde352b (k : Fristkalender) (bekanntgabe : KalenderTag) (fristTage : Nat) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k bekanntgabe fristTage

/-- Wie die Frist mitgeteilt wird (§ 352b Z 3 Satz 2). -/
inductive Bekanntgabe352b where
  /-- In der Tagsatzung bekannt geben. -/
  | tagsatzung
  /-- Öffentlich bekannt machen; Weg und ob das Gericht ihn verfügt hat (§ 71). -/
  | oeffentlich (weg : Weg71) (verfuegt : Bool)
  deriving DecidableEq, Repr

/-- **§ 352b Z 3 Satz 2:** Ist die gesetzte Frist (Tatsache) auf diesem Weg mitzuteilen? In der Tagsatzung: besteht; öffentlich wie das Versteigerungsedikt (`Edikt167.bekanntmachung170`, § 71).
    * @key p352b/z3/satz2 -/
def bekanntgabe352b (fristGesetzt : Bool) (b : Bekanntgabe352b) : Ausgang :=
  if !fristGesetzt then .nichtGeregelt
  else match b with
    | .tagsatzung => .besteht
    | .oeffentlich w v => Edikt167.bekanntmachung170 w v

/-- **§ 352b Z 3 Satz 3:** Was muss die Bekanntmachung enthalten oder ihr angeschlossen sein? ‚§§ 168 und 170 Abs. 3 sind anzuwenden‘, derselbe Verweis wie in § 183 Abs 3 Satz 4: `Zuschlag182.verweis183`, sobald die Frist gesetzt ist.
    * @key p352b/z3/satz3 -/
def inhalt352b (g : Gegenstand97) (a : Edikt167.Anlass168) (gebaeude : Bool) (aussergewoehnlich : Wertung) (fristGesetzt : Bool) (v : Verweis183) : Ausgang :=
  verweis183 g a gebaeude aussergewoehnlich fristGesetzt v

/-- **§ 352b Z 4 Satz 1 mit § 352a Abs 4 Satz 3:** Ist ein schriftliches Anbot in dieser Höhe (Cent) zulässig? Es darf den Schätzwert oder Ausrufpreis ‚um ein Viertel unterschreiten‘: ab drei Vierteln (`Zuschlag182.unterDreiViertel195`) besteht; darunter ausgeschlossen, weil sonst das geringste Gebot des § 352a Abs 3 gilt.
    * @key p352b/z4/satz1 -/
def anbotHoehe352b (w : Wertgrundlage352a) (anbot : Nat) : Ausgang :=
  if unterDreiViertel195 anbot (wert352a w) then .ausgeschlossen else .besteht

/-- Ein schriftliches Anbot (§ 352b Z 3 und 4). -/
structure Anbot352b where
  /-- Die Nummer des Bieters. -/
  bieter : Nat
  /-- Das Anbot in Cent. -/
  betrag : Nat
  /-- Der für die Frist maßgebliche Tag. -/
  tag : KalenderTag
  /-- In einem verschlossenen Kuvert abgegeben. -/
  verschlossen : Bool
  deriving DecidableEq, Repr

/-- **§ 352b Z 4 Satz 2:** Ist das Anbot in der vorgeschriebenen Form abgegeben? In einem verschlossenen Kuvert: ja. Ein offenes Anbot verfehlt die Form; welche Folge das hat, sagt Satz 2 nicht: offen.
    * @key p352b/z4/satz2 -/
def form352b (a : Anbot352b) : Wertung :=
  if a.verschlossen then .ja else .offen

/-- **§ 352b Z 4 Satz 3:** Kann in den Inhalt des Anbots Akteneinsicht genommen werden? Bis zur Öffnung durch den Richter (Tatsache) ausgeschlossen; danach gilt, was die Regeln über die Akteneinsicht sagen (Ausgang).
    * @key p352b/z4/satz3 -/
def einsicht352b (vomRichterGeoeffnet : Bool) (allgemein : Ausgang) : Ausgang :=
  if vomRichterGeoeffnet then allgemein else .ausgeschlossen

/-- **§ 352b Z 4 Satz 4 (Öffnung):** Hat der Richter die Kuverts an dem Tag zu öffnen? ‚nach Ablauf der Frist, keinesfalls jedoch vor diesem Zeitpunkt‘: bis zum Ende ausgeschlossen (bei einem offenen Ende dazwischen offen), danach durch den Richter eigenhändig in einer öffentlichen Tagsatzung (Tatsachen): besteht. Eine andere Art der Öffnung sieht der Satz nicht vor. Wie rasch ‚unverzüglich‘ ist, rechnet das Modell nicht.
    * @key p352b/z4/satz4 -/
def oeffnung352b (fristEnde : Ende) (tag : KalenderTag) (richterEigenhaendig oeffentlicheTagsatzung : Bool) : Ausgang :=
  match fristEnde.rechtzeitig tag.val.toTag with
  | .ja => .ausgeschlossen
  | .offen => .offen
  | .nein => if richterEigenhaendig && oeffentlicheTagsatzung then .besteht else .nichtGeregelt

/-- **§ 352b Z 3 und 4 (für ein Anbot):** Zählt das Anbot? Es ist innerhalb der Frist an das Gericht gerichtet, hoch genug (`anbotHoehe352b`) und formgerecht (`form352b`).
    * @key p352b/z3/satz1
    * @key p352b/z4/satz1
    * @key p352b/z4/satz2 -/
def zaehlt352b (w : Wertgrundlage352a) (fristEnde : Ende) (a : Anbot352b) : Wertung :=
  Wertung.und (Wertung.ofBool (anbotHoehe352b w a.betrag = .besteht)) (Wertung.und (fristEnde.rechtzeitig a.tag.val.toTag) (form352b a))

/-- **§ 352b Z 4 Satz 4 (Aufforderung):** Ist der Bieter zum Erlag des Vadiums aufzufordern? ‚den Bieter mit dem höchsten Anbot‘: Sein Anbot zählt (`zaehlt352b`), und kein anderes, das zählt oder zählen könnte, ist gleich hoch oder höher: besteht. Ist ein sicher zählendes Anbot höher: nicht geregelt. Sonst (Gleichstand, ungewisse Anbote) offen. Bieter ohne zählendes Anbot: nicht geregelt.
    * @key p352b/z4/satz4 -/
def aufforderung352b (w : Wertgrundlage352a) (fristEnde : Ende) (eigenes : Anbot352b) (andere : List Anbot352b) : Ausgang :=
  let z := zaehlt352b w fristEnde
  if z eigenes = .nein || andere.any (fun a => z a = .ja && decide (eigenes.betrag < a.betrag)) then .nichtGeregelt
  else if z eigenes = .ja && andere.all (fun a => z a = .nein || decide (a.betrag < eigenes.betrag)) then .besteht
  else .offen

/-- **§ 352b Z 4 Satz 4 (Erlagsfrist):** ‚zum Erlag des Vadiums binnen 14 Tagen‘ ab der Aufforderung (der Tag zählt nicht); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (`Saeumnis55a.fristEnde56`).
    * @key p352b/z4/satz4 -/
def erlagEnde352b (k : Fristkalender) (aufforderung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k aufforderung 14

/-- **§ 352b Z 4 Satz 5:** Ist dem Bieter der Zuschlag zu erteilen? Ist er der Aufgeforderte (Ausgang von `aufforderung352b`) und hat er das Vadium rechtzeitig (`erlagEnde352b`) und in der Höhe des § 179 vom Schätzwert oder Ausrufpreis (`Termin177.erlagGenuegt180`) erlegt (Tag und Sicherheit): besteht. Verspätet, zu wenig oder nichts erlegt: Satz 5 sagt nichts. Bieter, die nach § 179 Abs 2 kein Vadium zu erlegen haben: Satz 5 setzt einen Erlag voraus, daher offen.
    * @key p352b/z4/satz5 -/
def zuschlag352b (w : Wertgrundlage352a) (aufgefordert : Ausgang) (k : Fristkalender) (aufforderung : KalenderTag) (b : Bieter179)
    (erlag : Option (KalenderTag × Sicherheit179)) : Ausgang :=
  let erlegt : Wertung := match erlag with
    | none => .nein
    | some (t, s) => Wertung.und ((erlagEnde352b k aufforderung).rechtzeitig t.val.toTag)
        (Wertung.ofBool (erlagGenuegt180 { bieter := b, schaetzwert := wert352a w, erlassen := 0, erlegt := some s } = some true))
  let folge : Ausgang := if befreit179 b then .offen else folgeWenn erlegt
  match aufgefordert with
  | .besteht => folge
  | .offen => if folge = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- **§ 352b Z 4 Satz 4 mit § 239 Abs 2 (je Sicht; OGH RS0125446):** Ist der Auftrag zum Erlag des Vadiums abgesondert anfechtbar? Der **Wortlaut** des § 352b sagt nichts. Nach der **Rechtsprechung** gilt § 239 Abs 2 sinngemäß (`Ausfolgung235.abgesondert239`), wenn der Auftrag in der Tagsatzung zur Öffnung der Anbote erteilt wurde (Tatsache): ausgeschlossen.
    * @key p352b/z4/satz4 -/
def anfechtung352b (s : Sicht5b) (inTagsatzungErteilt : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => Ausfolgung235.abgesondert239 inTagsatzungErteilt

/-! ## Sätze -/

/-- **§ 352a Abs 1 Satz 1, Frist am Feiertag:** Zustellung am 24. 11. 2026: vierzehn Tage bis zum Feiertag 8. 12., verschoben auf den 9. 12.; Vorlage am 8. und 9. 12. besteht, am 10. 12. ausgeschlossen. Zustellung am 30. 11.: Ende am Montag, 14. 12., am 15. 12. ausgeschlossen. Die betreibende Partei mit dem Antrag. -/
theorem vorlage352a_feiertag :
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 24) (kt 2026 12 8)) = .besteht ∧
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 24) (kt 2026 12 9)) = .besteht ∧
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 24) (kt 2026 12 10)) = .ausgeschlossen ∧
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 30) (kt 2026 12 14)) = .besteht ∧
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 30) (kt 2026 12 15)) = .ausgeschlossen ∧
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 24) (kt 2026 11 24)) = .besteht ∧
    vorlage352a kalender2026 (.verpflichteter (kt 2026 11 24) (kt 2026 11 23)) = .nichtGeregelt ∧
    vorlage352a kalender2026 (.betreibender true) = .besteht ∧ vorlage352a kalender2026 (.betreibender false) = .nichtGeregelt ∧
    vorlage352a kalender2026 .anderer = .nichtGeregelt := by decide +kernel

/-- **§ 352a Abs 1 Satz 2 und 3 (Beispiele), Schätzwert 300 000 Euro:** Tagsatzung mit allen Miteigentümern. Alle stimmen zu, geringstes Gebot 225 000 Euro: zu genehmigen; um einen Cent weniger oder eine Abweichung von Abs 2: ausgeschlossen; fehlt eine Zustimmung oder ist eine andere Bestimmung unerlaubt, sagt Satz 3 nichts; ist das ungewiss, offen. -/
theorem genehmigung352a_beispiele :
    schritt352a true .tagsatzung = .besteht ∧ schritt352a true (.ladung true) = .besteht ∧
    schritt352a true (.ladung false) = .nichtGeregelt ∧ schritt352a false .tagsatzung = .nichtGeregelt ∧
    genehmigung352a (.schaetzwert 30000000) [true, true] [.geringstesGebot 22500000, .andere .nein] = some .besteht ∧
    genehmigung352a (.schaetzwert 30000000) [true, true] [.andere .nein, .geringstesGebot 22499999] = some .ausgeschlossen ∧
    genehmigung352a (.schaetzwert 30000000) [true] [.gegenAbs2] = some .ausgeschlossen ∧
    genehmigung352a (.schaetzwert 30000000) [true, false] [.andere .nein] = some .nichtGeregelt ∧
    genehmigung352a (.schaetzwert 30000000) [true] [.andere .nein, .andere .ja] = some .nichtGeregelt ∧
    genehmigung352a (.schaetzwert 30000000) [true] [.andere .offen, .andere .nein] = some .offen ∧
    genehmigung352a (.schaetzwert 30000000) [] [.andere .nein] = none := by decide

/-- **§ 352a Abs 1 und 2 (für alle Zustimmungen und Bedingungen):** Eine Abweichung von Abs 2 kann nie genehmigt werden, auch wenn alle Miteigentümer zustimmen. -/
theorem genehmigung352a_gegenAbs2 (w : Wertgrundlage352a) (z : List Bool) (l : List Bedingung352a) (hz : z ≠ []) (h : .gegenAbs2 ∈ l) :
    genehmigung352a w z l = some .ausgeschlossen := by
  have ha : l.any (unzulaessig352a w) = true := List.any_eq_true.mpr ⟨.gegenAbs2, h, rfl⟩
  simp [genehmigung352a, ha, hz]

/-- **§ 352a Abs 3 Satz 2 und § 352b Z 4 Satz 1 (für alle Beträge, Schätzwert oder Ausrufpreis):** ‚nicht … weniger als drei Viertel‘ und ‚um ein Viertel unterschreiten‘ ziehen dieselbe Grenze: Ein schriftliches Anbot ist genau dann hoch genug, wenn derselbe Betrag als geringstes Gebot vereinbart werden dürfte. -/
theorem anbotHoehe352b_wie_geringstes (w : Wertgrundlage352a) (b : Nat) :
    anbotHoehe352b w b = .besteht ↔ geringstes352a w (some b) = some b := by
  by_cases h : unterDreiViertel195 b (wert352a w) = true <;> simp [anbotHoehe352b, geringstes352a, unzulaessig352a, h]

/-- **§ 352b Z 4 Satz 1 mit § 195 Abs 1 (für alle Beträge):** Der Zuschlag auf ein zulässiges schriftliches Anbot lässt nach der Schwelle des § 195 nie ein Überbot zu (`Ueberbot195.zulaessigNach195`, Wortlaut). -/
theorem anbotHoehe352b_kein_ueberbot (w : Wertgrundlage352a) (b : Nat) (h : anbotHoehe352b w b = .besteht) :
    Ueberbot195.zulaessigNach195 .wortlaut b (wert352a w) ≠ .besteht := by
  have hu : unterDreiViertel195 b (wert352a w) = false := by
    cases hc : unterDreiViertel195 b (wert352a w)
    · rfl
    · simp [anbotHoehe352b, hc] at h
  simp [Ueberbot195.zulaessigNach195, hu]

/-- **§ 352a Abs 3 und 4, Grenze:** Schätzwert 300 000 Euro: ohne Bedingung 300 000 Euro; 225 000 Euro zulässig, ein Cent weniger nicht; mehr als der Schätzwert möglich. Beim Ausrufpreis von 100 001 Cent rechnet sich die Schwelle ohne Rundung (75 001 ja, 75 000 nein). Vadium 30 000 Euro. -/
theorem geringstes352a_grenze :
    geringstes352a (.schaetzwert 30000000) none = some 30000000 ∧ geringstes352a (.schaetzwert 30000000) (some 22500000) = some 22500000 ∧
    geringstes352a (.schaetzwert 30000000) (some 22499999) = none ∧ geringstes352a (.schaetzwert 30000000) (some 35000000) = some 35000000 ∧
    anbotHoehe352b (.ausrufpreis 100001) 75001 = .besteht ∧ anbotHoehe352b (.ausrufpreis 100001) 75000 = .ausgeschlossen ∧
    vadium352a (.ausrufpreis 30000000) = 3000000 ∧ vadium352a (.schaetzwert 5000000) = 500000 := by decide

/-- **§ 352a Abs 2 (Beispiele), Gegensatz zu § 200:** Dingliche Lasten übernimmt der Ersteher ohne Anrechnung; das eingetragene Wiederkaufsrecht bleibt, während § 200 Abs 2 es in der Zwangsversteigerung löschen ließe. Übernommenes Pfandrecht: im Zweifel Schuldübernahme. -/
theorem lasten352a_beispiele :
    unberuehrt352a .dinglicheLast = .besteht ∧ unberuehrt352a (.wiederkaufsrecht true) = .besteht ∧
    unberuehrt352a (.wiederkaufsrecht false) = .nichtGeregelt ∧ unberuehrt352a .nichtDinglich = .nichtGeregelt ∧
    ohneAnrechnung352a .dinglicheLast = .besteht ∧ ohneAnrechnung352a (.wiederkaufsrecht true) = .nichtGeregelt ∧
    Lasten200.loeschung200 .liegenschaft false true = .besteht ∧ loeschung352a .liegenschaft true false true = .ausgeschlossen ∧
    loeschung352a .liegenschaft false false true = .besteht ∧ loeschung352a .liegenschaft false true true = .nichtGeregelt ∧
    schuldUebernahme352a true false = .besteht ∧ schuldUebernahme352a true true = .nichtGeregelt ∧
    schuldUebernahme352a false false = .nichtGeregelt := by decide

/-- **§ 352a Abs 2 Satz 2 mit § 200 Abs 3 und § 1121 ABGB (für alle Werte und Deckungen):** Ein eingetragenes Bestandrecht wirkt nach der Versteigerung einer gemeinschaftlichen Liegenschaft immer wie eine Dienstbarkeit, gleich ob es im Meistbot Deckung fände. -/
theorem bestand352a_immer (t : Lasten200.Teildeckung200) (wert deckung : Nat) :
    Lasten200.bestand200 t (ohneAnrechnung352a .dinglicheLast) wert deckung = some .wieDienstbarkeit := rfl

/-- **§ 352a Abs 4 (Beispiele), Schätzungstermin 15. 6. 2026:** Einigung auf einen Ausrufpreis am 14. 6.: keine Schätzung; am 15. 6. offen; am 16. 6. oder ohne Einigung bleibt es bei § 140. Hinweis im Edikt nur beim Ausrufpreis. -/
theorem schaetzung352a_grenze :
    schaetzung352a .liegenschaft (some (kt 2026 6 14)) (kt 2026 6 15) = .ausgeschlossen ∧
    schaetzung352a .liegenschaft (some (kt 2026 6 15)) (kt 2026 6 15) = .offen ∧
    schaetzung352a .liegenschaft (some (kt 2026 6 16)) (kt 2026 6 15) = .besteht ∧
    schaetzung352a .liegenschaft none (kt 2026 6 15) = .besteht ∧
    hinweis352a (.ausrufpreis 100) = .besteht ∧ hinweis352a (.schaetzwert 100) = .nichtGeregelt := by decide +kernel

/-- **§§ 351, 352a (Zwischenstreit), Spannung (OGH RS0002188):** Nur im von einer Partei ausgelösten Zwischenstreit gilt nach der Rechtsprechung das Ergebnis nach § 41 ZPO. -/
theorem zwischenstreit352a_beispiele :
    zwischenstreit352a .rechtsprechung true .besteht = .besteht ∧ zwischenstreit352a .rechtsprechung false .besteht = .nichtGeregelt ∧
    zwischenstreit352a .wortlaut true .besteht = .nichtGeregelt := by decide

/-- **§ 352b Z 1 und 2 (Beispiele):** Bewilligung am 8. 9. 2026, Termin am 7. 12. 2026: in der Zwangsversteigerung nach § 167 Abs 2 Satz 2 ausgeschlossen, hier nicht. Anberaumung am 1. 12. für den 7. 12.: offen, ob Satz 1 gilt; am 20. 10. in jedem Fall unbedenklich. Der Verpflichtete darf bieten, der Schätzer nicht; sein Vertreter offen. -/
theorem termin352b_beispiele :
    dreiMonate167 .gewoehnlich (Edikt167.musterTermin167 (kt 2026 12 7)) = .ausgeschlossen ∧
    terminHindernis352b (Edikt167.musterTermin167 (kt 2026 12 7)) .dreiMonate = some .nichtGeregelt ∧
    terminHindernis352b (Edikt167.musterTermin167 (kt 2026 12 7)) (.rahmen (kt 2026 12 1)) = some .offen ∧
    terminHindernis352b (Edikt167.musterTermin167 (kt 2026 12 7)) (.rahmen (kt 2026 10 20)) = some .nichtGeregelt ∧
    terminHindernis352b (Edikt167.musterTermin167 (kt 2026 12 7)) (.rahmen (kt 2026 12 8)) = none ∧
    vomBietenAusgeschlossen85 .verpflichteter = true ∧ bietverbot352b .verpflichteter = .nichtGeregelt ∧
    bietverbot352b .vertreterDesVerpflichteten = .offen ∧ bietverbot352b .schaetzer = .ausgeschlossen ∧
    bietverbot352b .sonstige = .nichtGeregelt := by decide +kernel

/-- **§ 352b Z 3 (Beispiele):** Kein Bietanbot: Frist von 28 bis 56 Tagen; 27 oder 57 Tage verfehlen die Vorgabe. Vier Wochen ab 28. 11. 2026 enden rechnerisch am 26. 12. (Feiertag, Samstag), verschoben auf Montag, 28. 12. Bekanntgabe in der Tagsatzung und in der Ediktsdatei, in Zeitungen nur auf Verfügung; Inhalt nach § 168, Grundriss nach § 170 Abs 3 nur bei Gebäuden. -/
theorem frist352b_beispiele :
    frist352b [] 28 = .besteht ∧ frist352b [] 56 = .besteht ∧ frist352b [] 27 = .nichtGeregelt ∧ frist352b [] 57 = .nichtGeregelt ∧
    frist352b [100] 28 = .nichtGeregelt ∧
    fristEnde352b kalender2026 (kt 2026 11 28) 28 = .am (kt 2026 12 28).val.toTag ∧
    fristEnde352b kalender2026 (kt 2026 9 7) 56 = .am (kt 2026 11 2).val.toTag ∧
    bekanntgabe352b true .tagsatzung = .besteht ∧ bekanntgabe352b true (.oeffentlich .ediktsdatei false) = .besteht ∧
    bekanntgabe352b true (.oeffentlich .zeitung false) = Edikt167.bekanntmachung170 .zeitung false ∧
    bekanntgabe352b true (.oeffentlich .zeitung true) = .besteht ∧ bekanntgabe352b false .tagsatzung = .nichtGeregelt ∧
    inhalt352b .liegenschaft ⟨false, false, false, false⟩ true .nein true (.inhalt .z6) = .besteht ∧
    inhalt352b .liegenschaft ⟨false, false, false, false⟩ true .nein true (.inhalt .z2) = .nichtGeregelt ∧
    inhalt352b .liegenschaft ⟨false, false, false, false⟩ true .nein false (.inhalt .z6) = .nichtGeregelt ∧
    inhalt352b .liegenschaft ⟨false, false, false, false⟩ true .nein true (.beilage .grundriss) = .besteht ∧
    inhalt352b .liegenschaft ⟨false, false, false, false⟩ false .nein true (.beilage .grundriss) = .nichtGeregelt := by decide +kernel

/-- Ein Anbot der Beispiele: Bieter, Betrag, Tag im November 2026, verschlossen.
    * Keine Stelle des Gesetzes; Muster. -/
def anbotBsp352b (bieter betrag tag : Nat) (verschlossen : Bool) (h : (Grundlagen.Datum.mk 2026 11 tag).gueltig = true := by decide) : Anbot352b :=
  { bieter, betrag, tag := kt 2026 11 tag h, verschlossen }

/-- **§ 352b Z 4 Satz 1 bis 4 (Beispiele), Schätzwert 300 000 Euro, Fristende Montag, 2. 11. 2026:** Öffnung am 2. 11. ausgeschlossen, am 3. 11. in öffentlicher Tagsatzung durch den Richter. Aufzufordern ist der Bieter mit dem höchsten Anbot; Gleichstand und ein höheres Anbot ohne Kuvert machen es offen; ein höheres verspätetes Anbot oder ein Anbot unter 225 000 Euro zählt nicht. -/
theorem aufforderung352b_beispiele :
    oeffnung352b (fristEnde352b kalender2026 (kt 2026 9 7) 56) (kt 2026 11 2) true true = .ausgeschlossen ∧
    oeffnung352b (fristEnde352b kalender2026 (kt 2026 9 7) 56) (kt 2026 11 3) true true = .besteht ∧
    oeffnung352b (fristEnde352b kalender2026 (kt 2026 9 7) 56) (kt 2026 11 3) false true = .nichtGeregelt ∧
    oeffnung352b (fristEnde352b kalender2026 (kt 2026 9 7) 56) (kt 2026 11 3) true false = .nichtGeregelt ∧
    oeffnung352b (fristEnde352b kalender2026 (kt 2026 11 28) 28) (kt 2026 12 28) true true = .ausgeschlossen ∧
    einsicht352b false .besteht = .ausgeschlossen ∧ einsicht352b true .besteht = .besteht ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 25000000 2 true)
      [anbotBsp352b 2 24000000 2 true, anbotBsp352b 3 26000000 3 true] = .besteht ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 25000000 2 true)
      [anbotBsp352b 2 25000001 2 true] = .nichtGeregelt ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 25000000 2 true)
      [anbotBsp352b 2 25000000 2 true] = .offen ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 25000000 2 true)
      [anbotBsp352b 2 26000000 2 false] = .offen ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 25000000 2 false) [] = .offen ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 22499999 2 true) [] = .nichtGeregelt ∧
    aufforderung352b (.schaetzwert 30000000) (.am (kt 2026 11 2).val.toTag) (anbotBsp352b 1 25000000 3 true) [] = .nichtGeregelt := by
  decide +kernel

/-- **§ 352b Z 4 Satz 4 (für alle Anbote):** Höchstens einer wird aufgefordert: Besteht die Aufforderung für ein Anbot gegenüber einem zweiten, besteht sie nicht umgekehrt. -/
theorem aufforderung352b_hoechstens_einer (w : Wertgrundlage352a) (e : Ende) (a b : Anbot352b)
    (h : aufforderung352b w e a [b] = .besteht) : aufforderung352b w e b [a] ≠ .besteht := by
  have hz : zaehlt352b w e a = .ja ∧ (zaehlt352b w e b = .nein ∨ b.betrag < a.betrag) := by
    unfold aufforderung352b at h
    dsimp only at h
    split at h
    · cases h
    · split at h
      · rename_i hj
        simpa using hj
      · cases h
  unfold aufforderung352b
  rcases hz with ⟨ha, hb | hb⟩ <;> simp [ha, hb]

/-- **§ 352b Z 4 Satz 4 und 5 (Beispiele), Schätzwert 300 000 Euro, Aufforderung am 24. 11. 2026:** Vadium von 30 000 Euro am Feiertag 8. 12. oder am 9. 12.: Zuschlag; am 10. 12. nicht; zu wenig oder nichts erlegt nicht; ein befreiter Bieter offen; ohne Aufforderung nichts. Spannung (OGH RS0125446): der Auftrag in der Tagsatzung ist nicht abgesondert anfechtbar. -/
theorem zuschlag352b_feiertag :
    zuschlag352b (.schaetzwert 30000000) .besteht kalender2026 (kt 2026 11 24) .sonstiger (some (kt 2026 12 8, .sparurkunde .einfach 3000000)) = .besteht ∧
    zuschlag352b (.ausrufpreis 30000000) .besteht kalender2026 (kt 2026 11 24) .sonstiger (some (kt 2026 12 9, .sparurkunde .einfach 3000000)) = .besteht ∧
    zuschlag352b (.schaetzwert 30000000) .besteht kalender2026 (kt 2026 11 24) .sonstiger (some (kt 2026 12 10, .sparurkunde .einfach 3000000)) = .nichtGeregelt ∧
    zuschlag352b (.schaetzwert 30000000) .besteht kalender2026 (kt 2026 11 24) .sonstiger (some (kt 2026 12 8, .sparurkunde .einfach 2999999)) = .nichtGeregelt ∧
    zuschlag352b (.schaetzwert 30000000) .besteht kalender2026 (kt 2026 11 24) .sonstiger none = .nichtGeregelt ∧
    zuschlag352b (.schaetzwert 30000000) .besteht kalender2026 (kt 2026 11 24) .staatOderLand none = .offen ∧
    zuschlag352b (.schaetzwert 30000000) .offen kalender2026 (kt 2026 11 24) .sonstiger (some (kt 2026 12 8, .sparurkunde .einfach 3000000)) = .offen ∧
    zuschlag352b (.schaetzwert 30000000) .offen kalender2026 (kt 2026 11 24) .sonstiger none = .nichtGeregelt ∧
    zuschlag352b (.schaetzwert 30000000) .nichtGeregelt kalender2026 (kt 2026 11 24) .sonstiger (some (kt 2026 12 8, .sparurkunde .einfach 3000000)) = .nichtGeregelt ∧
    anfechtung352b .rechtsprechung true = .ausgeschlossen ∧ anfechtung352b .rechtsprechung false = .nichtGeregelt ∧
    anfechtung352b .wortlaut true = .nichtGeregelt := by decide +kernel

/-- **§ 352b Z 4 Satz 4, Ende an einem Werktag:** Aufforderung am Mittwoch, 25. 11. 2026: vierzehn Tage enden am Mittwoch, 9. 12. Bindet die Länge der Frist. -/
theorem erlag352b_werktag :
    erlagEnde352b kalender2026 (kt 2026 11 25) = .am (kt 2026 12 9).val.toTag := by
  decide

/-- **§ 352a Abs 1 und § 352b Z 3 und 4, Ende am Karfreitag:** Beginn am 20. 3. 2026 (14 Tage) oder am 6. 3. 2026 (vier Wochen): rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem fristen352a_352b_karfreitag :
    fristEnde352a kalender2026 (kt 2026 3 20) = .am (kt 2026 4 7).val.toTag ∧
    fristEnde352b kalender2026 (kt 2026 3 6) 28 = .am (kt 2026 4 7).val.toTag ∧
    erlagEnde352b kalender2026 (kt 2026 3 20) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

end AustrianLawLean.EO.Gemeinschaftsversteigerung352a
