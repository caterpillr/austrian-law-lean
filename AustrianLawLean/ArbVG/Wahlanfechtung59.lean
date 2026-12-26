import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Wahlrecht
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anfechtung und Nichtigkeit der Betriebsratswahl, Parteifähigkeit (§§ 59, 60, 62a ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 59 (`NOR12097027`), § 60 (`NOR12097028`), § 62a (`NOR12097031`), § 169 (`NOR12112274`). Die Tätigkeitsdauer und ihr Ende
(§§ 61 und 62) stehen in `ArbVG.Wahlrecht`.

Zitate:
* **§ 59 Abs 1 ArbVG:** „Die einzelnen Wahlberechtigten und jede wahlwerbende Gruppe sind berechtigt, binnen Monatsfrist vom Tage
  der Mitteilung des Wahlergebnisses an gerechnet, die Wahl beim Gericht anzufechten, wenn wesentliche Bestimmungen des
  Wahlverfahrens oder leitende Grundsätze des Wahlrechtes verletzt wurden und hiedurch das Wahlergebnis beeinflußt werden
  konnte. Ein Anfechtungsgrund liegt auch dann vor, wenn einheitliche Stimmzettel nicht aufgelegt werden, obgleich der
  Wahlvorstand einen Beschluß im Sinne des § 56 Abs. 4 nicht gefaßt hat. Ein Anfechtungsgrund liegt jedoch nicht vor, wenn
  trotz eines aufgelegten einheitlichen Stimmzettels Wahlberechtigte mittels anderer Stimmzettel wählen.“
* **§ 59 Abs 2 ArbVG:** „Die in Abs. 1 genannten Anfechtungsberechtigten sowie der Betriebsinhaber sind berechtigt, binnen
  Monatsfrist vom Tage der Mitteilung des Wahlergebnisses an gerechnet, die Wahl beim Gericht anzufechten, wenn die Wahl ihrer
  Art oder ihrem Umfang nach oder mangels Vorliegens eines Betriebes nicht durchzuführen gewesen wäre.“
* **§ 60 ArbVG:** „Die Nichtigkeit der Wahl kann bei Vorliegen eines rechtlichen Interesses jederzeit auch durch Klage auf
  Feststellung beim Gericht geltend gemacht werden. Das Urteil des Gerichtes über die Nichtigkeit der Wahl hat bindende
  Wirkung.“
* **§ 62a ArbVG:** „Endet die Tätigkeitsdauer des Betriebsrates nach den §§ 61 und 62 Z 1 und 2 während eines Verfahrens vor
  Gericht oder einer Verwaltungsbehörde, in dem der Betriebsrat Partei ist, so besteht seine Partei- und Prozeßfähigkeit in
  bezug auf dieses Verfahren bis zu dessen Abschluß, längstens jedoch bis zur Konstituierung eines neuen Betriebsrates,
  weiter. Dies gilt auch im Falle der Ergreifung eines außerordentlichen Rechtsmittels. Im Falle des § 62 Z 5 besteht die
  Partei- und Prozeßfähigkeit des Betriebsrates, dessen Wahl angefochten worden ist, in bezug auf dieses gerichtliche Verfahren
  bis zu dessen Abschluß weiter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (26. 12. 2026): OGH-Rechtssätze zu §§ 59, 60, 62a ArbVG (Justiz; bei § 59 37 Treffer, bei § 60 23 Treffer, je die ersten
10 gelesen). VwGH und VfGH nicht abgefragt.

* **OGH RS0113481** (ECLI:AT:OGH0002:2000:RS0113481): »Die Verletzung wesentlicher Bestimmungen des Wahlverfahrens oder leitender Grundsätze des Wahlrechts stellt keinen absoluten Anfechtungsgrund dar. Es kommt nicht auf die abstrakte, sondern die im Einzelfall zu prüfende objektive Eignung des Fehlers, das Wahlergebnis zu beeinflussen, an.«
* **OGH RS0051096** (ECLI:AT:OGH0002:1995:RS0051096): »Bis zu dieser rechtsgestaltenden Entscheidung bleibt die Funktionsperiode des Betriebsrates weiter aufrecht.«
* **OGH RS0051150** (ECLI:AT:OGH0002:1994:RS0051150): »Mangels einer erfolgreichen Anfechtung der Betriebsratswahl ist die Wahl wirksam.«
* **OGH RS0050997** (ECLI:AT:OGH0002:1983:RS0050997): Nach Ablauf der Monatsfrist ist die Wahl trotz Mängeln unanfechtbar.
* **OGH RS0050984** (ECLI:AT:OGH0002:1991:RS0050984): »Das Unterlassen eines Einspruches gegen die Wählerliste schließt das Recht zur Anfechtung der Betriebsratswahl nicht aus.«
* **OGH RS0051114** (ECLI:AT:OGH0002:1991:RS0051114): Ebenso; Fehler der Wählerliste bleiben geltend zu machen.
* **OGH RS0053024** (ECLI:AT:OGH0002:1995:RS0053024): Die Nichtzulassung eines Wahlwerbers kann die Wahl anfechtbar machen.
* **OGH RS0133766** (ECLI:AT:OGH0002:2021:RS0133766): »Ein entlassener Mitarbeiter ist nicht zur Anfechtung bzw Klage auf Feststellung der Nichtigkeit der Betriebsratswahl befugt«
* **OGH RS0134339** (ECLI:AT:OGH0002:2023:RS0134339): »Während des Bestandes eines von und für sämtliche Bediensteten am Standort gewählten "Angestelltenbetriebsrates" bleibt kein Raum für eine Wahl eines gesonderten Arbeiterbetriebsrat.« Einzelfall zur Wahl neben
  einem bestehenden Betriebsrat; hier nicht gerechnet.
* **OGH RS0132053** (ECLI:AT:OGH0002:2018:RS0132053): Fraktionsstimmzettel sind zulässig und kein Anfechtungsgrund nach § 59 Abs 1.
* **OGH RS0051171** (ECLI:AT:OGH0002:1975:RS0051171, zum früheren § 9 BRG): Nichtigkeit nur, wenn die elementarsten Grundsätze
  einer Wahl außer Acht gelassen wurden. **RS0051176** (ECLI:AT:OGH0002:1995:RS0051176): »Eine nichtige Betriebsratswahl ist nur in ganz besonderen Ausnahmefällen anzunehmen«
* **OGH RS0051144** (ECLI:AT:OGH0002:1972:RS0051144): Vorsicht, mehrere Anfechtungsgründe zu einer Nichtigkeit zusammenzuzählen.
* **OGH RS0051022** (ECLI:AT:OGH0002:1983:RS0051022): »Nur solche Verfahrensmängel bei der Betriebsratswahl, welche die absolute Nichtigkeit der Wahl zur Folge haben können jederzeit, vor jeder Behörde und in jedem Verfahren geltend gemacht werden.«
* **OGH RS0051088** (ECLI:AT:OGH0002:1990:RS0051088) und **RS0051164** (ECLI:AT:OGH0002:1990:RS0051164): Zu vorzeitig
  abgehaltenen Wahlen: in der Regel anfechtbar, bei Eingriff in die Funktionsperiode eines amtierenden Betriebsrats kann
  Nichtigkeit geboten sein. Beide ergingen zur früheren vierjährigen Tätigkeitsdauer.
* **OGH RS0105965** (ECLI:AT:OGH0002:1996:RS0105965): Wird trotz eines handlungsfähigen Betriebsrats neu gewählt, ist die Wahl
  absolut nichtig (zu einem Anfechtungsfall).
* **OGH RS0109522** (ECLI:AT:OGH0002:1998:RS0109522): Eine Umreihung gewählter Mitglieder verstößt gegen zwingendes Recht; siehe
  `ArbVG.Fortdauer62b`.
* **OGH RS0124268** (ECLI:AT:OGH0002:2008:RS0124268): »Der Betriebsrat, der sich während des Anfechtungsverfahrens durch Rücktritt selbst auflöst, verliert die Parteifähigkeit.«
* **OGH RS0114812** (ECLI:AT:OGH0002:2001:RS0114812): Auch bei Nichtigkeitsanfechtung ist der alte Betriebsrat passiv
  legitimiert.
* **OGH RS0108752** (ECLI:AT:OGH0002:1997:RS0108752): § 62a stellt auf den Beginn des Verfahrens ab: Die Partei- und
  Prozessfähigkeit muss am Anfang bestanden haben.
* **OGH RS0050988** (ECLI:AT:OGH0002:1989:RS0050988): Zur sofortigen Vollstreckbarkeit; hier nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Stimmzettel ohne Beschluss (§ 59 Abs 1 Satz 2):** Der Satz nennt die Eignung, das Ergebnis zu beeinflussen, nicht noch
  einmal. Das Modell rechnet ihn als eigenen Grund ohne diese Voraussetzung (`arbvg_stimmzettel_ohne_beschluss`).
* **Frühjahr 2020:** § 170 Abs 2 ArbVG hemmt nur die Fristen der §§ 105 Abs 4 und 107. Ob § 2 des 1. COVID-19-JuBG
  (Klagefristen) die Monatsfrist des § 59 gehemmt hat, rechnet das Modell nicht; es gibt für diesen Zeitraum keinen Endtag an.

## Befunde

* **Nur der Betriebsinhaber hat bei Verfahrensfehlern kein Recht (`arbvg_berechtigte_faelle`):** Er kann anfechten, wenn die Wahl
  nicht durchzuführen gewesen wäre (Abs 2), nicht wegen Verfahrensfehlern (Abs 1).
* **Nichtigkeit hat keine Frist (`arbvg_nichtigkeit_jederzeit`).**

## Annahmen

* Die Monatsfrist beginnt am Tag der Mitteilung des Wahlergebnisses und läuft nach § 169 ArbVG mit §§ 32, 33 AVG. Der Tag, an
  dem die Klage beim Gericht ankommt, ist die Eingabe; ein Postlauf ist nicht gerechnet.
* ‚Wesentlich‘, die Eignung zur Beeinflussung und die Nichtigkeit (elementare Grundsätze) sind Wertungen.

## Nicht modelliert

* Fortführung der Geschäfte nach Ungültigerklärung (§ 61 Abs 2 bis 3): Teil der Tätigkeitsdauer, hier nur erwähnt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 60, 62a ArbVG, OGH RS0113481, RS0133766, RS0124268 | `arbvg_berechtigte_faelle`, `arbvg_anfechtungsfrist_beispiele`, `arbvg_nichtigkeit_jederzeit`, `arbvg_parteifaehigkeit_faelle`

namespace AustrianLawLean.ArbVG.Wahlanfechtung59

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Absatz des § 59. -/
inductive Weg where
  /-- Verfahrensfehler (Abs 1). -/
  | fehler
  /-- Wahl nicht durchzuführen (Abs 2). -/
  | nichtDurchzufuehren
  deriving DecidableEq, Repr

/-- Wer klagt. -/
inductive Anfechter where
  | wahlberechtigter
  | wahlwerbendeGruppe
  | betriebsinhaber
  | entlassenerArbeitnehmer
  deriving DecidableEq, Repr

/-- **Anfechtungsberechtigt (§ 59 Abs 1 und 2):** einzelne Wahlberechtigte und jede wahlwerbende Gruppe in beiden Fällen, der
Betriebsinhaber nur nach Abs 2; wer entlassen ist, nicht (RS0133766, auch bei angefochtener Entlassung).
@key p59/abs2 -/
def arbvgBerechtigt (w : Weg) (a : Anfechter) : Bool :=
  match a with
  | .wahlberechtigter | .wahlwerbendeGruppe => true
  | .betriebsinhaber => w == .nichtDurchzufuehren
  | .entlassenerArbeitnehmer => false

/-- **Stimmzettel ohne Beschluss (§ 59 Abs 1 Satz 2 und 3):** kein einheitlicher Stimmzettel aufgelegt, obwohl der Wahlvorstand dies
nicht nach § 56 Abs 4 beschlossen hat. Andere Stimmzettel neben dem aufgelegten sind kein Grund.
@key p59/abs1/satz3 -/
def arbvgStimmzettelFehler (aufgelegt beschlussKeiner _andereVerwendet : Bool) : Bool :=
  !aufgelegt && !beschlussKeiner

/-- **Anfechtungsgrund nach Abs 1:** wesentliche Verletzung und Eignung, das Ergebnis zu beeinflussen, oder der Fehler beim
Stimmzettel.
@key p59/abs1/satz1
@key p59/abs1/satz2 -/
def arbvgGrundAbs1 (wesentlichVerletzt beeinflussbar : Wertung) (stimmzettelFehler : Bool) : Wertung :=
  oder (ofBool stimmzettelFehler) (und wesentlichVerletzt beeinflussbar)

/-- Ausgang der Fristprüfung. -/
inductive Frist where
  | bis (ende : Datum)
  /-- Frühjahr 2020: nicht gerechnet. -/
  | fruehjahr2020
  deriving DecidableEq, Repr

/-- **Monatsfrist (§ 59 Abs 1 und 2 mit § 169):** ein Monat ab dem Tag der Mitteilung; für Mitteilungen, deren Frist in den Zeitraum
22. März bis 30. April 2020 reicht, kein Endtag (siehe Spannungen). -/
def arbvgAnfechtungsEnde (k : Kalender) (mitteilung : Datum) : Frist :=
  let ende := Datum.ofTag (fristEndeMonate k mitteilung 1)
  if (⟨2020, 3, 22⟩ : Datum).le ende && mitteilung.le ⟨2020, 4, 30⟩ then .fruehjahr2020 else .bis ende

/-- **Anfechtung Erfolg möglich:** berechtigt, Grund gegeben, rechtzeitig. Die Gerichtsentscheidung selbst ist nicht vorweggenommen. -/
def arbvgAnfechtbar (w : Weg) (a : Anfechter) (grund : Wertung) (rechtzeitig : Wertung) : Wertung :=
  und (ofBool (arbvgBerechtigt w a)) (und grund rechtzeitig)

/-- Rechtzeitig: bis einschließlich des Endtags. -/
def arbvgRechtzeitig (f : Frist) (eingelangt : Datum) : Wertung :=
  match f with
  | .bis e => ofBool (eingelangt.le e)
  | .fruehjahr2020 => .offen

/-- **Nichtigkeit (§ 60 Satz 1):** Klage auf Feststellung bei rechtlichem Interesse; der Tag spielt keine Rolle (jederzeit).
@key p60/t1/satz1 -/
def arbvgNichtigkeitsklage (rechtlichesInteresse : Wertung) (_tag : Datum) : Wertung := rechtlichesInteresse

/-- Ende der Tätigkeitsdauer, die § 62a betrifft. -/
inductive Endgrund where
  /-- Ablauf (§ 61), dauernde Einstellung (§ 62 Z 1), dauernde Funktionsunfähigkeit (§ 62 Z 2). -/
  | ablaufEinstellungFunktionsunfaehig
  /-- Gericht erklärt die Wahl ungültig (§ 62 Z 5). -/
  | ungueltigErklaert
  /-- Rücktritt (§ 62 Z 4, RS0124268). -/
  | ruecktritt
  /-- Ein anderer Grund, den § 62a nicht nennt. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- **Partei- und Prozessfähigkeit nach Ende der Tätigkeitsdauer (§ 62a):** bis zum Abschluss des Verfahrens (auch eines
außerordentlichen Rechtsmittels), höchstens bis zur Konstituierung eines neuen Betriebsrats; bei der Anfechtung nach § 62 Z 5 ohne
diese Grenze. Nach einem Rücktritt verliert der Betriebsrat sie (RS0124268); andere Gründe sind nicht geregelt (`none`).
@key p62a/t1/satz1
@key p62a/t1/satz2
@key p62a/t1/satz3 -/
def arbvgParteifaehig (g : Endgrund) (verfahrenIstDasAnfechtungsverfahren betriebsratIstPartei abgeschlossen ausserordentlichOffen
    neuerKonstituiert : Bool) : Option Bool :=
  let offen := betriebsratIstPartei && (!abgeschlossen || ausserordentlichOffen)
  match g with
  | .ablaufEinstellungFunktionsunfaehig => some (offen && !neuerKonstituiert)
  | .ungueltigErklaert =>
    if verfahrenIstDasAnfechtungsverfahren then some offen else none
  | .ruecktritt => some false
  | .andererGrund => none

/-! ## Nicht gerechnet

@nicht-modelliert p60/t1/satz2: Bindungswirkung des Urteils, prozessrechtliche Wirkung ohne Rechenregel
-/

/-! ## Grenzfälle -/

theorem arbvg_berechtigte_faelle :
    arbvgBerechtigt .fehler .wahlberechtigter = true ∧ arbvgBerechtigt .fehler .wahlwerbendeGruppe = true ∧
    arbvgBerechtigt .fehler .betriebsinhaber = false ∧ arbvgBerechtigt .nichtDurchzufuehren .betriebsinhaber = true ∧
    arbvgBerechtigt .nichtDurchzufuehren .wahlberechtigter = true ∧
    arbvgBerechtigt .nichtDurchzufuehren .entlassenerArbeitnehmer = false := by decide

/-- Andere Stimmzettel neben dem aufgelegten ändern nichts. -/
theorem arbvg_andere_stimmzettel_unerheblich (a b : Bool) :
    arbvgStimmzettelFehler a b true = arbvgStimmzettelFehler a b false := by
  cases a <;> cases b <;> rfl

theorem arbvg_stimmzettel_ohne_beschluss :
    arbvgStimmzettelFehler false false false = true ∧ arbvgStimmzettelFehler false true false = false ∧
    arbvgStimmzettelFehler true false false = false ∧
    arbvgGrundAbs1 .nein .nein true = .ja ∧ arbvgGrundAbs1 .ja .nein false = .nein ∧ arbvgGrundAbs1 .ja .offen false = .offen ∧
    arbvgGrundAbs1 .ja .ja false = .ja := by decide

/-- Der Monat endet am entsprechenden Tag, bei fehlendem Tag am Monatsletzten, und an freien Tagen erst am nächsten Werktag. -/
theorem arbvg_anfechtungsfrist_beispiele :
    arbvgAnfechtungsEnde kalender2026 ⟨2026, 2, 6⟩ = .bis ⟨2026, 3, 6⟩ ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2026, 1, 31⟩ = .bis ⟨2026, 3, 2⟩ ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2026, 2, 1⟩ = .bis ⟨2026, 3, 2⟩ ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2026, 11, 25⟩ = .bis ⟨2026, 12, 28⟩ := by decide +kernel

theorem arbvg_anfechtungsfrist_2020 :
    arbvgAnfechtungsEnde kalender2026 ⟨2020, 3, 10⟩ = .fruehjahr2020 ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2020, 4, 30⟩ = .fruehjahr2020 ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2020, 2, 3⟩ = .bis ⟨2020, 3, 3⟩ := by decide +kernel

theorem arbvg_rechtzeitig_grenzen :
    arbvgRechtzeitig (.bis ⟨2026, 3, 6⟩) ⟨2026, 3, 6⟩ = .ja ∧ arbvgRechtzeitig (.bis ⟨2026, 3, 6⟩) ⟨2026, 3, 7⟩ = .nein ∧
    arbvgRechtzeitig .fruehjahr2020 ⟨2020, 5, 1⟩ = .offen := by decide

theorem arbvg_anfechtbar_faelle :
    arbvgAnfechtbar .fehler .wahlwerbendeGruppe .ja .ja = .ja ∧ arbvgAnfechtbar .fehler .betriebsinhaber .ja .ja = .nein ∧
    arbvgAnfechtbar .fehler .wahlberechtigter .ja .nein = .nein ∧ arbvgAnfechtbar .fehler .wahlberechtigter .offen .ja = .offen := by
  decide

/-- Die Nichtigkeitsklage hängt nicht vom Tag ab. -/
theorem arbvg_nichtigkeit_jederzeit (i : Wertung) (a b : Datum) : arbvgNichtigkeitsklage i a = arbvgNichtigkeitsklage i b := rfl

/-- Erklärt das Gericht die Wahl für ungültig, endet die Tätigkeitsdauer (§ 62 Z 5). -/
theorem arbvg_ungueltig_beendet :
    AustrianLawLean.ArbVG.Wahlrecht.endetVorzeitig
      { AustrianLawLean.ArbVG.Wahlrecht.keinGrund with wahlFuerUngueltig := .ja } = .ja := by decide

theorem arbvg_parteifaehigkeit_faelle :
    arbvgParteifaehig .ablaufEinstellungFunktionsunfaehig false true false false false = some true ∧
    arbvgParteifaehig .ablaufEinstellungFunktionsunfaehig false true true true false = some true ∧
    arbvgParteifaehig .ablaufEinstellungFunktionsunfaehig false true true false false = some false ∧
    arbvgParteifaehig .ablaufEinstellungFunktionsunfaehig false true false false true = some false ∧
    arbvgParteifaehig .ablaufEinstellungFunktionsunfaehig false false false false false = some false ∧
    arbvgParteifaehig .ungueltigErklaert true true false false true = some true ∧
    arbvgParteifaehig .ungueltigErklaert false true false false false = none ∧
    arbvgParteifaehig .ruecktritt true true false false false = some false ∧
    arbvgParteifaehig .andererGrund true true false false false = none := by decide

/-- Grenze des Frühjahrs 2020: Mitteilung bis 30. April 2020 ohne Endtag, ab 1. Mai wieder mit. -/
theorem arbvg_anfechtung_fruehjahr_rand :
    arbvgAnfechtungsEnde kalender2026 ⟨2020, 4, 30⟩ = .fruehjahr2020 ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2020, 5, 1⟩ ≠ .fruehjahr2020 ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2020, 2, 20⟩ ≠ .fruehjahr2020 ∧
    arbvgAnfechtungsEnde kalender2026 ⟨2021, 4, 1⟩ ≠ .fruehjahr2020 := by decide +kernel

end AustrianLawLean.ArbVG.Wahlanfechtung59
