import AustrianLawLean.WEG.VorlaeufigesWohnungseigentum

/-!
# Schluss- und Übergangsbestimmungen (§§ 54–57 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 54 (`NOR40029939`), § 55 (`NOR40029940`), § 56 (`NOR40080404`), § 57 (`NOR40080406`).

Zitate:
* **§ 54 WEG 2002:**
  * § 54 Abs 1: „Dieses Bundesgesetz tritt mit 1. Juli 2002 in Kraft.“
  * § 54 Abs 2: „§ 20 Abs. 6 tritt abweichend von Abs. 1 mit 1. Jänner 2003 in Kraft.“
* **§ 55 WEG 2002:**
  * § 55 Satz 1: „Das Wohnungseigentumsgesetz 1975, BGBl. Nr. 417, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 98/2001, tritt mit Ablauf des 30. Juni 2002 außer Kraft.“
  * § 55 Satz 2: „Die Übergangsregelungen des § 29 Abs. 1 bis 3 des Wohnungseigentumsgesetzes 1975 gelten jedoch für die davon erfassten Rechtsverhältnisse weiter.“
* **§ 56 WEG 2002:**
  * § 56 Abs 1 Satz 1: „Wurde vor dem 1. Juli 2002 ein Abstellplatz für ein Kraftfahrzeug gemäß § 1 Abs. 2 WEG 1975 mit einer Wohnung oder sonstigen selbständigen Räumlichkeit verbunden, so bleibt diese Verbindung weiterhin gültig.“
  * § 56 Abs 1 Satz 2: „In den Fällen des § 14 Abs. 3 und 5 Z 1 vierter Satz gelten die dort vorgesehenen Begünstigungen auch für einen Abstellplatz für ein Kraftfahrzeug, der gemäß § 1 Abs. 2 WEG 1975 mit der Wohnung verbunden ist.“
  * § 56 Abs 1 Satz 3: „Die Begründung von selbständigem Wohnungseigentum an einem im Zubehör-Wohnungseigentum stehenden Abstellplatz für ein Kraftfahrzeug bedarf nicht der Zustimmung der anderen Miteigentümer; eine Nutzwertfestsetzung gemäß § 9 Abs. 2, 3 oder 6 ist entbehrlich, wenn sich der Nutzwert des Abstellplatzes zweifelsfrei aus der früheren Nutzwertermittlung ergibt.“
  * § 56 Abs 2: „Wurde vor dem 1. Juli 2002 selbständiges Wohnungseigentum entgegen der Bestimmung des § 1 Abs. 2 WEG 1975 an einem Abstellplatz für Kraftfahrzeuge oder entgegen der Bestimmung des § 1 Abs. 3 WEG 1975 an einer Substandardwohnung begründet, gilt dieses selbständige Wohnungseigentum nach dem 30. Juni 2002 als wirksam begründet, sofern die Wohnungseigentumsbegründung nach der nunmehrigen Rechtslage gültig wäre.“
  * § 56 Abs 3 Satz 1: „§ 3 Abs. 1 Z 3 dieses Bundesgesetzes ist auf Verfahren anzuwenden, die nach dem 30. Juni 2002 eingeleitet werden.“
  * § 56 Abs 3 Satz 2: „Für früher eingeleitete Verfahren gilt § 2 Abs. 2 Z 2 WEG 1975 weiter und ist die Möglichkeit der Begründung von Wohnungseigentum noch anhand der bisherigen Rechtslage zu beurteilen.“
  * § 56 Abs 4: „Wurde vor dem 1. Juli 2002 Wohnungseigentum - jedoch nicht an allen wohnungseigentumstauglichen Objekten der Liegenschaft - begründet, so ist nach dem 30. Juni 2002 die weitere Begründung von Wohnungseigentum nur zulässig, wenn sie sich auf alle restlichen Wohnungen und sonstigen selbständigen Räumlichkeiten der Liegenschaft sowie auf alle restlichen Abstellplätze für Kraftfahrzeuge bezieht, die nach der Widmung der Miteigentümer als Wohnungseigentumsobjekte vorgesehen sind.“
  * § 56 Abs 5 Satz 1: „§ 4 dieses Bundesgesetzes ist in Verfahren anzuwenden, die nach dem 30. Juni 2002 eingeleitet werden.“
  * § 56 Abs 5 Satz 2: „In früher eingeleiteten Verfahren ist weiterhin die bisherige Rechtslage anzuwenden.“
  * § 56 Abs 6: „Bei Liegenschaften, an denen schon vor dem 1. Juli 2002 Wohnungseigentum ganz oder teilweise begründet wurde, beginnt die dreijährige Frist nach § 5 Abs. 2 erst mit 1. Juli 2002 zu laufen.“
  * § 56 Abs 7: „Wurde bei einem Haus, für das die Baubewilligung vor dem 1. Jänner 1985 erteilt wurde, in einem vor dem 1. Juli 2002 eingeleiteten Verfahren die Nutzfläche gemäß § 6 Abs. 2 WEG 1975 nach dem Naturmaß berechnet, so bleibt die der Entscheidung zugrunde gelegte Nutzflächenberechnung weiter gültig.“
  * § 56 Abs 8: „Soweit in anderen Rechtsvorschriften auf das gemeinsame Wohnungseigentum von Ehegatten Bezug genommen wird, ist darunter ab dem 1. Juli 2002 die Eigentümerpartnerschaft im Sinne des 4. Abschnitts dieses Bundesgesetzes zu verstehen.“
  * § 56 Abs 9 Satz 1: „§ 24 Abs. 6 dieses Bundesgesetzes ist auf Beschlüsse der Eigentümergemeinschaft anzuwenden, soweit sie nach dem 30. Juni 2002 bekannt gemacht werden.“
  * § 56 Abs 9 Satz 2: „Soweit Beschlüsse früher bekannt gemacht wurden, gilt § 13b Abs. 4 WEG 1975 weiter.“
  * § 56 Abs 10: „§ 34 Abs. 1 letzter Satz dieses Bundesgesetzes ist auch auf Rechnungslegungsansprüche anzuwenden, die vor dem 1. Juli 2002 fällig geworden sind; in diesen Fällen beginnt die dreijährige Verjährungsfrist aber erst mit 1. Juli 2002 zu laufen.“
  * § 56 Abs 11 Satz 1: „§ 37 Abs. 1 dieses Bundesgesetzes ist auf Zahlungen anzuwenden, die nach dem 30. Juni 2002 geleistet werden.“
  * § 56 Abs 11 Satz 2: „Für früher geleistete Zahlungen gilt § 23 Abs. 1a WEG 1975 weiter.“
  * § 56 Abs 12 Satz 1: „Besteht die Eigentümergemeinschaft auf Grund einer vor dem 1. Juli 2002 durchgeführten, nicht alle wohnungseigentumstauglichen Objekte der Liegenschaft erfassenden Wohnungseigentumsbegründung zum Teil auch aus schlichten Miteigentümern, so gelten die sich auf die Wohnungseigentümer beziehenden Regelungen des neuen Rechts sinngemäß auch für die schlichten Miteigentümer, soweit die ihnen entsprechenden Bestimmungen des Wohnungseigentumsgesetzes 1975 auch für die schlichten Miteigentümer galten.“
  * § 56 Abs 12 Satz 2: „Solange einer solchen Eigentümergemeinschaft noch schlichte Miteigentümer angehören, gilt jedoch anstelle des § 33 dieses Bundesgesetzes der § 20 WEG 1975. Die in § 2 Abs. 2 Z 1 zweiter Halbsatz WEG 1975 vorgesehene Beschränkung des Rechts eines Wohnungseigentümers auf Verweigerung der Zustimmung zur weiteren Begründung von Wohnungseigentum ist nach dem 30. Juni 2002 sowohl auf Wohnungseigentümer als auch auf schlichte Miteigentümer anzuwenden.“
  * § 56 Abs 13: „Im Übrigen ist dieses Bundesgesetz auch auf die vor dem 1. Juli 2002 begründeten Wohnungseigentumsrechte und auf die vor diesem Zeitpunkt zwischen Wohnungseigentümern, Wohnungseigentumsbewerbern und Wohnungseigentumsorganisatoren untereinander oder mit Dritten geschlossenen Rechtsgeschäfte anzuwenden.“
  * § 56 Abs 14: „Soweit in anderen Rechtsvorschriften auf Bestimmungen des Wohnungseigentumsgesetzes 1975 verwiesen wird, treten an deren Stelle die entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **§ 57 WEG 2002:**
  * § 57 Abs 1: „Bis zum Ablauf des 31. Dezember 2006 kann - ungeachtet eines allfälligen Widerspruchs zu Regelungen des Wohnungseigentumsgesetzes 2002 – die Einverleibung von Wohnungseigentum auf Grund von Urkunden beantragt werden, die noch nach der Rechtslage des Wohnungseigentumsgesetzes 1975 erstellt wurden, sofern die Wohnungseigentumsbegründung nach dem Wohnungseigentumsgesetz 1975 gültig gewesen wäre.“
  * § 57 Abs 2: „Wurde nach dem 30. Juni 2002 und vor dem In-Kraft-Treten des Abs. 1 Wohnungseigentum auf Grund von Urkunden begründet, die noch nach der Rechtslage des Wohnungseigentumsgesetzes 1975 erstellt wurden, so ist die Wohnungseigentumsbegründung ungeachtet eines allfälligen Widerspruchs zu Regelungen des Wohnungseigentumsgesetzes 2002 gültig, wenn sie nach dem Wohnungseigentumsgesetz 1975 gültig gewesen wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 54 (0 Treffer), § 55 (1), § 56 (18), § 57 (0). Nicht abgefragt: VwGH und
