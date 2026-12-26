import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Mitwirkung des Betriebsrats: Beratung, Einstellung, Versetzung, Wirtschaft, Betriebsänderung (§§ 91, 92, 98, 99, 101, 108, 109 ArbVG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 91 (`NOR12097063`),
§ 92 (`NOR12097064`), § 98 (`NOR12097071`), § 99 (`NOR40143021`), § 101 (`NOR12097075`), § 108 (`NOR40275623`, ab 19. Februar 2026),
§ 109 (`NOR40123100`), § 169 (`NOR12112274`).

Zitate:
* **§ 92 Abs 1 ArbVG:** „Der Betriebsinhaber ist verpflichtet, mit dem Betriebsrat mindestens vierteljährlich und auf Verlangen des
  Betriebsrates monatlich gemeinsame Beratungen über laufende Angelegenheiten, allgemeine Grundsätze der Betriebsführung in sozialer,
  personeller, wirtschaftlicher und technischer Hinsicht sowie über die Gestaltung der Arbeitsbeziehungen abzuhalten und ihn dabei über
  wichtige Angelegenheiten zu informieren.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen
  Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“ (Wortlaut der AVG-Bestimmungen: siehe `AVG.Fristen`.)
* **§ 99 Abs 3 und 4 ArbVG:** „Hat der Betriebsrat im Zusammenhang mit der Information nach Abs. 2 eine besondere Information (Beratung)
  über einzelne Einstellungen verlangt, hat der Betriebsinhaber eine besondere Information (Beratung) vor der Einstellung durchzuführen. Das
  gleiche gilt, wenn eine Information nach Abs. 2 nicht stattgefunden hat. Wenn bei Durchführung einer Beratung die Entscheidung über die
  Einstellung nicht rechtzeitig erfolgen könnte, ist die Beratung nach erfolgter Einstellung durchzuführen.“ und „Jede erfolgte Einstellung
  eines Arbeitnehmers ist dem Betriebsrat unverzüglich mitzuteilen.“
* **§ 101 ArbVG:** „Die dauernde Einreihung eines Arbeitnehmers auf einen anderen Arbeitsplatz ist dem Betriebsrat unverzüglich mitzuteilen;
  auf Verlangen ist darüber zu beraten. Eine dauernde Einreihung liegt nicht vor, wenn sie für einen Zeitraum von voraussichtlich weniger als
  13 Wochen erfolgt. Ist mit der Einreihung auf einen anderen Arbeitsplatz eine Verschlechterung der Entgelt- oder sonstigen
  Arbeitsbedingungen verbunden, so bedarf sie zu ihrer Rechtswirksamkeit der Zustimmung des Betriebsrates. Erteilt der Betriebsrat die
  Zustimmung nicht, so kann sie durch Urteil des Gerichts ersetzt werden. Das Gericht hat die Zustimmung zu erteilen, wenn die Versetzung
  sachlich gerechtfertigt ist.“
* **§ 108 Abs 3 ArbVG** (Auszug): „In Handelsbetrieben, Banken und Versicherungsunternehmen, in denen dauernd mindestens 30 Arbeitnehmer
  beschäftigt sind, in sonstigen Betrieben, in denen dauernd mindestens 70 Arbeitnehmer beschäftigt sind, sowie in Industrie- und
  Bergbaubetrieben hat der Betriebsinhaber dem Betriebsrat jährlich, spätestens einen Monat nach der Erstellung eine Abschrift des
  Jahresabschlusses und des Anhangs […] für das vergangene Geschäftsjahr zu übermitteln.“
* **§ 109 Abs 1 ArbVG** (gekürzt): „Der Betriebsinhaber ist verpflichtet, den Betriebsrat von geplanten Betriebsänderungen zu einem Zeitpunkt,
  in einer Weise und in einer inhaltlichen Ausgestaltung zu informieren, die es dem Betriebsrat ermöglichen, die möglichen Auswirkungen der
  geplanten Maßnahme eingehend zu bewerten und eine Stellungnahme zu der geplanten Maßnahme abzugeben; auf Verlangen des Betriebsrates hat
  der Betriebsinhaber mit ihm eine Beratung über deren Gestaltung durchzuführen. Als Betriebsänderungen gelten insbesondere 1. die
  Einschränkung oder Stillegung des ganzen Betriebes oder von Betriebsteilen; 1a. die Auflösung von Arbeitsverhältnissen, die eine
  Meldepflicht nach § 45a Abs. 1 Z 1 bis 3 Arbeitsmarktförderungsgesetz […] auslöst, 2. die Verlegung des ganzen Betriebes oder von
  Betriebsteilen; 3. der Zusammenschluß mit anderen Betrieben; 4. Änderungen des Betriebszwecks, der Betriebsanlagen, der Arbeits- und
  Betriebsorganisation sowie der Filialorganisation; 5. die Einführung neuer Arbeitsmethoden; 6. die Einführung von Rationalisierungs- und
  Automatisierungsmaßnahmen von erheblicher Bedeutung; 7. Änderungen der Rechtsform oder der Eigentumsverhältnisse an dem Betrieb.“
* **§ 109 Abs 3 ArbVG** (Auszug): „Bringt eine Betriebsänderung im Sinne des Abs. 1 Z 1 bis 6 wesentliche Nachteile für alle oder erhebliche
  Teile der Arbeitnehmerschaft mit sich, so können in Betrieben, in denen dauernd mindestens 20 Arbeitnehmer beschäftigt sind, Maßnahmen zur
  Verhinderung, Beseitigung oder Milderung dieser Folgen durch Betriebsvereinbarung geregelt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): OGH-Rechtssätze zu §§ 99, 101 und 109 ArbVG (Justiz); zu § 99 gibt es keinen Rechtssatz.

