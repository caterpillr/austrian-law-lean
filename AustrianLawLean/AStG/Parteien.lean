import AustrianLawLean.AStG.Ablehnung
import AustrianLawLean.AStG.Anwendungsbereich

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Einleitung, Vertretung, Stellungnahme, Vertraulichkeit und Lösungsvorschlag

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), Gesetzesnummer 20009242, Fassung vom 25. Dezember 2026, CC BY 4.0. Fassung:
§ 12 (`NOR40173793`), § 15 (`NOR40173796`), § 16 (`NOR40173797`).

**§ 12 AStG** (`NOR40173793`): Abs 1: „Das Verfahren wird mit dem Einlangen der Beschwerde des Verbrauchers bei der zuständigen
AS-Stelle eingeleitet.“ Abs 3: „Eine Vertretung oder Unterstützung der Parteien durch Rechtsanwälte oder Dritte ist in jedem
Verfahrensstadium zulässig, aber nicht verpflichtend. Über diese Möglichkeit sind die Parteien vor Durchführung des Verfahrens zu
informieren.“ Abs 4: „Zur Vertretung der Parteien gemäß Abs. 3 sind auch Funktionäre und Arbeitnehmer eines der in § 29 Abs. 1 KSchG
genannten Verbände sowie Interessenvertreter im Sinne des § 37 Abs. 3 Z 9 des Mietrechtsgesetzes, BGBl. Nr. 520/1981, berechtigt;
die Funktionäre und Arbeitnehmer bedürfen hiefür einer Befugnis des jeweiligen Verbandes.“ Abs 5: „Die AS-Stelle hat die Parteien zu
benachrichtigen, sobald ihr erstmals alle erforderlichen Informationen und Unterlagen zur Beschwerde vorliegen.“ Abs 6: „Die Parteien
sind berechtigt, innerhalb angemessener, von der AS-Stelle festzusetzender Frist zu Vorbringen der Gegenparteien sowie zu Befunden
und Gutachten von Sachverständigen und zu anderen Beweisergebnissen Stellung zu nehmen.“

**§ 15 AStG** (`NOR40173796`): „(1) Das Verfahren ist nicht öffentlich. (2) Sofern die Parteien nicht anderes vereinbaren, sind die
Schlichter und Mitarbeiter der Schlichtungsstelle zur Verschwiegenheit über alle Tatsachen verpflichtet, die ihnen im Rahmen eines
Schlichtungsverfahrens anvertraut oder sonst bekannt werden. Sie haben die im Rahmen des Schlichtungsverfahrens erstellten oder
ihnen übergebenen Unterlagen vertraulich zu behandeln. (3) Abs. 2 gilt nicht für jene Informationen, die von den AS-Stellen gemäß
§ 4 Abs. 1 Z 1 bis 4 zur Erfüllung der ihnen gesetzlich übertragenen Aufgaben benötigt werden.“

**§ 16 AStG** (`NOR40173797`): „(1) Wird eine Lösung des Streitfalls auf andere Weise nicht erreicht, so kann der Schlichter den
Parteien einen konkreten Vorschlag zu dessen Beilegung unterbreiten. Der Lösungsvorschlag hat sich im Rahmen der Gesetze zu
bewegen. (2) Den Parteien steht es frei, diesem Lösungsvorschlag zuzustimmen. Die Parteien sind vor der Erteilung einer Zustimmung
darüber zu informieren, 1. dass sie die Wahl haben, dem Lösungsvorschlag zuzustimmen oder ihn abzulehnen, 2. dass die Beteiligung am
Verfahren die Möglichkeit nicht ausschließt, die Durchsetzung ihrer Rechte vor Gericht zu suchen, 3. dass der Lösungsvorschlag anders
sein kann als das Ergebnis eines Gerichtsverfahrens und 4. welche Rechtswirkungen die Annahme des Lösungsvorschlags hat. (3) Den
Parteien ist für ihre Zustimmung eine angemessene Überlegungsfrist einzuräumen.“

## Geltungsbeginn

§ 31 Abs 1 AStG: Die §§ 12, 15 und 16 sind erst ab dem 9. Jänner 2016 anzuwenden (`Ablehnung.anwendbarAm`); jede Funktion nimmt den
`stichtag` und liefert davor `none`. Alle drei Paragraphen führt das RIS in einer Fassung.

## Annahmen und Lesarten

