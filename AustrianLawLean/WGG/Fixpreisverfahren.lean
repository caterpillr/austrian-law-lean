import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WGG.Eigentum
import AustrianLawLean.WGG.UebergangStichtage

/-!
# Fixpreis, gerichtliche Festsetzung und Erklärung (§§ 15d und 15e WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 15d (`NOR40026145`), § 15e
(`NOR40216879`).

Zitate:
* **§ 15d WGG:**
  * § 15d Abs 1: „Für die nachträgliche Übertragung von Wohnungen oder Geschäftsräumen in das Wohnungseigentum kann unter Bedachtnahme auf die Grundsätze des § 23, insbesondere dessen Abs. 4c, ein Fixpreis vereinbart werden.“
  * § 15d Abs 2: „Werden gegen die Höhe des angebotenen (vereinbarten) Fixpreises binnen sechs Monaten nach schriftlichem Angebot einer Fixpreisvereinbarung (durch die Bauvereinigung) Einwendungen im Sinne des § 18 Abs. 3a erhoben und in einem Verfahren gemäß § 22 Abs. 1 Z 6a die offenkundige Unangemessenheit festgestellt, hat das Gericht den Preis unter Bedachtnahme auf die Grundsätze des § 23 auf der Grundlage des Verkehrswertes unter Berücksichtigung aller wertbildenden Umstände im Zeitpunkt des Antrages (§ 15e) festzusetzen.“
  * § 15d Abs 3: „Der nach Abs. 2 vom Gericht festgesetzte Preis tritt an die Stelle des angebotenen (vereinbarten) Fixpreises.“
* **§ 15e WGG (Auszug):**
  * § 15e Abs 2: „Legt die Bauvereinigung kein fristgerechtes Angebot gemäß Abs. 1, hat das Gericht über Antrag des Mieters oder sonstigen Nutzungsberechtigten den Preis unter sinngemäßer Anwendung des § 15d Abs. 2 und 3 festzusetzen, sofern die Bauvereinigung auch über Aufforderung des Gerichtes binnen eines weiteren Monats kein Angebot gelegt hat.“
  * § 15e Abs 3 Satz 1: „Erklärt der Mieter oder sonstige Nutzungsberechtigte binnen sechs Monaten schriftlich entweder“
  * § 15e Abs 3 lit a: „das Angebot der Bauvereinigung anzunehmen oder“
  * § 15e Abs 3 lit b: „den Miet- oder sonstigen Nutzungsgegenstand zu dem vom Gericht festgesetzten Preis erwerben zu wollen, sowie alle Verpflichtungen (einschließlich aller Finanzierungsübernahmen) gemäß § 15b Abs. 1 lit. d zu übernehmen, wird er mit Erfüllung seiner Zahlungsverpflichtungen gegenüber der Bauvereinigung Wohnungseigentumsbewerber gemäß § 2 Abs. 6 Wohnungseigentumsgesetz 2002, BGBl. I Nr. 70/2002.“
  * § 15e Abs 3a: „Im Falle der rechtzeitigen Erhebung von Einwendungen gegen den Fixpreis nach § 15d Abs. 2 enden die Fristen nach Abs. 3 frühestens drei Monate nach rechtskräftiger Entscheidung über die Einwendungen.“
  * § 15e Abs 4: „§ 37 Abs. 1 Wohnungseigentumsgesetz 2002, BGBl. I Nr. 70/2002, ist nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „WGG §15d“ (2 Treffer, beide gelesen), „WGG §15e“ (0 Treffer):
* **OGH RS0124635** (`ECLI:AT:OGH0002:2009:RS0124635`): »Nach dem eindeutigen Gesetzeswortlaut des § 18 Abs 3b WGG idF WRN 2002 liegt die „offenkundige Unangemessenheit" des Fixpreises in jedem Fall der Preisermittlung im Übersteigen des ortsüblichen Preises für gleichwertige freifinanzierte Objekte« (die Feststellung ist Eingabe; der Vergleich steht in `WGG.EndabrechnungEinwendungen`).
* **OGH RS0131042** (`ECLI:AT:OGH0002:2016:RS0131042`): »Die vom Mieter oder sonstigen Nutzungsberechtigten auf seine Kosten durchgeführten werterhöhenden Investitionen sind vielmehr (nur) insofern relevant und zu bewerten, als sie nach den Vorgaben des § 20 Abs 5 WGG kaufpreismindernd zu berücksichtigen sind.« (Höhe nicht gerechnet).

VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne Entscheidung im Gelesenen:**
* Abs 3a verlängert die Fristen auf frühestens drei Monate nach der Rechtskraft; solange die Entscheidung nicht rechtskräftig ist, steht kein Ende fest.

## Befunde

* **Der gerichtliche Preis verlangt Einwendungen und die festgestellte offenkundige Unangemessenheit (`preis_faelle`).**
* **Ohne Angebot entscheidet das Gericht erst nach Aufforderung und einem weiteren Monat (`abs2_faelle`).**
* **Bei einem Antrag nach Abs 21b gilt § 15d nicht (`altantrag_ohne_preisfestsetzung`):** Die alten Preisbestimmungen sind nicht gerechnet.

**Annahmen:** (1) Die Zustellung des schriftlichen Angebots ist Beginn der sechs Monate des § 15d Abs 2 (`WGG.Eigentum.einwendungRechtzeitig`);
die Geltendmachung steht in § 18 Abs 3a Z 2 (`NOR40177543`): „des § 15d binnen sechs Monaten nach schriftlichem Angebot gemäß § 15e Abs. 1
gerichtlich geltend gemacht werden“. COVID-Sonderrecht zur Hemmung von Gerichtsfristen (22. März bis 30. April 2020) ist nicht gerechnet. (2) Die schriftliche Form der Erklärung ist Eingabe.

## Nicht modelliert

* @nicht-modelliert p15d/abs1: Ermächtigung, einen Fixpreis zu vereinbaren (‚kann‘); die Bedachtnahme auf § 23 ist eine Wertung, das Preisband nach § 23 Abs 4b und 4c rechnet `WGG.GrundsaetzeFixpreisband`.

## Mutationstest

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 22 gültig, 22 getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15d, 15e WGG, OGH RS0124635, RS0131042 | `preis_faelle`, `abs2_faelle`, `altantrag_ohne_preisfestsetzung`, `fristende3a_faelle`

namespace AustrianLawLean.WGG.Fixpreisverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.AnwendungSchlussbestimmung (Massgabe)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- § 15d Abs 2 mit § 39 Abs 21b: Hat das Gericht den Preis festzusetzen? Einwendungen binnen sechs Monaten nach dem schriftlichen
    Angebot (`WGG.Eigentum.einwendungRechtzeitig` mit dem Tag der gerichtlichen Geltendmachung) und festgestellte offenkundige Unangemessenheit; nicht, wenn die alten Preisbestimmungen an die Stelle des § 15d
    treten.

    @key p15d/abs2 -/
def gerichtHatFestzusetzen (antragAlt : Option Datum) (angebot einwendung : Datum) (offenkundigUnangemessen : Wertung) : Wertung :=
  let nach15d := Wertung.und (WGG.Eigentum.einwendungRechtzeitig angebot einwendung) offenkundigUnangemessen
  match WGG.UebergangStichtage.preisregel21b antragAlt with
  | .bisherig => .nein
  | .offen => if nach15d = .nein then .nein else .offen
  | _ => nach15d

/-- § 15d Abs 3: Der maßgebliche Preis: der gerichtliche, wenn er festzusetzen ist, sonst der angebotene; unklar (`none`), solange
    das offen ist.

    @key p15d/abs3 -/
def massgeblicherPreis (festzusetzen : Wertung) (angebotenCent gerichtlichCent : Nat) : Option Nat :=
  match festzusetzen with
  | .ja => some gerichtlichCent
  | .nein => some angebotenCent
  | .offen => none

/-- § 15e Abs 2: Hat das Gericht auf Antrag den Preis festzusetzen, weil kein Angebot kam? Nur wenn die Bauvereinigung kein
    fristgerechtes Angebot gelegt hat, das Gericht sie aufgefordert hat und auch binnen eines weiteren Monats keines kam.

    @key p15e/abs2 -/
def gerichtOhneAngebot (antragDesNutzers fristgerechtesAngebot aufforderungDesGerichts angebotImWeiterenMonat : Bool) : Wertung :=
  Wertung.ofBool (antragDesNutzers && !fristgerechtesAngebot && aufforderungDesGerichts && !angebotImWeiterenMonat)

