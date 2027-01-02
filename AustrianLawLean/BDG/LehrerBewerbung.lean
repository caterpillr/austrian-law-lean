import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundeslehrpersonen: Anwendungsbereich, Bewerbung um eine Lehrerstelle und Anerkennung der Ausbildung (§§ 201 bis 206, 222 BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 201 (`NOR40159613`), § 202 (`NOR40133743`), § 203 (`NOR40197742`), § 203a (`NOR40265557`),
§ 203b (`NOR40197721`), § 203c (`NOR40274175`), § 203d (`NOR40197722`), § 203e (`NOR12112511`), § 203f (`NOR40125341`),
§ 203h (`NOR40212018`), § 203m (`NOR40197724`), § 204 (`NOR40202209`), § 204a (`NOR40185536`), § 205 (`NOR40185537`),
§ 206 (`NOR40185538`), § 222 (`NOR40274177`).
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979). Die Fassungsliste zum 1. September 2028
nennt für diese Paragrafen dieselben Dokumente; eine Novelle vom Dezember 2026 dazu zeigt sie nicht.
Personenkreis: Lehrpersonen im öffentlich-rechtlichen Dienstverhältnis zum Bund und Bewerberinnen und Bewerber um ihre Stellen
(Bundeslehrpersonen); nicht Vertragslehrpersonen und Landeslehrpersonen, soweit sie nicht selbst als Bewerber genannt sind.
Für Personen außerhalb dieses Kreises gibt keine Funktion eine Antwort.

Zitate:
* **§ 203d Abs 4 BDG:** „Nicht innerhalb der Bewerbungsfrist oder der gemäß § 203e verlängerten Bewerbungsfrist eingereichte Bewerbungsgesuche gelten als nicht eingebracht.“
* **§ 203e BDG:** „In die verlängerte Bewerbungsfrist ist die Zeit der Hauptferien nicht einzurechnen.“
* **§ 203f Abs 2 BDG:** „… wenn er die sonstigen Ernennungserfordernisse erfüllt und das Zeugnis über das Unterrichtspraktikum der für die Aufnahme zuständigen Dienststelle spätestens bis zu dem der Bewerbung folgenden 30. September vorgelegt wird.“
* **§ 204 Abs 6 BDG:** „Der Bescheid ist abweichend von § 73 Abs. 1 AVG spätestens vier Monate nach Vorliegen der vollständigen Unterlagen der oder des Antragstellenden zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §203d" --gericht Vwgh --text` (0 Treffer in den Rechtssätzen; Entscheidungstexte nicht durchsucht).
Zu den übrigen Paragrafen dieses Moduls nicht abgefragt.

## Spannungen

**Reine Wortlautfragen.**
* § 203e verlängert „um einen Monat“ und rechnet die Hauptferien nicht ein; ob die Ferientage einfach angehängt werden, sagt der Text nicht.
  Das Modell hängt die eingegebene Zahl an Ferientagen an.
* § 203f Abs 2 nennt den „der Bewerbung folgenden 30. September“. Für eine Bewerbung am 30. September selbst ist offen, ob das der Tag
  selbst oder der des nächsten Jahres ist; das Modell nimmt den nächsten.
* § 203d Abs 5 sperrt „für drei Jahre ab der Beendigung“. Das Modell zählt den Tag gleicher Benennung noch zur Sperre.

## Annahmen und Lesarten

* Der letzte Tag der Bewerbungsfrist ist Eingabe. Ob er sich an einem freien Tag nach § 33 Abs 2 AVG verschiebt, sagt der Text nicht;
  zwischen dem genannten Tag und dem nächsten Werktag ist das Ergebnis offen.
* § 203a Abs 1: drei Monate vor Beginn des Schuljahres sind gewahrt, wenn der Tag drei Monate nach der Ausschreibung nicht nach dem
  Schulbeginn liegt. Der Schulbeginn ist Eingabe (er richtet sich nach dem Schulzeitgesetz).
* § 204a Abs 2: ob zwingende Gründe des Allgemeininteresses vorliegen, ist Wertung.

## Nicht modelliert

* Das Verfahren der Verwaltungszusammenarbeit (§ 206) und die Strafregisterabfrage (§ 204 Abs 7 und 8).
* Ob Bewerberinnen und Bewerber geeignet sind (§ 203h Abs 2).

Mutationsprüfung (`tools/mutiere.py`): 162 gültige Mutanten, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 201 bis 206 und 222 BDG (Bundeslehrpersonen: Ausschreibung, Bewerbung, Anerkennung der Ausbildung) | `bdg_sperre_drei_jahre`, `bdg_ausschreibung_entfaellt_nur_mit_erfordernissen`, `bdg_bewerbung_verspaetet`

namespace AustrianLawLean.BDG.LehrerBewerbung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Ernennung (Kuendigungsgrund)

/-! ## Anwendungsbereich und Verwendung an der Universität (§§ 201, 202) -/

/-- Paragrafen des 6. Abschnitts, die § 201 Abs 3 für Lehrpersonen an Universitäten ausnimmt. -/
def universitaetsAusnahmen : List Nat := [160, 161, 191, 197, 199]

