import AustrianLawLean.ASVG.Unfallheilbehandlung189
import AustrianLawLean.ASVG.RehabilitationUnfall198
import AustrianLawLean.ASVG.Unfallverhuetung185
import AustrianLawLean.BSVG.PvAusgleichszulageBetrieb

/-!
# BSVG: Unfallverhütung, Heilbehandlung, Betriebshilfe und Rehabilitation (§§ 148k bis 149c)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 148k (`NOR40006210`), § 148l (`NOR40006211`), § 148m (`NOR40006212`), § 148n (`NOR40006213`),
§ 148o (`NOR40006214`), § 148p (`NOR40146700`), § 148q (`NOR40006216`), § 148r (`NOR40006217`), § 148s (`NOR40006218`),
§ 148t (`NOR40006219`), § 148u (`NOR40066247`), § 148v (`NOR40006221`), § 148w (`NOR40006222`), § 148x (`NOR40006223`),
§ 148y (`NOR40006224`), § 148z (`NOR40088300`), § 149 (`NOR40006226`), § 149a (`NOR40080833`), § 149b (`NOR40006228`),
§ 149c (`NOR40006229`).
Für Zeiten vor dem 1. Jänner 1999 rechnet das Modell nicht (soziale Maßnahmen vor 2004 offen). BGBl. I Nr. 146/2026 ändert
keinen dieser Paragraphen.

Personenkreis: Versehrte der bäuerlichen Unfallversicherung (§ 3 BSVG); kein Geburtsjahrgang.

**Vergleich mit dem ASVG:** §§ 148p, 148q, 148t, 149a, 149c und 148y stimmen im Wesentlichen mit §§ 189, 190, 194a, 201, 202
und 198 ASVG überein und sind darüber gerechnet. § 148r wie § 191 (Anzeige an die Krankenversicherung nur im ASVG). § 148w:
die Angehörigenrente geht an Ehegatten und Kinder zu gleichen Teilen (ASVG: Reihenfolge). § 148z: 40 % statt 60 % der
Bemessungsgrundlage. Die §§ 148u (Teilersatz für Ersatzarbeitskräfte) und 148o haben kein gleiches Gegenstück. Die
ASVG-Familien- und Taggelder (§ 195) gibt es im BSVG nicht.

Zitate:
* **§ 148r Abs 1 BSVG:** „Anspruch auf Unfallheilbehandlung besteht, soweit der Versehrte nicht auf die entsprechenden
  Leistungen aus einer gesetzlichen Krankenversicherung Anspruch hat bzw. für ihn kein solcher Anspruch besteht.“