* **Stichtag:** `stichtag` ist der Tag des beurteilten Vorgangs (Ablehnung, Bestellung, Vorschlag). Wie Verfahren zu behandeln sind,
  die vor dem 9. Jänner 2016 begonnen haben und danach fortlaufen, sagt § 31 Abs 1 nicht näher; das Modell beurteilt das nicht.
* **Verbandsvertreter (§ 12 Abs 4 gegen Abs 3):** Abs 3 lässt jede dritte Person zur Vertretung zu; Abs 4 nennt Funktionäre und
  Arbeitnehmer der Verbände nach § 29 Abs 1 KSchG eigens und verlangt „hiefür“ eine Befugnis des Verbandes. Ob eine solche Person
  ohne Befugnis wenigstens als „Dritte“ nach Abs 3 auftreten darf, sagt der Text nicht; das Modell gibt `offen`.
* **Interessenvertreter nach § 37 Abs 3 Z 9 MRG:** Die Befugnis verlangt der Halbsatz nur von ‚Funktionären und Arbeitnehmern‘; das
  Modell liest ihn als auf die KSchG-Verbände beschränkt (**Lesart**).
* **Verschwiegenheit (§ 15 Abs 3):** Die Ausnahme nennt nur die Stellen der Z 1 bis 4 des § 4 Abs 1; für die übrigen vier gilt sie
  nicht. Ob eine Information „benötigt“ wird, ist eine Wertung. Braucht eine Stelle der Z 1 bis 4 eine Information, die bei
  einer anderen Stelle liegt, gibt das Modell `offen`. Die Vereinbarung der Parteien (Abs 2) kann die Pflicht in jede
  Richtung ändern; hier ist nur erfasst, ob sie die Pflicht für die Information aufhebt.
* **Lösungsvorschlag (§ 16):** `vorschlagMoeglich` prüft die Voraussetzung des Abs 1 Satz 1, `vorgabenEingehalten` die Vorgaben für
  die Zustimmung (Abs 2 Satz 2, Abs 3). Welche Folge ein Verstoß für eine erteilte Zustimmung hat, sagt das Gesetz nicht; das Modell
  spricht deshalb nicht von Wirksamkeit. Ob sich der Vorschlag „im Rahmen der Gesetze“ bewegt (Abs 1 Satz 2), ist Wertung.

## Rechtsprechung

Keine. Abfragen am 25. Dezember 2026: `ris.py judikatur "AStG §12"` und `"AStG §16"` (Justiz): kein Treffer; siehe `AStG.Ablehnung`.
Materialien nicht gelesen.

## Befunde

* **Ein Fristende an einem freien Tag lässt die Stellungnahme offen (`stellungnahme_freier_tag`):** Endet die gesetzte Frist an
  einem Samstag, ist eine Stellungnahme am Montag weder feststehend gedeckt noch feststehend verspätet.

## Nicht modelliert

* § 12 Abs 2 und 7 (Freiwilligkeit) stehen in `AStG.Verfahren.teilnahmeFrei`; die Information vor dem Verfahren über die
  Möglichkeit des Abbruchs und der Vertretung steht in `vorabInformiert`, ihre Form nicht.
* § 15 Abs 1 (Verfahren nicht öffentlich) und die Folgen eines Verstoßes gegen die Verschwiegenheit nach Abs 2.

@nicht-modelliert 20009242/p12/abs2/satz1-2: Freiwilligkeit und Abbruch stehen in `AStG.Verfahren.teilnahmeFrei`.
@nicht-modelliert 20009242/p12/abs7: ebenda (abweichende Vereinbarung oder Regel für Unternehmer).
@nicht-modelliert 20009242/p15/abs1: Das Verfahren ist nicht öffentlich; keine Rechtsfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 Abs 1 und 3 bis 6, 15, 16 AStG (Einleitung, Vertretung, Stellungnahme, Vertraulichkeit, Lösungsvorschlag; keine Rechtsprechung im RIS) | `stellungnahme_freier_tag`

namespace AustrianLawLean.AStG.Parteien

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AStG.Ablehnung
open AustrianLawLean.AStG.Anwendungsbereich (Stelle)

/-! ## § 12 Abs 1: Einleitung -/

/-- **§ 12 Abs 1 AStG:** Ist das Verfahren am `stichtag` eingeleitet? Es braucht das Einlangen bei der zuständigen Stelle (`einlangen`
    ist der Tag, `none`: nicht eingelangt). `none` vor dem 9. Jänner 2016, auch bei einer vorher eingelangten Beschwerde
    (§ 31 Abs 1, wie `AStG.Ablehnung.ablehnbar`).

    @key 20009242/p12/abs1 -/