/-- § 201 Abs 3: Gilt eine Bestimmung des 6. Abschnitts (Nummer ohne Buchstaben) für eine Lehrperson der Verwendungsgruppe L 1, solange sie
    an einer Universität tätig ist (Verwendung nach Abs 2 oder Dienstzuteilung)? `abschnitt6` sagt, ob der Paragraf zum 6. Abschnitt gehört.
    @key p201/abs3/satz1 @key p201/abs3/satz2 -/
def universitaetsrechtGilt (abschnitt6 taetigAnUniversitaet : Bool) (paragraf : Nat) : Bool :=
  abschnitt6 && taetigAnUniversitaet && !(universitaetsAusnahmen.contains paragraf)

example : universitaetsrechtGilt true true 170 = true ∧ universitaetsrechtGilt true true 160 = false ∧ universitaetsrechtGilt true true 161 = false ∧
    universitaetsrechtGilt true true 191 = false ∧ universitaetsrechtGilt true true 197 = false ∧ universitaetsrechtGilt true true 199 = false ∧
    universitaetsrechtGilt true false 170 = false ∧ universitaetsrechtGilt false true 170 = false := by decide

/-- § 201 Abs 2: Die Verwendung einer L-1-Lehrperson auch an einer Universität bedarf ihrer Zustimmung.
    @key p201/abs2/s1 -/
def universitaetsverwendungZulaessig (l1 zustimmung : Bool) : Wertung :=
  if !l1 then .offen else if zustimmung then .ja else .nein

example : universitaetsverwendungZulaessig true true = .ja ∧ universitaetsverwendungZulaessig true false = .nein ∧
    universitaetsverwendungZulaessig false true = .offen := by decide

/-- § 202 Abs 2: Die Befähigung in der Unterrichtssprache ist nachzuweisen, wenn an einer zweisprachigen Schule oder Klasse oder einer mit
    anderer Unterrichtssprache tatsächlich in dieser Sprache unterrichtet wird.
    @key p202/abs2 -/
def sprachnachweisNoetig (andereUnterrichtssprache unterrichtetInDerSprache : Bool) : Bool :=
  andereUnterrichtssprache && unterrichtetInDerSprache

example : sprachnachweisNoetig true true = true ∧ sprachnachweisNoetig true false = false ∧ sprachnachweisNoetig false true = false := by decide

/-! ## Ausschreibung (§§ 203, 203a bis 203c, 203m, 222 Abs 1) -/

/-- Wer die freie Stelle bekommen soll. -/
inductive Besetzung where
  /-- Bundeslehrer oder sonstiger Bundesbeamter (§ 203 Abs 2 Z 1). -/
  | bundesbeamter
  /-- Vertragslehrer des Bundes (Z 2); `verfahren`: Verwendung durch ein gleichartiges Ausschreibungs- und Bewerbungsverfahren erlangt. -/
  | vertragslehrer (verfahren : Bool)
  /-- Sonstiger Vertragsbediensteter des Bundes (Z 3); `verfahren`: durch Verfahren nach dem Ausschreibungsgesetz 1989 oder gleichartig. -/
  | vertragsbediensteter (verfahren : Bool)
  /-- Landeslehrperson (§ 222 Abs 1 Z 2, nur an Praxisschulen der Pädagogischen Hochschule). -/
  | landeslehrperson (verfahren : Bool)
  /-- Andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 203 Abs 2 (mit § 222 Abs 1 Z 2): Ist ein Ausschreibungs- und Bewerbungsverfahren nicht einzuleiten? `leitung`: der Besetzung hat ein
    Verfahren nach den §§ 207 bis 207i voranzugehen (Z 4). `erfordernisse`: die Person erfüllt die Ernennungserfordernisse.
    `praxisschule`: Stelle an einer der Pädagogischen Hochschule eingegliederten Praxisschule.
    @key p203/abs2/satz1 @key p203/abs2/z1 @key p203/abs2/z2 @key p203/abs2/z3 @key p203/abs2/z4 @key p222/abs1/z2 -/
def ausschreibungEntfaellt (leitung erfordernisse praxisschule : Bool) : Besetzung → Bool
  | .bundesbeamter => leitung || erfordernisse
  | .vertragslehrer v | .vertragsbediensteter v => leitung || (erfordernisse && v)
  | .landeslehrperson v => leitung || (praxisschule && erfordernisse && v)
  | .andere => leitung

/-- Befund: Ohne die Ernennungserfordernisse entfällt die Ausschreibung nur, wenn ein Leitungsverfahren vorgeht. -/
theorem bdg_ausschreibung_entfaellt_nur_mit_erfordernissen (p : Bool) (b : Besetzung) :
    ausschreibungEntfaellt false false p b = false := by
  cases b <;> simp [ausschreibungEntfaellt]