* **§ 148z Abs 2 BSVG:** „Das Übergangsgeld gebührt im Ausmaß von 40% der Bemessungsgrundlage.“
* **§ 149c Abs 1 BSVG:** „Der Versehrte hat Anspruch auf Versorgung mit Körperersatzstücken, orthopädischen Behelfen und anderen
  Hilfsmitteln, die erforderlich sind, um den Erfolg der Heilbehandlung zu sichern oder die Folgen des Arbeitsunfalles oder
  der Berufskrankheit zu erleichtern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §148p`, `§148u`, `§148v`, `§148y`, `§148z` je 0 Treffer, `§149c`
3 Treffer; die übrigen Paragraphen dieses Moduls nicht abgefragt. VwGH, VfGH, BVwG nicht abgefragt.

* **OGH RS0153188** (`ECLI:AT:OGH0002:2026:RS0153188`): »Da sich aus dem Leistungsrecht der gesetzlichen Krankenversicherung kein Anspruch auf eine Hilfsmittelversorgung ergibt, kann eine Vorleistungspflicht der Krankenversicherung einem Anspruch auf Versorgung mit Hilfsmitteln nach § 149c Abs 1 BSVG nicht entgegen gehalten werden.« Deshalb ist `hilfsmittel` nicht von der Krankenversicherung abhängig.
* **OGH RS0131107** (`ECLI:AT:OGH0002:2016:RS0131107`, zu § 202 Abs 1 ASVG und § 149c): Kein Anspruch auf ein bestimmtes Hilfsmittel; Mehrkosten einer nicht erforderlichen Ausführung trägt der Versehrte.
* **OGH RS0131106** (`ECLI:AT:OGH0002:2016:RS0131106`): Maßstab ist die höchstmögliche Versorgungsqualität, ohne Überversorgung (Wertung hinter den Eingaben).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 148z Abs 2 erhöht das Übergangsgeld nur „für den Ehegatten“; eingetragene Partner nennt er nicht (das ASVG schon). Das Modell
  nimmt den Ehegatten; ob für eingetragene Partner anderes gilt, ist offen.
* § 148w Abs 2 nennt die Angehörigen „im Falle des Todes“ mit Anspruch auf Hinterbliebenenrente; die Aufteilung zwischen
  Ehegatten und Kindern „zu gleichen Teilen“ lässt die Eltern und Geschwister aus.

## Befunde

* **Vorrang der Krankenversicherung (`bsvg_uv_heilbehandlung_subsidiaer`):** Die Unfallversicherung gibt Heilbehandlung nur, soweit
  die Krankenversicherung sie nicht schuldet.
* **Übergangsgeld (`bsvg_uv_uebergangsgeld`):** 40 % der Bemessungsgrundlage, mit Ehegatten 50 %, höchstens 100 %.

## Annahmen und Lesarten

* Die ASVG-Regeln werden auf das BSVG übertragen, wo der Wortlaut gleich ist; ihre Rechtsprechung wirkt dann als Analogie.
* § 148w Abs 1 wird für Tage ab 1999 mit der ASVG-Regel gerechnet (dort ab 2010 geprüft); der BSVG-Text ist derselbe.
* § 148u Abs 1 nennt Zwecke (Entlastung, Absicherung des Heilerfolgs, Verhinderung eines Nachteils); sie sind nicht als eigene
  Voraussetzungen gerechnet. Das Ausmaß bestimmt die Satzung und ist nicht berechnet.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Äquivalent sind die Vertauschungen in `dauer` und `hilfsmittel` (Oder ist symmetrisch), das Datum ⟨2026, 1, 1⟩ im Aufruf in `versagung` (die aufgerufene Funktion unterscheidet dort nur vor 2010) und die Rundungskonstante 601 in `monatlich` (der Zähler ist ein Vielfaches von 5).

## Nicht modelliert

* @nicht-modelliert p148k/t1: Aufgabe des Trägers (Unfallverhütung, erste Hilfe), kein Anspruch.
* @nicht-modelliert p148l/t1/satz1: Aufzählung der Mittel der Verhütung („insbesondere“), keine Rechtsfolge für Versicherte.
* @nicht-modelliert p148l/z1: Werbung für die Unfallverhütung.
* @nicht-modelliert p148l/z2: Beratung und Schulung.
* @nicht-modelliert p148l/z3: Zusammenarbeit mit Betrieben.
* @nicht-modelliert p148l/z4: Forschung.
* @nicht-modelliert p148l/z5: Betreuung von Bedrohten.
* @nicht-modelliert p148l/z6: Zusammenarbeit mit Transporteinrichtungen.
* @nicht-modelliert p148l/z7: Beratung über arbeitsmedizinische Einrichtungen.
* @nicht-modelliert p148m/abs1: Organisationspflicht des Trägers (Sicherheitsberatung).
* @nicht-modelliert p148m/abs2/satz1: Betretungs- und Auskunftsbefugnis der Sicherheitsberater; die Pflicht des Betriebsführers steht in Satz 2.
* @nicht-modelliert p148n/abs1/satz1: Zusammenarbeit der Behörden.
* @nicht-modelliert p148n/abs1/satz2: Anhörungsrecht des Trägers vor Vorschriften.
* @nicht-modelliert p148n/abs2: Verweis auf Landesrecht zur Land- und Forstwirtschaftsinspektion; nicht gelesen.
* @nicht-modelliert p148p/abs1: Zielsatz der Unfallheilbehandlung.
* @nicht-modelliert p148p/abs4: Grundsatzbestimmung für die Krankenanstalten (Landesrecht).
* @nicht-modelliert p148r/abs2/satz2: Eintritt des Trägers in Pflichten und Rechte der Krankenversicherung; die Folge für den Anspruch steht in Satz 3.
* @nicht-modelliert p148s/t1/satz1: Wahl der Durchführung durch den Träger, ohne Folge für den Anspruch.
* @nicht-modelliert p148s/t1/satz2: Pflicht zwischen den Versicherungsträgern.
* @nicht-modelliert p148u/abs1/satz2: Ausmaß des Teilersatzes steht in der Satzung des Trägers; nicht gelesen, die Höhe wird nicht gerechnet.
* @nicht-modelliert p148u/abs2/satz1: Förderung von Einrichtungen, die Ersatzkräfte stellen; kein Anspruch des Versehrten.
* @nicht-modelliert p148u/abs2/satz2: Ermächtigung zur Übermittlung von Personaldaten an den Vertragspartner.
* @nicht-modelliert p148w/abs2/satz3: Vorbehalt der Hinterbliebenenansprüche; die Versagung wirkt auf sie nicht.
* @nicht-modelliert p148x/t1/satz1: Einrichtung der Rehabilitationsberatung.
* @nicht-modelliert p148x/t1/satz2: Befugnis gegenüber Krankenanstalten (§ 148 Z 5 ASVG).
* @nicht-modelliert p148x/t1/satz3: Ausweispflicht der Organe.
* @nicht-modelliert p148x/t1/satz4: Betretungsrecht der Beratung in den Betrieben.
* @nicht-modelliert p148x/t1/satz5: Mitwirkungspflicht des Betriebsführers ohne genannte Folge.
* @nicht-modelliert p148y/abs1: Zielsatz der beruflichen Rehabilitation.
* @nicht-modelliert p148y/abs4: Zusammenarbeit mit dem Arbeitsmarktservice.
* @nicht-modelliert p149/t1/satz1: Befugnis, die Durchführung an das AMS zu übertragen, ohne Folge für den Anspruch.
* @nicht-modelliert p149a/abs1: Umschreibung der sozialen Maßnahmen; die einzelnen stehen in Abs 2 bis 5.
* @nicht-modelliert p149a/abs4: Förderung von Einrichtungen für die Beschäftigung, kein Anspruch.
* @nicht-modelliert p149a/abs5: Förderung gemeinnütziger Behinderteneinrichtungen.
* @nicht-modelliert p149b/t1/satz2: Informationspflicht vor der Entscheidung, ohne genannte Folge.
* @nicht-modelliert p149b/t1/satz3: Mitwirkungspflicht ohne genannte Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 148o bis 149c BSVG, OGH RS0153188, RS0131107 | `bsvg_uv_heilbehandlung_subsidiaer`, `bsvg_uv_uebergangsgeld`

namespace AustrianLawLean.BSVG.UvBehandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG (Unfallheilbehandlung189.Stand)

/-! ## § 148m Abs 2, § 148o: Verhütung -/

/-- § 148m Abs 2 Satz 2: Teilnahme des Betriebsführers an der Besichtigung: Recht, auf Verlangen Pflicht.
    @key p148m/abs2/satz2 -/
def teilnahme (verlangt : Bool) : ASVG.Unfallverhuetung185.Stand :=
  ASVG.Unfallverhuetung185.teilnahmeBetriebsinhaber verlangt

/-- Maßnahmen zur Abwendung einer Berufskrankheit. -/
inductive Vorbeugung where
  | heilbehandlung | ersatzarbeitskraefte | beruflicheReha | sonstige
  deriving DecidableEq, Repr

/-- § 148o Abs 1: Zur Abwendung der Gefahr des Entstehens oder Wiederentstehens einer Berufskrankheit kann der Träger
Heilbehandlung, Teilersatz für Ersatzkräfte und berufliche Rehabilitation gewähren; sonstiges nennt der Absatz nicht.
    @key p148o/abs1 -/
def vorbeugen (gefahr : Wertung) : Vorbeugung → ASVG.Unfallheilbehandlung189.Stand
  | .sonstige => .nichtErfasst
  | _ => match gefahr with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- § 148o Abs 2: Gegen die Ausbreitung von Berufskrankheiten kann der Träger Maßnahmen für ausreichenden Impfschutz setzen,
auch Beratung und Impfaktionen.
    @key p148o/abs2/satz1
    @key p148o/abs2/satz2 -/
def impfschutz (gegenAusbreitung : Wertung) : ASVG.Unfallheilbehandlung189.Stand :=
  match gegenAusbreitung with
  | .ja => .kann
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## §§ 148p bis 148t: Heilbehandlung -/

/-- § 148p Abs 2: „insbesondere“ ärztliche Hilfe, Heilmittel, Heilbehelfe, Anstaltspflege; anderes offen.
    @key p148p/abs2/satz1
    @key p148p/abs2/z1
    @key p148p/abs2/z2
    @key p148p/abs2/z3
    @key p148p/abs2/z4 -/
def gehoertDazu (a : ASVG.Unfallheilbehandlung189.Art) : Wertung := ASVG.Unfallheilbehandlung189.gehoertZurHeilbehandlung a

/-- § 148p Abs 2 Schlussteil: Reise- und Transportkosten (auch bei der Anpassung von Hilfsmitteln) nach der Satzung.
    @key p148p/abs2/s1 -/
def reisekosten (imFall : Bool) (satzung : Wertung) : ASVG.Unfallheilbehandlung189.Stand :=
  ASVG.Unfallheilbehandlung189.reisekosten imFall satzung

/-- § 148p Abs 3: Zahnersatz, der infolge eines Arbeitsunfalls nötig ist, ist nach der Satzung zu gewähren; zur
Berufskrankheit sagt der Absatz nichts.
    @key p148p/abs3 -/
def zahnersatz (folgeEinesArbeitsunfalls erforderlich : Bool) : ASVG.Unfallheilbehandlung189.Stand :=
  if folgeEinesArbeitsunfalls && erforderlich then .anspruch else .nichtErfasst

/-- § 148q: so lange und so oft, als Besserung oder Steigerung der Erwerbsfähigkeit zu erwarten ist oder eine
Verschlimmerung zu verhüten ist.
    @key p148q/t1 -/
def dauer (besserung steigerung verschlimmerungsschutz : Wertung) : Wertung :=
  ASVG.Unfallheilbehandlung189.dauer besserung steigerung verschlimmerungsschutz

/-- § 148r Abs 1: Anspruch nur, soweit kein Anspruch aus einer gesetzlichen Krankenversicherung besteht; `teilweise`: für den Rest.
    @key p148r/abs1 -/
def anspruch (stichtag : Datum) (kv : ASVG.Unfallheilbehandlung189.Deckung) : ASVG.Unfallheilbehandlung189.Stand :=
  if Datum.lt stichtag ⟨1999, 1, 1⟩ then .offen else ASVG.Unfallheilbehandlung189.anspruchUV stichtag kv

/-- § 148r Abs 2 Satz 1 und 3: Zieht der Unfallversicherungsträger die Leistungen an sich (`ab`), entfällt von da an der
Anspruch auf die entsprechenden Leistungen gegen die Krankenversicherung.
    @key p148r/abs2/satz1
    @key p148r/abs2/satz3 -/
def kvEntfaellt (ab : Option Datum) (entsprechendeLeistung : Bool) (tag : Datum) : Bool :=
  ASVG.Unfallheilbehandlung189.kvAnspruchWeggefallen ab entsprechendeLeistung tag

/-- § 148t: Geldleistung statt Heilbehandlung, nur ohne Anspruch aus der Krankenversicherung und ohne Heilbehandlung, und nur
nach der Satzung.
    @key p148t/t1 -/
def geldStattBehandlung (stichtag : Datum) (kvAnspruch behandlungGenommen : Bool) (satzung : Wertung) :
    ASVG.Unfallheilbehandlung189.Stand :=
  if Datum.lt stichtag ⟨1999, 1, 1⟩ then .offen
  else ASVG.Unfallheilbehandlung189.geld194a stichtag kvAnspruch behandlungGenommen satzung

/-! ## §§ 148u bis 148w: Betriebshilfe, Unterstützung, Versagung -/

/-- § 148u Abs 1 Satz 1: Bei Arbeitsunfähigkeit durch Arbeitsunfall oder Berufskrankheit hat der Träger für einen Teil der
angefallenen Kosten von Ersatzarbeitskräften vorzusorgen (Ausmaß nach der Satzung).
    @key p148u/abs1/satz1 -/
def teilersatzErsatzkraefte (arbeitsunfaehigDadurch kostenAngefallen : Bool) : ASVG.Unfallheilbehandlung189.Stand :=
  if arbeitsunfaehigDadurch && kostenAngefallen then .anspruch else .ausgeschlossen

/-- § 148v: Während Heil- oder Krankenbehandlung kann der Träger eine besondere Unterstützung gewähren.
    @key p148v/t1 -/
def unterstuetzung (stichtag : Datum) (inBehandlung : Bool) : ASVG.Unfallheilbehandlung189.Stand :=
  if Datum.lt stichtag ⟨1999, 1, 1⟩ then .offen else ASVG.Unfallheilbehandlung189.unterstuetzung stichtag inBehandlung

/-- § 148w Abs 1: Versagung der Betriebsrente oder des Versehrtengeldes bei Missachtung einer Behandlungsanordnung ohne
triftigen Grund mit ungünstiger Wirkung, nach schriftlichem Hinweis.
    @key p148w/abs1 -/
def versagung (stichtag : Datum) (a : ASVG.Unfallheilbehandlung189.Anordnung) : ASVG.Unfallheilbehandlung189.Stand :=
  if Datum.lt stichtag ⟨1999, 1, 1⟩ then .offen else ASVG.Unfallheilbehandlung189.versagung ⟨2026, 1, 1⟩ a

/-- § 148w Abs 2 Satz 1 und 2: Die Angehörigen im Inland (`berechtigte`: Ehegatte und Kinder mit Anspruch auf
Hinterbliebenenrente) erhalten zu gleichen Teilen die Hälfte der versagten Rente (bzw. des versagten Versehrtengeldes);
`none` ohne Berechtigte. Cent, abgerundet.
    @key p148w/abs2/satz1
    @key p148w/abs2/satz2 -/
def angehoerigenAnteil (versagt berechtigte : Nat) : Option Nat :=
  if berechtigte = 0 then none else some (versagt / (2 * berechtigte))

/-! ## § 148y: berufliche Maßnahmen -/

/-- Maßnahmen des § 148y Abs 2. -/
inductive Massnahme where
  | ausbildung | ersatzkraefte | hilfenZurFortsetzung | arbeitsstelle | sonstige
  deriving DecidableEq, Repr

/-- § 148y Abs 2 Satz 1: Die genannten Maßnahmen gehören zur beruflichen Rehabilitation; „insbesondere“, anderes offen.
    @key p148y/abs2/satz1
    @key p148y/abs2/z3
    @key p148y/abs2/z4
    @key p148y/abs3/satz1 -/
def umfasst : Massnahme → Wertung
  | .sonstige => offen
  | _ => ja

/-- § 148y Abs 2 Z 1: Berufliche Ausbildung, auch für einen neuen Beruf, solange das Ziel zu erwarten ist; ohne Zustimmung
(§ 149b) nicht.
    @key p148y/abs2/z1/satz1
    @key p148y/abs2/z1/satz2 -/
def ausbildung (stichtag : Datum) (neuerBeruf zustimmung : Bool) (zweck beeintraechtigt erfolg : Wertung) :
    ASVG.RehabilitationUnfall198.Stand :=
  if Datum.lt stichtag ⟨1999, 1, 1⟩ then .offen
  else ASVG.RehabilitationUnfall198.ausbildung stichtag neuerBeruf zustimmung zweck beeintraechtigt erfolg

/-- § 148y Abs 2 Z 2: Übernahme oder Ersatz der Kosten von Ersatzarbeitskräften, soweit der Arbeitsausfall für das Einkommen
aus dem Betrieb Nachteile erwarten lässt.
    @key p148y/abs2/z2 -/
def ersatzkraefteKosten (nachteilErwartet : Wertung) : ASVG.Unfallheilbehandlung189.Stand :=
  match nachteilErwartet with
  | .ja => .kann
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- § 148y Abs 3 Z 1 und 3: Zuschuss für die Übergangszeit, höchstens 48 Monate; an den Dienstgeber nur bei betriebsüblichem
Entgelt (`ueblich`; für Z 1 `true`), höchstens bis zum vollen Entgelt.
    @key p148y/abs3/z1
    @key p148y/abs3/z3 -/
def uebergangszuschuss (angenommen ueblich : Bool) (vollSpaeter : Wertung) (monate : Nat) : ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.uebergangszuschuss angenommen ueblich vollSpaeter monate

/-- § 148y Abs 3 Z 2: Zuschüsse oder Darlehen für Arbeitskleidung oder Ausrüstung.
    @key p148y/abs3/z2 -/
def arbeitsausruestung (versehrt : Bool) : ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.arbeitsausruestung versehrt

/-! ## § 148z: Übergangsgeld -/

/-- § 148z Abs 1: Während einer Ausbildung nach § 148y Abs 2 Z 1 ist Übergangsgeld zu leisten.
    @key p148z/abs1 -/
def uebergangsgeldPflicht (inAusbildung : Bool) : ASVG.RehabilitationUnfall198.Stand :=
  if inAusbildung then .pflicht else .nichtErfasst

/-- § 148z Abs 2 Satz 1 bis 3: 40 % der Bemessungsgrundlage, 10 % mehr für den Ehegatten, je 5 % für jeden sonstigen
Angehörigen (§ 78), höchstens 100 %.
    @key p148z/abs2/satz1
    @key p148z/abs2/satz2
    @key p148z/abs2/satz3 -/
def prozent (ehegatte : Bool) (sonstige : Nat) : Nat := min (40 + (if ehegatte then 10 else 0) + 5 * sonstige) 100

/-- § 148z Abs 2 Satz 4: monatlich ein Zwölftel des Jahresbetrags, auf Cent gerundet (`bg`: Cent je Jahr).
    @key p148z/abs2/satz4 -/
def monatlich (ehegatte : Bool) (sonstige bg : Nat) : Nat := (prozent ehegatte sonstige * bg + 600) / 1200

/-- § 148z Abs 3 Satz 1: Auf das Übergangsgeld sind die genannten Bezüge anzurechnen (je Monat).
    @key p148z/abs3/satz1 -/
def auszahlung (uebergangsgeld : Nat) (angerechnet : List Nat) : Nat :=
  ASVG.RehabilitationUnfall198.auszahlung uebergangsgeld angerechnet

/-- § 148z Abs 3 Satz 2: Das Erwerbseinkommen aus dem Betrieb wird nach § 140 Abs 5 und 6 ermittelt.
    @key p148z/abs3/satz2 -/
def einkommenHof (jahr einheitswert anteil ganz : Nat) (bereitsBeruecksichtigt : Bool) : Option Nat :=
  BSVG.PvAusgleichszulageBetrieb.betriebsEinkommen jahr einheitswert anteil ganz bereitsBeruecksichtigt

/-- § 148z Abs 4: Ein Unterhaltsbeitrag kann daneben geleistet werden, soweit die bisherige Lebensführung nicht aus anderem
Einkommen zu decken ist.
    @key p148z/abs4 -/
def unterhaltsbeitrag (inAusbildung : Bool) (nichtDeckbar : Wertung) : ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.unterhaltsbeitrag inAusbildung nichtDeckbar

/-! ## § 149 bis § 149c -/

/-- § 149 Satz 2: Ersatz an das AMS, soweit die Kosten über das hinausgehen, was es selbst gewährt hätte.
    @key p149/t1/satz2 -/
def amsErsatz (tatsaechlich ohnehinGewaehrt : Nat) : Nat := tatsaechlich - ohnehinGewaehrt

/-- § 149a Abs 2: Zuschüsse und Darlehen zur Wohnungsadaptierung, Lenkerbefugnis oder Pkw.
    @key p149a/abs2/satz1
    @key p149a/abs2/z1
    @key p149a/abs2/z2/satz1
    @key p149a/abs2/z2/lita
    @key p149a/abs2/z2/litb -/
def sozialeMassnahme (stichtag : Datum) (m : ASVG.RehabilitationUnfall198.Massnahme) (darlehen : Bool) (oeffiUnzumutbar : Wertung) :
    ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.sozialeMassnahme stichtag m darlehen oeffiUnzumutbar

/-- § 149a Abs 3: Förderung des Versehrtensports in Gruppen unter ärztlicher Betreuung durch Zuschüsse an Einrichtungen.
    @key p149a/abs3 -/
def versehrtensport (inGruppen aerztlicheBetreuung : Bool) : ASVG.Unfallheilbehandlung189.Stand :=
  if inGruppen && aerztlicheBetreuung then .kann else .nichtErfasst

/-- § 149b Satz 1: Maßnahmen der Rehabilitation nur mit Zustimmung des Versehrten.
    @key p149b/t1/satz1 -/
def einleitung (stichtag : Datum) (zustimmung : Bool) : ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.einleitung stichtag zustimmung

/-- § 149c Abs 1 Satz 1: Versorgung mit Hilfsmitteln, die den Erfolg der Heilbehandlung sichern oder die Folgen erleichtern;
unabhängig von der Krankenversicherung (RS0153188).
    @key p149c/abs1/satz1 -/
def hilfsmittel (sichertErfolg erleichtert : Wertung) : Wertung :=
  ASVG.RehabilitationUnfall198.versorgungErforderlich sichertErfolg erleichtert

/-- § 149c Abs 1 Satz 2: Die Hilfsmittel müssen den Verhältnissen angepasst sein; Mehrkosten einer nicht erforderlichen
Ausführung trägt der Versehrte (RS0131107).
    @key p149c/abs1/satz2 -/
def mehrkosten (gewuenscht erforderlich : Nat) : Nat := ASVG.RehabilitationUnfall198.mehrkosten gewuenscht erforderlich

/-- § 149c Abs 2: Bei einem Arbeitsunfall beschädigte oder verlorene Hilfsmittel ersetzt der Träger.
    @key p149c/abs2 -/
def schadenBeiUnfall (beiArbeitsunfall : Bool) : ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.schadenBeiUnfall beiArbeitsunfall

/-- § 149c Abs 3: Wiederherstellung oder Erneuerung; vor Ablauf der Gebrauchsdauer nur ohne Verschulden.
    @key p149c/abs3/satz1
    @key p149c/abs3/satz2 -/
def erneuerung (vorAblauf : Bool) (keinVerschulden : Wertung) : ASVG.RehabilitationUnfall198.Stand :=
  ASVG.RehabilitationUnfall198.erneuerung vorAblauf keinVerschulden

/-- § 149c Abs 4: Selbst beschafft: Ersatz in dem Betrag, den der Träger hätte aufwenden müssen.
    @key p149c/abs4 -/
def ersatzSelbstbeschafft (noetigUndZweckmaessig : Wertung) (kosten traeger : Nat) : Option Nat :=
  ASVG.RehabilitationUnfall198.ersatzSelbstbeschafft noetigUndZweckmaessig kosten traeger

/-! ## Sätze -/

theorem bsvg_uv_verhuetung :
    teilnahme true = .pflicht ∧ teilnahme false = .kann ∧
    vorbeugen ja .heilbehandlung = .kann ∧ vorbeugen nein .ersatzarbeitskraefte = .ausgeschlossen ∧
    vorbeugen offen .beruflicheReha = .offen ∧ vorbeugen ja .sonstige = .nichtErfasst ∧
    impfschutz ja = .kann ∧ impfschutz nein = .ausgeschlossen ∧ impfschutz offen = .offen := by decide

theorem bsvg_uv_heilbehandlung_subsidiaer :
    anspruch ⟨2027, 1, 1⟩ .voll = .ausgeschlossen ∧ anspruch ⟨2027, 1, 1⟩ .keine = .anspruch ∧
    anspruch ⟨2027, 1, 1⟩ .teilweise = .anspruch ∧ anspruch ⟨1999, 1, 1⟩ .keine = .anspruch ∧
    anspruch ⟨1998, 12, 31⟩ .keine = .offen ∧ anspruch ⟨2027, 1, 1⟩ .unbekannt = .offen := by decide

theorem bsvg_uv_heilbehandlung_mehr :
    gehoertDazu .aerztlicheHilfe = ja ∧ gehoertDazu .sonstige = offen ∧ reisekosten true ja = .kann ∧
    reisekosten true nein = .ausgeschlossen ∧ zahnersatz true true = .anspruch ∧ zahnersatz false true = .nichtErfasst ∧
    zahnersatz true false = .nichtErfasst ∧ dauer nein nein ja = ja ∧ dauer nein nein nein = nein ∧
    kvEntfaellt (some ⟨2027, 3, 1⟩) true ⟨2027, 3, 1⟩ = true ∧ kvEntfaellt (some ⟨2027, 3, 1⟩) true ⟨2027, 2, 28⟩ = false ∧
    geldStattBehandlung ⟨2027, 1, 1⟩ false false ja = .anspruch ∧ geldStattBehandlung ⟨2027, 1, 1⟩ true false ja = .ausgeschlossen ∧
    geldStattBehandlung ⟨1998, 12, 31⟩ false false ja = .offen ∧ geldStattBehandlung ⟨1999, 1, 1⟩ false false ja = .anspruch := by decide

theorem bsvg_uv_betriebshilfe :
    teilersatzErsatzkraefte true true = .anspruch ∧ teilersatzErsatzkraefte false true = .ausgeschlossen ∧
    teilersatzErsatzkraefte true false = .ausgeschlossen ∧ unterstuetzung ⟨2027, 1, 1⟩ true = .kann ∧
    unterstuetzung ⟨2027, 1, 1⟩ false = .ausgeschlossen ∧ unterstuetzung ⟨1998, 12, 31⟩ true = .offen ∧
    unterstuetzung ⟨1999, 1, 1⟩ true = .kann := by decide

theorem bsvg_uv_versagung :
    versagung ⟨2027, 1, 1⟩ ⟨true, ja, ja, true⟩ = .kann ∧ versagung ⟨2027, 1, 1⟩ ⟨true, ja, ja, false⟩ = .ausgeschlossen ∧
    versagung ⟨1999, 1, 1⟩ ⟨true, ja, ja, true⟩ = .kann ∧ versagung ⟨1998, 12, 31⟩ ⟨true, ja, ja, true⟩ = .offen ∧
    angehoerigenAnteil 100000 1 = some 50000 ∧ angehoerigenAnteil 100000 4 = some 12500 ∧ angehoerigenAnteil 100000 0 = none := by
  decide

theorem bsvg_uv_berufliche_reha :
    umfasst .ausbildung = ja ∧ umfasst .arbeitsstelle = ja ∧ umfasst .sonstige = offen ∧
    ausbildung ⟨2027, 1, 1⟩ false true ja nein ja = .pflicht ∧ ausbildung ⟨2027, 1, 1⟩ false false ja nein ja = .ausgeschlossen ∧
    ausbildung ⟨2027, 1, 1⟩ true true ja nein ja = .ausgeschlossen ∧ ausbildung ⟨1998, 12, 31⟩ false true ja ja ja = .offen ∧
    ausbildung ⟨1999, 1, 1⟩ false true ja ja ja = .pflicht ∧ ersatzkraefteKosten ja = .kann ∧
    ersatzkraefteKosten nein = .ausgeschlossen ∧ ersatzkraefteKosten offen = .offen ∧
    uebergangszuschuss true true ja 48 = .kann ∧ uebergangszuschuss true true ja 49 = .ausgeschlossen ∧
    arbeitsausruestung true = .kann := by decide

theorem bsvg_uv_uebergangsgeld :
    prozent false 0 = 40 ∧ prozent true 0 = 50 ∧ prozent true 2 = 60 ∧ prozent false 3 = 55 ∧ prozent true 10 = 100 ∧
    prozent true 11 = 100 ∧ monatlich true 1 2776304 = 127247 ∧ monatlich false 0 3000000 = 100000 ∧
    monatlich false 0 15 = 1 ∧ monatlich false 0 14 = 0 ∧
    uebergangsgeldPflicht true = .pflicht ∧ uebergangsgeldPflicht false = .nichtErfasst ∧
    auszahlung 100000 [30000, 20000] = 50000 ∧ auszahlung 100000 [200000] = 0 ∧
    unterhaltsbeitrag true ja = .kann ∧ unterhaltsbeitrag false ja = .nichtErfasst := by decide

theorem bsvg_uv_einkommen_hof :
    einkommenHof 2027 5000 1 1 false = some 97504 ∧ einkommenHof 2027 5000 1 2 false = some 48752 := by decide

theorem bsvg_uv_soziale_reha :
    amsErsatz 5000 3000 = 2000 ∧ amsErsatz 3000 5000 = 0 ∧
    sozialeMassnahme ⟨2027, 1, 1⟩ .wohnung false offen = .kann ∧
    sozialeMassnahme ⟨2027, 1, 1⟩ .personenkraftwagen false offen = .offen ∧
    versehrtensport true true = .kann ∧ versehrtensport false true = .nichtErfasst ∧ versehrtensport true false = .nichtErfasst ∧
    einleitung ⟨2027, 1, 1⟩ false = .ausgeschlossen ∧
    sozialeMassnahme ⟨2027, 1, 1⟩ .lenkerbefugnis false ja = .kann ∧
    sozialeMassnahme ⟨2027, 1, 1⟩ .lenkerbefugnis true ja = .offen := by decide

theorem bsvg_uv_hilfsmittel :
    hilfsmittel nein ja = ja ∧ hilfsmittel nein nein = nein ∧ mehrkosten 500000 400000 = 100000 ∧
    schadenBeiUnfall true = .pflicht ∧ erneuerung true nein = .ausgeschlossen ∧ erneuerung false nein = .pflicht ∧
    ersatzSelbstbeschafft ja 500000 400000 = some 400000 ∧ ersatzSelbstbeschafft nein 500000 400000 = some 0 := by decide

end AustrianLawLean.BSVG.UvBehandlung