* **§ 101:** **RS0021211** (ECLI:AT:OGH0002:1979:RS0021211, zuletzt 2025-11-20): Eine verschlechternde dauernde Versetzung bedürfe »ausnahmslos der
  Zustimmung des Betriebsrates, ohne daß es auf die hiefür maßgebenden Gründe ankäme«. **RS0051209** (ECLI:AT:OGH0002:1985:RS0051209): »Verschlechterung ist jede Änderung zum Nachteil des Arbeitnehmers«, materiell wie immateriell, verglichen wird die Lage vor und nach der Versetzung.
  **RS0051304** (ECLI:AT:OGH0002:1993:RS0051304, zuletzt 2022-12-16): Die Zustimmung müsse »vor deren Vollzug eingeholt werden«; eine Zustimmung zu einer
  bereits vollzogenen Versetzung sei „unzulässig“. **RS0051231** (ECLI:AT:OGH0002:1994:RS0051231): Das Gericht nehme eine Interessenabwägung zwischen der
  Verschlechterung und den betrieblichen Interessen vor. **RS0051120** (ECLI:AT:OGH0002:1984:RS0051120, zuletzt 2024-03-18): Bei vertragsändernder Versetzung könne »die fehlende Zustimmung des Arbeitnehmers durch eine Zustimmung des Betriebsrates im Sinne des § 101 ArbVG nicht ersetzt werden«.
* **§ 109:** **RS0051195** (ECLI:AT:OGH0002:1990:RS0051195, zuletzt 1995-05-11): »Die (drohende) Insolvenz ist für sich allein niemals eine
  Betriebsänderung.« **RS0113898** (ECLI:AT:OGH0002:2000:RS0113898, zuletzt 2005-08-31): »Die Verlegung des ganzen Betriebes ist eine Betriebsänderung im
  Sinne des § 109 Abs 1 Z 2 ArbVG«; sie sei keine der Zustimmung des Betriebsrats bedürftige Versetzung. **RS0051190** (ECLI:AT:OGH0002:1995:RS0051190): Eine Betriebsänderung liege nicht vor, »wenn zwar alle Arbeitnehmer gekündigt werden, ihnen aber der Abschluß neuer Arbeitsverhältnisse angeboten wird«.

## Spannungen

### Vertragsändernde Versetzung: die Zustimmung des Betriebsrats ersetzt die des Arbeitnehmers nicht
**Art:** Höchstgericht

**Wortlaut:** § 101 ArbVG verlangt für die verschlechternde dauernde Einreihung „zu ihrer Rechtswirksamkeit der Zustimmung des Betriebsrates“ (`NOR12097075`);
von der Zustimmung des Arbeitnehmers spricht die Norm nicht.

**Rechtsprechung:** OGH, RS0051120: „Bei einer vertragsändernden Versetzung eines Arbeitnehmers kann die fehlende Zustimmung des Arbeitnehmers durch eine
Zustimmung des Betriebsrates im Sinne des § 101 ArbVG nicht ersetzt werden.“