example : ausschreibungEntfaellt false true false .bundesbeamter = true ∧ ausschreibungEntfaellt false false false .bundesbeamter = false ∧
    ausschreibungEntfaellt false true false (.vertragslehrer true) = true ∧ ausschreibungEntfaellt false true false (.vertragslehrer false) = false ∧
    ausschreibungEntfaellt false true false (.vertragsbediensteter true) = true ∧ ausschreibungEntfaellt false true false (.vertragsbediensteter false) = false ∧
    ausschreibungEntfaellt false true true (.landeslehrperson true) = true ∧ ausschreibungEntfaellt false true false (.landeslehrperson true) = false ∧
    ausschreibungEntfaellt false true true (.landeslehrperson false) = false ∧ ausschreibungEntfaellt false false true (.landeslehrperson true) = false ∧
    ausschreibungEntfaellt false true false .andere = false ∧ ausschreibungEntfaellt true false false .andere = true := by decide

/-- § 203 Abs 3: Die Dienstbehörde hat gegenüber der Schulleitung zu begründen, wenn sie trotz deren begründeten Einspruchs versetzt oder
    zuteilt.
    @key p203/abs3/satz2 @key p203/abs3/satz3 -/
def begruendungPflicht (einspruchSchulleitung versetzungVorgenommen : Bool) : Bool := einspruchSchulleitung && versetzungVorgenommen

example : begruendungPflicht true true = true ∧ begruendungPflicht true false = false ∧ begruendungPflicht false true = false := by decide

/-- § 203a Abs 1: Wurde spätestens drei Monate vor Beginn des Schuljahres ausgeschrieben?
    @key p203a/abs1 -/
def jahresausschreibungRechtzeitig (ausschreibung schulbeginn : Datum) : Bool := (ausschreibung.plusMonate 3).le schulbeginn

example : jahresausschreibungRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 9, 6⟩ = true ∧ jahresausschreibungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 9, 6⟩ = false := by
  decide +kernel

/-- Wer eine während des Schuljahres frei werdende Stelle ausschreibt. -/
inductive Stelle203a where
  | bildungsdirektion
  | bundesminister
  deriving DecidableEq, Repr

/-- § 203a Abs 2: Nachträglich frei werdende Stellen schreibt die Bildungsdirektion aus, wenn sie Schulbehörde ist, sonst der Bundesminister.
    @key p203a/abs2/satz1 @key p203a/abs2/z1 @key p203a/abs2/z2 @key p203a/abs2/s1 -/
def nachtraeglichAusschreibend (bildungsdirektionIstSchulbehoerde : Bool) : Stelle203a :=
  if bildungsdirektionIstSchulbehoerde then .bildungsdirektion else .bundesminister

example : nachtraeglichAusschreibend true = .bildungsdirektion ∧ nachtraeglichAusschreibend false = .bundesminister := by decide

/-- Der Inhalt der Ausschreibung (§ 203b Abs 1). -/
structure Ausschreibungsinhalt where
  aufgaben : Bool
  erfordernisse : Bool
  dienstort : Bool
  schule : Bool
  bewerbungsfrist : Bool
  einreichungsstelle : Bool

/-- § 203b Abs 1: vollständig nur mit allen sechs Angaben.
    @key p203b/abs1/satz1 @key p203b/abs1/z1 @key p203b/abs1/z2 @key p203b/abs1/z3 @key p203b/abs1/z4 @key p203b/abs1/z5
    @key p203b/abs1/z6 @key p203b/abs1/s1 -/
def vollstaendig (a : Ausschreibungsinhalt) : Bool :=
  a.aufgaben && a.erfordernisse && a.dienstort && a.schule && a.bewerbungsfrist && a.einreichungsstelle

/-- Muster: alle Angaben vorhanden. -/
def inhaltMuster : Ausschreibungsinhalt :=
  { aufgaben := true, erfordernisse := true, dienstort := true, schule := true, bewerbungsfrist := true, einreichungsstelle := true }

example : vollstaendig inhaltMuster = true ∧ vollstaendig { inhaltMuster with aufgaben := false } = false ∧
    vollstaendig { inhaltMuster with erfordernisse := false } = false ∧ vollstaendig { inhaltMuster with dienstort := false } = false ∧
    vollstaendig { inhaltMuster with schule := false } = false ∧ vollstaendig { inhaltMuster with bewerbungsfrist := false } = false ∧
    vollstaendig { inhaltMuster with einreichungsstelle := false } = false := by decide

/-- § 203c: Die Verlautbarung in der Jobbörse der Republik ist Pflicht, anderes nur zusätzlich. An Praxisschulen (§ 222 Abs 1 Z 5)
    treten an ihre Stelle die Websites „Karriere Öffentlicher Dienst“ und der Bildungsdirektion.
    @key p203c/t1/satz1 @key p203c/t1/satz2 @key p222/abs1/z5 -/
def gehoerigVerlautbart (praxisschule jobboerse karriereWebsite bildungsdirektionsWebsite : Bool) : Bool :=
  if praxisschule then karriereWebsite && bildungsdirektionsWebsite else jobboerse

example : gehoerigVerlautbart false true false false = true ∧ gehoerigVerlautbart false false true true = false ∧
    gehoerigVerlautbart true false true true = true ∧ gehoerigVerlautbart true true true false = false ∧
    gehoerigVerlautbart true true false true = false := by decide

