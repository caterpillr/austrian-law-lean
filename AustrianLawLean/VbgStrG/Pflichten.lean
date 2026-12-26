import AustrianLawLean.VbgStrG.Enteignung

/-!
# Vorarlberger Straßengesetz: Anrainer, Gehsteigbeitrag und Strafen (§§ 21, 38 Abs 7, 42, 44 Abs 1 und 3, 45 Abs 2, 46, 62)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 21 `LVB40009715`, § 38
`LVB40009719`, § 42 `LVB40009720`, § 44 `LVB40009722` und § 45 `LVB40009723` (gültig ab 1. 1. 2014), § 46 `LVB40009724` (ab
10. 9. 2014), § 62 `LVB40044398` (ab 10. 8. 2024).
Zitate (RIS):
* **§ 21 Abs 2:** „Die Summe der Beiträge nach Abs. 1 darf 30 % der von der Gemeinde aufgewendeten Baukosten einschließlich der Grunderwerbskosten für den Gehsteig nicht überschreiten.“
* **§ 21 Abs 3:** „Die Höhe des Beitrages nach Abs. 1 ist nach dem Flächenausmaß der Grundstücke festzulegen. Allfällige aus einem anderen Rechtstitel bereits geleistete Beiträge zum Bau der Gemeindestraße sind anzurechnen.“
* **§ 21 Abs 4:** „Der Beitrag nach Abs. 1 darf erst nach erfolgtem Bau des Gehsteiges vorgeschrieben werden.“
* **§ 21 Abs 5:** „Eine Verordnung nach Abs. 1 darf nach Ablauf von drei Jahren nach erfolgtem Bau des Gehsteiges nicht mehr erlassen werden.“
* **§ 38 Abs 7:** „Ein Anspruch auf Entschädigung nach Abs. 6 ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Kenntnis vom Eintritt des Schadens geltend zu machen.“
* **§ 42:** „Die Behörde kann im Bereich einer öffentlichen Straße die Beseitigung von Anlagen, die einer behördlichen Bewilligung bedürfen und ohne eine solche errichtet wurden oder betrieben werden, sowie von Ablagerungen oder Aufschüttungen mit Bescheid verfügen, wenn durch solche Anlagen, Ablagerungen oder Aufschüttungen die Sicherheit der Straßenbenützer gefährdet oder der bauliche Zustand der Straße erheblich beeinträchtigt wird.“
* **§ 44 Abs 1:** „An öffentlichen Straßen dürfen Einfriedungen, die geeignet sind, die Benützung der Straße zu beeinträchtigen, nicht errichtet werden.“ „Ein solcher Anspruch ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Rechtskraft der Verfügung geltend zu machen.“
* **§ 44 Abs 3:** „Wenn dies wegen der Schneeräumung notwendig ist, kann der Straßenerhalter verlangen, dass außerhalb des Ortsgebietes an öffentlichen Straßen Einfriedungen entfernt werden.“ „Wenn eine Einfriedung trotz Verlangens nicht entfernt wird, gebührt jedoch für Schäden, die an der Einfriedung durch die Schneeräumung entstehen, kein Schadenersatz.“
* **§ 46 Abs 1:** „Die Eigentümer oder Nutzungsberechtigten der an eine öffentliche Straße grenzenden Grundstücke haben, soweit dadurch nicht andere Verkehrsanlagen beeinträchtigt werden, zu dulden, dass a) Straßenbau- oder Straßenabraummaterial auf einem höchstens 2 m breiten Grundstreifen längs der Straße vorübergehend gelagert wird, wenn eine Ablagerung auf der Straße ohne erhebliche Beeinträchtigung der Benützung der Straße nicht möglich ist, b) die sich auf der Straße ansammelnden Niederschlagswässer auf ihre Grundstücke abfließen und die zur schadlosen Ableitung der Niederschlagswässer erforderlichen Anlagen auf ihren Grundstücken errichtet werden; dies gilt nicht für bebaute Grundstücke im Ortsgebiet, c) der von der Straße entlang ihrer Grundstücke abgeräumte Schnee einschließlich der darin enthaltenen Streumittel auf ihren Grundstücken abgelagert wird, d) an einem Gebäude oder Grundstück Geländer u.dgl. angebracht werden.“
* **§ 46 Abs 2:** „Wenn der Grundeigentümer oder Nutzungsberechtigte durch die im Abs. 1 getroffenen Maßnahmen am Ertrage der betroffenen Liegenschaften eine wesentliche Einbuße erleidet, hat er Anspruch auf eine angemessene Entschädigung durch den Straßenerhalter.“
* **§ 46 Abs 3:** „Spreng-, Grab- oder Bohrarbeiten, Baumfällungen, Wasserableitungen und sonstige Handlungen, die geeignet sind, unmittelbar oder mittelbar die Straßenbenützer zu gefährden oder die Straße zu beschädigen, dürfen – ungeachtet einer allenfalls nach anderen Rechtsvorschriften erforderlichen behördlichen Bewilligung – nur mit Zustimmung des Straßenerhalters durchgeführt werden.“
* **§ 46 Abs 4:** „Abwässer, Jauche, Entwässerungsgerinne u.dgl. dürfen auf Landesstraßen nicht abgeleitet werden. Die Ableitung von Niederschlagswässern von Dächern und Hausvorplätzen auf öffentliche Straßen und die Ableitung von Abwässern, Jauche, Entwässerungsgerinnen auf andere öffentliche Straßen als Landesstraßen kann die Behörde mit Bescheid untersagen, wenn dadurch die Straße beschädigt oder die Benützung der Straße beeinträchtigt würde.“
* **§ 62 Abs 2:** „Übertretungen nach Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 2.000 Euro zu bestrafen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche: `LStG Vlbg 2013` § 46 am 25. 12. 2026 0 Treffer; §§ 44 und 45 am 23. 12. 2026 0 Treffer (siehe
`VbgStrG.Bauabstand`). §§ 21, 38, 42 und 62 nicht abgefragt.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none` (Daten oben). Für § 62 führt das RIS die frühere Fassung (bis 9. 8. 2024)
als eigenes Dokument; sie ist nicht ausgewertet. Nach § 65 Abs 2 sind am 31. 12. 2013 bei Gericht anhängige Entschädigungsverfahren nach
§§ 38 Abs 7, 44 Abs 1 und 46 Abs 2 nach den alten Vorschriften zu beenden; solche Verfahren liegen vor dem Geltungsbeginn.

## Befunde

* **Der Gehsteigbeitrag darf nie mehr als 30 % der Kosten ausmachen, auch wenn jede Grundstücksquote abgerundet wird
  (`gehsteigbeitraege_hoechstens`).**
* **Bebaute Grundstücke im Ortsgebiet müssen Straßenwasser nach § 46 Abs 1 lit b nicht aufnehmen (`bebaut_im_ortsgebiet_kein_wasser`).**

## Nicht modelliert

* § 21 Abs 1 (Verordnung, Umgrenzung des Gebiets, Erschließungsvorteil: Eingabe) und die dingliche Wirkung.
* § 38 Abs 1 bis 6 und 8, § 39 Abs 1 und 2 (Bau- und Erhaltungspflichten); § 38 Abs 7 ab Satz 2 (Festsetzung: wie
  `VbgStrG.Enteignung.festsetzungRechtzeitig`).
* Die Entschädigungsansprüche nach § 44 Abs 1 (samt den Fristen Sätze 4 und 5) und Abs 3 Satz 2; die Höhe der Entschädigungen nach §§ 44 und 46; § 46 Abs 3 Satz 2 (Bedingungen), Abs 4 letzter Satz (Vorkehrungen an Gebäuden) und
  Abs 5 (Beseitigungsauftrag).
* Die Ermessensübung der Behörde („kann“) nach §§ 42, 44 Abs 1 und 45 Abs 2; Zwangsbefugnisse nach § 61.
* § 62 Abs 1 lit b bis f und h bis o im Einzelnen: Die Funktion `hoechststrafeCent` nimmt die Übertretung als Tatsache; nur das Verschulden bei
  der Beschädigung nach lit a ist gerechnet. Verjährung (§ 31 VStG), die Strafbemessung. Der Vorrang der Gerichte (§ 22 Abs 1 VStG) ist Voraussetzung: die Tat bildet keine gerichtlich strafbare
  Handlung.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000752/p21/abs1: Verordnung, Umgrenzung und Erschließungsvorteil sind Eingaben; die Ermächtigung selbst wird nicht gerechnet
* @nicht-modelliert 20000752/p21/abs4/satz2: dingliche Wirkung, keine eigene Rechtsfolge im Modell
* @nicht-modelliert 20000752/p44/abs2: nicht hier: die Abstände modelliert `VbgStrG.Bauabstand`
* @nicht-modelliert 20000752/p45/abs1: nicht hier: die Abstände modelliert `VbgStrG.Bauabstand`
* @nicht-modelliert 20000752/p38/abs1: Bau- und Erhaltungspflichten samt Ermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs2: Bau- und Erhaltungspflichten samt Ermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs3: Bau- und Erhaltungspflichten samt Ermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs4: Bau- und Erhaltungspflichten samt Ermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs5: Bau- und Erhaltungspflichten samt Ermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs8: Bau- und Erhaltungspflichten samt Ermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs6: Anspruch bei Ausschluss der Bewirtschaftung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p38/abs7/satz2: Antrag auf Festsetzung: wie `VbgStrG.Enteignung.festsetzungRechtzeitig`, hier nicht eigens gerechnet
* @nicht-modelliert 20000752/p38/abs7/satz3: Zuständigkeit und Form, keine eigene Rechtsfolge im Modell
* @nicht-modelliert 20000752/p44/abs1/satz1: Das Verbot hängt allein an der Eignung, die Benützung zu beeinträchtigen (Wertung); eine Funktion, die sie nur zurückgibt, wäre leer
* @nicht-modelliert 20000752/p45/abs2: Beseitigung oder Rückschnitt durch die Behörde hängt allein an derselben Eignung (Wertung); eine Funktion, die sie nur zurückgibt, wäre leer
* @nicht-modelliert 20000752/p46/abs2/satz1: Der Anspruch hängt allein an der wesentlichen Einbuße (Wertung); eine Funktion, die sie nur zurückgibt, wäre leer; die Frist rechnet `VbgStrG.Enteignung.anspruchRechtzeitig`
* @nicht-modelliert 20000752/p44/abs1/satz2: Beseitigung und Entschädigungsansprüche samt Fristen; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p44/abs1/satz3: Beseitigung und Entschädigungsansprüche samt Fristen; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p44/abs1/satz4: Beseitigung und Entschädigungsansprüche samt Fristen; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p44/abs1/satz5: Beseitigung und Entschädigungsansprüche samt Fristen; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p44/abs1/satz6: Beseitigung und Entschädigungsansprüche samt Fristen; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p44/abs3/satz2: Beseitigung und Entschädigungsansprüche samt Fristen; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p44/abs3/satz4: Fassungsvermerk, kein Regelungssatz
* @nicht-modelliert 20000752/p46/abs2/satz2: Fristen des Anspruchs, wie `VbgStrG.Enteignung.anspruchRechtzeitig`; hier nicht eigens gerechnet
* @nicht-modelliert 20000752/p46/abs2/satz3: Fristen des Anspruchs, wie `VbgStrG.Enteignung.anspruchRechtzeitig`; hier nicht eigens gerechnet
* @nicht-modelliert 20000752/p46/abs2/satz4: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p46/abs2/satz5: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p46/abs3/satz2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p46/abs4/satz3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p46/abs5: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p62/abs3: Versuch; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
-/

-- Modultabelle: §§ 21, 38 Abs 7, 42, 44 bis 46, 62 Vorarlberger Straßengesetz (Gehsteigbeitrag, Duldungen und Verbote für Anrainer, Entschädigungsfristen, Strafen) | `gehsteigbeitraege_hoechstens`, `bebaut_im_ortsgebiet_kein_wasser`

namespace AustrianLawLean.VbgStrG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.KtnStrG.Enteignung (bisEnde mitHemmung)

/-- Inkrafttreten §§ 21, 38, 42, 44 und 45. -/
def ab2014 : Datum := ⟨2014, 1, 1⟩
/-- Inkrafttreten § 46. -/
def ab46 : Datum := ⟨2014, 9, 10⟩
/-- Inkrafttreten § 62 (LGBl. Nr. 51/2024). -/
def ab62 : Datum := ⟨2024, 8, 10⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-! ## Gehsteigbeitrag (§ 21) -/

/-- **§ 21 Abs 2**: Höchstsumme aller Beiträge in Cent (30 % der Bau- und Grunderwerbskosten; auf ganze Cent abgerundet, **Lesart**).
    @key 20000752/p21/abs2 -/
def hoechstsummeCent (kostenCent : Nat) : Nat := kostenCent * 30 / 100

/-- **§ 21 Abs 3 Satz 1**: Anteil eines Grundstücks an der festgesetzten Beitragssumme nach seiner Fläche. `none`, wenn die Fläche größer
    ist als die Gesamtfläche oder die Gesamtfläche null. Die Rundung nach unten ist eine **Lesart**.
    @key 20000752/p21/abs3/satz1 -/
def anteilCent (summeCent flaeche gesamtflaeche : Nat) : Option Nat :=
  if gesamtflaeche = 0 ∨ gesamtflaeche < flaeche then none else some (summeCent * flaeche / gesamtflaeche)

/-- **§ 21 Abs 3 Satz 2**: Bereits aus anderem Rechtstitel geleistete Beiträge zum Bau der Gemeindestraße werden angerechnet.
    @key 20000752/p21/abs3/satz2 -/
def nachAnrechnungCent (anteil geleistet : Nat) : Nat := anteil - geleistet

/-- **§ 21 Abs 4**: Ist am `tag` die Herstellung abgewartet, vor der nicht vorgeschrieben werden darf? Erst nach dem Bau (`bauende`; `none`: noch nicht gebaut).
    Nur diese zeitliche Voraussetzung: `true` sagt nicht, dass der Beitrag (noch) vorgeschrieben werden darf; Verjährung und die
    übrigen Voraussetzungen sind nicht geprüft.
    @key 20000752/p21/abs4/satz1 -/
def zeitlichFruehestensVorschreibbar (tag : Datum) (bauende : Option Datum) : Option Bool :=
  seit ab2014 tag (match bauende with | none => false | some b => b.lt tag)

/-- **§ 21 Abs 5**: Ist die Dreijahresfrist für die Verordnung am `tag` noch nicht abgelaufen? Drei Jahre nach dem Bau. Fällt das Ende
    auf einen freien Tag, ist für die Tage bis zum nächsten Werktag `offen`. Lief die Frist über den 22. 3. bis 30. 4. 2020, bleibt
    ein `nein` in den 44 Tagen danach `offen` (ob ein COVID-19-Gesetz die Frist verlängert hat, ist nicht geprüft;
    `KtnStrG.Enteignung.mitHemmung`). `ja` heißt nur: Abs 5 schließt die Verordnung nicht aus.
    @key 20000752/p21/abs5 -/
def verordnungFristOffen (k : Fristkalender) (bauende tag : Datum) : Option Wertung :=
  seit ab2014 tag (
    let ende := bauende.plusJahre 3
    mitHemmung bauende ende tag (if tag.le ende then .ja else if bisEnde k ende tag == .nein then .nein else .offen))

/-! ## Entschädigung nach Straßenbauten (§ 38) -/

/-- **§ 38 Abs 7 Satz 1**: Ist der Anspruch nach Abs 6 am `tag` noch rechtzeitig geltend gemacht? Zwei Jahre nach Kenntnis vom Eintritt
    des Schadens; die Frist rechnet `VbgStrG.Enteignung.anspruchRechtzeitig` (samt Lage im Frühjahr 2020). Die Festsetzung
    (Satz 2) rechnet `VbgStrG.Enteignung.festsetzungRechtzeitig`.
    @key 20000752/p38/abs7/satz1 -/
def bauEntschaedigungRechtzeitig (k : Fristkalender) (kenntnis tag : Datum) : Option Wertung :=
  VbgStrG.Enteignung.anspruchRechtzeitig k ab2014 kenntnis tag

/-! ## Anrainer (§§ 42, 44, 45, 46) -/

/-- **§ 42**: Sind die Voraussetzungen einer Beseitigungsverfügung erfüllt? `ohneBewilligung`: eine bewilligungspflichtige Anlage ohne
    Bewilligung errichtet oder betrieben; `ablagerung`: Ablagerung oder Aufschüttung. Dazu Gefährdung der Straßenbenützer oder erhebliche
    Beeinträchtigung des baulichen Zustands. `ja` heißt: die Behörde kann, nicht: sie muss.
    @key 20000752/p42 -/
def beseitigungMoeglich (tag : Datum) (ohneBewilligung ablagerung : Bool) (gefaehrdung beeintraechtigung : Wertung) : Option Wertung :=
  seit ab2014 tag (if ohneBewilligung || ablagerung then Wertung.oder gefaehrdung beeintraechtigung else .nein)

/-- **§ 44 Abs 3 Satz 1**: Kann der Straßenerhalter die Entfernung einer Einfriedung wegen der Schneeräumung verlangen? Nur außerhalb des
    Ortsgebiets und wenn notwendig.
    @key 20000752/p44/abs3/satz1 -/
def entfernungVerlangbar (tag : Datum) (ausserhalbOrtsgebiet : Bool) (notwendig : Wertung) : Option Wertung :=
  seit ab2014 tag (if ausserhalbOrtsgebiet then notwendig else .nein)

/-- **§ 44 Abs 3 Satz 3**: Gebührt Schadenersatz für Schäden durch die Schneeräumung an einer Einfriedung, deren Entfernung verlangt wurde?
    `some (some true)` (der Ersatz entfällt): wenn sie trotz Verlangens stehen blieb. Dass das Verlangen berechtigt sein muss (Satz 1:
    außerhalb des Ortsgebiets, notwendig), ist eine **Lesart**; Satz 3 sagt nur „trotz Verlangens“. Sonst sagt der Satz nichts
    (`some none`).
    @key 20000752/p44/abs3/satz3 -/
def schneeschadenErsatzEntfaellt (tag : Datum) (berechtigtVerlangt entfernt : Bool) : Option (Option Bool) :=
  seit ab2014 tag (if berechtigtVerlangt && !entfernt then some true else none)

/-- Die vier Duldungen des § 46 Abs 1. -/
inductive Duldung where
  /-- lit a: Bau- oder Abraummaterial lagern; `breiteCm` Breite des Streifens, `strasseUngeeignet`: Ablagerung auf der Straße ohne
      erhebliche Beeinträchtigung nicht möglich; `voruebergehend`: nur vorübergehend. -/
  | material (breiteCm : Nat) (strasseUngeeignet voruebergehend : Bool)
  /-- lit b: Niederschlagswasser und Ableitungsanlagen. -/
  | wasser (bebautImOrtsgebiet : Bool)
  /-- lit c: Schnee mit Streumitteln. -/
  | schnee
  /-- lit d: Geländer und dergleichen. -/
  | gelaender
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1**: Muss der Anrainer dulden? Nie, wenn dadurch andere Verkehrsanlagen beeinträchtigt werden. `false` heißt nur: § 46 Abs 1
    verpflichtet nicht.
    @key 20000752/p46/abs1 -/
def muessenDulden (tag : Datum) (d : Duldung) (andereVerkehrsanlagen : Bool) : Option Bool :=
  seit ab46 tag (!andereVerkehrsanlagen && match d with
    | .material breite ungeeignet voruebergehend => decide (breite ≤ 200) && ungeeignet && voruebergehend
    | .wasser bebaut => !bebaut
    | .schnee => true
    | .gelaender => true)

/-- **§ 46 Abs 3 Satz 1**: Braucht die Handlung die Zustimmung des Straßenerhalters? Wenn sie geeignet ist, die Straßenbenützer zu
    gefährden oder die Straße zu beschädigen.
    @key 20000752/p46/abs3/satz1 -/
def zustimmungNoetig (tag : Datum) (gefaehrdet beschaedigt : Wertung) : Option Wertung := seit ab46 tag (Wertung.oder gefaehrdet beschaedigt)

/-- Was abgeleitet wird. -/
inductive Wasser where
  /-- Abwässer, Jauche, Entwässerungsgerinne. -/
  | abwasser
  /-- Niederschlagswasser von Dächern und Hausvorplätzen. -/
  | niederschlag
  deriving DecidableEq, Repr

/-- Die Antwort zur Ableitung. -/
inductive Ableitung where
  /-- Gesetzlich verboten. -/
  | verboten
  /-- Die Behörde kann sie mit Bescheid untersagen. -/
  | untersagbar
  /-- § 46 Abs 4 steht nicht entgegen (andere Vorschriften bleiben). -/
  | nachDiesemAbsatzNicht
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 46 Abs 4**: Ableitung auf eine öffentliche Straße. `schadet`: die Straße würde beschädigt oder ihre Benützung beeinträchtigt.
    Abwasser auf Landesstraßen ist ohne Weiteres verboten.
    @key 20000752/p46/abs4/satz1
    @key 20000752/p46/abs4/satz2 -/
def ableitung (tag : Datum) (w : Wasser) (landesstrasse : Bool) (schadet : Wertung) : Option Ableitung :=
  seit ab46 tag (
    if w = .abwasser ∧ landesstrasse then .verboten
    else match schadet with
      | .ja => .untersagbar
      | .nein => .nachDiesemAbsatzNicht
      | .offen => .offen)

/-! ## Strafen (§ 62) -/

/-- **§ 62 Abs 1 lit a**: Beschädigung einer öffentlichen Straße ist nur bei Vorsatz oder grober Fahrlässigkeit eine Übertretung.
    @key 20000752/p62/abs1/lita -/
def beschaedigungUebertretung (tag : Datum) (vorsatz grobFahrlaessig : Bool) : Option Bool :=
  seit ab62 tag (vorsatz || grobFahrlaessig)

/-- **§ 62 Abs 1 und 2**: Höchste Geldstrafe in Cent; `none`, wenn keine Übertretung nach § 62 vorliegt oder die Tat bereits nach den
    straßenpolizeilichen Vorschriften strafbar ist. `uebertretung`: einer der Tatbestände des Abs 1 ist erfüllt (auch als Versuch, Abs 3).
    Vorausgesetzt ist, dass die Tat keine gerichtlich strafbare Handlung bildet (§ 22 Abs 1 VStG, wie in den anderen
    Straßenmodulen).
    @key 20000752/p62/abs1
    @key 20000752/p62/abs2 -/
def hoechststrafeCent (tag : Datum) (uebertretung nachStrassenpolizeiStrafbar : Bool) : Option (Option Nat) :=
  seit ab62 tag (if uebertretung && !nachStrassenpolizeiStrafbar then some 200000 else none)

/-! ## Sätze -/

/-- **Die Anteile nach Fläche übersteigen zusammen nie die festgesetzte Summe**, wie die Flächen auch verteilt sind, solange sie zusammen
    die Gesamtfläche nicht übersteigen. Mit `hoechstsummeCent` als Summe bleibt der Gehsteigbeitrag also unter 30 % der Kosten. -/
theorem gehsteigbeitraege_hoechstens (kosten gesamt : Nat) (h0 : 0 < gesamt) (flaechen : List Nat) (h : flaechen.sum ≤ gesamt) :
    (flaechen.map (fun f => hoechstsummeCent kosten * f / gesamt)).sum ≤ kosten * 30 / 100 := by
  have hilf : ∀ l : List Nat, (l.map (fun f => hoechstsummeCent kosten * f / gesamt)).sum * gesamt ≤ hoechstsummeCent kosten * l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih
  have h1 := Nat.le_trans (hilf flaechen) (Nat.mul_le_mul_left _ h)
  exact Nat.le_of_mul_le_mul_right h1 h0

/-- **Ein bebautes Grundstück im Ortsgebiet muss nach § 46 Abs 1 lit b nie Straßenwasser aufnehmen.** -/
theorem bebaut_im_ortsgebiet_kein_wasser (tag : Datum) (h : tag.lt ab46 = false) (v : Bool) :
    muessenDulden tag (.wasser true) v = some false := by
  simp [muessenDulden, seit, h]

/-- **Abwasser auf eine Landesstraße ist verboten, ohne dass ein Schaden feststehen müsste.** -/
theorem abwasser_landesstrasse_verboten (tag : Datum) (h : tag.lt ab46 = false) (s : Wertung) :
    ableitung tag .abwasser true s = some .verboten := by
  simp [ableitung, seit, h]

example : hoechstsummeCent 10000000 = 3000000 ∧ anteilCent 3000000 250 1000 = some 750000 ∧ anteilCent 3000000 1001 1000 = none ∧
    anteilCent 3000000 0 0 = none ∧ nachAnrechnungCent 750000 800000 = 0 ∧ nachAnrechnungCent 750000 50000 = 700000 := by decide
example : zeitlichFruehestensVorschreibbar ⟨2026, 5, 2⟩ (some ⟨2026, 5, 1⟩) = some true ∧ zeitlichFruehestensVorschreibbar ⟨2026, 5, 1⟩ (some ⟨2026, 5, 1⟩) = some false ∧
    zeitlichFruehestensVorschreibbar ⟨2026, 5, 1⟩ none = some false := by decide
-- Bauende Freitag, 10. 3. 2023: drei Jahre enden am Dienstag, 10. 3. 2026. Bauende 1. 4. 2017: Ende 1. 4. 2020, Frühjahr 2020 offen.
example : verordnungFristOffen {} ⟨2023, 3, 10⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    verordnungFristOffen {} ⟨2023, 3, 10⟩ ⟨2026, 3, 11⟩ = some .nein ∧
    verordnungFristOffen {} ⟨2023, 3, 14⟩ ⟨2026, 3, 16⟩ = some .offen ∧
    verordnungFristOffen {} ⟨2023, 3, 14⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    verordnungFristOffen {} ⟨2017, 4, 1⟩ ⟨2020, 4, 2⟩ = some .offen ∧
    verordnungFristOffen {} ⟨2017, 4, 1⟩ ⟨2020, 5, 16⟩ = some .nein ∧
    verordnungFristOffen {} ⟨2017, 1, 10⟩ ⟨2020, 1, 14⟩ = some .nein := by decide +kernel
-- § 38 Abs 7 Satz 1: Kenntnis am 10. 3. 2023, Ende Montag, 10. 3. 2025.
example : bauEntschaedigungRechtzeitig {} ⟨2023, 3, 10⟩ ⟨2025, 3, 10⟩ = some .ja ∧
    bauEntschaedigungRechtzeitig {} ⟨2023, 3, 10⟩ ⟨2025, 3, 11⟩ = some .nein ∧
    bauEntschaedigungRechtzeitig {} ⟨2013, 12, 31⟩ ⟨2014, 6, 1⟩ = none := by decide +kernel
example : beseitigungMoeglich ⟨2026, 1, 1⟩ false true .ja .nein = some .ja ∧ beseitigungMoeglich ⟨2026, 1, 1⟩ true false .nein .nein = some .nein ∧
    beseitigungMoeglich ⟨2026, 1, 1⟩ false false .ja .ja = some .nein ∧ entfernungVerlangbar ⟨2013, 12, 31⟩ false .ja = none ∧
    entfernungVerlangbar ⟨2026, 1, 1⟩ false .ja = some .nein ∧ entfernungVerlangbar ⟨2026, 1, 1⟩ true .ja = some .ja ∧
    schneeschadenErsatzEntfaellt ⟨2026, 1, 1⟩ true false = some (some true) ∧
    schneeschadenErsatzEntfaellt ⟨2026, 1, 1⟩ true true = some none := by decide
example : muessenDulden ⟨2026, 1, 1⟩ (.material 200 true true) false = some true ∧ muessenDulden ⟨2026, 1, 1⟩ (.material 201 true true) false = some false ∧
    muessenDulden ⟨2026, 1, 1⟩ (.material 100 false true) false = some false ∧
    muessenDulden ⟨2026, 1, 1⟩ (.material 100 true false) false = some false ∧ muessenDulden ⟨2026, 1, 1⟩ (.wasser false) false = some true ∧
    muessenDulden ⟨2026, 1, 1⟩ .schnee false = some true ∧ muessenDulden ⟨2026, 1, 1⟩ .gelaender true = some false ∧
    muessenDulden ⟨2014, 9, 9⟩ .schnee false = none := by decide
example : zustimmungNoetig ⟨2026, 1, 1⟩ .nein .ja = some .ja ∧
    zustimmungNoetig ⟨2026, 1, 1⟩ .nein .nein = some .nein ∧ ableitung ⟨2026, 1, 1⟩ .abwasser false .ja = some .untersagbar ∧
    ableitung ⟨2026, 1, 1⟩ .niederschlag true .nein = some .nachDiesemAbsatzNicht ∧
    ableitung ⟨2026, 1, 1⟩ .niederschlag true .offen = some .offen := by decide
example : beschaedigungUebertretung ⟨2026, 1, 1⟩ false false = some false ∧ beschaedigungUebertretung ⟨2026, 1, 1⟩ false true = some true ∧
    hoechststrafeCent ⟨2026, 1, 1⟩ true false = some (some 200000) ∧ hoechststrafeCent ⟨2026, 1, 1⟩ true true = some none ∧
    hoechststrafeCent ⟨2024, 8, 9⟩ true false = none := by decide
example : ([250, 750].map (fun f => hoechstsummeCent 10000000 * f / 1000)).sum ≤ 10000000 * 30 / 100 :=
  gehsteigbeitraege_hoechstens 10000000 1000 (by decide) [250, 750] (by decide)
example : muessenDulden ⟨2026, 2, 1⟩ (.wasser true) false = some false := bebaut_im_ortsgebiet_kein_wasser _ (by decide) false
example : ableitung ⟨2026, 2, 1⟩ .abwasser true .nein = some .verboten := abwasser_landesstrasse_verboten _ (by decide) .nein

-- §§ 21 und 38 gelten ab 1. Jänner 2014, nicht erst ab 10. September 2014.
example : verordnungFristOffen {} ⟨2013, 1, 1⟩ ⟨2014, 5, 1⟩ = some .ja ∧
    bauEntschaedigungRechtzeitig {} ⟨2014, 2, 1⟩ ⟨2014, 5, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.VbgStrG.Pflichten