def eingeleitet (stichtag : Datum) (einlangen : Option Datum) (beiZustaendigerStelle : Bool) : Option Bool :=
  if anwendbarAm stichtag && einlangen.all anwendbarAm then
    some (beiZustaendigerStelle && match einlangen with | some e => Datum.le e stichtag | none => false)
  else none

/-- **Satz (ausgewiesen: Entfaltung der Definition):** Ab 2016 ist das Verfahren genau dann eingeleitet, wenn die Beschwerde bei der
    zuständigen Stelle ab dem 9. Jänner 2016 und spätestens am Stichtag eingelangt ist. -/
theorem eingeleitet_gdw (s : Datum) (e : Option Datum) (z : Bool) (hd : anwendbarAm s = true) :
    eingeleitet s e z = some true ↔ z = true ∧ ∃ d, e = some d ∧ anwendbarAm d = true ∧ Datum.le d s = true := by
  cases e with
  | none => simp [eingeleitet, hd]
  | some d => cases h : anwendbarAm d <;> simp [eingeleitet, hd, h]

example : eingeleitet ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) true = some true ∧
    eingeleitet ⟨2027, 3, 1⟩ (some ⟨2027, 3, 2⟩) true = some false ∧
    eingeleitet ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) false = some false ∧
    eingeleitet ⟨2027, 3, 1⟩ none true = some false ∧ eingeleitet ⟨2016, 1, 8⟩ none true = none ∧
    eingeleitet ⟨2027, 3, 1⟩ (some ⟨2015, 12, 1⟩) true = none := by decide

/-! ## § 12 Abs 3 und 4: Vertretung -/

/-- Wer eine Partei vertritt oder unterstützt. -/
inductive Vertreter where
  /-- Niemand: Die Partei handelt selbst. -/
  | niemand
  /-- Ein Rechtsanwalt oder eine Rechtsanwältin. -/
  | rechtsanwalt
  /-- Funktionär oder Arbeitnehmer eines Verbandes nach § 29 Abs 1 KSchG; `befugt`: Der Verband hat die Befugnis erteilt. -/
  | verband (befugt : Bool)
  /-- Interessenvertreter nach § 37 Abs 3 Z 9 MRG. -/
  | mietrechtsInteressenvertreter
  /-- Eine sonstige dritte Person. -/
  | dritter
  deriving DecidableEq, Repr

/-- **§ 12 Abs 3 und 4 AStG:** Darf der Vertreter in diesem Verfahren auftreten? `offen` beim Verbandsvertreter ohne Befugnis (siehe
    Kopf). `none` vor dem 9. Jänner 2016.

    @key 20009242/p12/abs3/satz1
    @key 20009242/p12/abs4 -/
def vertretungZulaessig (stichtag : Datum) : Vertreter → Option Wertung
  | v =>
    if anwendbarAm stichtag then
      some (match v with
        | .verband false => .offen
        | _ => .ja)
    else none

/-- **Satz (ausgewiesen: Entfaltung der Definition):** Die Partei muss sich nicht vertreten lassen; selbst zu handeln ist zulässig. -/
theorem vertretung_nie_pflicht (s : Datum) (hd : anwendbarAm s = true) : vertretungZulaessig s .niemand = some .ja := by
  simp [vertretungZulaessig, hd]

example : vertretungZulaessig ⟨2027, 1, 1⟩ .rechtsanwalt = some .ja ∧
    vertretungZulaessig ⟨2027, 1, 1⟩ (.verband true) = some .ja ∧
    vertretungZulaessig ⟨2027, 1, 1⟩ (.verband false) = some .offen ∧
    vertretungZulaessig ⟨2027, 1, 1⟩ .mietrechtsInteressenvertreter = some .ja ∧
    vertretungZulaessig ⟨2027, 1, 1⟩ .dritter = some .ja ∧
    vertretungZulaessig ⟨2016, 1, 8⟩ .dritter = none := by decide

/-- **§ 12 Abs 3 Satz 2 und Abs 2 Satz 3 AStG:** Sind die Parteien vor der Durchführung über Abbruch und Vertretung informiert?

    @key 20009242/p12/abs3/satz2
    @key 20009242/p12/abs2/satz3 -/