/-- § 203m und § 222 Abs 1: Gelten die §§ 203 bis 203h für diese Stelle? Nicht für Lehrer im Bereich der Justizanstalten.
    @key p203m/t1 -/
def bewerbungsrechtGilt (justizanstalt : Bool) : Bool := !justizanstalt

example : bewerbungsrechtGilt false = true ∧ bewerbungsrechtGilt true = false := by decide

/-! ## Bewerbung (§§ 203d bis 203h) -/

/-- § 203d Abs 1 und 4: Ist das Gesuch innerhalb der Bewerbungsfrist eingebracht? `fristende`: letzter Tag der (auch verlängerten) Frist.
    Nach dem genannten Tag, aber noch am nächsten Werktag, ist die Antwort offen.
    @key p203d/abs1 @key p203d/abs4 -/
def bewerbungRechtzeitig (eingereicht fristende : Datum) : Wertung :=
  if eingereicht.le fristende then .ja
  else if eingereicht.le (Fristende.fristendeAvg33 fristende) then .offen else .nein

/-- Befund: Wer nach dem nächsten Werktag einreicht, hat sich nicht beworben. -/
theorem bdg_bewerbung_verspaetet : bewerbungRechtzeitig ⟨2027, 5, 18⟩ ⟨2027, 5, 14⟩ = .nein := by decide +kernel

example : bewerbungRechtzeitig ⟨2027, 5, 14⟩ ⟨2027, 5, 14⟩ = .ja ∧ bewerbungRechtzeitig ⟨2027, 5, 15⟩ ⟨2027, 5, 15⟩ = .ja ∧
    bewerbungRechtzeitig ⟨2027, 5, 18⟩ ⟨2027, 5, 15⟩ = .offen ∧ bewerbungRechtzeitig ⟨2027, 5, 19⟩ ⟨2027, 5, 15⟩ = .nein := by decide +kernel

/-- § 203e: Gehen weniger Bewerbungen ein als Stellen frei sind, verlängert sich die Frist um einen Monat; die Tage der Hauptferien in der
    Verlängerung zählen nicht. Sonst bleibt sie.
    @key p203e/t1/satz1 @key p203e/t1/satz2 -/
def bewerbungsfristEnde (ende : Datum) (bewerbungen stellen hauptferienTage : Nat) : Datum :=
  if bewerbungen < stellen then (ende.plusMonate 1).plusTage hauptferienTage else ende

example : bewerbungsfristEnde ⟨2027, 5, 14⟩ 1 2 0 = ⟨2027, 6, 14⟩ ∧ bewerbungsfristEnde ⟨2027, 6, 14⟩ 1 2 10 = ⟨2027, 7, 24⟩ ∧
    bewerbungsfristEnde ⟨2027, 5, 14⟩ 2 2 10 = ⟨2027, 5, 14⟩ := by decide +kernel

/-- Wie ein früheres Dienstverhältnis als Lehrer endete (§ 203d Abs 5). -/
inductive Beendigung where
  /-- Kündigung nach § 32 Abs 2 Z 1, 3 oder 6 VBG oder aus vergleichbaren Gründen (Z 1). -/
  | vbgKuendigung
  /-- Vorzeitige Auflösung nach § 34 Abs 2 VBG (Z 2). -/
  | vbgVorzeitig
  /-- Kündigung nach § 10 Abs 4 BDG, Grund `g`, oder aus vergleichbaren Gründen (Z 3). -/
  | bdgKuendigung (g : Kuendigungsgrund)
  /-- Auflösung nach § 20 Abs 1 Z 3, 3a, 3b oder 4 BDG (Z 4). -/
  | bdgAufloesung
  /-- Auf andere Art. -/
  | andere
  deriving DecidableEq, Repr

/-- § 203d Abs 5 Z 1 bis 4: Sperrt diese Beendigung? Beim BDG nur Kündigung wegen unbefriedigenden Arbeitserfolgs oder
    Pflichtwidrigkeit (§ 10 Abs 4 Z 3 und 4).
    @key p203d/abs5/z1 @key p203d/abs5/z2 @key p203d/abs5/z3 @key p203d/abs5/z4 -/
def sperrt : Beendigung → Bool
  | .vbgKuendigung | .vbgVorzeitig | .bdgAufloesung => true
  | .bdgKuendigung g => g == .arbeitserfolg || g == .pflichtwidrigkeit
  | .andere => false

/-- § 203d Abs 5: Ist die Person am Tag der Bewerbung noch gesperrt (drei Jahre ab der Beendigung)?
    @key p203d/abs5/satz1 -/
def gesperrt (b : Beendigung) (ende bewerbung : Datum) : Bool := sperrt b && bewerbung.le (ende.plusJahre 3)

/-- Befund: Nach einer sperrenden Beendigung am 31. August 2024 ist eine Bewerbung bis 31. August 2027 ausgeschlossen. -/
theorem bdg_sperre_drei_jahre : gesperrt .vbgVorzeitig ⟨2024, 8, 31⟩ ⟨2027, 8, 31⟩ = true ∧
    gesperrt .vbgVorzeitig ⟨2024, 8, 31⟩ ⟨2027, 9, 1⟩ = false := by decide +kernel