VfGH. Gelesen und gerechnet:

* RS0048303 (§ 29 WEG 1975, fortgeltend nach § 55 Satz 2): »Wurde Wohnungseigentum an der Liegenschaft bereits vor dem 1.9.1975 begründet, so sind die mit einer beantragten Neuparifizierung zusammenhängenden Streitfragen noch nach den Vorschriften des WEG 1948 zu lösen«.
* RS0143819 (§ 56 Abs 1): »Gemäß § 1 Abs 2 WEG 1975 begründetes Zubehör-Wohnungseigentum bleibt gemäß § 56 Abs 1 WEG 2002 gültig und besteht weiterhin fort.«
* RS0118466 (§ 56 Abs 1): »d.h. sachenrechtlich und nicht schuldrechtlich, zu verstehen.«
* RS0125507 (§ 56 Abs 1 Satz 3): »setzt voraus, dass ein im Zubehör-Wohnungseigentum stehender Abstellplatz im Sinn des § 1 Abs 2 WEG 1975 vorliegt, der abgespalten und verselbstständigt werden soll.«
* RS0125506 (§ 56 Abs 2): »Die Anwendbarkeit des § 56 Abs 2 WEG 2002 setzt voraus, dass ein nach geltender Rechtslage taugliches Wohnungseigentumsobjekt vorliegt.«
* RS0120286 (§ 56 Abs 5): »Entscheidend ist dabei bereits der Zeitpunkt der Antragstellung bei der Schlichtungsstelle.«
* RS0118469 (Verbücherung, vor § 57 ergangen): »Sämtliche Verbücherungen nach dem 1.7.2002 müssen den Vorschriften des WEG 2002 entsprechen«.
* RS0123742 (§ 56 Abs 13): »Auch die Unwirksamkeit von vor dem Inkrafttreten des WEG 2002 abgeschlossenen Vereinbarungen im Sinn des § 38 Abs 1 Z 1 WEG 2002 ist aufgrund der Übergangsbestimmung des § 56 Abs 13 WEG 2002 nach dem WEG 2002 zu beurteilen.«
* RS0118456 (Benützungsvereinbarung): »ist nach dem im Zeitpunkt des Abschlusses der Vereinbarung geltenden Recht zu beurteilen.«

