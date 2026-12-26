import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BRPG.Kommission
import AustrianLawLean.BRPG.Pruefung

/-!
# Berufsreifeprüfung: Anerkennung von Vorbereitungslehrgängen und ihre Abschlussprüfungen (§§ 8, 8a BRPG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Berufsreifeprüfungsgesetz (BRPG), BGBl. I Nr. 68/1997
(Gesetzesnummer `10010064`): § 8 (`NOR40197023`, seit 1. Jänner 2019), § 8a (`NOR40275530`, seit 19. Februar 2026).

Zitate:
* **§ 8 Abs 1 Satz 1 BRPG:** „Auf Antrag einer Einrichtung der Erwachsenenbildung, die vom Bund als Förderungsempfänger
  anerkannt ist, oder einer öffentlichen Schule im Rahmen der Teilrechtsfähigkeit kann der zuständige Bundesminister
  einen Lehrgang als zur Vorbereitung auf die Berufsreifeprüfung geeignet anerkennen.“
* **§ 8 Abs 1 Satz 2 BRPG:** „Auf Antrag des Bundesministers für Inneres kann der zuständige Bundesminister einen von der
  Sicherheitsakademie gemäß § 11 des Sicherheitspolizeigesetzes, BGBl. Nr. 566/1991, geführten Lehrgang als zur
  Vorbereitung auf die Teilprüfung über den Fachbereich „Politische Bildung und Recht“ geeignet anerkennen.“
* **§ 8 Abs 1a Satz 1 BRPG:** „Die Anerkennung hat zu erfolgen, wenn der vorzulegende Lehr- oder Studienplan von seinen
  Anforderungen her jenen von öffentlichen höheren Schulen gleichwertig ist und die Vortragenden sowie die Prüfer über
  eine facheinschlägige, zum Unterricht nach den Anforderungen einer berufsbildenden höheren Schule befähigende
  Qualifikation verfügen.“
* **§ 8 Abs 1a Satz 2 BRPG:** „Als Vortragende in Lehrgängen zur Vorbereitung auf die Teilprüfungen „Deutsch“,
  „Mathematik (bzw. Mathematik und angewandte Mathematik)“ und „Lebende Fremdsprache“ kommen auch Personen in Betracht,
  welche ein facheinschlägiges, zum Unterricht nach den Anforderungen einer höheren Schule befähigendes Studium an einer
  anerkannten postsekundären Bildungseinrichtung erfolgreich abgeschlossen haben und über eine zumindest zwölfmonatige
  Berufserfahrung als Vortragende in der Aus-, Fort- oder Weiterbildung verfügen.“
* **§ 8 Abs 1a Satz 3 BRPG** (Auszug): „Als Vortragende in Lehrgängen zur Vorbereitung auf die Teilprüfung „Fachbereich“
  kommen auch Personen in Betracht, welche über eines der nachstehend genannten Lehrämter verfügen“ (fünf Lehrämter:
  `Lehramt`).
* **§ 8 Abs 2 BRPG** (Auszug): „auf die Dauer von höchstens fünf Jahren und ist bei Änderung oder Neuerlassung desselben
  neu zu beantragen.“
* **§ 8a Abs 1 Satz 2 und 3 BRPG:** „Der Rechtsträger des anerkannten Lehrganges hat spätestens drei Monate vor dem
  voraussichtlichen Prüfungstermin der Bildungsdirektion gegenüber die für die Vorsitzführung in Aussicht genommene
  Person vorzuschlagen. Die Bildungsdirektion hat binnen vier Wochen nach Einlangen des Vorschlages die namhaft gemachte
  Person oder einen anderen fachkundigen Experten des öffentlichen Schulwesens mit der Vorsitzführung zu betrauen.“
* **§ 8a Abs 3 BRPG** (Auszug): „unverzüglich, längstens jedoch binnen vier Wochen nach dessen Bestellung die konkreten
  Prüfungstermine der mündlichen Teilprüfungen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Voraussetzungen der Anerkennung haben sich geändert (RIS, Fassungen des § 8):