example : gesperrt .vbgKuendigung ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = true ∧ gesperrt .bdgAufloesung ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = true ∧
    gesperrt (.bdgKuendigung .arbeitserfolg) ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = true ∧
    gesperrt (.bdgKuendigung .pflichtwidrigkeit) ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = true ∧
    gesperrt (.bdgKuendigung .gesundheit) ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = false ∧
    gesperrt (.bdgKuendigung .bedarfsmangel) ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = false ∧
    gesperrt .andere ⟨2025, 1, 10⟩ ⟨2027, 1, 10⟩ = false := by decide +kernel

/-- § 203d Abs 5 Schlussteil: Endet ein Dienstverhältnis auf eine sperrende Art, wird eine anhängige Bewerbung mit diesem Tag unwirksam.
    @key p203d/abs5/s1 -/
def anhaengigeBewerbungUnwirksam (b : Beendigung) : Bool := sperrt b

example : anhaengigeBewerbungUnwirksam .vbgVorzeitig = true ∧ anhaengigeBewerbungUnwirksam .andere = false := by decide

/-- Stand eines Unterrichtspraktikums bei der Bewerbung. -/
inductive Praktikum where
  /-- Nicht im Unterrichtspraktikum. -/
  | keines
  /-- Im Praktikum, Zeugnis noch nicht vorgelegt. -/
  | offenesZeugnis (heute : Datum)
  /-- Im Praktikum, Zeugnis vorgelegt am Tag `am`. -/
  | zeugnis (am : Datum)

/-- Der „der Bewerbung folgende“ 30. September. -/
def folgenderSeptember (bewerbung : Datum) : Datum :=
  if bewerbung.lt ⟨bewerbung.jahr, 9, 30⟩ then ⟨bewerbung.jahr, 9, 30⟩ else ⟨bewerbung.jahr + 1, 9, 30⟩

/-- § 203f Abs 1 und 2: Ist die Bewerbung gültig? `sonstigeErfordernisse`: die Ernennungserfordernisse für die ausgeschriebene Verwendung,
    beim Praktikum ohne dessen Zeugnis. `ausschluss`: Sperre nach § 203d Abs 5. Ein noch offenes Zeugnis vor Fristende: offen.
    @key p203f/abs1 @key p203f/abs2 -/
def gueltig (sonstigeErfordernisse ausschluss : Bool) (bewerbung : Datum) : Praktikum → Wertung
  | .keines => .ofBool (sonstigeErfordernisse && !ausschluss)
  | .zeugnis am => .ofBool (sonstigeErfordernisse && !ausschluss && am.le (folgenderSeptember bewerbung))
  | .offenesZeugnis heute =>
    if !sonstigeErfordernisse || ausschluss then .nein
    else if heute.le (folgenderSeptember bewerbung) then .offen else .nein

example : gueltig true false ⟨2027, 5, 1⟩ .keines = .ja ∧ gueltig false false ⟨2027, 5, 1⟩ .keines = .nein ∧
    gueltig true true ⟨2027, 5, 1⟩ .keines = .nein ∧ gueltig true false ⟨2027, 5, 1⟩ (.zeugnis ⟨2027, 9, 30⟩) = .ja ∧
    gueltig true false ⟨2027, 5, 1⟩ (.zeugnis ⟨2027, 10, 1⟩) = .nein ∧ gueltig true false ⟨2027, 10, 5⟩ (.zeugnis ⟨2028, 9, 30⟩) = .ja ∧
    gueltig true false ⟨2027, 9, 30⟩ (.zeugnis ⟨2028, 9, 30⟩) = .ja ∧
    gueltig true false ⟨2027, 5, 1⟩ (.offenesZeugnis ⟨2027, 9, 30⟩) = .offen ∧
    gueltig true false ⟨2027, 5, 1⟩ (.offenesZeugnis ⟨2027, 10, 1⟩) = .nein ∧
    gueltig false false ⟨2027, 5, 1⟩ (.offenesZeugnis ⟨2027, 9, 30⟩) = .nein ∧
    gueltig true true ⟨2027, 5, 1⟩ (.offenesZeugnis ⟨2027, 9, 30⟩) = .nein := by decide +kernel
example : folgenderSeptember ⟨2027, 9, 29⟩ = ⟨2027, 9, 30⟩ ∧ folgenderSeptember ⟨2027, 9, 30⟩ = ⟨2028, 9, 30⟩ ∧
    folgenderSeptember ⟨2027, 9, 15⟩ = ⟨2027, 9, 30⟩ := by decide +kernel

/-- § 203h Abs 4: Darf die Dienstbehörde von der Auswahl der Schulleitung abweichen? Nur bei wichtigem dienstlichem Interesse. Erhebt
    die Schulleitung begründeten Einspruch (`einspruch`), ist die Abweichung ihr gegenüber zu begründen.
    @key p203h/abs4/satz1 @key p203h/abs4/satz3 -/
def abweichungZulaessig (wichtigesInteresse : Wertung) (einspruch begruendet : Bool) : Wertung :=
  wichtigesInteresse.und (.ofBool (!einspruch || begruendet))