Nicht übernommen:
* RS0125003 und RS0126321 (§ 35 Abs 2, Zivilteilung bei Mischhäusern): betreffen § 35, nicht die Übergangsregel.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 56 Abs 12 ‚soweit‘: Ob die neuen Regeln für schlichte Miteigentümer außerhalb davon ausgeschlossen sind, bleibt offen.
* § 57 Abs 1: RS0118469 ist vor § 57 ergangen (2003); nach dem Wortlaut erlaubt § 57 Abs 1 bis Ende 2006 Verbücherungen auf Grund von Urkunden nach dem
  WEG 1975. Das Modell folgt dem Wortlaut.
* § 56 Abs 13 und RS0118456: Für die Form einer alten Benützungsvereinbarung gilt das alte Recht, für die Unwirksamkeit nach § 38 das neue.
* § 57 Abs 2 nennt den Tag des Inkrafttretens von Abs 1 nicht; er ist Eingabe, auch für Abs 1 (`einverleibung57`) und die Verbücherung
  (`verbuecherungNachNeuemRecht`). § 54 nennt nur das Inkrafttreten der Stammfassung.
* § 56 Abs 12 Satz 2 zweiter Satz (Beschränkung des Verweigerungsrechts): Das Modell bindet ihn nach der Stellung im Absatz an die
  Gemeinschaft aus teilweiser Begründung vor dem Stichtag (Auslegung).

## Befunde

* **Ein Stichtag (`stichtag56_grenzen`):** § 56 Abs 3, 5, 9 und 11 teilen am selben Tag: bis 30. 6. 2002 altes, danach neues Recht.
* **Dreijahresfrist (`fristbeginn56_abs6`):** Bei früher begründetem Wohnungseigentum beginnt die Frist des § 5 Abs 2 am 1. 7. 2002.
* **Verjährung (`verjaehrung56_beispiele`):** Für früher fällige Rechnungslegungsansprüche endet die Frist frühestens am 1. 7. 2005.

**Annahmen:** ‚Vor dem 1. Juli 2002‘ heißt bis 30. 6. 2002, ‚nach dem 30. Juni 2002‘ ab 1. 7. 2002. Jahresfristen nach dem Jahrestag; die Verschiebung nach
§ 903 ABGB und Art 5 EuFrÜb wie in `WEG.ErtraegnisseAbrechnung`.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 156 Mutanten, 150 gültig, 150 getötet, 6 ungültig. Ein gezielter Mutant an `eingeleitet56` scheitert.

## Nicht modelliert

* @nicht-modelliert p56/abs14: Verweise in anderen Rechtsvorschriften auf das WEG 1975 gelten für die ‚entsprechenden‘ Bestimmungen; welche das sind, sagt der Text nicht.
* Der Inhalt des WEG 1975 und des WEG 1948, soweit die Bestimmungen nicht gelesen sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54–57 WEG 2002, OGH RS0143819, RS0125506, RS0120286, RS0123742 | `inkraft54_beispiele`, `stichtag56_grenzen`, `fristbeginn56_abs6`, `verjaehrung56_beispiele`, `einverleibung57_beispiele`

namespace AustrianLawLean.WEG.SchlussUebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)
open AustrianLawLean.WEG.VorlaeufigesWohnungseigentum (Beginn46 innerhalbDreiJahre46)

/-! ## §§ 54 und 55: Inkrafttreten und Außerkrafttreten -/

/-- § 54: Wann die Bestimmungen der Stammfassung in Kraft treten: § 20 Abs 6 am 1. 1. 2003, sonst am 1. 7. 2002. Für später eingefügte
    Bestimmungen, wie § 57, sagt § 54 nichts (Tag des Inkrafttretens von § 57 Abs 1: Eingabe `inkraftAbs1`).

    @key p54/abs1
    @key p54/abs2 -/
def inkraft54 (paragraph20Abs6 : Bool) : Datum := if paragraph20Abs6 then ⟨2003, 1, 1⟩ else ⟨2002, 7, 1⟩

/-- Gilt die Bestimmung am Tag `d`? -/
def inKraft54 (paragraph20Abs6 : Bool) (d : Datum) : Bool := Datum.le (inkraft54 paragraph20Abs6) d

/-- Die beiden Stichtage, beidseitig. -/
theorem inkraft54_beispiele :
    inKraft54 false ⟨2002, 6, 30⟩ = false ∧ inKraft54 false ⟨2002, 7, 1⟩ = true ∧ inKraft54 true ⟨2002, 12, 31⟩ = false ∧
    inKraft54 true ⟨2003, 1, 1⟩ = true := by decide