* ab 1. September 2008 (`NOR40100906`): nur Lehr- oder Studienplan und befähigende Qualifikation;
* ab 1. September 2010 (`NOR40119273`): dazu die Lehrämter für den Fachbereich;
* ab 21. Mai 2011 (`NOR40128628`): dazu die Sicherheitsakademie und der zweite Weg für Vortragende (Studium und zwölf
  Monate), damals mit einem ‚facheinschlägigen Studium‘ ohne den Zusatz zur Unterrichtsbefähigung;
* ab 15. Februar 2012 (`NOR40136201`): das Studium muss auch zum Unterricht an einer höheren Schule befähigen.
`geeignet` nimmt den Tag der Entscheidung als `stichtag`; vor dem 1. September 2008 gibt das Modell nichts an (`offen`).
§ 8a: Die drei Monate und zweimal vier Wochen stehen seit 1. September 2008 (`NOR40100907`) gleich; bis
31. Dezember 2018 hieß die Behörde Landesschulrat (`NOR40192073`). Für das Schuljahr 2019/2020 konnte eine Verordnung von § 8a
abweichen (§ 11d, siehe `BRPG.Kommission.schuljahr2019`); dort geben die Fristfunktionen nichts an.

## Rechtsprechung

Abfrage am 26. Dezember 2026 (`BRPG 1997 §8` und `§8a`, VwGH, VfGH, LVwG): 0 Rechtssätze. Entscheidungstexte: nur die in `BRPG.Widerspruch` genannten Suchen; die Treffer sind, soweit nicht dort genannt, nicht gelesen.

## Annahmen

1. **‚Spätestens drei Monate vor‘:** Vorwärts gerechnet (Vorschlag plus drei Monate nicht nach dem Termin) und rückwärts
   (nicht nach dem Termin minus drei Monate) weicht an Monatsenden ab; dazwischen `offen` (§ 902 Abs 2 ABGB). Die
   Verschiebung eines Endes am freien Tag ist bei dieser Rückwärtsfrist nicht geregelt: zwischen dem vorangehenden und
   dem folgenden Werktag `offen`.
2. **Vier Wochen** sind 28 Tage. Für die Bildungsdirektion gilt § 33 Abs 2 AVG (sie ist Behörde); für die Festlegung der
   Termine durch Rechtsträger und Vorsitzenden ist die Verschiebung nicht geregelt (zwischen beiden Tagen `offen`).

## Befunde

* **Der zweite Weg zählt nur für Vortragende, nicht für Prüfer** (`pruefer_nur_befaehigung`): Ein Studium mit zwölf
  Monaten Lehrerfahrung oder ein Lehramt genügt nach dem Wortlaut „als Vortragende“; Prüfer brauchen die befähigende
  Qualifikation des Satzes 1.
* **Rechtsanspruch, nicht Ermessen** (Abs 1a „hat zu erfolgen“): Sind Antragsteller, Lehrplan und Personen in Ordnung,
  besteht ein Anspruch; fehlt eine Voraussetzung, sagt der Text nicht, dass die Anerkennung verboten wäre (`keinAnspruch`).

## Nicht modelliert

* Ob Lehrplan und Qualifikation gleichwertig sind (Wertungen), die Anhörung der Bildungsdirektion, die Kundmachung nach
  Abs 3 und die kompetenzbasierten Curricula.