example : abweichungZulaessig .ja true true = .ja ∧ abweichungZulaessig .nein true true = .nein ∧
    abweichungZulaessig .offen true true = .offen ∧ abweichungZulaessig .ja true false = .nein ∧
    abweichungZulaessig .ja false false = .ja := by decide

/-- § 203h Abs 5: Muss die Schulleitung vor der Zuweisung einer Religionslehrperson angehört werden? Bei erstmals am Standort tätigen,
    außer die Zuweisung ist nur vorübergehend.
    @key p203h/abs5 -/
def stellungnahmeReligion (religion erstmalsAmStandort nurVoruebergehend : Bool) : Bool :=
  religion && erstmalsAmStandort && !nurVoruebergehend

example : stellungnahmeReligion true true false = true ∧ stellungnahmeReligion true true true = false ∧
    stellungnahmeReligion true false false = false ∧ stellungnahmeReligion false true false = false := by decide

/-! ## Anerkennung ausländischer Lehrerausbildung (§§ 204 bis 205) -/

/-- Die Ergebnisse des Anerkennungsbescheids (§ 204 Abs 2 und 4). -/
structure Anerkennung where
  /-- Art des Nachweises nach § 204 Abs 3 mit unmittelbarem Zugang zum Lehrberuf im Herkunftsland. -/
  nachweisZumLehrberuf : Bool
  /-- Die Entsprechung ist nach Abs 4 festgestellt (Z 1). -/
  entsprechungFestgestellt : Bool
  /-- Anerkennung ohne Ausgleichsmaßnahmen ausgesprochen (Z 2 lit a). -/
  ohneAusgleich : Bool
  /-- Die festgelegten Ausgleichsmaßnahmen sind erbracht (Z 2 lit b). -/
  ausgleichErbracht : Bool

/-- § 204 Abs 2: Erfüllt der ausländische Ausbildungsnachweis die besonderen Ernennungserfordernisse für die entsprechende Verwendung?
    @key p204/abs2/satz1 @key p204/abs2/z1 @key p204/abs2/z2/lita @key p204/abs2/z2/litb -/
def erfuelltBesondere (a : Anerkennung) : Bool :=
  a.nachweisZumLehrberuf && a.entsprechungFestgestellt && (a.ohneAusgleich || a.ausgleichErbracht)

/-- Muster: anerkannt ohne Ausgleich. -/
def anerkennungMuster : Anerkennung :=
  { nachweisZumLehrberuf := true, entsprechungFestgestellt := true, ohneAusgleich := true, ausgleichErbracht := false }

example : erfuelltBesondere anerkennungMuster = true ∧ erfuelltBesondere { anerkennungMuster with ohneAusgleich := false } = false ∧
    erfuelltBesondere { anerkennungMuster with ohneAusgleich := false, ausgleichErbracht := true } = true ∧
    erfuelltBesondere { anerkennungMuster with entsprechungFestgestellt := false } = false ∧
    erfuelltBesondere { anerkennungMuster with nachweisZumLehrberuf := false } = false := by decide

/-- § 204 Abs 5 Satz 3: Wahl zwischen Anpassungslehrgang und Eignungsprüfung, ausgenommen die Fälle des Art 14 Abs 3 der Richtlinie
    (dann sagt § 204 nichts).
    @key p204/abs5/satz3 -/
def wahlrechtAusgleich (verlangt ausnahmeArt14Abs3 : Bool) : Wertung :=
  if !verlangt then .nein else if ausnahmeArt14Abs3 then .offen else .ja

example : wahlrechtAusgleich true false = .ja ∧ wahlrechtAusgleich true true = .offen ∧ wahlrechtAusgleich false false = .nein := by decide

/-- § 204 Abs 6 Satz 2: Empfangsbestätigung binnen eines Monats ab Zugang der Unterlagen.
    @key p204/abs6/satz1 @key p204/abs6/satz2 -/
def bestaetigungBis (einlangen : Datum) : Datum := Fristende.fristendeAvg33 (einlangen.plusMonate 1)

/-- § 204 Abs 6 Satz 3: Bescheid spätestens vier Monate nach Vorliegen der vollständigen Unterlagen.
    @key p204/abs6/satz3 -/
def anerkennungsbescheidBis (vollstaendigAm : Datum) : Datum := Fristende.fristendeAvg33 (vollstaendigAm.plusMonate 4)

example : bestaetigungBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ ∧ anerkennungsbescheidBis ⟨2027, 1, 12⟩ = ⟨2027, 5, 12⟩ ∧
    anerkennungsbescheidBis ⟨2027, 2, 1⟩ = ⟨2027, 6, 1⟩ ∧ anerkennungsbescheidBis ⟨2027, 2, 28⟩ = ⟨2027, 6, 28⟩ := by decide +kernel