**Modell:** `rechtswirksamNach101` beantwortet nur, ob die Versetzung betriebsverfassungsrechtlich (nach § 101) rechtswirksam ist; die
arbeitsvertragliche Zulässigkeit ist nicht modelliert. Ein „ja“ heißt deshalb nicht, dass die Versetzung auch arbeitsvertraglich zulässig ist.

### Zustimmung zu einer schon vollzogenen Versetzung
**Art:** Höchstgericht

**Wortlaut:** § 101 ArbVG sagt nicht, zu welchem Zeitpunkt die Zustimmung vorliegen muss; er nennt „zu ihrer Rechtswirksamkeit der Zustimmung“.

**Rechtsprechung:** OGH, RS0051304: Die Zustimmung müsse „vor deren Vollzug eingeholt werden“; eine Zustimmung zu einer bereits vollzogenen Versetzung sei
„unzulässig“ und könne auch im Fall der Verweigerung nicht ersetzt werden.

**Modell:** `Zustimmung101.erstNachVollzug` gibt `nein` (nach dem Rechtssatz „unzulässig“, im Modell mit Wirkungslosigkeit gleichgesetzt, Lesart); der
Rechtssatz sagt nicht ausdrücklich, ob eine nachträgliche Zustimmung die Unwirksamkeit heilt.

## Befunde

* **Beratung (`beratungSpaetestensAm_grenzen`):** Mindestens vierteljährlich, auf Verlangen monatlich; gerechnet mit Fristende nach §§ 32, 33 AVG (§ 169 ArbVG): Nach der letzten
  Beratung am 15. 1. 2026 ist die nächste spätestens am 15. 4. 2026, auf Verlangen spätestens am Montag, 16. 2. (der 15. 2. ist ein Sonntag)
* **Einstellung (`beratungBeiEinstellung_faelle`):** Hat der Betriebsrat eine besondere Beratung verlangt oder fehlt die allgemeine Information, ist vor der
  Einstellung zu beraten; ist die Entscheidung dafür nicht rechtzeitig möglich, danach. Offen bleibt offen. Die Mitteilung nach der Einstellung ist
  immer unverzüglich zu machen (`pflichten99_mitteilung`).
* **Versetzung (`dauernd_grenzen_13_wochen`, `rechtswirksamNach101_faelle`):** Dauernd ist die Einreihung ab voraussichtlich 13 Wochen. Verschlechtert sie,
  braucht sie die Zustimmung des Betriebsrats; ohne sie ist sie nach § 101 nicht rechtswirksam, offene Verschlechterung ergibt offenes Ergebnis.
* **Jahresabschluss (`jahresabschluss_grenzen`):** Handel, Banken und Versicherungen ab 30, sonstige Betriebe ab 70 dauernd beschäftigten Arbeitnehmern,
  Industrie und Bergbau unabhängig von der Zahl (**Lesart** des Wortlauts: für sie nennt § 108 Abs 3 keine Zahl; ob die Schwelle „mindestens 70“ auch für sie gelten soll, sagt der Wortlaut nicht ausdrücklich).
* **Betriebsänderung (`betriebsaenderung_faelle`):** Verlegung ist eine (RS0113898); drohende Insolvenz allein nie (RS0051195); Kündigung aller mit Angebot neuer
  Arbeitsverhältnisse nicht (RS0051190); sonst ja, nur bei Rationalisierung oder Automatisierung (Z 6) kommt es auf die erhebliche Bedeutung an, eine Wertung. Eine Betriebsvereinbarung nach Abs 3 ist erst ab 20 dauernd
  beschäftigten Arbeitnehmern möglich (`betriebsvereinbarung109_grenzen`).

**Annahmen:** „Vierteljährlich“ wird als Abstand von drei Monaten ab der letzten Beratung gelesen (nicht als Kalenderquartal; der Wortlaut sagt es nicht
ausdrücklich), mit Fristende nach §§ 32, 33 AVG (der Aufrufer gibt den `Kalender` an; ob der Abstand eine „Frist“ im Sinn des § 169 ist, ist nicht durch gelesene Rechtsprechung belegt). Zahlen dauernd beschäftigter Arbeitnehmer gibt der Aufrufer an. Für die Einstufung sind die Bedeutung bei Z 6 und die
wesentlichen Nachteile Wertungen ohne Voreinstellung. Ob die Auflösung von Arbeitsverhältnissen mit Meldepflicht (Abs 1 Z 1a) unter „Z 1 bis 6“ in Abs 3
fällt, sagt der Wortlaut nicht ausdrücklich; das Modell lässt es `offen`. **Lesart:** Der Ausschluss einer Betriebsänderung bei Kündigung aller mit Angebot neuer Arbeitsverhältnisse (RS0051190) wird auf jede Art
angewandt, auch auf die Verlegung.