/-- Worauf sich die Erklärung nach § 15e Abs 3 richtet. -/
inductive Erklaerung3 where
  /-- lit a: Annahme des Angebots der Bauvereinigung. -/
  | angebotAnnehmen
  /-- lit b: Erwerb zum gerichtlich festgesetzten Preis. -/
  | zumGerichtlichenPreis
  deriving DecidableEq, Repr

/-- § 15e Abs 3a: Das Ende der Fristen nach Abs 3: ohne rechtzeitige Einwendungen das reguläre Ende, sonst frühestens drei
    Monate nach der rechtskräftigen Entscheidung (`none`: noch nicht rechtskräftig).

    @key p15e/abs3a -/
def fristEnde3a (regulaeresEnde : Datum) (einwendungRechtzeitig : Bool) (rechtskraft : Option Datum) : Option Datum :=
  if einwendungRechtzeitig then
    rechtskraft.map (fun r =>
      let spaeter := Datum.plusMonate r 3
      if Datum.lt regulaeresEnde spaeter then spaeter else regulaeresEnde)
  else some regulaeresEnde

/-- § 15e Abs 3: Ist die Erklärung wirksam? Schriftlich, mit Übernahme aller Verpflichtungen nach § 15b Abs 1 lit d, beim Erwerb
    zum gerichtlichen Preis nach dessen Festsetzung, und rechtzeitig: bis zum Fristende aus `fristEnde3a` (ein freier letzter Tag
    rückt nach § 903 Satz 3 ABGB, `Regel.zivilrecht`), sodass beide Funktionen nie auseinanderlaufen. Steht wegen fehlender
    Rechtskraft kein Ende fest, ist eine Erklärung bis zum regulären Ende rechtzeitig (Abs 3a verlängert nur), eine spätere offen.
    `regulaeresEnde`: das Ende der sechs Monate, Eingabe.

    @key p15e/abs3/satz1 p15e/abs3/lita p15e/abs3/litb -/
def erklaerungWirksam (inhalt : Erklaerung3) (erklaertAm regulaeresEnde : Datum) (einwendungRechtzeitig : Bool)
    (rechtskraft : Option Datum) (schriftlich uebernahme gerichtlicherPreisFestgesetzt : Bool) : Wertung :=
  if schriftlich && uebernahme && (inhalt == .angebotAnnehmen || gerichtlicherPreisFestgesetzt) then
    match fristEnde3a regulaeresEnde einwendungRechtzeitig rechtskraft with
    | some e => (Regel.zivilrecht.ende (argKalender .offen) e.toTag).rechtzeitig erklaertAm.toTag
    | none => if Datum.le erklaertAm regulaeresEnde then .ja else .offen
  else .nein

/-- § 15e Abs 3 letzter Teil: Wird der Erklärende Wohnungseigentumsbewerber? Mit Erfüllung der Zahlungsverpflichtungen.

    @key p15e/abs3/litb -/
def wohnungseigentumsbewerber (erklaerung : Wertung) (zahlungErfuellt : Bool) : Wertung :=
  Wertung.und erklaerung (Wertung.ofBool zahlungErfuellt)

/-- § 15e Abs 4: § 37 Abs 1 WEG 2002 ist nicht anzuwenden, wenn die Übertragung nach § 15e erfolgt.

    @key p15e/abs4 -/
def weg37Abs1Anwendbar (uebertragungNach15e : Bool) : Wertung := if uebertragungNach15e then .nein else .offen

/-! ## Sätze -/

/-- § 15d Abs 2 und 3: sechs Monate, Feststellung, gerichtlicher Preis. Angebot am 10. 3. 2027: letzter Tag 10. 9. (Freitag);
    Angebot am 11. 3.: der 11. 9. ist ein Samstag, die Einwendung bis 13. 9. ist rechtzeitig. -/