def vorabInformiert (stichtag : Datum) (ueberAbbruch ueberVertretung : Bool) : Option Bool :=
  if anwendbarAm stichtag then some (ueberAbbruch && ueberVertretung) else none

example : vorabInformiert ⟨2027, 1, 1⟩ true true = some true ∧ vorabInformiert ⟨2027, 1, 1⟩ true false = some false ∧
    vorabInformiert ⟨2027, 1, 1⟩ false true = some false ∧ vorabInformiert ⟨2015, 1, 1⟩ true true = none := by decide

/-! ## § 12 Abs 5 und 6: Benachrichtigung und Stellungnahme -/

/-- **§ 12 Abs 5 AStG:** Ist die Benachrichtigung über die Vollständigkeit fällig? Ab dem Tag, an dem erstmals alles vorliegt
    (`vollstaendigSeit`). `none` vor dem 9. Jänner 2016, auch wenn schon vorher alles vorlag (§ 31 Abs 1).

    @key 20009242/p12/abs5 -/
def benachrichtigungFaellig (stichtag : Datum) (vollstaendigSeit : Option Datum) : Option Bool :=
  if anwendbarAm stichtag && vollstaendigSeit.all anwendbarAm then
    some (match vollstaendigSeit with | some v => Datum.le v stichtag | none => false)
  else none

example : benachrichtigungFaellig ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) = some true ∧
    benachrichtigungFaellig ⟨2027, 3, 1⟩ (some ⟨2027, 3, 2⟩) = some false ∧
    benachrichtigungFaellig ⟨2027, 3, 1⟩ none = some false ∧ benachrichtigungFaellig ⟨2015, 3, 1⟩ none = none := by decide

/-- **§ 12 Abs 6 AStG:** Ist die Stellungnahme vom Recht der Partei gedeckt? `ja`, wenn sie innerhalb der von der Stelle festgesetzten
    Frist eingeht (`fristende`, letzter Tag). Endet die Frist an einem freien Tag, sagt das Gesetz zur Verschiebung nichts: Bis zum
    nächsten Werktag ist das Ergebnis `offen` (`AStG.Verfahren.fristende`, wie bei den anderen Fristen des Gesetzes). Danach `nein`, wenn
    die Frist angemessen ist (ob die Stelle die Stellungnahme trotzdem berücksichtigen darf, sagt das Gesetz nicht), sonst `offen`.
    `none`, wenn Stichtag, Eingang oder Fristende vor dem 9. Jänner 2016 liegen (§ 31 Abs 1).

    @key 20009242/p12/abs6 -/
def stellungnahmeGedeckt (stichtag : Datum) (eingang fristende : Datum) (angemessen : Wertung) : Option Wertung :=
  if anwendbarAm stichtag && anwendbarAm eingang && anwendbarAm fristende then
    some (if Datum.le eingang fristende then .ja
      else match (Verfahren.fristende fristende).rechtzeitig eingang.toTag, angemessen with
        | .ja, _ => .ja
        | .nein, .ja => .nein
        | _, _ => .offen)
  else none

/-- **Satz (ausgewiesen: Entfaltung der Definition):** Feststehend nicht vom Recht gedeckt ist eine Stellungnahme genau dann, wenn
    sie nach dem rechnerischen und auch nach dem verschobenen Fristende eingeht und die Frist angemessen ist. -/
theorem nicht_gedeckt_gdw (s e f : Datum) (a : Wertung) (hd : anwendbarAm s = true) (he : anwendbarAm e = true)
    (hf : anwendbarAm f = true) :
    stellungnahmeGedeckt s e f a = some .nein ↔
      Datum.le e f = false ∧ (Verfahren.fristende f).rechtzeitig e.toTag = .nein ∧ a = .ja := by
  unfold stellungnahmeGedeckt
  cases h : Datum.le e f <;> cases hr : (Verfahren.fristende f).rechtzeitig e.toTag <;> cases a <;> simp [hd, he, hf]

/-- Fristende Samstag, 15. Jänner 2028: Eingang am Montag, dem 17., ist offen, am Dienstag nicht mehr gedeckt. -/
theorem stellungnahme_freier_tag :
    stellungnahmeGedeckt ⟨2028, 1, 18⟩ ⟨2028, 1, 15⟩ ⟨2028, 1, 15⟩ .ja = some .ja ∧
    stellungnahmeGedeckt ⟨2028, 1, 18⟩ ⟨2028, 1, 17⟩ ⟨2028, 1, 15⟩ .ja = some .offen ∧
    stellungnahmeGedeckt ⟨2028, 1, 18⟩ ⟨2028, 1, 18⟩ ⟨2028, 1, 15⟩ .ja = some .nein := by decide +kernel