/-- Nach dem 30. Juni 2002. -/
def neuesRecht (d : Datum) : Bool := Datum.lt ⟨2002, 6, 30⟩ d

/-- § 55: Gilt das WEG 1975 noch (Stichtag)? Es tritt mit Ablauf des 30. 6. 2002 außer Kraft; die Übergangsregeln des § 29 Abs 1 bis 3 WEG 1975 gelten
    für die davon erfassten Verhältnisse weiter (`erfasst`). Für die Zeit davor sagt § 55 nichts über die Geltung.

    @key p55/t1/satz1
    @key p55/t1/satz2 -/
def weg1975Gilt55 (uebergangsregelP29 : Bool) (erfasst : Wertung) (d : Datum) : Wertung :=
  if !neuesRecht d then .offen else if uebergangsregelP29 then erfasst else .nein

/-- Nach dem Stichtag nur noch § 29 für die erfassten Verhältnisse. -/
theorem weg1975_beispiele :
    weg1975Gilt55 false .ja ⟨2002, 7, 1⟩ = .nein ∧ weg1975Gilt55 true .ja ⟨2002, 7, 1⟩ = .ja ∧
    weg1975Gilt55 true .nein ⟨2010, 1, 1⟩ = .nein ∧ weg1975Gilt55 false .ja ⟨2002, 6, 30⟩ = .offen := by decide

/-- RS0048303 (zu § 29 Abs 1 Z 1 WEG 1975, fortgeltend nach § 55 Satz 2): Ist das Wohnungseigentum vor dem 1. 9. 1975 begründet, sind die mit einer
    Neuparifizierung zusammenhängenden Streitfragen nach dem WEG 1948 zu lösen; `true` heißt: WEG 1948. Zu späteren Begründungen sagt der Rechtssatz
    nichts (`offen`). -/
def parifizierungNach1948 (begruendet : Datum) : Wertung := if Datum.lt begruendet ⟨1975, 9, 1⟩ then .ja else .offen

/-- Der 31. 8. 1975 ist vor dem Stichtag. -/
theorem parifizierung_beispiele :
    parifizierungNach1948 ⟨1975, 8, 31⟩ = .ja ∧ parifizierungNach1948 ⟨1975, 9, 1⟩ = .offen := by decide

/-! ## § 56 Abs 1 und 2: alte Abstellplätze und Substandardwohnungen -/

/-- Wie ein Abstellplatz nach § 1 Abs 2 WEG 1975 mit der Wohnung verbunden ist. -/
inductive Verbindung56 where
  | dinglich
  | schuldrechtlich
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Satz 1 mit RS0118466: Bleibt die Verbindung gültig? Ja für die dingliche Verbindung, begründet vor dem 1. 7. 2002. Die
    schuldrechtliche erfasst dieser Satz nicht (`offen`, keine Aussage über ihre Gültigkeit).

    @key p56/abs1/satz1 -/
def verbindungGueltig56 (v : Verbindung56) (verbunden : Datum) : Wertung :=
  match v with
  | .schuldrechtlich => .offen
  | .dinglich => if neuesRecht verbunden then .offen else .ja

/-- Die Grenze und die Art der Verbindung; die schuldrechtliche erfasst der Satz nicht. -/
theorem verbindung56_beispiele :
    verbindungGueltig56 .dinglich ⟨2002, 6, 30⟩ = .ja ∧ verbindungGueltig56 .dinglich ⟨2002, 7, 1⟩ = .offen ∧
    verbindungGueltig56 .schuldrechtlich ⟨1990, 1, 1⟩ = .offen := by decide

/-- RS0143819: Bei der Teilung bleibt der Abstellplatz mit dem bisherigen Objekt verbunden, wenn er nicht auf das neu geschaffene übertragen werden soll;
    er muss dann nicht verselbständigt werden. `ja`: ohne Verselbständigung möglich. -/
def teilungOhneVerselbstaendigung56 (aufNeuesObjektUebertragen : Bool) : Wertung := if aufNeuesObjektUebertragen then .offen else .ja

/-- Die Übertragung auf das neue Objekt regelt der Rechtssatz nicht. -/
theorem teilung56_beispiele : teilungOhneVerselbstaendigung56 false = .ja ∧ teilungOhneVerselbstaendigung56 true = .offen := by decide

/-- § 56 Abs 1 Satz 2: Gelten die Begünstigungen des § 14 Abs 3 und 5 Z 1 vierter Satz auch für den mit der Wohnung verbundenen Abstellplatz?

    @key p56/abs1/satz2 -/
def beguenstigung56 (fallDesParagraph14 verbundenNachWeg1975 : Bool) : Wertung :=
  if fallDesParagraph14 ∧ verbundenNachWeg1975 then .ja else .offen

/-- Beides nötig. -/
theorem beguenstigung56_beispiele :
    beguenstigung56 true true = .ja ∧ beguenstigung56 true false = .offen ∧ beguenstigung56 false true = .offen := by decide

/-- § 56 Abs 1 Satz 3 erster Halbsatz mit RS0125507: Braucht die Begründung selbständigen Wohnungseigentums am Zubehör-Abstellplatz die Zustimmung
    der anderen Miteigentümer? Nein, wenn ein Zubehör-Abstellplatz nach § 1 Abs 2 WEG 1975 vorliegt, der abgespalten werden soll.

    @key p56/abs1/satz3 -/
def zustimmungNoetig56 (zubehoerAbstellplatz1975 : Bool) : Wertung := if zubehoerAbstellplatz1975 then .nein else .offen