/-- § 204a: Anerkennung für einen partiellen Zugang zu einem Lehrberuf. `qualifiziert`: sämtliche fachliche Voraussetzungen im
    EU-, EWR-Staat oder der Schweiz (Z 1); `volleAusbildungNoetig` (Z 2); `trennbar` (Z 3); `allgemeininteresse`: Verweigerung
    gerechtfertigt, geeignet und verhältnismäßig (Abs 2).
    @key p204a/abs1/satz1 @key p204a/abs1/z1 @key p204a/abs1/z2 @key p204a/abs1/z3 @key p204a/abs2 -/
def partiellerZugang (antrag qualifiziert volleAusbildungNoetig trennbar : Bool) (allgemeininteresse : Wertung) : Wertung :=
  if antrag && qualifiziert && volleAusbildungNoetig && trennbar then allgemeininteresse.nicht else .nein

example : partiellerZugang true true true true .nein = .ja ∧ partiellerZugang true true true true .ja = .nein ∧
    partiellerZugang true true true true .offen = .offen ∧ partiellerZugang false true true true .nein = .nein ∧
    partiellerZugang true false true true .nein = .nein ∧ partiellerZugang true true false true .nein = .nein ∧
    partiellerZugang true true true false .nein = .nein := by decide

/-- § 205: Eine Sprachprüfung ist anzuordnen, wenn Zweifel an der Sprachkompetenz bestehen und die Anerkennungsvoraussetzungen sonst erfüllt
    sind. Sonst sagt § 205 nichts.
    @key p205/t1/satz1 -/
def sprachpruefungAnzuordnen (zweifel anerkennungSonstErfuellt : Bool) : Wertung :=
  if zweifel && anerkennungSonstErfuellt then .ja else .offen

example : sprachpruefungAnzuordnen true true = .ja ∧ sprachpruefungAnzuordnen true false = .offen ∧ sprachpruefungAnzuordnen false true = .offen := by
  decide

/-! ## Praxisschulen (§ 222) -/

/-- § 222 Abs 1 Z 7 und Abs 3 Z 9: Landeslehrpersonen, die vor dem 1. Jänner 2005 in ein öffentlich-rechtliches Dienstverhältnis zu einem
    Land aufgenommen wurden und seither ununterbrochen darin stehen, können mit Zustimmung ernannt werden.
    @key p222/abs1/z7 @key p222/abs3/z9 -/
def landeslehrpersonErnennbar (aufnahme : Datum) (ununterbrochen zustimmung : Bool) : Bool :=
  aufnahme.lt ⟨2005, 1, 1⟩ && ununterbrochen && zustimmung

example : landeslehrpersonErnennbar ⟨2004, 12, 31⟩ true true = true ∧ landeslehrpersonErnennbar ⟨2005, 1, 1⟩ true true = false ∧
    landeslehrpersonErnennbar ⟨2004, 12, 31⟩ false true = false ∧ landeslehrpersonErnennbar ⟨2004, 12, 31⟩ true false = false := by decide

/-- § 222 Abs 2: Eine Verwendung an der Pädagogischen Hochschule außerhalb der Praxisschule richtet sich nach § 224, außer sie beruht auf
    einem Lehrbeauftragtenverhältnis; die Zuweisung obliegt der Rektorin oder dem Rektor.
    @key p222/abs2 -/
def nachParagraf224 (praxisschule lehrbeauftragt : Bool) : Bool := !praxisschule && !lehrbeauftragt

