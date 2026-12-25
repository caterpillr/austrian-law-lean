import AustrianLawLean.UGB.Unternehmer
import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.BAO.AufzeichnungenUndKasse

/-!
# Unternehmensgesetzbuch — Unternehmensbezogene Geschäfte (§§ 343, 344) und Aufbewahrung der Unterlagen (§ 212)

Das Vierte Buch gilt für Geschäfte von Unternehmern, die zum Betrieb gehören. Was Gründungsschritte sind und was gilt, wenn man
zweifelt, sagt das Gesetz eigens. § 212 verlangt, Bücher, Briefe und Belege sieben Jahre aufzuheben; die Frist beginnt erst mit dem
Ende eines Kalenderjahrs.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Unternehmensgesetzbuch (UGB, Gesetzesnummer `10001702`): § 343
(`NOR40069956`), § 344 (`NOR40069957`), beide seit 1. Jänner 2007, § 212 (`NOR40167603`) (seit 20. Juli 2015). Für §§ 343 und 344
wird kein Stichtag geprüft.

Zitate:
* **§ 343 Abs 1 UGB:** „Das Vierte Buch ist auf Unternehmer im Sinn der §§ 1 bis 3 sowie auf juristische Personen des öffentlichen Rechts anzuwenden.“
* **§ 343 Abs 3 UGB:** „Geschäfte, die eine natürliche Person vor Aufnahme des Betriebes ihres Unternehmens zur Schaffung der Voraussetzungen dafür tätigt, gelten noch nicht als unternehmensbezogene Geschäfte.“
* **§ 344 UGB:** „Die von einem Unternehmer vorgenommenen Rechtsgeschäfte gelten im Zweifel als zum Betrieb seines Unternehmens gehörig.“
* **§ 212 Abs 1 UGB:** „… sieben Jahre lang geordnet aufzubewahren; darüber hinaus noch solange, als sie für ein anhängiges gerichtliches oder behördliches Verfahren, in dem der Unternehmer Parteistellung hat, von Bedeutung sind.“
* **§ 212 Abs 2 UGB:** „Die Frist läuft vom Schluß des Kalenderjahrs an, für das die letzte Bucheintragung vorgenommen, das Inventar aufgestellt, die Eröffnungsbilanz und der Jahresabschluß festgestellt, der Konzernabschluß aufgestellt oder der Geschäftsbrief empfangen oder abgesendet worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 25. Dezember 2026: ‚UGB § 343‘ 5 Treffer, ‚UGB § 344‘ 5 Treffer, ‚UGB § 212‘ 3 Treffer. Nicht abgefragt:
VwGH zu §§ 343, 344; zu § 212 ein VwGH-Treffer, ohne Bezug zur Aufbewahrung.

* **OGH RS0062319** (`ECLI:AT:OGH0002:1994:RS0062319`): »Die Vermutung des § 344 Abs 1 HGB wird nur dadurch widerlegt, dass nachgewiesen wird, dass das Geschäft nach objektiven Kriterien (Verkehrsauffassung) ein Privatgeschäft war, und dass dieser private Charakter dem Kontrahenten auch erkennbar war.« (Lesart in `gehoertImZweifel`)
* **OGH RS0062274** (`ECLI:AT:OGH0002:1974:RS0062274`): »wobei schon ein mittelbarer Zusammenhang genügt« (Sinn der Eingabe ‚gehört zum Betrieb‘)
* **OGH RS0133361** (`ECLI:AT:OGH0002:2020:RS0133361`): »Der Gesellschaftsvertrag ist demnach dann ein unternehmensbezogenes Rechtsgeschäft, wenn er für zumindest einen Gesellschafter zum Betrieb seines Unternehmens gehört.« (Sonderfall, nicht gerechnet)
* **OGH RS0125670** (`ECLI:AT:OGH0002:2009:RS0125670`): »Der Gesetzgeber wollte mit § 343 UGB bewusst einen Gleichklang mit dem I. Hauptstück des KSchG herstellen.« (`gruendung_wie_kschg`)
* **OGH RS0116220** (`ECLI:AT:OGH0002:2002:RS0116220`): »Auch mehrere Geschäftsjahre zurückliegende Jahresabschlüsse und Konzernabschlüsse sind keineswegs für jeden daran Interessierten hinfällig geworden.« (zur Offenlegung, nicht zur Aufbewahrung)

## Spannungen

### § 344: was die Vermutung widerlegt

**Art:** Ergänzung

**Wortlaut:** § 344 UGB: „Die von einem Unternehmer vorgenommenen Rechtsgeschäfte gelten im Zweifel als zum Betrieb seines Unternehmens gehörig.“ (`NOR40069957`)

**Rechtsprechung:** OGH RS0062319 (zu § 344 HGB) verlangt zur Widerlegung zusätzlich, dass der private Charakter dem Vertragspartner erkennbar war.