/-- § 56 Abs 1 Satz 3 zweiter Halbsatz: Die Nutzwertfestsetzung ist entbehrlich, wenn sich der Nutzwert des Abstellplatzes zweifelsfrei aus der früheren
    Ermittlung ergibt.

    @key p56/abs1/satz3 -/
def nutzwertEntbehrlich56 (zubehoerAbstellplatz1975 : Bool) (zweifelsfreiAusFrueher : Wertung) : Wertung :=
  if zubehoerAbstellplatz1975 ∧ zweifelsfreiAusFrueher = .ja then .ja else .offen

/-- Zustimmung und Nutzwert bei dem alten Zubehör-Abstellplatz. -/
theorem zubehoer56_beispiele :
    zustimmungNoetig56 true = .nein ∧ zustimmungNoetig56 false = .offen ∧ nutzwertEntbehrlich56 true .ja = .ja ∧
    nutzwertEntbehrlich56 true .offen = .offen ∧ nutzwertEntbehrlich56 true .nein = .offen ∧ nutzwertEntbehrlich56 false .ja = .offen := by decide

/-- § 56 Abs 2 mit RS0125506: Selbständiges Wohnungseigentum, das vor dem 1. 7. 2002 entgegen § 1 Abs 2 oder 3 WEG 1975 (Abstellplatz,
    Substandardwohnung) begründet wurde, gilt nach dem 30. 6. 2002 als wirksam, wenn das Objekt tauglich ist und die Begründung nach geltendem Recht
    gültig wäre; sonst greift die Regel nicht. `offen` auch, wenn kein Fall des Abs 2 vorliegt.

    @key p56/abs2 -/
def wirksam56 (begruendet : Datum) (entgegenWeg1975 tauglichesObjekt : Bool) (nachGeltendemRechtGueltig : Wertung) : Wertung :=
  if neuesRecht begruendet ∨ !entgegenWeg1975 then .offen else if !tauglichesObjekt then .nein else nachGeltendemRechtGueltig

/-- Die Voraussetzungen einzeln. -/
theorem wirksam56_beispiele :
    wirksam56 ⟨2000, 1, 1⟩ true true .ja = .ja ∧ wirksam56 ⟨2000, 1, 1⟩ true false .ja = .nein ∧
    wirksam56 ⟨2000, 1, 1⟩ true true .nein = .nein ∧ wirksam56 ⟨2000, 1, 1⟩ true true .offen = .offen ∧
    wirksam56 ⟨2002, 7, 1⟩ true true .ja = .offen ∧ wirksam56 ⟨2000, 1, 1⟩ false true .ja = .offen := by decide

/-! ## § 56 Abs 3, 5, 9 und 11: Stichtag für Verfahren, Beschlüsse, Zahlungen -/

/-- Welches Recht anzuwenden ist. -/
inductive Regime56 where
  | neu
  | alt
  deriving DecidableEq, Repr

/-- § 56 Abs 3, 5, 9 und 11: Nach dem 30. Juni 2002 eingeleitete Verfahren (Abs 3: § 3 Abs 1 Z 3; Abs 5: § 4), bekannt gemachte Beschlüsse (Abs 9:
    § 24 Abs 6) und geleistete Zahlungen (Abs 11: § 37 Abs 1) richten sich nach dem neuen Recht; früher gilt das alte (§ 2 Abs 2 Z 2, § 13b Abs 4,
    § 23 Abs 1a WEG 1975).

    @key p56/abs3/satz1
    @key p56/abs3/satz2
    @key p56/abs5/satz1
    @key p56/abs5/satz2
    @key p56/abs9/satz1
    @key p56/abs9/satz2
    @key p56/abs11/satz1
    @key p56/abs11/satz2 -/
def regime56 (stichtagsereignis : Datum) : Regime56 := if neuesRecht stichtagsereignis then .neu else .alt

/-- Der 30. Juni 2002 ist noch alt, der 1. Juli neu. -/
theorem stichtag56_grenzen : regime56 ⟨2002, 6, 30⟩ = .alt ∧ regime56 ⟨2002, 7, 1⟩ = .neu ∧ regime56 ⟨2001, 1, 1⟩ = .alt := by decide

/-- § 56 Abs 5 mit RS0120286: Für § 37 Abs 1 MRG zählt schon die Antragstellung bei der Schlichtungsstelle, sonst der Tag des Gerichtsantrags.

    @key p56/abs5/satz1 -/
def eingeleitet56 (schlichtungsstelle : Option Datum) (gericht : Datum) : Datum := schlichtungsstelle.getD gericht

/-- Antrag bei der Stelle vor dem Stichtag, Gericht danach: altes Recht. -/
theorem schlichtung56_beispiele :
    regime56 (eingeleitet56 (some ⟨2002, 6, 1⟩) ⟨2002, 9, 1⟩) = .alt ∧ regime56 (eingeleitet56 none ⟨2002, 9, 1⟩) = .neu := by decide

/-! ## § 56 Abs 4, 6, 7, 8, 10, 12 und 13 -/

/-- § 56 Abs 4: Wurde vor dem Stichtag Wohnungseigentum nur an einem Teil begründet, ist die weitere Begründung nur zulässig, wenn sie alle restlichen
    Objekte erfasst: fehlt das, nein; sonst sagt der Satz nichts Weiteres.

    @key p56/abs4 -/
def weitereBegruendung56 (teilweiseVorStichtag alleRestlichen : Bool) : Wertung :=
  if teilweiseVorStichtag ∧ !alleRestlichen then .nein else .offen