## Nicht modelliert

* Die Generalklauseln als Wertungen (Interessen der Arbeitnehmer, Bedeutung nach Z 6, Auswirkungen) und die Interessenabwägung des Gerichts nach § 101 (RS0051231).
* Verständigung des Betriebsrats bei Kündigung (siehe `ArbVG.Kuendigungsverfahren`). Auskunft, Konzern- und Umstellungsinformation, § 99 Abs 1, 2 und 5,
  Konzernabschluss, Zusatzabgeltung und die Rechte zu §§ 92 und 98 stehen in `ArbVG.Informationsrechte91`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 98, 99, 101, 108, 109, 169 ArbVG | `beratungSpaetestensAm_grenzen`, `rechtswirksamNach101_faelle`, `dauernd_grenzen_13_wochen`, `betriebsvereinbarung109_grenzen`, `pflichten109_faelle`

namespace AustrianLawLean.ArbVG.Mitwirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Abstand zwischen zwei Beratungen in Monaten (§ 92 Abs 1): vierteljährlich, auf Verlangen des Betriebsrats monatlich. -/
def beratungsAbstandMonate (monatlichVerlangt : Bool) : Nat := if monatlichVerlangt then 1 else 3

/-- **Wann ist spätestens die nächste Beratung (§ 92 Abs 1 ArbVG)?** Fristende nach §§ 32, 33 AVG (§ 169 ArbVG, Kalender `k`) ab der letzten Beratung (Annahme: Abstand, nicht Kalenderquartal). -/
def beratungSpaetestensAm (k : AVG.Fristen.Kalender) (letzteBeratung : Datum) (monatlichVerlangt : Bool) : Datum :=
  Datum.ofTag (AVG.Fristen.fristEndeMonate k letzteBeratung (beratungsAbstandMonate monatlichVerlangt))

/-- Zeitpunkt der besonderen Beratung über eine Einstellung (§ 99 Abs 3). -/
inductive BeratungsZeitpunkt where
  /-- Keine besondere Beratung nötig. -/
  | keine
  /-- Vor der Einstellung. -/
  | vorDerEinstellung
  /-- Nach der Einstellung, weil die Entscheidung sonst nicht rechtzeitig erfolgen könnte. -/
  | nachDerEinstellung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Einstellung aus Sicht des Betriebsrats (§ 99 Abs 2 bis 4). -/
structure MwEinstellung where
  /-- Der Betriebsrat hat im Zusammenhang mit der Information eine besondere Information (Beratung) über einzelne Einstellungen verlangt. -/
  besondereBeratungVerlangt : Bool
  /-- Die allgemeine Information nach Abs 2 hat stattgefunden. -/
  allgemeineInformationErfolgt : Bool
  /-- Die Entscheidung über die Einstellung könnte bei einer Beratung vorher nicht rechtzeitig erfolgen (Wertung). -/
  entscheidungNichtRechtzeitig : Wertung

/-- **Besondere Beratung bei der Einstellung (§ 99 Abs 3 ArbVG).**
@key p99/abs3/satz1
@key p99/abs3/satz2
@key p99/abs3/satz3 -/
def beratungBeiEinstellung (e : MwEinstellung) : BeratungsZeitpunkt :=
  if e.besondereBeratungVerlangt || !e.allgemeineInformationErfolgt then
    match e.entscheidungNichtRechtzeitig with
    | ja => .nachDerEinstellung
    | nein => .vorDerEinstellung
    | offen => .offen
  else .keine

/-- Pflichten bei einer Einstellung: besondere Beratung und Mitteilung. -/
structure Pflichten99 where
  beratung : BeratungsZeitpunkt
  /-- Jede erfolgte Einstellung ist dem Betriebsrat unverzüglich mitzuteilen (Abs 4). -/
  mitteilungNachEinstellung : Bool
  deriving DecidableEq, Repr

/-- Pflichten bei einer Einstellung (§ 99 Abs 3 und 4). Ob die Mitteilung nach Abs 4 rechtzeitig war, rechnet `mitteilungEinstellungOffen`. -/
def pflichten99 (e : MwEinstellung) : Pflichten99 := { beratung := beratungBeiEinstellung e, mitteilungNachEinstellung := true }