**Modell:** beide Lesarten sind Eingabe (`gehoertImZweifel`, `zweifelsregel344`); das Modul entscheidet nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Buchungsbelege.** Abs 2 nennt für den Fristbeginn Bücher, Inventar, Eröffnungsbilanz, Jahres- und Konzernabschluss und
  Geschäftsbriefe, nicht aber die Buchungsbelege; ihr Bezugsjahr ist Eingabe. Die Lageberichte folgen dem Jahresabschluss
  („Jahresabschlüsse samt den Lageberichten“, Abs 1).

## Befunde

* **Das Vierte Buch gilt auch für freie Berufe (`viertes_buch_beispiele`).** § 4 nimmt nur das Erste Buch aus.
* **Gründungsgeschäfte sind noch keine unternehmensbezogenen Geschäfte, wie im KSchG (`gruendung_wie_kschg`).**
* **Die Frist endet nach sieben Jahren zum Jahresende (`fristende212_beispiele`).** Ein Geschäftsbrief aus 2019 ist bis Ende 2026
  aufzuheben; läuft ein Verfahren, länger. Die Verlängerung wegen eines Verfahrens rechnet das Modul zur Aufbewahrung nach BAO und
  UGB.

## Annahmen

* Ob ein Geschäft zum Betrieb gehört, ob Zweifel besteht und wann eine Bilanz festgestellt wurde, sind Eingaben.

## Nicht modelliert