/-- Nur das Fehlen eines Objekts entscheidet. -/
theorem weiterbegruendung56_beispiele :
    weitereBegruendung56 true false = .nein ∧ weitereBegruendung56 true true = .offen ∧ weitereBegruendung56 false false = .offen := by decide

/-- § 56 Abs 6 mit § 5 Abs 2: Der Beginn der dreijährigen Frist: bei schon früher begründetem Wohnungseigentum der 1. 7. 2002, sonst die Begründung.

    @key p56/abs6 -/
def fristbeginn56 (vorStichtagBegruendet : Bool) (begruendung : Datum) : Beginn46 :=
  .ab (if vorStichtagBegruendet then ⟨2002, 7, 1⟩ else begruendung)

/-- Die Frist beginnt am 1. 7. 2002 und läuft bis 1. 7. 2005; danach nicht mehr (`WEG.VorlaeufigesWohnungseigentum.innerhalbDreiJahre46`). -/
theorem fristbeginn56_abs6 :
    fristbeginn56 true ⟨1990, 1, 1⟩ = .ab ⟨2002, 7, 1⟩ ∧ fristbeginn56 false ⟨2026, 3, 1⟩ = .ab ⟨2026, 3, 1⟩ ∧
    innerhalbDreiJahre46 kalender2026 (fristbeginn56 true ⟨1990, 1, 1⟩) ⟨2005, 7, 1⟩ = .ja ∧
    innerhalbDreiJahre46 kalender2026 (fristbeginn56 true ⟨1990, 1, 1⟩) ⟨2005, 7, 2⟩ = .nein := by decide +kernel

/-- § 56 Abs 7: Bleibt die Nutzflächenberechnung nach dem Naturmaß weiter gültig? Ja, wenn die Baubewilligung vor dem 1. 1. 1985 erteilt wurde, das
    Verfahren vor dem 1. 7. 2002 eingeleitet wurde und nach § 6 Abs 2 WEG 1975 nach dem Naturmaß gerechnet wurde; sonst offen.

    @key p56/abs7 -/
def naturmassBleibt56 (baubewilligung eingeleitet : Datum) (nachNaturmassBerechnet : Bool) : Wertung :=
  if Datum.lt baubewilligung ⟨1985, 1, 1⟩ ∧ !neuesRecht eingeleitet ∧ nachNaturmassBerechnet then .ja else .offen

/-- Beide Stichtage beidseitig. -/
theorem naturmass56_beispiele :
    naturmassBleibt56 ⟨1984, 12, 31⟩ ⟨2002, 6, 30⟩ true = .ja ∧ naturmassBleibt56 ⟨1985, 1, 1⟩ ⟨2002, 6, 30⟩ true = .offen ∧
    naturmassBleibt56 ⟨1984, 12, 31⟩ ⟨2002, 7, 1⟩ true = .offen ∧ naturmassBleibt56 ⟨1984, 12, 31⟩ ⟨2002, 6, 30⟩ false = .offen := by decide

/-- Der neue Begriff nach § 56 Abs 8. -/
inductive Begriff56 where
  | eigentuemerpartnerschaft
  deriving DecidableEq, Repr

/-- § 56 Abs 8: Was andere Rechtsvorschriften unter dem gemeinsamen Wohnungseigentum von Ehegatten ab dem 1. 7. 2002 verstehen lassen.

    @key p56/abs8 -/
def ehegattenWe56 (d : Datum) : Option Begriff56 := if neuesRecht d then some .eigentuemerpartnerschaft else none

/-- Erst ab dem Stichtag. -/
theorem ehegatten56_beispiele :
    ehegattenWe56 ⟨2002, 7, 1⟩ = some .eigentuemerpartnerschaft ∧ ehegattenWe56 ⟨2002, 6, 30⟩ = none := by decide

/-- § 56 Abs 10: Bei vor dem 1. 7. 2002 fälligen Rechnungslegungsansprüchen beginnt die dreijährige Verjährung erst am 1. 7. 2002; `none`, wenn der
    Anspruch nicht früher fällig war (dann gilt § 34 ohne Übergangsregel).

    @key p56/abs10 -/
def verjaehrung56 (k : Fristkalender) (faellig : Datum) : Option Ende :=
  if neuesRecht faellig then none else some (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusJahre ⟨2002, 7, 1⟩ 3)))

/-- Ende am Freitag, 1. 7. 2005; am 1. 7. 2002 fällig: keine Übergangsregel. -/
theorem verjaehrung56_beispiele :
    verjaehrung56 kalender2026 ⟨1999, 1, 1⟩ = some (.am (Datum.toTag ⟨2005, 7, 1⟩)) ∧
    verjaehrung56 kalender2026 ⟨2002, 6, 30⟩ = some (.am (Datum.toTag ⟨2005, 7, 1⟩)) ∧
    verjaehrung56 kalender2026 ⟨2002, 7, 1⟩ = none := by decide +kernel

/-- § 56 Abs 12 Satz 1: Gelten die Regeln für Wohnungseigentümer sinngemäß für schlichte Miteigentümer einer Gemeinschaft aus teilweiser Begründung?
    Ja, soweit die entsprechenden Bestimmungen des WEG 1975 auch für sie galten.

    @key p56/abs12/satz1 -/
def fuerSchlichte56 (teilbegruendungVorStichtag schlichteDabei galtNach1975 : Bool) : Wertung :=
  if teilbegruendungVorStichtag ∧ schlichteDabei ∧ galtNach1975 then .ja else .offen