/-- **§ 99 Abs 4 Satz 1:** Ist die Mitteilung über die erfolgte Einstellung versäumt oder noch offen? Sie ist unverzüglich zu machen; ob das so war, ist
eine Wertung.
@key p99/abs4/satz1 -/
def mitteilungEinstellungOffen (mitgeteilt : Bool) (unverzueglich : Wertung) : Wertung :=
  oder (ofBool (!mitgeteilt)) (nicht unverzueglich)

/-- Versetzung (§ 101 ArbVG). -/
structure MwVersetzung where
  /-- Voraussichtliche Dauer in Wochen; `none` für unbefristet. -/
  voraussichtlicheWochen : Option Nat
  /-- Verschlechterung der Entgelt- oder sonstigen Arbeitsbedingungen (Wertung, RS0051209). -/
  verschlechterung : Wertung

/-- Dauernde Einreihung: nicht, wenn sie voraussichtlich weniger als 13 Wochen dauert (§ 101 Satz 2). -/
def dauerndeEinreihung (v : MwVersetzung) : Bool :=
  match v.voraussichtlicheWochen with
  | none => true
  | some w => 13 ≤ w

/-- Ist die Zustimmung des Betriebsrats erforderlich (§ 101 Satz 3)? Dauernde Einreihung mit Verschlechterung. -/
def zustimmungErforderlich101 (v : MwVersetzung) : Wertung := und (ofBool (dauerndeEinreihung v)) v.verschlechterung

/-- Stand der Zustimmung. -/
inductive Zustimmung101 where
  /-- Der Betriebsrat hat vor dem Vollzug zugestimmt. -/
  | erteiltVorVollzug
  /-- Das Gericht hat die Zustimmung vor dem Vollzug ersetzt (Urteil). -/
  | ersetztDurchUrteilVorVollzug
  /-- Zustimmung erst nach dem Vollzug (RS0051304: unzulässig). -/
  | erstNachVollzug
  /-- Keine Zustimmung. -/
  | fehlt
  deriving DecidableEq, Repr

/-- **Rechtswirksam nach § 101 ArbVG?** Ist keine Zustimmung nötig: `ja`. Ist sie nötig: `ja` mit Zustimmung (oder Urteil) vor dem Vollzug, sonst `nein`. Offene
Notwendigkeit: `ja`, wenn die Zustimmung vor dem Vollzug vorliegt, sonst `offen`. Die arbeitsvertragliche Zulässigkeit ist nicht erfasst (RS0051120). -/
def rechtswirksamNach101 (v : MwVersetzung) (z : Zustimmung101) : Wertung :=
  let liegtVor := z == .erteiltVorVollzug || z == .ersetztDurchUrteilVorVollzug
  match zustimmungErforderlich101 v with
  | nein => ja
  | ja => if liegtVor then ja else nein
  | offen => if liegtVor then ja else offen

/-- Betriebsart für die Übermittlung des Jahresabschlusses (§ 108 Abs 3). -/
inductive BetriebsartAbschluss where
  | handelBankVersicherung
  | industrieBergbau
  | sonstige
  deriving DecidableEq, Repr

/-- **Ist dem Betriebsrat der Jahresabschluss zu übermitteln (§ 108 Abs 3 ArbVG)?** Handel, Banken, Versicherungen ab 30, sonstige Betriebe ab 70 dauernd
beschäftigten Arbeitnehmern; Industrie und Bergbau ohne Zahl (**Lesart**: der Wortlaut nennt für sie keine Schwelle, die Zahl des Betriebs mit Betriebsrat ist ohnehin mindestens fünf). -/
def jahresabschlussUebermitteln (art : BetriebsartAbschluss) (dauernd : Nat) : Bool :=
  match art with
  | .handelBankVersicherung => 30 ≤ dauernd
  | .sonstige => 70 ≤ dauernd
  | .industrieBergbau => true