example : stellungnahmeGedeckt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja ∧
    stellungnahmeGedeckt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ .ja = some .nein ∧
    stellungnahmeGedeckt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ .nein = some .offen ∧
    stellungnahmeGedeckt ⟨2016, 1, 8⟩ ⟨2016, 1, 8⟩ ⟨2016, 1, 8⟩ .ja = none ∧
    stellungnahmeGedeckt ⟨2027, 3, 1⟩ ⟨2015, 3, 1⟩ ⟨2027, 3, 1⟩ .ja = none ∧
    stellungnahmeGedeckt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2015, 3, 1⟩ .ja = none := by decide +kernel

/-! ## § 15: Vertraulichkeit -/

/-- **§ 15 Abs 3 AStG:** Die Stellen der Z 1 bis 4 des § 4 Abs 1.

    @key 20009242/p15/abs3 -/
def stelleZ1bis4 : Stelle → Bool
  | .energieControl | .telekom | .post | .passagiere => true
  | _ => false

/-- **§ 15 Abs 2 und 3 AStG:** Sind Schlichter und Mitarbeiter der Stelle `stelle` zur Verschwiegenheit über die Information
    verpflichtet? `vereinbartAufgehoben`: Die Parteien haben vereinbart, dass die Pflicht für diese Information nicht gilt (Abs 2
    „anderes“; eine strengere Vereinbarung ist `false`). `benoetigtVon` ist die AS-Stelle, die die Information braucht, `benoetigt`,
    ob sie sie zur Erfüllung ihrer gesetzlichen Aufgaben benötigt (Wertung). Braucht eine Stelle der Z 1 bis 4 die Information einer
    anderen Stelle, sagt der Wortlaut nicht, ob auch deren Schlichter befreit sind (**Lesart offen**). `none` vor dem 9. Jänner 2016.

    @key 20009242/p15/abs2 -/
def verschwiegen (stichtag : Datum) (stelle : Stelle) (vereinbartAufgehoben : Bool) (benoetigtVon : Stelle) (benoetigt : Wertung) :
    Option Wertung :=
  if anwendbarAm stichtag then
    some (if vereinbartAufgehoben then .nein
      else if stelleZ1bis4 benoetigtVon then
        if stelle = benoetigtVon then Wertung.nicht benoetigt
        else if benoetigt = .nein then .ja else .offen
      else .ja)
  else none

/-- **Satz (ausgewiesen: Entfaltung der Definition; Ausnahme nur für Z 1 bis 4):** Ohne abweichende Vereinbarung bleibt die Pflicht,
    wenn die Information von einer anderen Stelle gebraucht wird, gleich wie dringend. -/
theorem ausnahme_nur_z1_bis_z4 (s : Datum) (st v : Stelle) (b : Wertung) (hd : anwendbarAm s = true)
    (h : stelleZ1bis4 v = false) : verschwiegen s st false v b = some .ja := by
  simp [verschwiegen, hd, h]

example : verschwiegen ⟨2027, 1, 1⟩ .energieControl false .energieControl .ja = some .nein ∧
    verschwiegen ⟨2027, 1, 1⟩ .telekom false .telekom .nein = some .ja ∧
    verschwiegen ⟨2027, 1, 1⟩ .post false .post .offen = some .offen ∧
    verschwiegen ⟨2027, 1, 1⟩ .passagiere false .passagiere .ja = some .nein ∧
    verschwiegen ⟨2027, 1, 1⟩ .kreditwirtschaft false .energieControl .ja = some .offen ∧
    verschwiegen ⟨2027, 1, 1⟩ .kreditwirtschaft false .energieControl .nein = some .ja ∧
    verschwiegen ⟨2027, 1, 1⟩ .kreditwirtschaft false .kreditwirtschaft .ja = some .ja ∧
    verschwiegen ⟨2027, 1, 1⟩ .internetOmbudsmann true .internetOmbudsmann .nein = some .nein ∧
    verschwiegen ⟨2015, 1, 1⟩ .post false .post .ja = none := by decide

/-! ## § 16: Lösungsvorschlag -/