theorem preis_faelle :
    gerichtHatFestzusetzen none ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ .ja = .ja ∧
    gerichtHatFestzusetzen none ⟨2027, 3, 10⟩ ⟨2027, 9, 11⟩ .ja = .nein ∧
    gerichtHatFestzusetzen none ⟨2027, 3, 11⟩ ⟨2027, 9, 13⟩ .ja = .ja ∧
    gerichtHatFestzusetzen none ⟨2027, 3, 11⟩ ⟨2027, 9, 14⟩ .ja = .nein ∧
    gerichtHatFestzusetzen none ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ .nein = .nein ∧
    gerichtHatFestzusetzen none ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ .offen = .offen ∧
    gerichtHatFestzusetzen (some ⟨2002, 7, 2⟩) ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ .ja = .ja ∧
    gerichtHatFestzusetzen (some ⟨2002, 7, 1⟩) ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ .ja = .offen ∧
    gerichtHatFestzusetzen (some ⟨2002, 7, 1⟩) ⟨2027, 3, 10⟩ ⟨2027, 9, 11⟩ .ja = .nein ∧ massgeblicherPreis .ja 100 80 = some 80 ∧
    massgeblicherPreis .nein 100 80 = some 100 ∧ massgeblicherPreis .offen 100 80 = none := by decide +kernel

/-- § 39 Abs 21b: Wer auf Einladung bis 30. Juni 2002 nach der Fassung 2001 beantragt hat, ist von § 15d ausgenommen. -/
theorem altantrag_ohne_preisfestsetzung :
    gerichtHatFestzusetzen (some ⟨2002, 6, 30⟩) ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ .ja = .nein := by decide +kernel

/-- § 15e Abs 2: Jede Voraussetzung ist nötig. -/
theorem abs2_faelle :
    gerichtOhneAngebot true false true false = .ja ∧ gerichtOhneAngebot false false true false = .nein ∧
    gerichtOhneAngebot true true true false = .nein ∧ gerichtOhneAngebot true false false false = .nein ∧
    gerichtOhneAngebot true false true true = .nein := by decide

/-- § 15e Abs 3 und 3a: Frist (der 31. Mai 2026 ist ein Sonntag), Schriftform, Übernahme; lit b braucht den festgesetzten Preis;
    mit Einwendungen läuft die Frist bis drei Monate nach der Rechtskraft. -/
theorem abs3_faelle :
    erklaerungWirksam .angebotAnnehmen ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ false none true true false = .ja ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 6, 2⟩ ⟨2026, 5, 31⟩ false none true true false = .nein ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 4, 7⟩ ⟨2026, 4, 3⟩ false none true true false = .offen ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ false none false true false = .nein ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ false none true false false = .nein ∧
    erklaerungWirksam .zumGerichtlichenPreis ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ false none true true false = .nein ∧
    erklaerungWirksam .zumGerichtlichenPreis ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ false none true true true = .ja ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 8, 3⟩ ⟨2026, 6, 1⟩ true (some ⟨2026, 5, 4⟩) true true false = .ja ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 8, 5⟩ ⟨2026, 6, 1⟩ true (some ⟨2026, 5, 4⟩) true true false = .nein ∧
    erklaerungWirksam .angebotAnnehmen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ true none true true false = .ja ∧
    erklaerungWirksam .angebotAnnehmen ⟨2027, 1, 4⟩ ⟨2026, 6, 1⟩ true none true true false = .offen ∧
    wohnungseigentumsbewerber .ja true = .ja ∧ wohnungseigentumsbewerber .ja false = .nein ∧
    wohnungseigentumsbewerber .nein true = .nein := by decide +kernel

/-- § 15e Abs 3a: mit Einwendungen frühestens drei Monate nach Rechtskraft; ein späteres reguläres Ende bleibt. -/
theorem fristende3a_faelle :
    fristEnde3a ⟨2026, 6, 1⟩ false none = some ⟨2026, 6, 1⟩ ∧ fristEnde3a ⟨2026, 6, 1⟩ true none = none ∧
    fristEnde3a ⟨2026, 6, 1⟩ true (some ⟨2026, 5, 1⟩) = some ⟨2026, 8, 1⟩ ∧
    fristEnde3a ⟨2026, 6, 1⟩ true (some ⟨2026, 1, 1⟩) = some ⟨2026, 6, 1⟩ ∧ weg37Abs1Anwendbar true = .nein ∧
    weg37Abs1Anwendbar false = .offen := by decide +kernel

end AustrianLawLean.WGG.Fixpreisverfahren