/-- Art der Betriebsänderung nach § 109 Abs 1 Z 1 bis 7. -/
inductive Aenderungsart where
  /-- Z 1: Einschränkung oder Stilllegung. -/
  | einschraenkungOderStilllegung
  /-- Z 1a: Auflösung von Arbeitsverhältnissen mit Meldepflicht nach § 45a AMFG. -/
  | meldepflichtigeAufloesung
  /-- Z 2: Verlegung. -/
  | verlegung
  /-- Z 3: Zusammenschluss. -/
  | zusammenschluss
  /-- Z 4: Änderung von Betriebszweck, Anlagen, Organisation. -/
  | zweckAnlagenOrganisation
  /-- Z 5: neue Arbeitsmethoden. -/
  | neueArbeitsmethoden
  /-- Z 6: Rationalisierung oder Automatisierung von erheblicher Bedeutung. -/
  | rationalisierung
  /-- Z 7: Änderung der Rechtsform oder der Eigentumsverhältnisse. -/
  | rechtsformOderEigentum
  deriving DecidableEq, Repr

/-- Geplantes Vorhaben des Betriebsinhabers. -/
structure AenderungVorhaben where
  art : Aenderungsart
  /-- Nur für Z 6: Die Maßnahme ist von erheblicher Bedeutung (Wertung). Die anderen Ziffern verlangen kein Ausmaß. -/
  ausmass : Wertung
  /-- Es liegt nur eine (drohende) Insolvenz vor (RS0051195). -/
  nurDrohendeInsolvenz : Bool
  /-- Alle Arbeitnehmer werden gekündigt, ihnen wird aber der Abschluss neuer Arbeitsverhältnisse angeboten (RS0051190). -/
  alleGekuendigtMitNeuemAngebot : Bool

/-- **Liegt eine Betriebsänderung vor (§ 109 Abs 1 ArbVG)?** Nicht bei bloßer Insolvenz oder bei Kündigung mit Angebot neuer Arbeitsverhältnisse (RS0051190); die Verlegung ist
eine (Wortlaut Z 2: des ganzen Betriebes oder von Betriebsteilen; RS0113898 betrifft die Verlegung des ganzen Betriebes). Von erheblicher Bedeutung muss
nach dem Wortlaut nur eine Maßnahme der Z 6 sein; die anderen Ziffern verlangen kein Ausmaß (»wesentliche Nachteile« erst für Abs 3). **Lesart:** Der Ausschluss durch
`alleGekuendigtMitNeuemAngebot` gilt hier für jede Art, auch für die Verlegung; RS0051190 sagt es allgemein, ohne die Arten zu nennen.
@key p109/abs1/satz2
@key p109/abs1/z1
@key p109/abs1/z1a
@key p109/abs1/z2
@key p109/abs1/z3
@key p109/abs1/z4
@key p109/abs1/z5
@key p109/abs1/z6
@key p109/abs1/z7 -/
def betriebsaenderung (v : AenderungVorhaben) : Wertung :=
  if v.nurDrohendeInsolvenz || v.alleGekuendigtMitNeuemAngebot then nein
  else match v.art with
    | .rationalisierung => v.ausmass
    | _ => ja

/-- Fällt die Art unter § 109 Abs 3 („Z 1 bis 6“)? Z 7 nicht; Z 1a: der Wortlaut sagt es nicht ausdrücklich, daher `offen`. -/
def abs3Erfasst : Aenderungsart → Wertung
  | .rechtsformOderEigentum => nein
  | .meldepflichtigeAufloesung => offen
  | _ => ja

/-- **Betriebsvereinbarung über Folgen einer Betriebsänderung möglich (§ 109 Abs 3 ArbVG)?** Betriebsänderung der Z 1 bis 6, wesentliche Nachteile für alle oder erhebliche
Teile der Arbeitnehmerschaft und dauernd mindestens 20 Arbeitnehmer.
@key p109/abs3/satz1 -/
def betriebsvereinbarung109Moeglich (v : AenderungVorhaben) (wesentlicheNachteile : Wertung) (dauernd : Nat) : Wertung :=
  und (ofBool (20 ≤ dauernd)) (und (abs3Erfasst v.art) (und wesentlicheNachteile (betriebsaenderung v)))

/-- Information und Beratung nach § 109 Abs 1: Information bei geplanter Betriebsänderung, Beratung nur auf Verlangen. -/
structure Pflichten109 where
  information : Wertung
  beratung : Wertung
  deriving DecidableEq, Repr

/-- **§ 109 Abs 1 Satz 1 (Eignung):** Ist die Information geeignet? Zeitpunkt, Weise und Inhalt müssen dem Betriebsrat eingehende Bewertung und eine
Stellungnahme ermöglichen. -/
def information109Geeignet (bewertungMoeglich stellungnahmeMoeglich : Wertung) : Wertung := und bewertungMoeglich stellungnahmeMoeglich