/-- **§ 16 Abs 1 AStG:** Darf der Schlichter diesen Lösungsvorschlag unterbreiten? Die Befugnis („so kann“) besteht, wenn die Lösung auf
    andere Weise nicht erreicht wird; er hat sich im Rahmen der Gesetze zu bewegen (`imRahmenDerGesetze`, Wertung). Bei anders
    erreichter Lösung `nein` (**Lesart**: die Befugnis ist an die Bedingung geknüpft; nach einer Einigung ist das Verfahren zu
    schließen, § 17 Abs 1 Z 5).

    @key 20009242/p16/abs1 -/
def vorschlagMoeglich (stichtag : Datum) (andersGeloest : Bool) (imRahmenDerGesetze : Wertung) : Option Wertung :=
  if anwendbarAm stichtag then some (if andersGeloest then .nein else imRahmenDerGesetze) else none

/-- **Satz (gelöster Streit):** Ausgewiesen (Entfaltung der Definition): Ist der Streit anders gelöst, besteht die Befugnis nicht. -/
theorem kein_vorschlag_bei_loesung (s : Datum) (w : Wertung) (hd : anwendbarAm s = true) :
    vorschlagMoeglich s true w = some .nein := by
  simp [vorschlagMoeglich, hd]

example : vorschlagMoeglich ⟨2027, 1, 1⟩ false .ja = some .ja ∧ vorschlagMoeglich ⟨2027, 1, 1⟩ false .offen = some .offen ∧
    vorschlagMoeglich ⟨2027, 1, 1⟩ false .nein = some .nein ∧ vorschlagMoeglich ⟨2015, 1, 1⟩ false .ja = none := by decide

/-- Die vier Informationen des § 16 Abs 2 Satz 2. -/
structure Aufklaerung where
  /-- Z 1: Wahl, zuzustimmen oder abzulehnen. -/
  wahl : Bool
  /-- Z 2: Der Rechtsweg bleibt offen. -/
  rechtsweg : Bool
  /-- Z 3: Das Ergebnis eines Gerichtsverfahrens kann anders sein. -/
  anderesErgebnisMoeglich : Bool
  /-- Z 4: Rechtswirkungen der Annahme. -/
  rechtswirkungen : Bool

/-- Alle vier Informationen wurden gegeben. -/
def Aufklaerung.vollstaendig (a : Aufklaerung) : Bool :=
  a.wahl && a.rechtsweg && a.anderesErgebnisMoeglich && a.rechtswirkungen

/-- **§ 16 Abs 2 Satz 2 und Abs 3 AStG:** Sind die Vorgaben vor der Zustimmung eingehalten? Vollständige Information und eine
    angemessene Überlegungsfrist (Wertung). `none` vor dem 9. Jänner 2016.

    @key 20009242/p16/abs2
    @key 20009242/p16/abs3 -/
def vorgabenEingehalten (stichtag : Datum) (a : Aufklaerung) (fristAngemessen : Wertung) : Option Wertung :=
  if anwendbarAm stichtag then some (Wertung.und (Wertung.ofBool a.vollstaendig) fristAngemessen) else none

/-- **Satz (ausgewiesen: Entfaltung der Definition):** Die Vorgaben sind genau dann feststehend eingehalten, wenn alle vier Informationen gegeben
    sind und die Frist angemessen ist. -/
theorem vorgaben_gdw (s : Datum) (a : Aufklaerung) (w : Wertung) (hd : anwendbarAm s = true) :
    vorgabenEingehalten s a w = some .ja ↔
      a.wahl = true ∧ a.rechtsweg = true ∧ a.anderesErgebnisMoeglich = true ∧ a.rechtswirkungen = true ∧ w = .ja := by
  obtain ⟨a1, a2, a3, a4⟩ := a
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases w <;>
    simp [vorgabenEingehalten, hd, Aufklaerung.vollstaendig, Wertung.und, Wertung.ofBool]

example : vorgabenEingehalten ⟨2027, 1, 1⟩ ⟨true, true, true, true⟩ .ja = some .ja ∧
    vorgabenEingehalten ⟨2027, 1, 1⟩ ⟨true, false, true, true⟩ .ja = some .nein ∧
    vorgabenEingehalten ⟨2027, 1, 1⟩ ⟨true, true, true, true⟩ .offen = some .offen ∧
    vorgabenEingehalten ⟨2015, 1, 1⟩ ⟨true, true, true, true⟩ .ja = none := by decide

end AustrianLawLean.AStG.Parteien