/-- Welche Verteilungsregel gilt. -/
inductive Verteilung56 where
  /-- § 20 WEG 1975. -/
  | paragraph20Weg1975
  /-- § 33 WEG 2002. -/
  | paragraph33
  deriving DecidableEq, Repr

/-- § 56 Abs 12 Satz 2: Solange einer solchen Eigentümergemeinschaft schlichte Miteigentümer angehören, gilt statt § 33 der § 20 WEG 1975.

    @key p56/abs12/satz2 -/
def verteilung56 (teilbegruendungVorStichtag schlichteDabei : Bool) : Verteilung56 :=
  if teilbegruendungVorStichtag ∧ schlichteDabei then .paragraph20Weg1975 else .paragraph33

/-- § 56 Abs 12 Satz 2 zweiter Satz: Ist die Beschränkung des Verweigerungsrechts nach § 2 Abs 2 Z 1 zweiter Halbsatz WEG 1975 nach dem 30. 6. 2002
    anzuwenden? Auf Wohnungseigentümer und auf schlichte Miteigentümer einer Gemeinschaft aus teilweiser Begründung vor dem Stichtag (Auslegung
    nach der Stellung im Absatz); außerhalb offen.

    @key p56/abs12/satz2 -/
def beschraenkungAnwendbar56 (teilbegruendungVorStichtag wohnungseigentuemer schlichterMiteigentuemer : Bool) (d : Datum) : Wertung :=
  if teilbegruendungVorStichtag ∧ neuesRecht d ∧ (wohnungseigentuemer ∨ schlichterMiteigentuemer) then .ja else .offen

/-- Beide Gruppen, ab dem Stichtag. -/
theorem gemeinschaft56_beispiele :
    fuerSchlichte56 true true true = .ja ∧ fuerSchlichte56 true true false = .offen ∧ fuerSchlichte56 false true true = .offen ∧
    fuerSchlichte56 true false true = .offen ∧ verteilung56 true true = .paragraph20Weg1975 ∧ verteilung56 true false = .paragraph33 ∧
    verteilung56 false true = .paragraph33 ∧ beschraenkungAnwendbar56 true true false ⟨2002, 7, 1⟩ = .ja ∧
    beschraenkungAnwendbar56 true false true ⟨2002, 7, 1⟩ = .ja ∧ beschraenkungAnwendbar56 true false false ⟨2002, 7, 1⟩ = .offen ∧
    beschraenkungAnwendbar56 true true true ⟨2002, 6, 30⟩ = .offen ∧ beschraenkungAnwendbar56 false true true ⟨2002, 7, 1⟩ = .offen := by decide

/-- Die Frage nach dem maßgeblichen Recht für ein altes Rechtsgeschäft. -/
inductive Frage13 where
  /-- Unwirksamkeit nach § 38 Abs 1 Z 1. -/
  | unwirksamkeitNachParagraph38
  /-- Form einer Benützungsvereinbarung. -/
  | formBenuetzungsvereinbarung
  /-- Andere Rechte und Rechtsgeschäfte, die in Abs 1 bis 12 nicht geregelt sind. -/
  | andere
  deriving DecidableEq, Repr

/-- § 56 Abs 13 mit RS0123742 und RS0118456: Ist das WEG 2002 auf ein vor dem 1. 7. 2002 begründetes Recht oder geschlossenes Geschäft anzuwenden?
    Im Übrigen (soweit Abs 1 bis 12 nichts regeln) ja; für die Form einer früheren Benützungsvereinbarung gilt das Recht beim Abschluss.

    @key p56/abs13 -/
def neuesRechtAufAltes13 : Frage13 → Wertung
  | .unwirksamkeitNachParagraph38 => .ja
  | .formBenuetzungsvereinbarung => .nein
  | .andere => .ja

/-- Die drei Fragen. -/
theorem altgeschaeft13_beispiele :
    neuesRechtAufAltes13 .unwirksamkeitNachParagraph38 = .ja ∧ neuesRechtAufAltes13 .formBenuetzungsvereinbarung = .nein ∧
    neuesRechtAufAltes13 .andere = .ja := by decide

/-! ## § 57: Verbücherung auf Grund alter Urkunden -/

/-- Ergebnis nach § 57 Abs 1. -/
inductive Ausgang57 where
  /-- Die Einverleibung kann beantragt werden. -/
  | zulaessig
  /-- Nicht nach diesem Absatz. -/
  | nichtNachDiesemAbsatz
  /-- Unentschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 57 Abs 1: Bis zum Ablauf des 31. 12. 2006 kann die Einverleibung auf Grund von Urkunden nach dem WEG 1975 beantragt werden, wenn die Begründung
    nach dem WEG 1975 gültig gewesen wäre. Vor dem Inkrafttreten des Abs 1 (`inkraftAbs1`) nicht nach diesem Absatz.

    @key p57/abs1 -/
def einverleibung57 (antrag inkraftAbs1 : Datum) (nach1975Gueltig : Wertung) : Ausgang57 :=
  if Datum.lt antrag inkraftAbs1 ∨ Datum.lt ⟨2006, 12, 31⟩ antrag then .nichtNachDiesemAbsatz
  else
    match nach1975Gueltig with
    | .ja => .zulaessig
    | .nein => .nichtNachDiesemAbsatz
    | .offen => .offen