/-- **Pflichten bei einer geplanten Betriebsänderung (§ 109 Abs 1 ArbVG).** Ob die Information rechtzeitig und geeignet ist, rechnet
`information109Geeignet`.
@key p109/abs1/satz1 -/
def pflichten109 (v : AenderungVorhaben) (geplant beratungVerlangt : Bool) : Pflichten109 :=
  { information := und (ofBool geplant) (betriebsaenderung v), beratung := und (und (ofBool geplant) (betriebsaenderung v)) (ofBool beratungVerlangt) }

/-- **Satz (Beratung, § 92 Abs 1, §§ 32, 33 AVG):** Letzte Beratung am Donnerstag, 15. 1. 2026: vierteljährlich spätestens am Mittwoch, 15. 4. 2026; auf Verlangen monatlich rechnerisch am Sonntag, 15. 2., daher
spätestens am Montag, 16. 2. 2026. -/
theorem beratungSpaetestensAm_grenzen :
    beratungSpaetestensAm kalender2026 ⟨2026, 1, 15⟩ false = ⟨2026, 4, 15⟩ ∧ beratungSpaetestensAm kalender2026 ⟨2026, 1, 15⟩ true = ⟨2026, 2, 16⟩ := by
  decide +kernel

/-- **Satz (Einstellung, § 99 Abs 3):** Verlangt der Betriebsrat Beratung: vor der Einstellung; nicht rechtzeitig möglich: danach; fehlt die allgemeine Information:
ebenso; sonst keine; offene Rechtzeitigkeit: offen. -/
theorem beratungBeiEinstellung_faelle :
    beratungBeiEinstellung { besondereBeratungVerlangt := true, allgemeineInformationErfolgt := true, entscheidungNichtRechtzeitig := nein } =
      .vorDerEinstellung ∧
    beratungBeiEinstellung { besondereBeratungVerlangt := true, allgemeineInformationErfolgt := true, entscheidungNichtRechtzeitig := ja } =
      .nachDerEinstellung ∧
    beratungBeiEinstellung { besondereBeratungVerlangt := false, allgemeineInformationErfolgt := false, entscheidungNichtRechtzeitig := nein } =
      .vorDerEinstellung ∧
    beratungBeiEinstellung { besondereBeratungVerlangt := false, allgemeineInformationErfolgt := true, entscheidungNichtRechtzeitig := ja } = .keine ∧
    beratungBeiEinstellung { besondereBeratungVerlangt := true, allgemeineInformationErfolgt := true, entscheidungNichtRechtzeitig := offen } =
      .offen := by
  decide

/-- **Ausgewiesen (Definition, kein Befund):** **Satz (§ 99 Abs 4):** Jede erfolgte Einstellung ist dem Betriebsrat unverzüglich mitzuteilen, unabhängig von der Beratung; die Aussage steckt in der Funktion `pflichten99`. -/
theorem pflichten99_mitteilung (e : MwEinstellung) : (pflichten99 e).mitteilungNachEinstellung = true := rfl

/-- **Satz (13 Wochen, Grenzen beidseitig, § 101):** 12 Wochen nicht dauernd, 13 Wochen und unbefristet dauernd. -/
theorem dauernd_grenzen_13_wochen :
    dauerndeEinreihung { voraussichtlicheWochen := some 12, verschlechterung := ja } = false ∧
    dauerndeEinreihung { voraussichtlicheWochen := some 13, verschlechterung := ja } = true ∧
    dauerndeEinreihung { voraussichtlicheWochen := none, verschlechterung := ja } = true := by
  decide

/-- **Satz (Wirksamkeit der Versetzung, § 101):** Dauernd mit Verschlechterung ohne Zustimmung: nicht rechtswirksam; mit Zustimmung oder Urteil vor dem Vollzug:
rechtswirksam; Zustimmung erst nach dem Vollzug hilft nicht (Lesart zu RS0051304); ohne Verschlechterung oder unter 13 Wochen ist keine Zustimmung nötig;
offene Verschlechterung ohne Zustimmung: offen. -/
theorem rechtswirksamNach101_faelle :
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := ja } .fehlt = nein ∧
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := ja } .erteiltVorVollzug = ja ∧
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := ja } .ersetztDurchUrteilVorVollzug = ja ∧
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := ja } .erstNachVollzug = nein ∧
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := nein } .fehlt = ja ∧
    rechtswirksamNach101 { voraussichtlicheWochen := some 12, verschlechterung := ja } .fehlt = ja ∧
    rechtswirksamNach101 { voraussichtlicheWochen := some 13, verschlechterung := ja } .fehlt = nein ∧
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := offen } .fehlt = offen ∧
    rechtswirksamNach101 { voraussichtlicheWochen := none, verschlechterung := offen } .erteiltVorVollzug = ja := by
  decide