* § 8a Abs 2, 4, 4a und 4b (Prüfungsordnung, Übermittlung und Festlegung der Aufgabenstellungen, Beurteilung).
* Die Wiederholung der Abschlussprüfung (§ 8a Abs 5): `BRPG.Uebergang.wiederholung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 8a BRPG (Anerkennung von Lehrgängen, Fristen der Abschlussprüfung) | `pruefer_nur_befaehigung`, `sicherheitsakademie_nur_fachbereich`, `vorschlag_zu_spaet`

namespace AustrianLawLean.BRPG.Lehrgang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.BRPG.Pruefung (Teilpruefung)

/-! ## Vortragende und Prüfer (§ 8 Abs 1a) -/

/-- Die fünf Lehrämter des § 8 Abs 1a Satz 3 Z 1 bis 5. -/
inductive Lehramt where
  | berufsschuleFachgruppeII
  | technischGewerblichFachgruppeA
  | ernaehrung
  | informationKommunikation
  | landwirtschaftAgrarUmwelt
  deriving DecidableEq, Repr

/-- In welcher Rolle eine Person im Lehrgang tätig ist. -/
inductive Rolle where
  | vortragende
  | pruefer
  deriving DecidableEq, Repr

/-- Eine Vortragende oder ein Prüfer eines Lehrgangs, bezogen auf eine Teilprüfung. -/
structure Lehrperson where
  rolle : Rolle
  fach : Teilpruefung
  /-- facheinschlägige, zum Unterricht an einer berufsbildenden höheren Schule befähigende Qualifikation (Satz 1) -/
  befaehigt : Wertung
  /-- erfolgreich abgeschlossenes facheinschlägiges Studium an einer anerkannten postsekundären Bildungseinrichtung -/
  studium : Bool
  /-- befähigt dieses Studium zum Unterricht an einer höheren Schule? -/
  studiumBefaehigt : Wertung
  /-- Berufserfahrung als Vortragende in der Aus-, Fort- oder Weiterbildung, in Monaten -/
  erfahrungMonate : Nat
  lehramt : Option Lehramt

/-- § 8 Abs 1a Satz 2 und 3: der zweite Weg für Vortragende am `stichtag`. -/
def zweiterWeg (stichtag : Datum) (p : Lehrperson) : Wertung :=
  match p.fach with
  | .fachbereich =>
    .ofBool (decide (Datum.le ⟨2010, 9, 1⟩ stichtag = true) && p.lehramt.isSome)
  | _ =>
    if Datum.lt stichtag ⟨2011, 5, 21⟩ ∨ p.studium = false ∨ p.erfahrungMonate < 12 then .nein
    else if Datum.lt stichtag ⟨2012, 2, 15⟩ then .ja
    else p.studiumBefaehigt

/-- Kommt die Person in dieser Rolle in Betracht? Vor dem 1. September 2008 macht das Modell keine Angabe. -/
def geeignet (stichtag : Datum) (p : Lehrperson) : Wertung :=
  if Datum.lt stichtag ⟨2008, 9, 1⟩ then .offen
  else match p.rolle with
    | .pruefer => p.befaehigt
    | .vortragende => Wertung.oder p.befaehigt (zweiterWeg stichtag p)

/-- **Für Prüfer zählt nur die befähigende Qualifikation:** Weder Studium mit Berufserfahrung noch ein Lehramt ändern
    etwas. -/
theorem pruefer_nur_befaehigung (s : Datum) (p q : Lehrperson) (hp : p.rolle = .pruefer) (hq : q.rolle = .pruefer)
    (h : p.befaehigt = q.befaehigt) : geeignet s p = geeignet s q := by
  simp only [geeignet, hp, hq, h]

/-- Vortragende Mathematik ohne BHS-Befähigung: befähigendes Studium und `m` Monate Erfahrung. -/
def musterStudium (r : Rolle) (m : Nat) : Lehrperson := ⟨r, .mathematik, .nein, true, .ja, m, none⟩

/-- Vortragende im Fachbereich mit Lehramt Ernährung, ohne BHS-Befähigung. -/
def musterLehramt : Lehrperson := ⟨.vortragende, .fachbereich, .nein, false, .nein, 0, some .ernaehrung⟩

/-- Beide Seiten der zwölf Monate, Rolle und Stichtage. -/
theorem geeignet_grenzen :
    geeignet ⟨2026, 12, 26⟩ (musterStudium .vortragende 12) = .ja ∧
    geeignet ⟨2026, 12, 26⟩ (musterStudium .vortragende 11) = .nein ∧
    geeignet ⟨2026, 12, 26⟩ (musterStudium .pruefer 12) = .nein ∧
    geeignet ⟨2011, 5, 20⟩ (musterStudium .vortragende 12) = .nein ∧
    geeignet ⟨2011, 5, 21⟩ (musterStudium .vortragende 12) = .ja ∧
    geeignet ⟨2026, 12, 26⟩ { musterStudium .vortragende 12 with studiumBefaehigt := .nein } = .nein ∧
    geeignet ⟨2012, 2, 14⟩ { musterStudium .vortragende 12 with studiumBefaehigt := .nein } = .ja ∧
    geeignet ⟨2012, 2, 15⟩ { musterStudium .vortragende 12 with studiumBefaehigt := .nein } = .nein ∧
    geeignet ⟨2010, 8, 31⟩ musterLehramt = .nein ∧ geeignet ⟨2010, 9, 1⟩ musterLehramt = .ja ∧
    geeignet ⟨2008, 8, 31⟩ musterLehramt = .offen := by decide

/-! ## Die Anerkennung (§ 8 Abs 1 und 1a) -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- vom Bund als Förderungsempfänger anerkannte Einrichtung der Erwachsenenbildung -/
  | erwachsenenbildung
  /-- öffentliche Schule im Rahmen der Teilrechtsfähigkeit -/
  | schuleTeilrechtsfaehig
  /-- Antrag des Bundesministers für Inneres für einen Lehrgang der Sicherheitsakademie -/
  | sicherheitsakademie
  | sonstige
  deriving DecidableEq, Repr

/-- Ein Lehrgang, dessen Anerkennung beantragt ist. -/
structure Antrag where
  antragsteller : Antragsteller
  /-- Lehrgang zur Vorbereitung auf den Fachbereich „Politische Bildung und Recht“ -/
  politischeBildungUndRecht : Bool
  /-- Ist der Lehr- oder Studienplan jenem öffentlicher höherer Schulen gleichwertig? -/
  lehrplanGleichwertig : Wertung
  /-- § 8 Abs 2: ist er einer gesetzlich geregelten höheren Schulart zuordenbar? -/
  planZuordenbar : Wertung
  personen : List Lehrperson

/-- Ergebnis der Prüfung des Antrags. -/
inductive Anerkennung where
  /-- § 8 Abs 1: dieser Antragsteller bzw. dieser Lehrgang ist nicht vorgesehen -/
  | nichtVorgesehen
  /-- § 8 Abs 1a: die Anerkennung hat zu erfolgen -/
  | anspruch
  /-- eine Voraussetzung fehlt; ein Verbot der Anerkennung ordnet der Text nicht an -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Darf für diesen Antragsteller überhaupt anerkannt werden? -/
def vorgesehen (stichtag : Datum) (a : Antrag) : Bool :=
  match a.antragsteller with
  | .erwachsenenbildung | .schuleTeilrechtsfaehig => true
  | .sicherheitsakademie => decide (Datum.le ⟨2011, 5, 21⟩ stichtag = true) && a.politischeBildungUndRecht
  | .sonstige => false

/-- Die Eignung aller Personen: eine ungeeignete genügt zum Nein. -/
def alleGeeignet (stichtag : Datum) : List Lehrperson → Wertung
  | [] => .ja
  | p :: ps => Wertung.und (geeignet stichtag p) (alleGeeignet stichtag ps)

/-- Abs 1a verlangt „die Vortragenden sowie die Prüfer“: Fehlt eine der beiden Rollen, ist nichts festgestellt. -/
def personenGeeignet (stichtag : Datum) (ps : List Lehrperson) : Wertung :=
  if ps.any (·.rolle == .vortragende) && ps.any (·.rolle == .pruefer) then alleGeeignet stichtag ps
  else Wertung.und .offen (alleGeeignet stichtag ps)

/-- § 8 Abs 1 und 1a BRPG. Vor dem 1. September 2008 gibt das Modell nichts an (`offen`). -/
def anerkennung (stichtag : Datum) (a : Antrag) : Anerkennung :=
  if Datum.lt stichtag ⟨2008, 9, 1⟩ then .offen
  else if vorgesehen stichtag a = false then .nichtVorgesehen
  else match Wertung.und (Wertung.und a.lehrplanGleichwertig a.planZuordenbar) (personenGeeignet stichtag a.personen) with
    | .ja => .anspruch
    | .nein => .keinAnspruch
    | .offen => .offen

/-- **Die Sicherheitsakademie ist auf den Fachbereich „Politische Bildung und Recht“ beschränkt.** -/
theorem sicherheitsakademie_nur_fachbereich (s : Datum) (a : Antrag) (h : a.antragsteller = .sicherheitsakademie)
    (hp : a.politischeBildungUndRecht = false) (hs : Datum.lt s ⟨2008, 9, 1⟩ = false) :
    anerkennung s a = .nichtVorgesehen := by
  simp [anerkennung, vorgesehen, h, hp, hs]

/-- Ein Lehrgang mit einer Vortragenden und einem Prüfer. -/
def musterAntrag (who : Antragsteller) (pol : Bool) (plan : Wertung) (personen : List Lehrperson) : Antrag :=
  ⟨who, pol, plan, .ja, personen⟩

def musterPruefer (w : Wertung) : Lehrperson := ⟨.pruefer, .mathematik, w, false, .nein, 0, none⟩

theorem anerkennung_ausgaenge :
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .erwachsenenbildung false .ja
      [musterStudium .vortragende 12, musterPruefer .ja]) = .anspruch ∧
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .erwachsenenbildung false .ja
      [musterStudium .vortragende 12, musterPruefer .nein]) = .keinAnspruch ∧
    anerkennung ⟨2026, 12, 26⟩ { musterAntrag .erwachsenenbildung false .ja
      [musterStudium .vortragende 12, musterPruefer .ja] with planZuordenbar := .nein } = .keinAnspruch ∧
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .schuleTeilrechtsfaehig false .offen [musterPruefer .ja]) = .offen ∧
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .schuleTeilrechtsfaehig false .ja []) = .offen ∧
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .sonstige false .ja [musterPruefer .ja]) = .nichtVorgesehen ∧
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .sicherheitsakademie true .ja
      [musterStudium .vortragende 12, musterPruefer .ja]) = .anspruch ∧
    anerkennung ⟨2026, 12, 26⟩ (musterAntrag .erwachsenenbildung false .ja [musterPruefer .ja]) = .offen ∧
    anerkennung ⟨2011, 5, 20⟩ (musterAntrag .sicherheitsakademie true .ja [musterPruefer .ja]) = .nichtVorgesehen ∧
    anerkennung ⟨2008, 8, 31⟩ (musterAntrag .sonstige false .ja [musterPruefer .ja]) = .offen := by
  decide

/-! ## Dauer der Anerkennung (§ 8 Abs 2) -/

/-- § 8 Abs 2: Ist die im Bescheid festgesetzte Dauer zulässig (höchstens fünf Jahre)? Endet sie am selben Datum fünf
    Jahre später, ist es `offen`: nach § 902 Abs 2 ABGB noch fünf Jahre, zählt der Beginntag mit, ein Tag mehr. -/
def dauerZulaessig (ab bis : Datum) : Wertung :=
  if Datum.lt bis (Datum.plusJahre ab 5) then .ja else if bis = Datum.plusJahre ab 5 then .offen else .nein

/-- § 8 Abs 2: Trägt die Anerkennung am Tag `tag`? Nach Änderung oder Neuerlassung des Lehr- oder Studienplans ist sie
    neu zu beantragen. Außerhalb von `ab` bis `bis` und nach der Planänderung trägt sie nicht. Ist länger als fünf Jahre
    befristet, nennt der Text keine Unwirksamkeit des Bescheids (§ 8 Abs 3): innerhalb der Frist `offen`. -/
def anerkennungWirkt (ab bis : Datum) (planGeaendert : Bool) (tag : Datum) : Wertung :=
  if (Datum.le ab tag && Datum.le tag bis && !planGeaendert) = false then .nein
  else match dauerZulaessig ab bis with
    | .ja => .ja
    | _ => .offen

theorem brpg_dauer_grenzen :
    dauerZulaessig ⟨2026, 9, 1⟩ ⟨2031, 8, 31⟩ = .ja ∧ dauerZulaessig ⟨2026, 9, 1⟩ ⟨2031, 9, 1⟩ = .offen ∧
    dauerZulaessig ⟨2026, 9, 1⟩ ⟨2031, 9, 2⟩ = .nein ∧
    anerkennungWirkt ⟨2026, 9, 1⟩ ⟨2031, 8, 31⟩ false ⟨2031, 8, 31⟩ = .ja ∧
    anerkennungWirkt ⟨2026, 9, 1⟩ ⟨2031, 8, 31⟩ false ⟨2031, 9, 1⟩ = .nein ∧
    anerkennungWirkt ⟨2026, 9, 1⟩ ⟨2031, 8, 31⟩ false ⟨2026, 8, 31⟩ = .nein ∧
    anerkennungWirkt ⟨2026, 9, 1⟩ ⟨2031, 8, 31⟩ true ⟨2027, 1, 1⟩ = .nein ∧
    anerkennungWirkt ⟨2026, 9, 1⟩ ⟨2032, 9, 1⟩ false ⟨2027, 1, 1⟩ = .offen ∧
    anerkennungWirkt ⟨2026, 9, 1⟩ ⟨2032, 9, 1⟩ false ⟨2032, 9, 2⟩ = .nein := by decide

/-! ## Fristen der Abschlussprüfung (§ 8a Abs 1 und 3) -/

/-- Derselbe Tag drei Monate früher (§ 902 Abs 2 ABGB rückwärts; fehlt der Tag, der Monatsletzte). -/
def dreiMonateFrueher (d : Datum) : Datum := Datum.plusMonate ⟨d.jahr - 1, d.monat, d.tag⟩ 9

/-- § 8a Abs 1 Satz 2: Wurde der Vorsitz rechtzeitig vorgeschlagen? `ja` nur, wenn beide Zählweisen auch beim
    vorangehenden Werktag eingehalten sind, `nein` nur, wenn keine auch beim folgenden Werktag eingehalten ist. -/
def vorschlagRechtzeitig (termin vorschlag : Datum) : Wertung :=
  if Datum.lt termin ⟨2008, 9, 1⟩ || Kommission.schuljahr2019 termin || Kommission.schuljahr2019 vorschlag then .offen else
  let rueck := Datum.toTag (dreiMonateFrueher termin)
  let frueh := vorangehenderWerktag argKalender rueck
  let spaet := Regel.art5.verschiebe argKalender false rueck
  if Datum.toTag vorschlag ≤ frueh ∧ Datum.le (Datum.plusMonate vorschlag 3) termin = true then .ja
  else if spaet < Datum.toTag vorschlag ∧ Datum.le (Datum.plusMonate vorschlag 3) termin = false then .nein
  else .offen

/-- **Sicher zu spät** ist ein Vorschlag, der weniger als drei Monate vor dem Termin liegt und auch nach dem verschobenen
    rückgerechneten Tag (außerhalb des Schuljahres 2019/2020). -/
theorem vorschlag_zu_spaet (t v : Datum)
    (h1 : Regel.art5.verschiebe argKalender false (Datum.toTag (dreiMonateFrueher t)) < Datum.toTag v)
    (h2 : Datum.le (Datum.plusMonate v 3) t = false)
    (h3 : ¬ Datum.toTag v ≤ vorangehenderWerktag argKalender (Datum.toTag (dreiMonateFrueher t)))
    (h0 : Datum.lt t ⟨2008, 9, 1⟩ = false) (h4 : Kommission.schuljahr2019 t = false)
    (h5 : Kommission.schuljahr2019 v = false) :
    vorschlagRechtzeitig t v = .nein := by
  simp only [vorschlagRechtzeitig, h0, h4, h5, Bool.or_false, Bool.false_eq_true, ↓reduceIte]
  rw [ite_eq_right (fun h => h3 h.1), ite_eq_left ⟨h1, h2⟩]

/-- Termin Montag, 14. Juni 2027: rückgerechnet Sonntag, 14. März; bis Freitag, 12. März, sicher rechtzeitig, ab
    Dienstag, 16. März, sicher zu spät. Termin Montag, 31. Mai 2027: rückgerechnet Sonntag, 28. Februar; am 1. März offen
    (Verschiebung), am 2. März nein. -/
theorem vorschlag_grenzen :
    vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 12⟩ = .ja ∧
    vorschlagRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 3, 16⟩ = .nein ∧
    vorschlagRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 2, 26⟩ = .ja ∧
    vorschlagRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 3, 1⟩ = .offen ∧
    vorschlagRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    vorschlagRechtzeitig ⟨2020, 6, 15⟩ ⟨2020, 6, 1⟩ = .offen ∧ vorschlagRechtzeitig ⟨2020, 10, 15⟩ ⟨2020, 9, 1⟩ = .offen := by decide +kernel

/-- § 8a Abs 1 Satz 3: letzter Tag, an dem die Bildungsdirektion den Vorsitz betraut (28 Tage nach Einlangen, § 33
    Abs 2 AVG). -/
def betrauungBis (einlangen : Datum) : Option Tag :=
  if Datum.lt einlangen ⟨2008, 9, 1⟩ || Kommission.schuljahr2019 einlangen then none
  else some (Regel.avg33.verschiebe argKalender true (Datum.toTag einlangen + 28))

/-- § 8a Abs 3: letzter Tag für die Festlegung der Prüfungstermine (28 Tage nach der Bestellung; ob ein Ende am freien
    Tag rückt, ist nicht geregelt). -/
def termineBis (bestellung : Datum) : Option Ende :=
  if Datum.lt bestellung ⟨2008, 9, 1⟩ || Kommission.schuljahr2019 bestellung then none
  else some (Ende.aus (Datum.toTag bestellung + 28) (Regel.art5.verschiebe argKalender false (Datum.toTag bestellung + 28)))

/-- Einlangen am 26. November 2026: der 28. Tag ist der 24. Dezember (§ 33 Abs 2 AVG frei), also Montag, 28. Dezember.
    Bestellung am 27. November 2026: der 28. Tag ist der 25. Dezember, bis zum 28. offen. -/
theorem vier_wochen_grenzen :
    betrauungBis ⟨2026, 11, 26⟩ = some (Datum.toTag ⟨2026, 12, 28⟩) ∧
    betrauungBis ⟨2027, 3, 1⟩ = some (Datum.toTag ⟨2027, 3, 30⟩) ∧
    betrauungBis ⟨2008, 8, 31⟩ = none ∧
    termineBis ⟨2026, 11, 27⟩ = some (.offen (Datum.toTag ⟨2026, 12, 25⟩) (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    termineBis ⟨2027, 3, 2⟩ = some (.am (Datum.toTag ⟨2027, 3, 30⟩)) ∧ termineBis ⟨2008, 8, 31⟩ = none ∧
    betrauungBis ⟨2020, 3, 16⟩ = none ∧ termineBis ⟨2020, 3, 16⟩ = none := by
  decide +kernel

end AustrianLawLean.BRPG.Lehrgang
