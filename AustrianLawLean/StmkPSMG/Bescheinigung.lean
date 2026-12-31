import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Ausbildungsbescheinigung (§ 6, § 22 Abs 3 und 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`), geltende
Fassung am 30. Dezember 2026. Dokumentnummern: § 6 `LST40018060` (LGBl. Nr. 154/2014, seit 31. Dezember 2014), § 7 `LST40000814`,
§ 22 `LST40018061` (seit 31. Dezember 2014).

Zitate (wörtlich):
* **§ 6 Abs 1:** „Die Ausbildungsbescheinigung kann erstmals ab 1. März 2013 bei der Behörde beantragt werden. Dem Antrag ist Folge zu
  geben, wenn die Antragstellerin/der Antragsteller 1. über die Kenntnisse und Fertigkeiten im Sinne des Anhangs I der Richtlinie
  2009/128/EG verfügt und 2. verlässlich ist.“
* **§ 6 Abs 6:** „Gültige Ausbildungsbescheinigungen anderer Bundesländer oder anderer Vertragsstaaten des EWR gemäß Artikel 5 der
  Richtlinie 2009/128/EG sowie eine gültige Bescheinigung gemäß § 3 der Pflanzenschutzmittelverordnung 2011 des Bundes sind einer
  Ausbildungsbescheinigung gemäß Abs. 1 gleichwertig.“
* **§ 6 Abs 7:** „Als verlässlich nach Abs. 1 Z 2 gilt eine Person, sofern sie in den letzten fünf Jahren nicht 1. von einem
  ordentlichen Gericht wegen einer strafbaren Handlung, die unter Gebrauch von Pflanzenschutzmitteln, Chemikalien, Pestiziden oder
  sonstigen giftigen Stoffen verübt wurde, verurteilt worden ist oder 2. mehr als einmal wegen Übertretungen dieses Gesetzes oder
  von anderen pflanzenschutzmittelrechtlichen oder chemikalienrechtlichen Vorschriften bestraft wurde.“
* **§ 6 Abs 8:** „Liegt die Ausbildung mehr als drei Jahre zurück, ist zusätzlich die Teilnahme an einem Fortbildungskurs (Abs. 11),
  der nicht mehr als drei Jahre vor der Antragstellung abgeschlossen worden sein darf, nachzuweisen.“
* **§ 6 Abs 9:** „Die Ausbildungsbescheinigung verlängert sich über Antrag der Antragstellerin/des Antragstellers oder einer
  bevollmächtigten Vertreterin/eines bevollmächtigten Vertreters und nach Entrichtung der anfallenden Gebühren und
  Verwaltungsabgaben um jeweils sechs Jahre, wenn der Antrag vor Ablauf der Gültigkeit gestellt und die Teilnahme an einem
  Fortbildungskurs, der innerhalb der Gültigkeit der zu verlängernden Ausbildungsbescheinigung absolviert worden ist, nachgewiesen
  wird. Der Antrag darf frühestens zwei Jahre vor Ablauf der Gültigkeit der Ausbildungsbescheinigung gestellt werden.“
  „Überdies muss die Verlässlichkeit gegeben sein und eine diesbezügliche schriftliche Erklärung angeschlossen sein.“
* **§ 6 Abs 13:** „Die Behörde hat die Ausbildungsbescheinigung mit Bescheid zu entziehen, wenn die Verlässlichkeit (Abs.7) nicht
  mehr gegeben ist oder die mangelnde geistige bzw. körperliche Eignung amtsärztlich festgestellt wird.“
* **§ 22 Abs 3:** „Personen, welche über einen Sachkundenachweis im Sinne des § 3 Abs. 2 Z 1 des Steiermärkischen
  Pflanzenschutzmittelgesetzes LGBl. Nr. 78/2007, verfügen, erfüllen bei Anträgen auf erstmalige Ausstellung einer
  Ausbildungsbescheinigung gemäß § 6 Abs. 1 die Voraussetzungen des § 6 Abs. 1 Z 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 6 gilt in dieser Fassung seit 31. Dezember 2014 (§ 23a Abs 2). Für frühere Antragstage geben `Erstantrag.stattgeben` und
`Verlaengerung.ergebnis` `offen`. Die Bausteine (`verlaesslich`, `gueltigAm`, `alsBescheinigung`, `entziehung`) prüfen den
Geltungsbeginn nicht. Die Regel des § 22 Abs 4 (Anträge bis 25. November 2013 ohne Fortbildungskurs) liegt ganz davor.

## Rechtsprechung

Abgefragt im RIS (Titel „Steiermärkisches Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026): keine Entscheidung
mit diesem Gesetz als Fundstelle. Die Lesarten unten sind durch keine Entscheidung belegt.

## Lesarten

* **„in den letzten fünf Jahren“ (§ 6 Abs 7):** gerechnet vom Tag der Beurteilung zurück; maßgeblich ist der Tag der Verurteilung bzw.
  Bestrafung. Liegt er genau fünf Jahre zurück, ist die Antwort `offen`.
* **Drei Jahre in Abs 8:** „mehr als drei Jahre“ heißt später als der dritte Jahrestag der Ausbildung. Für „nicht mehr als drei Jahre
  vor der Antragstellung“ bleibt ein Antrag am ersten Werktag nach einem freien dritten Jahrestag `offen` (Rückwärtsfrist).
* **Ablaufdatum:** Der Tag des Ablaufdatums und der Tag genau zwei Jahre davor sind `offen`: Das Gesetz sagt nicht, ob er
  mitzählt. Ist der Ablauftag frei, ist auch der Antrag am nächsten Werktag `offen` (das Gesetz sagt nichts zur Verschiebung).
* **Verwaltungsstrafen:** „bestraft“ zählt je Eintrag der Liste; ob zwei Übertretungen in einem Straferkenntnis „mehr als einmal“
  sind, und ob der Tag der Erlassung oder der Rechtskraft zählt, sagt das Gesetz nicht. Der Aufrufer gibt beides an.
* **Gewerbeberechtigung (§ 6 Abs 2 Z 6):** Sie muss gültig sein.
* **Verlängerung um sechs Jahre:** gerechnet vom bisherigen Ablaufdatum, nicht vom Tag des Antrags.

* **Frühjahr 2020:** Die Frist für den Antrag (vor Ablauf; drei Jahre nach dem Fortbildungskurs) kann nach § 2 Abs 1 Z 1
  COVID-19-VwBG um die Zeit vom 22. März bis 30. April 2020 verlängert sein. Ob das auf diese Fristen passt, ist nicht entschieden:
  Was ohne die Verlängerung `nein` wäre, ist bis zum verlängerten Ende `offen`. Weil das Antragsfenster zwei Jahre lang ist, trifft
  das auch Bescheinigungen, die bis ins Frühjahr 2022 ablaufen.
* **Ausbildungsende bei Gewerbeberechtigung und Verkaufsberaterbescheinigung (§ 6 Abs 2 Z 6 und 7):** Welcher Tag für die
  Dreijahresregel zählt, sagt das Gesetz nicht; er ist eine Eingabe.

## Befunde

* **Zwei Bestrafungen reichen, eine nicht (`eine_strafe_schadet_nicht`, `zwei_strafen_schaden`):** „mehr als einmal“ verlangt
  mindestens zwei Bestrafungen; eine einzige Verurteilung nach Z 1 genügt dagegen.
* **Ohne Fortbildungskurs keine Verlängerung (`verlaengerung_ohne_fortbildung_nein`):** auch dann nicht, wenn alles andere vorliegt.
* **Verlängert wird nur vor Ablauf (`verlaengerung_nach_ablauf_nein`):** Wer nach dem Ablaufdatum (und einem allenfalls nächsten
  Werktag nach einem freien Ablauftag) beantragt, verlängert nicht; anders kann es bei Fristen im Frühjahr 2020 sein.
  Ein neuer Antrag auf Ausstellung bleibt möglich (nicht gerechnet).

## Nicht modelliert

* **§ 6 Abs 8 Satz 1:** wer den Antrag stellen darf (Vertretung).
* **Entziehung in der Gültigkeit:** `gueltigAm`, `alsBescheinigung` und die Verlängerung kennen keine Entziehung nach Abs 13.
* **§ 6 Abs 10 bis 12:** Kurse (Mindeststunden in `kursumfangReicht`), Lehrplan, Genehmigung, Aufsicht.
* **§ 7:** Angaben auf der Bescheinigung (Form).

Zuordnung der Stellen:

* @nicht-modelliert p6@LST40018060/abs12: Zuständigkeit und Aufsicht über Kurse, keine Rechtsfolge für die antragstellende Person.
* @nicht-modelliert p6@LST40018060/abs1/satz1: Antrag erstmals ab 1. März 2013, liegt vor dem Geltungsbeginn.
* @nicht-modelliert p6@LST40018060/abs13/satz2: Pflicht zur Rückstellung; die Strafe steht in `StmkPSMG.Strafen`.
* @nicht-modelliert p6@LST40018060/abs13/satz3: RIS-Anmerkung zur Fassung, kein Normtext
* @nicht-modelliert p6@LST40018060/abs3: außer Kraft seit 31. Dezember 2014 (§ 23a Abs 2).
* @nicht-modelliert p6@LST40018060/abs4: außer Kraft seit 31. Dezember 2014 (§ 23a Abs 2).
* @nicht-modelliert p6@LST40018060/abs5: außer Kraft seit 31. Dezember 2014 (§ 23a Abs 2).
* @nicht-modelliert p22@LST40018061/abs1: Übergang bis 25. November 2015 (Verwendung mit altem Sachkundenachweis).
* @nicht-modelliert p22@LST40018061/abs2: Übergang bis 25. November 2013 (Arbeitskräfte unter Verantwortung).
* @nicht-modelliert p22@LST40018061/abs6: Übergang bis 31. Dezember 2014 (Mittel mit alter Kennzeichnung).
* @nicht-modelliert p22@LST40018061/abs7: Übergang bis 25. November 2015 (Haus- und Kleingarten).
* @nicht-modelliert p22@LST40018061/abs4: galt nur für Anträge bis 25. November 2013.
-/

-- Modultabelle: § 6 und § 22 Abs 3, 5 Stmk. PflSchMG 2012 (Ausbildungsbescheinigung: Antrag, Verlässlichkeit, Verlängerung, Entziehung) | `zwei_strafen_schaden`, `verlaengerung_nach_ablauf_nein`

namespace AustrianLawLean.StmkPSMG.Bescheinigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der geltenden Fassung des § 6 (§ 23a Abs 2). -/
def geltungsbeginn : Datum := ⟨2014, 12, 31⟩

/-! ## Verlässlichkeit (§ 6 Abs 7) -/

/-- Liegt ein Ereignis (Verurteilung, Bestrafung) vom Tag `ereignis` am Tag `stichtag` noch „in den letzten fünf Jahren“? Der fünfte
    Jahrestag selbst ist `offen`; ein Ereignis nach dem Stichtag zählt nicht. -/
def inLetztenFuenfJahren (ereignis stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ereignis then .nein
  else if Datum.lt stichtag (ereignis.plusJahre 5) then .ja
  else if stichtag = ereignis.plusJahre 5 then .offen
  else .nein

/-- Die Tage der einschlägigen Verurteilungen und Bestrafungen einer Person. -/
structure Vorgeschichte where
  /-- Tatsache: Tage der Verurteilungen durch ein ordentliches Gericht wegen einer Straftat unter Gebrauch von Pflanzenschutzmitteln,
      Chemikalien, Pestiziden oder sonstigen giftigen Stoffen (§ 6 Abs 7 Z 1). -/
  verurteilungen : List Datum
  /-- Tatsache: Tage der Bestrafungen wegen Übertretungen dieses Gesetzes oder anderer pflanzenschutzmittel- oder
      chemikalienrechtlicher Vorschriften (§ 6 Abs 7 Z 2). -/
  bestrafungen : List Datum

/-- Ein Verurteilungsgrund nach Z 1 liegt vor: mindestens eine Verurteilung in den letzten fünf Jahren. -/
def verurteiltImZeitraum (l : List Datum) (s : Datum) : Wertung :=
  l.foldr (fun d w => oder (inLetztenFuenfJahren d s) w) .nein

/-- Die Zahl der Bestrafungen, die sicher bzw. möglicherweise in den letzten fünf Jahren liegen. -/
def sichereStrafen (l : List Datum) (s : Datum) : Nat := (l.filter (fun d => inLetztenFuenfJahren d s == .ja)).length

/-- Wie `sichereStrafen`, die offenen Grenztage mitgezählt. -/
def moeglicheStrafen (l : List Datum) (s : Datum) : Nat := (l.filter (fun d => inLetztenFuenfJahren d s != .nein)).length

/-- Z 2: „mehr als einmal … bestraft“. -/
def mehrfachBestraft (l : List Datum) (s : Datum) : Wertung :=
  if 2 ≤ sichereStrafen l s then .ja else if 2 ≤ moeglicheStrafen l s then .offen else .nein

/-- **Verlässlichkeit** am Tag `stichtag` (§ 6 Abs 7): keine Verurteilung nach Z 1 und nicht mehr als eine Bestrafung nach Z 2.

@key p6@LST40018060/abs7 -/
def verlaesslich (v : Vorgeschichte) (stichtag : Datum) : Wertung :=
  nicht (oder (verurteiltImZeitraum v.verurteilungen stichtag) (mehrfachBestraft v.bestrafungen stichtag))

/-! ## Kenntnisse und Fertigkeiten (§ 6 Abs 2, § 22 Abs 3 und 5) -/

/-- Die Nachweise des § 6 Abs 2 und die Altnachweise des § 22 Abs 3 und 5. -/
inductive Nachweis where
  /-- Z 1: Ausbildungskurs nach Abs 10. -/
  | ausbildungskurs
  /-- Z 2 bis 4: Fachschule, Lehranstalt, Studium oder sonstige Ausbildung; die Landesregierung bestätigt die Inhalte. -/
  | schulischeAusbildung
  /-- Z 5: gleichartige Ausbildung anderswo; die Gleichartigkeit bestätigt die Landesregierung. -/
  | auswaertigeAusbildung
  /-- Z 6: Gewerbeberechtigung für die Schädlingsbekämpfung. -/
  | gewerbeSchaedlingsbekaempfung
  /-- Z 7: gültige Ausbildungsbescheinigung für Verkaufsberater nach § 3 der Pflanzenschutzmittelverordnung 2011. -/
  | verkaufsberater
  /-- § 22 Abs 3: Sachkundenachweis nach § 3 Abs 2 Z 1 des Gesetzes LGBl. Nr. 78/2007. -/
  | sachkunde2007
  /-- § 22 Abs 5: Sachkundenachweis nach § 3 Abs 3 Z 2 in Verbindung mit § 20 Abs 1 letzter Satz des Gesetzes von 2007. -/
  | sachkunde2007Eingeschraenkt
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Nachweis. -/
structure Nachweislage where
  art : Nachweis
  /-- Tatsache: Die Landesregierung hat die Inhalte (Z 2 bis 4) bzw. die Gleichartigkeit (Z 5) bestätigt. Sonst ohne Bedeutung. -/
  bestaetigt : Bool
  /-- Tatsache: Teilnahme am Ergänzungskurs (mindestens fünf Stunden) nach § 22 Abs 5. Nur bei `sachkunde2007Eingeschraenkt`. -/
  ergaenzungskurs : Bool
  /-- Tatsache: die Gewerbeberechtigung bzw. die Verkaufsberaterbescheinigung ist gültig (Z 6, Z 7). Sonst ohne Bedeutung. -/
  gueltig : Bool

/-- Ob der Nachweis die Voraussetzung des § 6 Abs 1 Z 1 erfüllt.

@key p6@LST40018060/abs2
@key p22@LST40018061/abs3
@key p22@LST40018061/abs5 -/
def Nachweislage.erfuellt (n : Nachweislage) : Bool :=
  match n.art with
  | .ausbildungskurs => true
  | .schulischeAusbildung => n.bestaetigt
  | .auswaertigeAusbildung => n.bestaetigt
  | .gewerbeSchaedlingsbekaempfung => n.gueltig
  | .verkaufsberater => n.gueltig
  | .sachkunde2007 => true
  | .sachkunde2007Eingeschraenkt => n.ergaenzungskurs

/-- Die Mindeststunden der Kurse (§ 6 Abs 10 und 11, § 22 Abs 5). -/
inductive Kurs where
  | ausbildung
  | fortbildung
  | ergaenzung
  deriving DecidableEq, Repr

/-- Die Mindestzahl der Stunden: Ausbildungskurs 20, Fortbildungs- und Ergänzungskurs 5. -/
def Kurs.mindeststunden : Kurs → Nat
  | .ausbildung => 20
  | .fortbildung => 5
  | .ergaenzung => 5

/-- Ob ein Kurs den Mindestumfang hat (§ 6 Abs 10 und 11, § 22 Abs 5: „mindestens“). Ein Erstantrag prüft das nicht: Der Nachweis
    `ausbildungskurs` setzt einen Kurs mit 20 Stunden voraus.

@key p6@LST40018060/abs10
@key p6@LST40018060/abs11 -/
def kursumfangReicht (k : Kurs) (stunden : Nat) : Bool := decide (k.mindeststunden ≤ stunden)

/-! ## Erstmalige Ausstellung (§ 6 Abs 1 und 8) -/

/-- „Liegt die Ausbildung mehr als drei Jahre zurück“: Der Antragstag liegt nach dem dritten Jahrestag des Abschlusses. -/
def fortbildungNoetig (ausbildungsende antrag : Datum) : Bool := Datum.lt (ausbildungsende.plusJahre 3) antrag

/-- „nicht mehr als drei Jahre vor der Antragstellung abgeschlossen“. Fällt der dritte Jahrestag auf einen freien Tag, ist der
    Antrag bis zum nächsten Werktag `offen`. -/
def fortbildungZeitnah (abschluss antrag : Datum) : Wertung :=
  if Datum.lt antrag abschluss then .nein
  else GrundverkehrFrist.antragsfrist abschluss (abschluss.plusJahre 3) antrag

/-- Ein Erstantrag. -/
structure Erstantrag where
  antragstag : Datum
  /-- Tatsache: Tag, an dem die Ausbildung abgeschlossen wurde. -/
  ausbildungsende : Datum
  nachweis : Nachweislage
  /-- Tatsache: Abschlusstag des Fortbildungskurses, `none` ohne Kurs. -/
  fortbildung : Option Datum
  /-- Tatsache: schriftliche Erklärung, dass kein Umstand nach Abs 7 vorliegt, angeschlossen. -/
  erklaerung : Bool
  vorgeschichte : Vorgeschichte
  /-- Tatsache: Gebühren und Verwaltungsabgaben entrichtet (Abs 8 letzter Satz). -/
  gebuehren : Bool

/-- Die Fortbildung des Antrags: nicht nötig `ja`; nötig und kein Kurs `nein`. -/
def Erstantrag.fortbildungErfuellt (a : Erstantrag) : Wertung :=
  if fortbildungNoetig a.ausbildungsende a.antragstag then
    match a.fortbildung with
    | none => .nein
    | some f => fortbildungZeitnah f a.antragstag
  else .ja

/-- **Ob dem Erstantrag Folge zu geben ist** (§ 6 Abs 1 Z 1 und 2, Abs 8). Vor dem 31. 12. 2014 und bei einem Ausbildungsende nach dem
    Antragstag `offen`. Das Ergebnis `ja` heißt:
    die Bescheinigung ist auszustellen (ausgestellt wird sie erst nach Entrichtung der Gebühren, `ausstellung`).

@key p6@LST40018060/abs1/satz2
@key p6@LST40018060/abs1/z1
@key p6@LST40018060/abs1/z2
@key p6@LST40018060/abs8 -/
def Erstantrag.stattgeben (a : Erstantrag) : Wertung :=
  if Datum.lt a.antragstag geltungsbeginn then .offen
  else if Datum.lt a.antragstag a.ausbildungsende then .offen
  else
    und (ofBool a.nachweis.erfuellt)
      (und a.fortbildungErfuellt
        (und (ofBool a.erklaerung) (verlaesslich a.vorgeschichte a.antragstag)))

/-- Die Ausstellung: dem Antrag ist stattzugeben und die Gebühren sind entrichtet (Abs 8 letzter Satz). -/
def Erstantrag.ausstellung (a : Erstantrag) : Wertung := und a.stattgeben (ofBool a.gebuehren)

/-- Das reguläre Ablaufdatum: sechs Jahre nach der Ausstellung (§ 6 Abs 8, „auf die Dauer von sechs Jahren“). -/
def regulaererAblauf (ausstellung : Datum) : Datum := ausstellung.plusJahre 6

/-! ## Gültigkeit und Verlängerung (§ 6 Abs 6 und 9) -/

/-- Ob eine Bescheinigung mit Ablaufdatum `ablauf` am Tag `t` gültig ist. Der Ablauftag selbst ist `offen`. -/
def gueltigAm (ablauf t : Datum) : Wertung :=
  if Datum.lt t ablauf then .ja else if t = ablauf then .offen else .nein

/-- Die Herkunft einer Bescheinigung (§ 6 Abs 6). -/
inductive Herkunft where
  /-- Die Bescheinigung nach § 6 Abs 1 dieses Gesetzes. -/
  | steiermark
  /-- Eines anderen Bundeslandes oder EWR-Vertragsstaates nach Art 5 der Richtlinie 2009/128/EG. -/
  | anderesLandOderEwr
  /-- Nach § 3 der Pflanzenschutzmittelverordnung 2011 des Bundes. -/
  | bund
  /-- Eines Drittstaates: nach Abs 6 nicht gleichwertig (Abs 2 Z 5 führt nur zu einer eigenen Ausstellung). -/
  | drittstaat
  deriving DecidableEq, Repr

/-- Ob eine Bescheinigung dieser Herkunft, die am Tag `t` gültig ist, als Ausbildungsbescheinigung im Sinne des Gesetzes zählt
    (für § 3 Abs 2). Die eigene Bescheinigung und die des § 6 Abs 6 zählen, solange sie gültig sind.

@key p6@LST40018060/abs6 -/
def alsBescheinigung (h : Herkunft) (ablauf t : Datum) : Wertung :=
  match h with
  | .drittstaat => .nein
  | _ => gueltigAm ablauf t

/-- Ein Antrag auf Verlängerung. -/
structure Verlaengerung where
  antragstag : Datum
  /-- Tatsache: Tag, ab dem die zu verlängernde Bescheinigung gilt (Ausstellung bzw. letzte Verlängerung). -/
  gueltigAb : Datum
  /-- Tatsache: ihr Ablaufdatum (§ 7 Abs 1 Z 6). -/
  ablauf : Datum
  /-- Tatsache: Abschlusstag des nachgewiesenen Fortbildungskurses, `none` ohne Nachweis. -/
  fortbildung : Option Datum
  erklaerung : Bool
  vorgeschichte : Vorgeschichte
  gebuehren : Bool

/-- Der erste Tag des Antragsfensters: zwei Jahre vor dem Ablaufdatum. Fehlt dieser Tag (29. Februar), gilt der 28. Februar. -/
def Verlaengerung.fensterBeginn (v : Verlaengerung) : Datum :=
  ⟨v.ablauf.jahr - 2, v.ablauf.monat, if v.ablauf.monat = 2 ∧ v.ablauf.tag = 29 then 28 else v.ablauf.tag⟩

/-- „vor Ablauf der Gültigkeit“ und „frühestens zwei Jahre vor Ablauf“: innerhalb des Fensters `ja`, außerhalb `nein`. Am Ablauftag,
    an einem unmittelbar folgenden Werktag nach einem freien Ablauftag und am zweiten Jahrestag davor `offen`. -/
def Verlaengerung.fenster (v : Verlaengerung) : Wertung :=
  und
    (if Datum.lt v.antragstag v.ablauf then .ja
     else GrundverkehrFrist.offenBis
       (if Fristende.rechtzeitigMitOderOhneVerschiebung v.ablauf v.antragstag = .nein then .nein else .offen)
       (GrundverkehrFrist.beruehrt2020 v.fensterBeginn v.ablauf)
       (GrundverkehrFrist.endeAvgOderArt5 (GrundverkehrFrist.verlaengertAntrag v.fensterBeginn v.ablauf)) v.antragstag)
    (if Datum.lt v.antragstag v.fensterBeginn then .nein else if v.antragstag = v.fensterBeginn then .offen else .ja)

/-- Der Fortbildungskurs liegt innerhalb der Gültigkeit der zu verlängernden Bescheinigung. Am Ablauftag selbst `offen` (wie
    `gueltigAm`). -/
def Verlaengerung.fortbildungErfuellt (v : Verlaengerung) : Wertung :=
  match v.fortbildung with
  | none => .nein
  | some f => und (ofBool (Datum.le v.gueltigAb f)) (gueltigAm v.ablauf f)

/-- **Ob sich die Bescheinigung verlängert** (§ 6 Abs 9). Vor dem 31. 12. 2014 `offen`. Die Antwort gilt für den angegebenen Stand:
    `nein` wegen fehlender Erklärung oder Gebühr heißt ‚noch nicht‘; ein Verbesserungsauftrag (§ 13 Abs 3 AVG) ist nicht gerechnet.

@key p6@LST40018060/abs9 -/
def Verlaengerung.ergebnis (v : Verlaengerung) : Wertung :=
  if Datum.lt v.antragstag geltungsbeginn then .offen
  else
    und v.fenster
      (und v.fortbildungErfuellt
        (und (ofBool v.erklaerung) (und (verlaesslich v.vorgeschichte v.antragstag) (ofBool v.gebuehren))))

/-- Das neue Ablaufdatum, wenn die Verlängerung feststeht: das bisherige plus sechs Jahre, sonst `none`. -/
def Verlaengerung.neuerAblauf (v : Verlaengerung) : Option Datum :=
  if v.ergebnis = .ja then some (v.ablauf.plusJahre 6) else none

/-! ## Entziehung (§ 6 Abs 13) -/

/-- **Ob die Behörde die Bescheinigung zu entziehen hat** (§ 6 Abs 13): wenn die Verlässlichkeit nicht mehr gegeben ist oder die
    mangelnde Eignung amtsärztlich festgestellt wurde. `verlaessl` kommt aus `verlaesslich`.

@key p6@LST40018060/abs13/satz1 -/
def entziehung (verlaessl : Wertung) (eignungAmtsaerztlichVerneint : Bool) : Wertung :=
  oder (nicht verlaessl) (ofBool eignungAmtsaerztlichVerneint)

/-! ## Sätze -/

/-- Eine einzige Bestrafung nach Z 2, egal wann, schadet der Verlässlichkeit nie (bei keiner Verurteilung). -/
theorem eine_strafe_schadet_nicht (d s : Datum) : verlaesslich ⟨[], [d]⟩ s = .ja := by
  have h1 : sichereStrafen [d] s ≤ 1 := by
    unfold sichereStrafen; exact Nat.le_trans (List.length_filter_le _ _) (Nat.le_refl 1)
  have h2 : moeglicheStrafen [d] s ≤ 1 := by
    unfold moeglicheStrafen; exact Nat.le_trans (List.length_filter_le _ _) (Nat.le_refl 1)
  have h3 : mehrfachBestraft [d] s = .nein := by
    unfold mehrfachBestraft
    rw [ite_eq_right (by omega), ite_eq_right (by omega)]
  simp [verlaesslich, verurteiltImZeitraum, h3, oder, nicht]

/-- Zwei Bestrafungen, die beide sicher in den letzten fünf Jahren liegen, nehmen die Verlässlichkeit. -/
theorem zwei_strafen_schaden (a b s : Datum) (ha : inLetztenFuenfJahren a s = .ja) (hb : inLetztenFuenfJahren b s = .ja) :
    verlaesslich ⟨[], [a, b]⟩ s = .nein := by
  have h : sichereStrafen [a, b] s = 2 := by simp [sichereStrafen, ha, hb]
  have h3 : mehrfachBestraft [a, b] s = .ja := by unfold mehrfachBestraft; rw [ite_eq_left (by omega)]
  simp [verlaesslich, verurteiltImZeitraum, h3, oder, nicht]

/-- Eine Verurteilung nach Z 1, die sicher in den letzten fünf Jahren liegt, genügt allein. -/
theorem eine_verurteilung_schadet (d s : Datum) (bestr : List Datum) (h : inLetztenFuenfJahren d s = .ja) :
    verlaesslich ⟨[d], bestr⟩ s = .nein := by
  simp [verlaesslich, verurteiltImZeitraum, h, oder, nicht]

/-- Ohne Fortbildungskurs verlängert sich nichts (ab dem 31. 12. 2014). -/
theorem verlaengerung_ohne_fortbildung_nein (v : Verlaengerung) (h : v.fortbildung = none)
    (hg : Datum.lt v.antragstag geltungsbeginn = false) : v.ergebnis = .nein := by
  unfold Verlaengerung.ergebnis Verlaengerung.fortbildungErfuellt
  rw [hg, h]
  cases v.fenster <;> rfl

/-- Nach dem Ablaufdatum (und einem allenfalls nächsten Werktag) beantragt verlängert sich nichts (ab dem 31. 12. 2014). -/
theorem verlaengerung_nach_ablauf_nein (v : Verlaengerung) (h : Datum.lt v.antragstag v.ablauf = false)
    (hn : Fristende.rechtzeitigMitOderOhneVerschiebung v.ablauf v.antragstag = .nein)
    (hc : GrundverkehrFrist.beruehrt2020 v.fensterBeginn v.ablauf = false)
    (hg : Datum.lt v.antragstag geltungsbeginn = false) : v.ergebnis = .nein := by
  have hf : v.fenster = .nein := by
    unfold Verlaengerung.fenster
    rw [h, hn, hc]
    rfl
  unfold Verlaengerung.ergebnis
  rw [hg, hf]
  rfl

/-- Ein entzogenes Vertrauen: Ist die Person nicht verlässlich, ist die Bescheinigung zu entziehen, gleich wie die Eignung ist. -/
theorem entziehung_unverlaesslich (e : Bool) : entziehung .nein e = .ja := by cases e <;> rfl

/-! ## Beispiele -/

/-- Zwei Strafen 2023 und 2025, beurteilt am 30. 12. 2026: nicht verlässlich. -/
example : verlaesslich ⟨[], [⟨2023, 5, 2⟩, ⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .nein := by decide

/-- Dieselben zwei Strafen am fünften Jahrestag der ersten: offen. -/
example : verlaesslich ⟨[], [⟨2021, 12, 30⟩, ⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .offen := by decide

/-- Einen Tag später liegt die erste Strafe nicht mehr in den fünf Jahren: verlässlich. -/
example : verlaesslich ⟨[], [⟨2021, 12, 30⟩, ⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 31⟩ = .ja := by decide

/-- Eine Verurteilung am Vortag des fünften Jahrestags zählt. -/
example : verlaesslich ⟨[⟨2021, 12, 31⟩], []⟩ ⟨2026, 12, 30⟩ = .nein := by decide

/-- Musterfall eines Erstantrags: Kurs, Ausbildung 2025 abgeschlossen, keine Strafen. -/
def musterErstantrag : Erstantrag :=
  ⟨⟨2026, 12, 30⟩, ⟨2025, 3, 1⟩, ⟨.ausbildungskurs, false, false, false⟩, none, true, ⟨[], []⟩, true⟩

example : musterErstantrag.ausstellung = .ja := by decide

/-- Ohne Gebühren ist dem Antrag stattzugeben, aber noch nicht ausgestellt. -/
example : ({ musterErstantrag with gebuehren := false } : Erstantrag).stattgeben = .ja ∧
    ({ musterErstantrag with gebuehren := false } : Erstantrag).ausstellung = .nein := by decide

/-- Die Ausbildung liegt am 30. 12. 2026 genau drei Jahre zurück: noch kein Fortbildungskurs nötig. -/
example : ({ musterErstantrag with ausbildungsende := ⟨2023, 12, 30⟩ } : Erstantrag).stattgeben = .ja := by decide

/-- Einen Tag älter: ohne Fortbildungskurs abzuweisen. -/
example : ({ musterErstantrag with ausbildungsende := ⟨2023, 12, 29⟩ } : Erstantrag).stattgeben = .nein := by decide

/-- Mit Kurs vom 30. 12. 2023 (genau drei Jahre vor dem Antrag) stattzugeben. -/
example : ({ musterErstantrag with ausbildungsende := ⟨2020, 1, 1⟩, fortbildung := some ⟨2023, 12, 30⟩ } : Erstantrag).stattgeben
    = .ja := by decide

/-- Ein Kurs vom Vortag davor ist zu alt (der dritte Jahrestag ist ein Dienstag). -/
example : ({ musterErstantrag with ausbildungsende := ⟨2020, 1, 1⟩, fortbildung := some ⟨2023, 12, 29⟩ } : Erstantrag).stattgeben
    = .nein := by decide

/-- Sachkundenachweis 2007 (eingeschränkt) ohne Ergänzungskurs genügt nicht. -/
example : (⟨.sachkunde2007Eingeschraenkt, false, false, false⟩ : Nachweislage).erfuellt = false ∧
    (⟨.sachkunde2007Eingeschraenkt, false, true, false⟩ : Nachweislage).erfuellt = true ∧
    (⟨.sachkunde2007, false, false, false⟩ : Nachweislage).erfuellt = true ∧
    (⟨.schulischeAusbildung, false, false, false⟩ : Nachweislage).erfuellt = false ∧
    (⟨.auswaertigeAusbildung, true, false, false⟩ : Nachweislage).erfuellt = true ∧
    (⟨.verkaufsberater, false, false, false⟩ : Nachweislage).erfuellt = false ∧
    (⟨.gewerbeSchaedlingsbekaempfung, false, false, true⟩ : Nachweislage).erfuellt = true := by decide

/-- Kursumfang: 20 und 5 Stunden sind Untergrenzen. -/
example : kursumfangReicht .ausbildung 19 = false ∧ kursumfangReicht .ausbildung 20 = true ∧
    kursumfangReicht .fortbildung 4 = false ∧ kursumfangReicht .fortbildung 5 = true ∧
    kursumfangReicht .ergaenzung 5 = true := by decide

/-- Musterfall einer Verlängerung: Ablauf 15. 6. 2027, Antrag am 30. 12. 2026. -/
def musterVerlaengerung : Verlaengerung :=
  ⟨⟨2026, 12, 30⟩, ⟨2021, 6, 15⟩, ⟨2027, 6, 15⟩, some ⟨2025, 2, 1⟩, true, ⟨[], []⟩, true⟩

example : musterVerlaengerung.ergebnis = .ja ∧ musterVerlaengerung.neuerAblauf = some ⟨2033, 6, 15⟩ := by decide

/-- Das Fenster: am 15. 6. 2025 (genau zwei Jahre vor Ablauf) offen, am 14. 6. 2025 zu früh, am Ablauftag offen, danach zu spät. -/
example : ({ musterVerlaengerung with antragstag := ⟨2025, 6, 15⟩ } : Verlaengerung).fenster = .offen ∧
    ({ musterVerlaengerung with antragstag := ⟨2025, 6, 14⟩ } : Verlaengerung).fenster = .nein ∧
    ({ musterVerlaengerung with antragstag := ⟨2025, 6, 16⟩ } : Verlaengerung).fenster = .ja ∧
    ({ musterVerlaengerung with antragstag := ⟨2027, 6, 14⟩ } : Verlaengerung).fenster = .ja ∧
    ({ musterVerlaengerung with antragstag := ⟨2027, 6, 15⟩ } : Verlaengerung).fenster = .offen ∧
    ({ musterVerlaengerung with antragstag := ⟨2027, 6, 16⟩ } : Verlaengerung).fenster = .nein := by decide

/-- Ein Fortbildungskurs vor dem Beginn der Gültigkeit zählt nicht. -/
example : ({ musterVerlaengerung with fortbildung := some ⟨2021, 6, 14⟩ } : Verlaengerung).ergebnis = .nein ∧
    ({ musterVerlaengerung with fortbildung := some ⟨2021, 6, 15⟩ } : Verlaengerung).ergebnis = .ja := by decide

/-- Eine Bescheinigung eines Drittstaates ist nicht gleichwertig; eine EWR-Bescheinigung ist es, solange sie gilt. -/
example : alsBescheinigung .drittstaat ⟨2030, 1, 1⟩ ⟨2026, 12, 30⟩ = .nein ∧
    alsBescheinigung .anderesLandOderEwr ⟨2030, 1, 1⟩ ⟨2026, 12, 30⟩ = .ja ∧
    alsBescheinigung .bund ⟨2026, 12, 30⟩ ⟨2026, 12, 30⟩ = .offen ∧
    alsBescheinigung .steiermark ⟨2026, 12, 29⟩ ⟨2026, 12, 30⟩ = .nein := by decide

/-- Die Bescheinigung ist sechs Jahre gültig: ausgestellt am 30. 12. 2026, Ablauf 30. 12. 2032. -/
example : regulaererAblauf ⟨2026, 12, 30⟩ = ⟨2032, 12, 30⟩ := by decide

/-- Der Ablauftag 16. 1. 2027 ist ein Samstag: Antrag am Montag danach `offen`, am Dienstag `nein`. -/
example : ({ musterVerlaengerung with ablauf := ⟨2027, 1, 16⟩, antragstag := ⟨2027, 1, 18⟩ } : Verlaengerung).fenster = .offen ∧
    ({ musterVerlaengerung with ablauf := ⟨2027, 1, 16⟩, antragstag := ⟨2027, 1, 19⟩ } : Verlaengerung).fenster = .nein := by
  decide +kernel

/-- Ablauf am 15. April 2020: ein Antrag Ende Mai 2020 ist wegen der Fristenunterbrechung `offen`. -/
example : ({ musterVerlaengerung with gueltigAb := ⟨2014, 4, 15⟩, ablauf := ⟨2020, 4, 15⟩, antragstag := ⟨2020, 5, 20⟩ }
    : Verlaengerung).fenster = .offen := by decide +kernel

/-- Die Sätze zur Verlässlichkeit an Daten, Antrag am 30. 12. 2026. -/
example : verlaesslich ⟨[], [⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .ja := eine_strafe_schadet_nicht ⟨2025, 6, 1⟩ ⟨2026, 12, 30⟩

example : verlaesslich ⟨[], [⟨2023, 5, 2⟩, ⟨2025, 6, 1⟩]⟩ ⟨2026, 12, 30⟩ = .nein :=
  zwei_strafen_schaden _ _ _ (by decide) (by decide)

example : verlaesslich ⟨[⟨2024, 1, 10⟩], []⟩ ⟨2026, 12, 30⟩ = .nein :=
  eine_verurteilung_schadet ⟨2024, 1, 10⟩ ⟨2026, 12, 30⟩ [] (by decide)

/-- Verlängerung ohne Fortbildungskurs, und ein Antrag einen Monat nach Ablauf am 15. 6. 2026. -/
example : ({ musterVerlaengerung with fortbildung := none } : Verlaengerung).ergebnis = .nein :=
  verlaengerung_ohne_fortbildung_nein _ rfl (by decide +kernel)

example : ({ musterVerlaengerung with ablauf := ⟨2026, 6, 15⟩, antragstag := ⟨2026, 7, 15⟩ } : Verlaengerung).ergebnis = .nein :=
  verlaengerung_nach_ablauf_nein _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

example : entziehung .nein true = .ja := entziehung_unverlaesslich true

/-- Ablauf am 29. 2. 2028: am 28. 2. 2026 (zweiter Jahrestag) offen, am Tag davor nein. -/
example : ({ musterVerlaengerung with ablauf := ⟨2028, 2, 29⟩, antragstag := ⟨2026, 2, 28⟩ } : Verlaengerung).fenster = .offen ∧
    ({ musterVerlaengerung with ablauf := ⟨2028, 2, 29⟩, antragstag := ⟨2026, 2, 27⟩ } : Verlaengerung).fenster = .nein := by
  decide +kernel

end AustrianLawLean.StmkPSMG.Bescheinigung