/-- **Satz (Jahresabschluss, Grenzen beidseitig, § 108 Abs 3):** Handel, Banken und Versicherungen: 29 nein, 30 ja; sonstige Betriebe: 69 nein, 70 ja;
Industrie und Bergbau schon mit 5 (Lesart: keine Schwelle). -/
theorem jahresabschluss_grenzen :
    jahresabschlussUebermitteln .handelBankVersicherung 29 = false ∧ jahresabschlussUebermitteln .handelBankVersicherung 30 = true ∧
    jahresabschlussUebermitteln .sonstige 69 = false ∧ jahresabschlussUebermitteln .sonstige 70 = true ∧
    jahresabschlussUebermitteln .industrieBergbau 5 = true := by
  decide

/-- **Satz (Betriebsänderung, § 109 Abs 1):** Verlegung oder Einschränkung: Betriebsänderung ohne Ausmaß; bloße Insolvenz oder Kündigung aller mit neuem Angebot: keine;
Rationalisierung nach ihrer Bedeutung, auch `offen`. -/
theorem betriebsaenderung_faelle :
    betriebsaenderung { art := .verlegung, ausmass := offen, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := false } = ja ∧
    betriebsaenderung { art := .neueArbeitsmethoden, ausmass := nein, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := false } = ja ∧
    betriebsaenderung { art := .einschraenkungOderStilllegung, ausmass := offen, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := false } = ja ∧
    betriebsaenderung { art := .verlegung, ausmass := ja, nurDrohendeInsolvenz := true, alleGekuendigtMitNeuemAngebot := false } = nein ∧
    betriebsaenderung { art := .einschraenkungOderStilllegung, ausmass := ja, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := true } = nein ∧
    betriebsaenderung { art := .rationalisierung, ausmass := offen, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := false } = offen ∧
    betriebsaenderung { art := .rationalisierung, ausmass := nein, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := false } = nein := by
  decide

/-- Beispiel: Verlegung eines Betriebsteils mit erheblichem Ausmaß. -/
def verlegung : AenderungVorhaben :=
  { art := .verlegung, ausmass := ja, nurDrohendeInsolvenz := false, alleGekuendigtMitNeuemAngebot := false }

/-- **Satz (Betriebsvereinbarung nach § 109 Abs 3, Grenzen beidseitig):** Bei Verlegung mit wesentlichen Nachteilen: mit 19 dauernd beschäftigten Arbeitnehmern nicht, mit 20 ja;
Z 7 nie; Z 1a: offen. -/
theorem betriebsvereinbarung109_grenzen :
    betriebsvereinbarung109Moeglich verlegung ja 19 = nein ∧ betriebsvereinbarung109Moeglich verlegung ja 20 = ja ∧
    betriebsvereinbarung109Moeglich { verlegung with art := .rechtsformOderEigentum } ja 100 = nein ∧
    betriebsvereinbarung109Moeglich { verlegung with art := .meldepflichtigeAufloesung } ja 100 = offen ∧
    betriebsvereinbarung109Moeglich verlegung offen 100 = offen := by
  decide

/-- **Satz (Pflichten, § 109 Abs 1):** Bei geplanter Verlegung ist zu informieren; beraten wird nur auf Verlangen; ohne Planung keine Pflicht. -/
theorem pflichten109_faelle :
    pflichten109 verlegung true false = { information := ja, beratung := nein } ∧
    pflichten109 verlegung true true = { information := ja, beratung := ja } ∧
    pflichten109 verlegung false true = { information := nein, beratung := nein } ∧
    information109Geeignet ja ja = ja ∧ information109Geeignet ja nein = nein ∧ information109Geeignet offen ja = offen ∧
    mitteilungEinstellungOffen true ja = nein ∧ mitteilungEinstellungOffen true nein = ja ∧ mitteilungEinstellungOffen false ja = ja ∧
    mitteilungEinstellungOffen true offen = offen := by
  decide

end AustrianLawLean.ArbVG.Mitwirkung