* Die Einzelheiten des Vierten Buchs; die Form der Aufbewahrung (§ 190 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 343, 344, 212 UGB, OGH RS0062319, RS0125670 | `viertes_buch_beispiele`, `gruendung_wie_kschg`, `fristende212_beispiele`

namespace AustrianLawLean.UGB.GeschaefteAufbewahrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BAO.AufzeichnungenUndKasse (Bezug fristjahr status Verfahren Status)

/-! ## §§ 343, 344 -/

/-- § 343 Abs 1: Anwendungsbereich des Vierten Buchs; `unternehmer` sagt, ob §§ 1 bis 3 erfüllt sind (auch bei Ausnahme nach § 4
    Abs 1). @key p343/abs1 -/
def viertesBuch (s : AustrianLawLean.UGB.Unternehmer.Sachverhalt) (juristischePersonOeffentlichenRechts : Bool) : Bool :=
  AustrianLawLean.UGB.Unternehmer.istUnternehmer s || juristischePersonOeffentlichenRechts

/-- Die zwei Lesarten zur Zweifelsregel. -/
inductive Lesart where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 344 im Licht des Abs 2: Gehört ein Geschäft eines Unternehmers zum Betrieb? `betrieblich` ist die festgestellte Zugehörigkeit
    (`offen`: Zweifel); im Zweifel gilt es als zugehörig. Nach RS0062319 bleibt es auch dann zugehörig, wenn der private
    Charakter dem Vertragspartner nicht erkennbar war.
    @key p343/abs2, p344/t1 -/
def gehoertImZweifel (l : Lesart) (betrieblich privatErkennbar : Wertung) : Wertung :=
  match betrieblich with
  | .ja => .ja
  | .offen => .ja
  | .nein =>
    match l with
    | .wortlaut => .nein
    | .rechtsprechung => match privatErkennbar with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen

/-- § 343 Abs 3: Ein Geschäft einer natürlichen Person vor Aufnahme des Betriebes, um die Voraussetzungen zu schaffen, ist noch
    keines des Unternehmens; sonst entscheidet § 344.
    @key p343/abs3 -/
def unternehmensbezogen (l : Lesart) (gruendungsgeschaeftNatuerlichePerson : Bool) (betrieblich privatErkennbar : Wertung) : Wertung :=
  if gruendungsgeschaeftNatuerlichePerson then .nein else gehoertImZweifel l betrieblich privatErkennbar

/-! ## § 212 -/

/-- Die Unterlagen des Abs 1 mit dem Ereignis des Abs 2. -/
inductive Unterlage where
  /-- Bücher: Jahr, für das die letzte Eintragung vorgenommen wurde. -/
  | buch (jahr : Nat)
  /-- Inventar: Jahr der Aufstellung. -/
  | inventar (aufgestellt : Nat)
  /-- Eröffnungsbilanz oder Jahresabschluss: Jahr der Feststellung. -/
  | bilanz (festgestellt : Nat)
  /-- Konzernabschluss: Jahr der Aufstellung. -/
  | konzernabschluss (aufgestellt : Nat)
  /-- Empfangener oder abgesendeter Geschäftsbrief: Jahr. -/
  | geschaeftsbrief (jahr : Nat)
  /-- Buchungsbeleg: Abs 2 nennt kein Ereignis; das Bezugsjahr ist Eingabe, `none`: ungeklärt. -/
  | beleg (bezugsjahr : Option Nat)
  /-- Lagebericht: Jahr der Feststellung des Jahresabschlusses, dem er beiliegt (Abs 1). -/
  | lagebericht (abschlussFestgestellt : Nat)
  deriving DecidableEq, Repr

/-- § 212 Abs 2: die Zuordnung zum Bezug der Aufbewahrungsprüfung.
    @key p212/abs2 -/
def fristbezug : Unterlage → Bezug
  | .buch j => .ugbBuch j
  | .inventar j => .ugbSonstige (some j)
  | .bilanz j => .ugbSonstige (some j)
  | .konzernabschluss j => .ugbSonstige (some j)
  | .geschaeftsbrief j => .ugbBrief j
  | .beleg j => .ugbSonstige j
  | .lagebericht j => .ugbSonstige (some j)

/-- Fassungsbeginn des § 212 in dieser Lesung. -/
def ab212 : Datum := ⟨2015, 7, 20⟩

/-- § 212 Abs 1 und 2: letzter Tag der sieben Jahre (31. Dezember); `none` vor dem 20. Juli 2015 oder ohne benanntes Ereignis. Das
    Fristende verschiebt sich nicht auf einen Werktag, weil der bloße Ablauf der Zeit keine Handlung verlangt.
    @key p212/abs1 -/
def fristende (stichtag : Datum) (u : Unterlage) : Option Datum :=
  if stichtag.toTag < ab212.toTag then none else (fristjahr (fristbezug u)).map (fun j => ⟨j, 12, 31⟩)

/-- **Befund (Anwendung):** Auch freie Berufe und juristische Personen des öffentlichen Rechts. -/
theorem viertes_buch_beispiele :
    viertesBuch { dauerhafteOrganisation := true, freierBeruf := true } false = true ∧
    viertesBuch {} false = false ∧ viertesBuch {} true = true := by
  decide

/-- **Befund (Zweifel):** Im Zweifel betrieblich; die Lesarten trennen sich beim nicht erkennbaren Privatcharakter. -/
theorem zweifelsregel344 :
    gehoertImZweifel .wortlaut .offen .offen = .ja ∧ gehoertImZweifel .rechtsprechung .offen .ja = .ja ∧
    gehoertImZweifel .wortlaut .nein .nein = .nein ∧ gehoertImZweifel .rechtsprechung .nein .nein = .ja ∧
    gehoertImZweifel .rechtsprechung .nein .ja = .nein ∧ gehoertImZweifel .rechtsprechung .nein .offen = .offen ∧
    gehoertImZweifel .wortlaut .ja .ja = .ja := by
  decide

/-- **Befund (Gründung):** Das Gründungsgeschäft ist weder unternehmensbezogen noch Unternehmergeschäft nach dem KSchG. -/
theorem gruendung_wie_kschg (l : Lesart) (w e : Wertung) :
    unternehmensbezogen l true w e = .nein ∧
    unternehmensbezogen .rechtsprechung false .nein .ja = .nein ∧
    AustrianLawLean.KSchG.Geltungsbereich.istUnternehmer
      { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true, gruendungsgeschaeft := true } = false := by
  exact ⟨rfl, by decide, by decide⟩

/-- **Befund (Fristende):** Sieben Jahre zum Jahresende; Belege ohne geklärtes Bezugsjahr bleiben offen. -/
theorem fristende212_beispiele :
    fristende ⟨2026, 12, 25⟩ (.geschaeftsbrief 2019) = some ⟨2026, 12, 31⟩ ∧
    fristende ⟨2026, 12, 25⟩ (.buch 2026) = some ⟨2033, 12, 31⟩ ∧
    fristende ⟨2026, 12, 25⟩ (.bilanz 2020) = some ⟨2027, 12, 31⟩ ∧
    fristende ⟨2026, 12, 25⟩ (.inventar 2018) = some ⟨2025, 12, 31⟩ ∧
    fristende ⟨2026, 12, 25⟩ (.konzernabschluss 2019) = some ⟨2026, 12, 31⟩ ∧
    fristende ⟨2026, 12, 25⟩ (.beleg none) = none ∧
    fristende ⟨2026, 12, 25⟩ (.beleg (some 2019)) = some ⟨2026, 12, 31⟩ ∧
    fristende ⟨2026, 12, 25⟩ (.lagebericht 2020) = some ⟨2027, 12, 31⟩ ∧
    fristende ⟨2015, 7, 19⟩ (.buch 2014) = none ∧ fristende ⟨2015, 7, 20⟩ (.buch 2014) = some ⟨2021, 12, 31⟩ := by
  decide

/-- **Befund (Verfahren):** Nach Ablauf bleibt aufzubewahren, solange ein Verfahren mit Parteistellung läuft. -/
theorem verfahren_haelt_laenger :
    status [fristbezug (.geschaeftsbrief 2018)] 2026 ⟨.nein, .nein⟩ = Status.gepruefteFristenAbgelaufen ∧
    status [fristbezug (.geschaeftsbrief 2018)] 2026 ⟨.nein, .ja⟩ = Status.aufbewahren ∧
    status [fristbezug (.geschaeftsbrief 2019)] 2026 ⟨.nein, .nein⟩ = Status.aufbewahren := by
  decide

end AustrianLawLean.UGB.GeschaefteAufbewahrung