/-- Vom Inkrafttreten (hier beispielhaft 1. 1. 2004) bis zum 31. Dezember 2006, der 1. Jänner 2007 nicht mehr. -/
theorem einverleibung57_beispiele :
    einverleibung57 ⟨2006, 12, 31⟩ ⟨2004, 1, 1⟩ .ja = .zulaessig ∧ einverleibung57 ⟨2007, 1, 1⟩ ⟨2004, 1, 1⟩ .ja = .nichtNachDiesemAbsatz ∧
    einverleibung57 ⟨2004, 1, 1⟩ ⟨2004, 1, 1⟩ .ja = .zulaessig ∧ einverleibung57 ⟨2003, 12, 31⟩ ⟨2004, 1, 1⟩ .ja = .nichtNachDiesemAbsatz ∧
    einverleibung57 ⟨2005, 1, 1⟩ ⟨2004, 1, 1⟩ .nein = .nichtNachDiesemAbsatz ∧
    einverleibung57 ⟨2005, 1, 1⟩ ⟨2004, 1, 1⟩ .offen = .offen := by decide

/-- RS0118469 mit § 57: Müssen Verbücherungen am `einlangen` des Gesuchs dem WEG 2002 entsprechen? Der Rechtssatz sagt ‚nach dem 1.7.2002‘ (am
    Stichtag selbst offen). `fall57`: Urkunden nach der Rechtslage des WEG 1975 und eine danach gültige Begründung (§ 57). Im Zeitraum des Abs 1
    (ab `inkraftAbs1` bis 31. 12. 2006) nein, wenn dieser Fall vorliegt, sonst ja; vor dem Inkrafttreten offen, soweit der Fall vorliegen kann
    (§ 57 Abs 2 heilt Begründungen aus dieser Zeit, `gueltig57`); ab 2007 ja.

    @key p57/abs1 -/
def verbuecherungNachNeuemRecht (einlangen inkraftAbs1 : Datum) (fall57 : Wertung) : Wertung :=
  if !Datum.lt ⟨2002, 7, 1⟩ einlangen then .offen
  else if Datum.lt ⟨2006, 12, 31⟩ einlangen then .ja
  else
    match fall57 with
    | .nein => .ja
    | .ja => if Datum.lt einlangen inkraftAbs1 then .offen else .nein
    | .offen => .offen

/-- Der 1. Juli selbst bleibt offen; im Zeitraum des § 57 Abs 1 kein ja für den Fall des § 57. -/
theorem verbuecherung_beispiele :
    verbuecherungNachNeuemRecht ⟨2002, 7, 2⟩ ⟨2004, 1, 1⟩ .nein = .ja ∧ verbuecherungNachNeuemRecht ⟨2002, 7, 1⟩ ⟨2004, 1, 1⟩ .nein = .offen ∧
    verbuecherungNachNeuemRecht ⟨2005, 1, 1⟩ ⟨2004, 1, 1⟩ .ja = .nein ∧ verbuecherungNachNeuemRecht ⟨2003, 12, 31⟩ ⟨2004, 1, 1⟩ .ja = .offen ∧
    verbuecherungNachNeuemRecht ⟨2005, 1, 1⟩ ⟨2004, 1, 1⟩ .offen = .offen ∧ verbuecherungNachNeuemRecht ⟨2006, 12, 31⟩ ⟨2004, 1, 1⟩ .ja = .nein ∧
    verbuecherungNachNeuemRecht ⟨2007, 1, 1⟩ ⟨2004, 1, 1⟩ .ja = .ja := by decide

/-- Wo die Einverleibung nach § 57 Abs 1 beantragt werden kann, verlangt die Verbücherungsregel nie das WEG 2002. -/
theorem verbuecherung_passt_zu_einverleibung57 (antrag inkraftAbs1 : Datum) (w : Wertung)
    (h : einverleibung57 antrag inkraftAbs1 w = .zulaessig) : verbuecherungNachNeuemRecht antrag inkraftAbs1 w ≠ .ja := by
  unfold einverleibung57 at h
  split at h
  · cases h
  · rename_i hz
    cases w with
    | ja =>
      unfold verbuecherungNachNeuemRecht
      have h1 : Datum.lt antrag inkraftAbs1 = false := by
        cases hx : Datum.lt antrag inkraftAbs1 <;> simp_all
      have h2 : Datum.lt ⟨2006, 12, 31⟩ antrag = false := by
        cases hx : Datum.lt ⟨2006, 12, 31⟩ antrag <;> simp_all
      split
      · decide
      · simp [h1, h2]
    | nein => cases h
    | offen => cases h

/-- § 57 Abs 2: Wurde nach dem 30. 6. 2002 und vor dem Inkrafttreten des Abs 1 auf Grund alter Urkunden begründet, ist die Begründung gültig, wenn sie
    nach dem WEG 1975 gültig gewesen wäre. Sonst sagt der Absatz nichts.

    @key p57/abs2 -/
def gueltig57 (begruendet inkraftAbs1 : Datum) (nach1975Gueltig : Wertung) : Wertung :=
  if neuesRecht begruendet ∧ Datum.lt begruendet inkraftAbs1 ∧ nach1975Gueltig = .ja then .ja else .offen

/-- Das Zeitfenster und die Voraussetzung. -/
theorem gueltig57_beispiele :
    gueltig57 ⟨2002, 7, 1⟩ ⟨2006, 1, 1⟩ .ja = .ja ∧ gueltig57 ⟨2002, 6, 30⟩ ⟨2006, 1, 1⟩ .ja = .offen ∧
    gueltig57 ⟨2006, 1, 1⟩ ⟨2006, 1, 1⟩ .ja = .offen ∧ gueltig57 ⟨2005, 1, 1⟩ ⟨2006, 1, 1⟩ .nein = .offen := by decide

end AustrianLawLean.WEG.SchlussUebergang