example : nachParagraf224 false false = true ∧ nachParagraf224 true false = false ∧ nachParagraf224 false true = false := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p201/abs1: Abgrenzung zum 6. Abschnitt (Hochschullehrpersonen), die aus dessen Anwendungsbereich folgt; keine eigene Rechtsfolge
@nicht-modelliert p201/abs2/satz1: Pflicht der Dienstbehörde, die Anteile in Hundertsätzen festzulegen; die Anteile sind eine Einzelentscheidung
@nicht-modelliert p201/abs2/z1: Gegenstand der Festlegung nach Abs 2 (Anteil an der Schule)
@nicht-modelliert p201/abs2/z2: Gegenstand der Festlegung nach Abs 2 (Anteil an der Universität)
@nicht-modelliert p201/abs4/satz1: Verweis auf die Vorschriften des Tätigkeitsbereichs, in dem die Mehrleistung erbracht wird
@nicht-modelliert p201/abs4/satz2: Bemessung der Mehrdienstleistung nach den Vorschriften des Tätigkeitsbereichs; hier nur die Maßgabe, vom Gesamtmaß beider Tätigkeiten auszugehen
@nicht-modelliert p202/abs1: Verweis auf die Anlage 1 für die Berufspraxis (`AustrianLawLean.BDG.Anlage1LehrDienst`); hier bleibt sie Eingabe
@nicht-modelliert p202/abs3: Die kirchlich erklärte Befähigung richtet sich nach kirchlichen Vorschriften
@nicht-modelliert p202/abs4: aufgehoben
@nicht-modelliert p203/abs1: Grundsatz, dass vor der Besetzung auszuschreiben ist; die Ausnahmen rechnet `ausschreibungEntfaellt`
@nicht-modelliert p203/abs3/satz1: Verständigungspflicht ohne eigene Rechtsfolge
@nicht-modelliert p203a/abs3: Soll-Vorschrift zur rechtzeitigen Ausschreibung ohne Rechtsfolge
@nicht-modelliert p203b/abs2: zusätzliche Kenntnisse nach Zweckmäßigkeit (Ermessen)
@nicht-modelliert p203b/abs3: Kann-Befugnis, nur Online-Bewerbungen vorzusehen
@nicht-modelliert p203d/abs2/satz1: Form des Gesuchs (Bezug auf ausgeschriebene Stellen), keine Rechtsfolge eines Verstoßes
@nicht-modelliert p203d/abs2/satz2: Aufhebungsvermerk zu Abs 3
@nicht-modelliert p203e/t1/satz3: Form der Verlautbarung der Verlängerung
@nicht-modelliert p203f/abs3: formlose Verständigung ohne Rechtsfolge
@nicht-modelliert p203f/abs4: aufgehoben
@nicht-modelliert p203h/abs1: Nur gültige Bewerbungen sind heranzuziehen; ob eine Bewerbung gültig ist, rechnet `gueltig`
@nicht-modelliert p203h/abs2: Maßstab der Eignung, Beurteilung im Einzelfall
@nicht-modelliert p203h/abs3: Auswahl und Reihung durch die Schulleitung, Vorauswahl bei vielen Bewerbungen und Entscheidung bei konkurrierenden Anforderungen sind Ermessen
@nicht-modelliert p203h/abs4/satz2: Das Einspruchsrecht der Schulleitung ist im Ergebnis die Begründungspflicht des Satzes 3
@nicht-modelliert p204/abs1: Einleitung, die Abs 2 bis 6 als ergänzend bezeichnet
@nicht-modelliert p204/abs3: Aufzählung der Nachweisarten nach der Richtlinie 2005/36/EG und dem Abkommen mit der Schweiz; ihr Inhalt ist Unionsrecht und hier nicht gelesen
@nicht-modelliert p204/abs4: Zuständigkeit der Zentralstelle und Inhalt ihrer Entscheidung; die Bewertung der Entsprechung ist Einzelfall
@nicht-modelliert p204/abs5/satz1: Verhältnismäßigkeit als Maßstab der Ausgleichsmaßnahmen
@nicht-modelliert p204/abs5/satz2: Vorrang der Anrechnung von Berufspraxis, Wertung im Einzelfall
@nicht-modelliert p204/abs7: Pflicht der Dienstbehörde zur Strafregisterabfrage ohne Rechnung
@nicht-modelliert p204/abs8: Löschpflicht ohne Rechnung
@nicht-modelliert p204a/abs3: Sinngemäße Anwendung des § 204 mit genauer Bezeichnung im Antrag; Verfahrensrecht wie dort
@nicht-modelliert p205/t1/satz2: gesonderter Spruch über das Prüfungsergebnis, Form des Bescheids
@nicht-modelliert p206: Amtshilfe und Informationsaustausch zwischen Behörden ohne Rechtsfolge für Bewerber; die Vertraulichkeit ist eine Behördenpflicht
@nicht-modelliert p222/abs1/satz1: Grundsatz der Ausschreibung an Praxisschulen; die Ausnahmen rechnet `ausschreibungEntfaellt`
@nicht-modelliert p222/abs1/satz2: Einleitung der sinngemäßen Anwendung
@nicht-modelliert p222/abs1/z1: Zuständigkeitstausch Schulleitung und Rektorat
@nicht-modelliert p222/abs1/z3: Zuständigkeit für die Ausschreibung
@nicht-modelliert p222/abs1/z4: Zuständigkeit für die Online-Vorgabe
@nicht-modelliert p222/abs1/z6: Auswahlvorschlag der Schulleitung an das Rektorat, Verfahrensschritt ohne Rechtsfolge
@nicht-modelliert p222/abs3/satz1: Grundsatz der Ausschreibung der Praxisschulleitung; das Leitungsverfahren rechnet `BDG.LehrerLeitung`
@nicht-modelliert p222/abs3/satz2: Einleitung der sinngemäßen Anwendung der §§ 207a bis 207i und 207m
@nicht-modelliert p222/abs3/z1: Zuständigkeitstausch
@nicht-modelliert p222/abs3/z2: Zuständigkeitstausch
@nicht-modelliert p222/abs3/z3: Zuständigkeit für den Aufschub
@nicht-modelliert p222/abs3/z4: Zuständigkeit für die Betrauung
@nicht-modelliert p222/abs3/z5: zusätzliche Verlautbarung auf der Website der Bildungsdirektion, ohne Rechtsfolge eines Verstoßes
@nicht-modelliert p222/abs3/z6: Zusammensetzung der Begutachtungskommission an Praxisschulen (Rektorin oder Rektor als Vorsitz, Expertin oder Experte, Zentralausschuss, Gewerkschaft)
@nicht-modelliert p222/abs3/z7: beratende Mitglieder dieser Kommission
@nicht-modelliert p222/abs3/z8: Bei karenzierten Landeslehrpersonen entfallen § 207h Abs 4 und § 207i Abs 3 (Überleitung in die frühere Stellung richtet sich dann nach dem Landesdienstrecht)
-/

end AustrianLawLean.BDG.LehrerBewerbung
