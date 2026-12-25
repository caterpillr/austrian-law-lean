import AustrianLawLean.UWG.SchwarzeListe
import AustrianLawLean.UWG.VertriebUndAuszeichnungen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ausverkauf wegen Schließung, Umzug oder Katastrophe (§§ 33a bis 33c UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 33a (`NOR40279749`), § 33b (`NOR40152569`), § 33c (`NOR40152570`). Frühere Fassungen: § 33a `NOR12036007`, `NOR40091904`, `NOR40152568`; § 33b `NOR12036008`.

* **„Wir schließen!“ oder „Wir ziehen um!“ mit Ausverkauf** braucht vorher eine Bewilligung der Bezirksverwaltungsbehörde.
* **Nach Brand oder Hochwasser** genügt eine Anzeige vor Beginn.
* **Schlussverkauf, Lagerräumung, Rabattaktion:** Dafür braucht man nichts. Die Werbung muss nur stimmen.
* **Wer den Ausverkauf wegen Schließung bewilligt bekommt,** verliert danach die Gewerbeberechtigung und darf drei Jahre lang in derselben Gemeinde kein gleichartiges Geschäft führen.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm: Zu §§ 33a, 33b und 33c sind alle Treffer gelesen (Justiz, VwGH, VfGH). Volltexte: OGH 4 Ob 15/13d, VwGH 2011/04/0045, EuGH C-206/11. Alle betreffen die Fassung bis 11. Juli 2013. Damals brauchte fast jeder Ausverkauf eine Bewilligung.

* **EuGH C-206/11** (Köck), Rn 46: Es darf nicht dazu kommen, »dass eine Geschäftspraxis – ohne dass sie auf ihre Unlauterkeit geprüft würde – allein deshalb verboten wird, weil sie nicht von der zuständigen Behörde vorab genehmigt wurde.« Rn 45: Eine Pflicht zur Bewilligung selbst ist möglich.
* **VwGH 2011/04/0045:** Auch die Strafe ist verdrängt, soweit sie »nur deshalb« droht, weil die Ankündigung nicht vorab bewilligt war.
* **OGH RS0128817:** Unzulässig sind Ankündigungen nur, »wenn sie nach den Kriterien der Art 5 bis 9 RL-UGP irreführenden, aggressiven oder sonst unlauteren Charakter haben.«
* **OGH RS0125440:** Der gewerberechtliche Geschäftsführer ist auch dafür verantwortlich, dass die Regeln über den Ausverkauf eingehalten werden.

**Materialien** (Auslegungshilfe): ErläutRV 2338 BlgNR XXIV. GP: Bewilligungspflichtig sind ‚nur jene Ankündigungen von Ausverkäufen, in welchen behauptet wird, dass der Unternehmer demnächst das Geschäft aufgeben oder verlegen wird‘, auch wenn nur ein Teil der Waren betroffen ist. Zu Abs 6: Der beschleunigte Verkauf muss wegen des Ereignisses erforderlich sein; ein kleiner Wasserschaden im Nebenraum genügt nicht.

## Spannungen

### § 33c straft die Ankündigung ohne Bewilligung auch dann, wenn sie stimmt
**Art:** Unionsrecht

**Wortlaut:** § 33a Abs 1 UWG: Die Ankündigung ‚ist nur mit Bewilligung der nach dem Standort des Ausverkaufs zuständigen Bezirksverwaltungsbehörde zulässig.‘ § 33c UWG: „Wer den Bestimmungen der §§ 33a Abs. 1, 5 und 6 und 33b Abs. 1 und 3 zuwiderhandelt, begeht eine Verwaltungsübertretung“ (`NOR40152570`).

**Rechtsprechung:** EuGH C-206/11 (Köck), Rn 46, und VwGH 2011/04/0045 zur früheren Fassung: Ein Verbot oder eine Strafe nur wegen der fehlenden Bewilligung verträgt sich nicht mit der Richtlinie 2005/29/EG, wenn niemand prüft, ob die Ankündigung unlauter ist.

**Modell:** Ist die Ankündigung unlauter, etwa weil gar nicht geschlossen wird, antwortet `strafbarOhneVerfahren` mit `ja`. Stimmt sie, antwortet es mit `offen` (`uwg_ausverkauf_strafe`): Der Wortlaut straft, eine Entscheidung zur neuen Fassung wurde nicht gefunden.

## Befunde

* **Vier Gründe, drei Wege** (`uwg_ausverkauf_verfahren`): Schließung und Umzug brauchen eine Bewilligung, ein Elementarereignis eine Anzeige, alles andere nichts.
* **Nur die Schließung kostet das Gewerbe** (`uwg_gewerbe_endet`), der Umzug nicht.
* **Drei Jahre Sperre, auch über eine Gesellschaft** (`uwg_drei_jahre_sperre`): Als Angestellter darf man im selben Ort weiterarbeiten, als Kommanditist nicht beteiligt sein.
* **Die Behörde hat einen Monat** (`uwg_ausverkauf_fristen`).
* **Strafe auch danach** (`uwg_ausverkauf_verstoesse`): Wer trotz Bewilligung falsch ankündigt oder die Sperre missachtet, zahlt ebenso bis zu 2.900 Euro.

## Auslegung

* **Umzug mit „gänzlicher Auflassung“:** § 33b Abs 1 spricht nur von der gänzlichen Auflassung des Geschäfts. Beim Umzug endet das Gewerbe daher nicht nach § 33b.
* **Drei Jahre:** Sie laufen vom Tag nach dem Ende des Verkaufszeitraums bis zum gleichen Tag drei Jahre später. Ein Wochenende am Ende verlängert ein Verbot nicht.
* **Frist der Behörde:** Fällt der letzte Tag auf ein Wochenende, ist offen, ob § 33 Abs 2 AVG sie verlängert. In den Tagen dazwischen antwortet das Modell `offen`.
* **Fehlende Anzeige nach einem Elementarereignis:** § 33c nennt § 33a Abs 6 ausdrücklich, daher antwortet das Modell mit `ja`. EuGH C-206/11 und VwGH 2011/04/0045 betreffen nur die Genehmigung vorab. Ob ihr Gedanke auch für die bloße Anzeige oder für fehlende Angaben nach Abs 5 gilt, ist nicht entschieden.
* **Unvollständiges Ansuchen:** Die Behörde muss es verbessern lassen (§ 13 Abs 3 AVG). Das Modell antwortet bis dahin `offen`.
* **Ohne Bewilligung angekündigt** (§ 33b Abs 3): Gewerbe und Sperre richten sich nach denselben Regeln wie die Strafe. Stimmt die Ankündigung, ist auch das `offen`.

## Zeitlicher Bereich

* §§ 33a bis 33c gelten so seit 12. Juli 2013. § 33a Abs 7 sagt seit 27. September 2026 „Unternehmer“ statt „Gewerbetreibender“. Ältere Fassungen sind nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p33a/abs1/z5: Zustimmung des Verpächters; sie betrifft nur Pächter, die vor der Gewerberechtsnovelle 2002 bestellt wurden.
* @nicht-modelliert p33a/abs4: Inhalt des Bescheids; die Angaben sind dieselben wie im Ansuchen.
* Welche Unterlagen genügen, um einen Grund glaubhaft zu machen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33a, 33b, 33c UWG, EuGH C-206/11, VwGH 2011/04/0045, OGH RS0128817 (Ausverkauf wegen Schließung, Umzug oder Elementarereignis: Bewilligung, Anzeige, Untersagung, Ende der Gewerbeberechtigung, Sperre für drei Jahre) | `uwg_ausverkauf_verfahren`, `uwg_ausverkauf_bewilligung`, `uwg_ausverkauf_fristen`, `uwg_ausverkauf_ankuendigung`, `uwg_ausverkauf_strafe`, `uwg_ausverkauf_untersagen`, `uwg_gewerbe_endet`, `uwg_drei_jahre_sperre`, `uwg_ausverkauf_verstoesse`, `uwg_sperre_ausnahme`

namespace AustrianLawLean.UWG.Ausverkauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Welches Verfahren? (§ 33a Abs 1 bis 3 und 6) -/

/-- Womit der Ausverkauf beworben wird. -/
inductive Grund where
  /-- „Wir schließen!“: Das Geschäft wird ganz aufgegeben. -/
  | schliessung
  /-- „Wir ziehen um!“ -/
  | umzug
  /-- Hochwasser, Brand oder Ähnliches. -/
  | elementarereignis
  /-- Etwas anderes, etwa Saisonende oder zu volles Lager. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was der Unternehmer vor der Ankündigung tun muss. -/
inductive Verfahren where
  /-- Bewilligung holen. -/
  | bewilligung
  /-- Anzeigen, bevor der Ausverkauf beginnt. -/
  | anzeige
  /-- Nichts. -/
  | keines
  deriving DecidableEq, Repr

/-- § 33a Abs 1 und 6: Welches Verfahren ist nötig?
    * @key p33a/abs1/satz1
    * @key p33a/abs6/satz1 -/
def Grund.verfahren : Grund → Verfahren
  | .schliessung | .umzug => .bewilligung
  | .elementarereignis => .anzeige
  | .sonstiger => .keines

/-- Schließung und Umzug brauchen eine Bewilligung, ein Brand eine Anzeige, der Winterschlussverkauf nichts. -/
theorem uwg_ausverkauf_verfahren : [Grund.schliessung, .umzug, .elementarereignis, .sonstiger].map Grund.verfahren = [.bewilligung, .bewilligung, .anzeige, .keines] := by
  decide

/-- Die Angaben im Ansuchen oder in der Anzeige (§ 33a Abs 1 Z 1 bis 4 und Abs 6). -/
structure Eingabe where
  /-- Z 1: Waren nach Menge, Beschaffenheit und Verkaufswert. -/
  waren : Bool
  /-- Z 2: genauer Standort. -/
  standort : Bool
  /-- Z 3: Zeitraum. -/
  zeitraum : Bool
  /-- Z 4 oder Abs 6 Satz 2: die Gründe mit Unterlagen. -/
  gruendeBelegt : Bool
  deriving DecidableEq, Repr

/-- § 33a Abs 1 Satz 2 und Abs 6 Satz 2: Ist die Eingabe vollständig? `schriftlich` verlangt das Gesetz nur für das Ansuchen um Bewilligung.
    * @key p33a/abs1/satz2, p33a/abs1/z1-4
    * @key p33a/abs6/satz2 -/
def Eingabe.vollstaendig (e : Eingabe) (v : Verfahren) (schriftlich : Bool) : Bool :=
  e.waren && e.standort && e.zeitraum && e.gruendeBelegt && (schriftlich || decide (v ≠ .bewilligung))

/-- § 33a Abs 3: Muss die Behörde die Ankündigung bewilligen? `grundLiegtVor`: Das Geschäft wird wirklich aufgegeben oder verlegt. Sonst wäre die Ankündigung nach Z 15 des Anhangs verboten (`SchwarzeListe.Fall.geschaeftsaufgabe`), und die Behörde muss sie ablehnen.
    * @key p33a/abs3 -/
def bewilligung (vollstaendig : Bool) (grundLiegtVor : Wertung) : Ausgang :=
  match (SchwarzeListe.Fall.geschaeftsaufgabe .ja (nicht grundLiegtVor)).erfuellt with
  | .ja => .ausgeschlossen
  | .nein => if vollstaendig then .besteht else .offen
  | .offen => .offen

/-- Wer wirklich schließt und alles belegt, bekommt die Bewilligung. Wer nur so tut, nicht. Fehlen Unterlagen, ist die Sache offen. -/
theorem uwg_ausverkauf_bewilligung :
    let e : Eingabe := ⟨true, true, true, true⟩
    e.vollstaendig .bewilligung true = true ∧ e.vollstaendig .bewilligung false = false ∧ e.vollstaendig .anzeige false = true ∧ { e with waren := false }.vollstaendig .bewilligung true = false ∧ { e with standort := false }.vollstaendig .bewilligung true = false ∧ { e with zeitraum := false }.vollstaendig .bewilligung true = false ∧ { e with gruendeBelegt := false }.vollstaendig .bewilligung true = false ∧
    bewilligung true .ja = .besteht ∧ bewilligung false .ja = .offen ∧ bewilligung true .nein = .ausgeschlossen ∧ bewilligung false .nein = .ausgeschlossen ∧ bewilligung true .offen = .offen := by
  decide

/-- § 33a Abs 2 Satz 2: Hat die Behörde rechtzeitig entschieden, also binnen einem Monat nach dem Einlangen? `none`: Die Entscheidung läge vor dem Ansuchen.
    * @key p33a/abs2/satz2 -/
def entscheidungRechtzeitig (eingelangt entscheidung : Datum) : Option Wertung :=
  if Datum.lt entscheidung eingelangt then none else some (rechtzeitigMitOderOhneVerschiebung (eingelangt.plusMonate 1) entscheidung)

/-- § 33a Abs 2 Satz 1 und § 33b Abs 2 Satz 2: Hat die Wirtschaftskammer ihr Gutachten rechtzeitig abgegeben? Zwei Wochen zum Ausverkauf, vier Wochen zu einer Ausnahme von der Sperre. Sie zählen ab der Aufforderung. `none`: Es läge vor der Aufforderung.
    * @key p33a/abs2/satz1
    * @key p33b/abs2/satz2 -/
def gutachtenRechtzeitig (zurAusnahme : Bool) (aufgefordert abgegeben : Datum) : Option Wertung :=
  if Datum.lt abgegeben aufgefordert then none else some (rechtzeitigMitOderOhneVerschiebung (aufgefordert.plusTage (if zurAusnahme then 28 else 14)) abgegeben)

/-- Das Ansuchen langt am 2. November 2026 ein: Die Behörde muss bis 2. Dezember entscheiden. Langt es am 13. November ein, endet der Monat am Sonntag, dem 13. Dezember; am Montag ist es offen, am Dienstag zu spät. Die Kammer hat zwei Wochen, zu einer Ausnahme vier. -/
theorem uwg_ausverkauf_fristen :
    entscheidungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 2⟩ = some .ja ∧ entscheidungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 3⟩ = some .nein ∧ entscheidungRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 13⟩ = some .ja ∧ entscheidungRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 14⟩ = some .offen ∧ entscheidungRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 15⟩ = some .nein ∧
    entscheidungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 1⟩ = none ∧ entscheidungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ = some .ja ∧
    gutachtenRechtzeitig false ⟨2026, 11, 3⟩ ⟨2026, 11, 17⟩ = some .ja ∧ gutachtenRechtzeitig false ⟨2026, 11, 3⟩ ⟨2026, 11, 18⟩ = some .nein ∧ gutachtenRechtzeitig true ⟨2026, 11, 3⟩ ⟨2026, 12, 1⟩ = some .ja ∧ gutachtenRechtzeitig true ⟨2026, 11, 3⟩ ⟨2026, 12, 2⟩ = some .nein ∧ gutachtenRechtzeitig true ⟨2026, 11, 3⟩ ⟨2026, 11, 2⟩ = none ∧ gutachtenRechtzeitig false ⟨2026, 11, 3⟩ ⟨2026, 11, 3⟩ = some .ja := by
  decide +kernel

/-! ## Ankündigung, Strafe, Untersagung (§§ 33a Abs 5 und 7, 33c) -/

/-- § 33a Abs 5: Ist die bewilligte Ankündigung richtig gemacht? Sie muss Gründe, Zeitraum und die Waren allgemein nennen und dem Bescheid entsprechen.
    * @key p33a/abs5 -/
def ankuendigungRichtig (gruende zeitraum waren : Bool) (wieImBescheid : Wertung) : Wertung := und (ofBool (gruende && zeitraum && waren)) wieImBescheid

/-- ‚Totalabverkauf wegen Schließung, 7. bis 31. Jänner, alle Möbel‘ genügt, wenn es dem Bescheid entspricht. Fehlt eine Angabe oder steht etwas anderes im Bescheid, ist es falsch. -/
theorem uwg_ausverkauf_ankuendigung :
    ankuendigungRichtig true true true .ja = .ja ∧ ankuendigungRichtig true true true .nein = .nein ∧ ankuendigungRichtig false true true .ja = .nein ∧ ankuendigungRichtig true false true .ja = .nein ∧ ankuendigungRichtig true true false .ja = .nein := by
  decide

/-- § 33c mit § 33a Abs 1 und 6: Ist strafbar, wer den Ausverkauf ankündigt? `erledigt`: Er hat die Bewilligung oder hat rechtzeitig angezeigt. `unlauter`: Die Ankündigung ist nach den allgemeinen Regeln oder der schwarzen Liste unlauter. Bei fehlender Bewilligung kommt es darauf an, weil Wortlaut und Unionsrecht uneins sind (siehe Spannungen). Bei fehlender Anzeige gilt der Wortlaut. Hier geht es nur um das fehlende Verfahren; alle Fälle des § 33c rechnet `strafbar33c`. -/
def strafbarOhneVerfahren (g : Grund) (erledigt : Bool) (unlauter : Wertung) : Wertung :=
  if erledigt then .nein else match g.verfahren with
    | .keines => .nein
    | .anzeige => .ja
    | .bewilligung => oder unlauter .offen

/-- Wer „Wir schließen!“ ohne Bewilligung plakatiert und gar nicht schließt, ist strafbar. Schließt er wirklich, ist es offen. Wer den Ausverkauf nach einem Brand nicht anzeigt, ist strafbar. Mit Bewilligung oder beim Winterschlussverkauf gibt es diese Strafe nicht. -/
theorem uwg_ausverkauf_strafe :
    let gelogen := (SchwarzeListe.Fall.geschaeftsaufgabe .ja .ja).erfuellt
    strafbarOhneVerfahren .schliessung false gelogen = .ja ∧ strafbarOhneVerfahren .schliessung false .nein = .offen ∧ strafbarOhneVerfahren .schliessung true gelogen = .nein ∧ strafbarOhneVerfahren .elementarereignis false .nein = .ja ∧ strafbarOhneVerfahren .elementarereignis true .nein = .nein ∧ strafbarOhneVerfahren .sonstiger false .ja = .nein := by
  decide

/-- § 33a Abs 7: Muss die Behörde weitere Ankündigungen verbieten? Nur bei einem Ausverkauf nach Abs 1 oder 6, der gegen §§ 1, 1a, 2 oder den Anhang verstößt, auch wenn er bewilligt ist.
    * @key p33a/abs7 -/
def untersagung (g : Grund) (unlauter : Wertung) : Ausgang := if g.verfahren = .keines then .nichtGeregelt else folgeWenn unlauter

/-- Der Ausverkauf „nach dem Brand“, der gar keinen Schaden angerichtet hat, ist zu untersagen. Gegen eine falsche Rabattaktion geht die Behörde nicht nach § 33a vor; dagegen kann man klagen. -/
theorem uwg_ausverkauf_untersagen :
    untersagung .elementarereignis .ja = .besteht ∧ untersagung .umzug .ja = .besteht ∧ untersagung .schliessung .nein = .nichtGeregelt ∧ untersagung .schliessung .offen = .offen ∧ untersagung .sonstiger .ja = .nichtGeregelt := by
  decide

/-! ## Danach: Gewerbe und Sperre (§ 33b) -/

/-- Wie der Ausverkauf wegen Schließung angekündigt wurde. -/
inductive Ankuendigung where
  /-- Bewilligt; `ende` ist der letzte Tag des Zeitraums im Bescheid. -/
  | bewilligt (ende : Datum)
  /-- Ohne Bewilligung; `ende` ist der Tag, an dem die Ankündigung wirklich aufhörte (Abs 3). `unlauter` wie bei der Strafe. -/
  | ohneBewilligung (ende : Datum) (unlauter : Wertung)
  deriving DecidableEq, Repr

/-- Der Tag, mit dessen Ablauf die Folgen eintreten. -/
def Ankuendigung.ende : Ankuendigung → Datum
  | .bewilligt e | .ohneBewilligung e _ => e

/-- § 33b Abs 1 Satz 1 und Abs 3: Ist die Gewerbeberechtigung an diesem Tag wegen des Ausverkaufs zu Ende? Bei einer weiteren Betriebsstätte endet nur das Recht, das Gewerbe dort auszuüben. `none`: Der Ausverkauf läuft noch oder endet an diesem Tag. Ohne Bewilligung stellt die Behörde das Ende mit Bescheid fest.
    * @key p33b/abs1/satz1
    * @key p33b/abs3 -/
def gewerbeBeendet (g : Grund) (a : Ankuendigung) (tag : Datum) : Option Wertung :=
  if Datum.le tag a.ende then none
  else some (und (ofBool (decide (g = .schliessung))) (match a with | .bewilligt _ => .ja | .ohneBewilligung _ u => oder u .offen))

/-- Der Ausverkauf wegen Schließung ist bis 31. Jänner 2027 bewilligt: Ab 1. Februar ist das Gewerbe zu Ende. Bei einem Umzug nicht. Ohne Bewilligung endet es, wenn die Ankündigung unlauter war; sonst ist es offen. -/
theorem uwg_gewerbe_endet :
    let ende : Datum := ⟨2027, 1, 31⟩
    gewerbeBeendet .schliessung (.bewilligt ende) ⟨2027, 2, 1⟩ = some .ja ∧ gewerbeBeendet .schliessung (.bewilligt ende) ende = none ∧ gewerbeBeendet .umzug (.bewilligt ende) ⟨2027, 2, 1⟩ = some .nein ∧
    gewerbeBeendet .schliessung (.ohneBewilligung ende .ja) ⟨2027, 2, 1⟩ = some .ja ∧ gewerbeBeendet .schliessung (.ohneBewilligung ende .nein) ⟨2027, 2, 1⟩ = some .offen ∧ gewerbeBeendet .schliessung (.ohneBewilligung ende .ja) ende = none := by
  decide

/-- Wen die Sperre trifft (§ 33b Abs 1 Satz 2 bis 4). -/
inductive Person where
  /-- Der Inhaber der Gewerbeberechtigung. -/
  | inhaber
  /-- Der Pächter, wenn das Gewerbe verpachtet ist. -/
  | paechter
  /-- Ein persönlich haftender Gesellschafter der eingetragenen Personengesellschaft, die die Bewilligung hatte. -/
  | haftenderGesellschafter
  /-- Jemand mit Einfluss auf den Betrieb der Geschäfte der juristischen Person, die sie hatte, etwa einer GmbH. -/
  | mitEinfluss (massgebend : Wertung)
  /-- Jemand anderer, etwa eine Verkäuferin. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 33b Abs 1 Satz 2 bis 4: Trifft diese Person die Sperre?
    * @key p33b/abs1/satz3-4 -/
def Person.gesperrt : Person → Wertung
  | .inhaber | .paechter | .haftenderGesellschafter => .ja
  | .mitEinfluss m => m
  | .anderer => .nein

/-- Was die Person danach macht. -/
inductive Taetigkeit where
  /-- Sie eröffnet einen Betrieb. -/
  | eroeffnen
  /-- Sie beteiligt sich an einem Betrieb. `gewinn`: Ihr kann daraus Gewinn zufließen. -/
  | beteiligen (gewinn : Wertung)
  /-- Sie wird persönlich haftende Gesellschafterin oder Kommanditistin einer eingetragenen Personengesellschaft. -/
  | personengesellschaft
  /-- Sie arbeitet dort als Angestellte ohne Beteiligung. -/
  | angestellt
  deriving DecidableEq, Repr

/-- § 33b Abs 1 Satz 2 und 5: Ist diese Tätigkeit an diesem Tag wegen der Sperre verboten? `gleichartigInGemeinde`: gleichartiges Gewerbe in der Gemeinde des bisherigen Standorts. `ausnahme`: Die Behörde hat eine bewilligt (Abs 2). `none`: Der Ausverkauf ist noch nicht vorbei.
    * @key p33b/abs1/satz2
    * @key p33b/abs1/satz5 -/
def gesperrt (p : Person) (t : Taetigkeit) (gleichartigInGemeinde : Wertung) (ausnahme : Bool) (g : Grund) (a : Ankuendigung) (tag : Datum) : Option Wertung :=
  (gewerbeBeendet g a tag).map fun beendet =>
    let innerhalb := Datum.le tag (a.ende.plusJahre 3)
    let art : Wertung := match t with | .eroeffnen | .personengesellschaft => .ja | .beteiligen x => x | .angestellt => .nein
    und (ofBool (innerhalb && !ausnahme)) (und beendet (und p.gesperrt (und gleichartigInGemeinde art)))

/-- Nach dem Ausverkauf bis 31. Jänner 2027 darf der Inhaber bis 31. Jänner 2030 im selben Ort kein gleichartiges Geschäft eröffnen, auch nicht als Kommanditist. Angestellt arbeiten darf er. Seine frühere Verkäuferin darf eröffnen. -/
theorem uwg_drei_jahre_sperre :
    let a : Ankuendigung := .bewilligt ⟨2027, 1, 31⟩
    let t : Datum := ⟨2028, 5, 2⟩
    gesperrt .inhaber .eroeffnen .ja false .schliessung a t = some .ja ∧ gesperrt .paechter .personengesellschaft .ja false .schliessung a t = some .ja ∧ gesperrt .haftenderGesellschafter (.beteiligen .ja) .ja false .schliessung a t = some .ja ∧ gesperrt .inhaber (.beteiligen .nein) .ja false .schliessung a t = some .nein ∧ gesperrt .inhaber .angestellt .ja false .schliessung a t = some .nein ∧
    gesperrt .anderer .eroeffnen .ja false .schliessung a t = some .nein ∧ gesperrt (.mitEinfluss .ja) .eroeffnen .ja false .schliessung a t = some .ja ∧ gesperrt (.mitEinfluss .offen) .eroeffnen .ja false .schliessung a t = some .offen ∧ gesperrt .inhaber .eroeffnen .nein false .schliessung a t = some .nein ∧ gesperrt .inhaber .eroeffnen .ja true .schliessung a t = some .nein ∧ gesperrt .inhaber .eroeffnen .ja false .umzug a t = some .nein ∧
    gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2030, 1, 31⟩ = some .ja ∧ gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2030, 2, 1⟩ = some .nein ∧ gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2027, 1, 31⟩ = none ∧ gesperrt .inhaber .eroeffnen .ja false .schliessung a ⟨2027, 2, 1⟩ = some .ja ∧
    gesperrt .inhaber .eroeffnen .ja false .schliessung (.ohneBewilligung ⟨2027, 1, 31⟩ .nein) t = some .offen := by
  decide

/-- § 33c: Ist er wegen des Ausverkaufs mit Geldstrafe zu bestrafen? Drei Wege: Er kündigt ohne Bewilligung oder Anzeige an (§ 33a Abs 1 und 6), die bewilligte Ankündigung ist falsch gemacht (§ 33a Abs 5), oder er missachtet die Sperre (§ 33b Abs 1 und 3). `richtig`: Ergebnis von `ankuendigungRichtig`. `sperre`: Ergebnis von `gesperrt` für das, was er danach tut; `none` heißt, dass die Sperre noch nicht läuft.
    * @key p33c -/
def strafbar33c (g : Grund) (erledigt : Bool) (unlauter richtig : Wertung) (sperre : Option Wertung) : Wertung :=
  let falscheAngaben := und (ofBool (erledigt && decide (g.verfahren = .bewilligung))) (nicht richtig)
  oder (strafbarOhneVerfahren g erledigt unlauter) (oder falscheAngaben (sperre.getD .nein))

/-- Der Ausverkauf ist bewilligt. Nennt das Plakat den Zeitraum nicht, ist das strafbar. Sperrt der Inhaber ein Jahr später im selben Ort wieder auf, auch. Macht er alles richtig, gibt es keine Strafe. -/
theorem uwg_ausverkauf_verstoesse :
    let a : Ankuendigung := .bewilligt ⟨2027, 1, 31⟩
    let richtig := ankuendigungRichtig true true true .ja
    let danach := fun (t : Taetigkeit) => gesperrt .inhaber t .ja false .schliessung a ⟨2028, 1, 31⟩
    strafbar33c .schliessung true .nein (ankuendigungRichtig true false true .ja) none = .ja ∧ strafbar33c .schliessung true .nein richtig (danach .eroeffnen) = .ja ∧ strafbar33c .schliessung true .nein richtig (danach .angestellt) = .nein ∧ strafbar33c .schliessung true .nein richtig none = .nein ∧
    strafbar33c .schliessung false .ja richtig none = .ja ∧ strafbar33c .schliessung false .nein .nein none = .offen ∧ strafbar33c .elementarereignis false .nein richtig none = .ja ∧ strafbar33c .elementarereignis true .nein .nein none = .nein ∧ strafbar33c .sonstiger true .nein .nein none = .nein := by
  decide

/-- § 33b Abs 2 Satz 1: Kann die Behörde eine Ausnahme bewilligen? `umstaendeGeaendert`: Die Umstände, wegen denen er aufgehört hat, haben sich geändert. `verschuldet`: durch seine Schuld. `haerte`: Ohne Ausnahme träfe es ihn wirtschaftlich schwer.
    * @key p33b/abs2/satz1 -/
def ausnahmeMoeglich (umstaendeGeaendert verschuldet haerte : Wertung) : Ausgang := folgeWenn (oder (und umstaendeGeaendert (nicht verschuldet)) haerte)

/-- Wer wegen Krankheit schließen wollte und wieder gesund ist, kann eine Ausnahme bekommen. Hat er die Änderung selbst verschuldet, nur, wenn es ihn sonst schwer träfe. -/
theorem uwg_sperre_ausnahme :
    ausnahmeMoeglich .ja .nein .nein = .besteht ∧ ausnahmeMoeglich .ja .ja .nein = .nichtGeregelt ∧ ausnahmeMoeglich .ja .ja .ja = .besteht ∧ ausnahmeMoeglich .nein .nein .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.UWG.Ausverkauf
