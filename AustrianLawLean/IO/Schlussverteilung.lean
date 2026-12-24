import AustrianLawLean.IO.Verteilung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Pfandgläubiger bei der Verteilung, Schlussverteilung, Nachtragsverteilung (§§ 132, 136, 137, 138 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 132 (`NOR40236971`), § 136 (`NOR40236975`), § 137 (`NOR40236976`), § 138 (`NOR40236977`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Verteilungsentwurf und Erinnerungen (§§ 128 bis 131, 133 bis 135) in `IO.Verteilung`, Sondermasse (§ 48) in `IO.AussonderungSondermasse`, Freigabe (§ 119 Abs 5) in `IO.Pfandverwertung`, Schlussrechnung (§§ 121, 122) in `IO.Rechnungslegung`, Aufhebung (§§ 123 bis 123b, 139) in `IO.Verfahrensaufhebung`.

* **§ 132 Abs 1 und 2:** Ist das Pfand noch nicht verwertet, zählt der Pfandgläubiger „mit dem ganzen Betrage“ seiner Forderung. Hat er danach zu viel, geht der „Mehrbetrag unmittelbar aus der Sondermasse an die allgemeine Masse“ zurück.
* **§ 132 Abs 4 und 5:** Wer etwa Buchforderungen zur Sicherung erworben hat, zählt nur mit dem „mutmaßlichen Ausfalle“. War das zu wenig, bekommt er den Unterschied ersetzt.
* **§ 132 Abs 6:** Zinsen und Kosten nach der Eröffnung erhöhen den Ausfall nicht.
* **§ 136:** Schlussverteilung, wenn die Masse „vollständig verwertet und über sämtliche bestrittenen Forderungen endgültig entschieden“ ist, die Ansprüche des Verwalters feststehen und die Schlussrechnung genehmigt ist.
* **§ 137:** Auf den Rückfall von Sicherstellungen wird nicht gewartet. Für ganz unwahrscheinliche Bedingungen wird nichts erlegt. Der Ausfall ist jetzt nachzuweisen.
* **§ 138:** Wird später Geld frei oder taucht Vermögen auf, das zur Masse gehört, wird es nachträglich verteilt. Bei kleinen Beträgen kann das Gericht darauf verzichten. „Insolvenzgläubiger, die weniger als 10 Euro erhalten würden, sind nicht zu berücksichtigen.“

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 132 1/3, § 136 0/5, § 137 0/1, § 138 3/12; VwGH und VfGH zur IO: je 0. Alle diese Rechtssätze sind gelesen; dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 5 Ob 172/72, 8 Ob 21/90, 3 Ob 94/95, 8 Ob 288/98f, 8 Ob 232/00a, 8 Ob 240/02f, 8 Ob 80/06g, 8 Ob 132/12p, 8 Ob 65/16s, 8 Ob 84/18p, 8 Ob 93/18m, 8 Ob 104/18d, 8 Ob 146/19g, 8 Ob 112/25s, 8 Ob 131/25k, 8 Ob 48/26f, 17 Ob 2/26g, OLG Innsbruck 1 R 134/25b, LG für ZRS Wien 46 R 216/14a.

* **OGH 8 Ob 21/90, RS0064168** (zur KO, 1990): Seit der Eröffnung laufende Zinsen dürfen im Ausfall »nicht enthalten sein«; das steht heute in § 132 Abs 6.
* **OGH 17 Ob 2/26g, RS0143816** (2026): § 132 Abs 3 (Gesellschaft und haftender Gesellschafter beide insolvent) »bezieht sich nur auf Abschlagsverteilungen«.
* **OGH 5 Ob 172/72** (zur KO, 1972): Bestrittene Forderungen, die mangels Klage nicht zu berücksichtigen sind, halten die Schlussverteilung nicht auf. **8 Ob 84/18p, RS0112866** (zuletzt 2018): Läuft die Klagefrist noch, kann sofort verteilt werden; der Anteil wird sichergestellt und nach Ablauf der Frist nach § 138 verteilt. Beide betreffen verspätet angemeldete Forderungen; wird rechtzeitig geklagt, ist auch dann nur sicherzustellen (siehe Spannungen).
* **OGH 8 Ob 288/98f** (zur KO, 1998): Voraussetzung ist auch, dass alle fälligen Masseforderungen bezahlt sind und für die anderen das Geld da ist.
* **OGH 8 Ob 232/00a, RS0114344** (zuletzt 2020): Eine Nachtragsverteilung gibt es auch nach einem Zahlungsplan. **8 Ob 65/16s, RS0131368** (zuletzt 2018): auch wenn es vorher keine Schlussverteilung gab, weil man kein Vermögen kannte.
* **LG für ZRS Wien 46 R 216/14a, RWZ0000194** (zur KO, 2014): Dasselbe gilt nach der Restschuldbefreiung im Abschöpfungsverfahren.
* **OGH 8 Ob 240/02f** (zur KO, 2003): Ein »reiner Quotenzwangsausgleich« (heute Sanierungsplan) kann »niemals zu einer Nachtragsverteilung führen«. Den Antrag können auch der frühere Verwalter und ein Gläubiger stellen; das Gericht kann nach 8 Ob 232/00a auch ohne Antrag vorgehen.
* **OGH 8 Ob 132/12p** (2013): Das Gericht darf ein Verfahren nicht nach § 123a aufheben und zugleich eine bekannte, einbringliche Forderung weiter verwerten lassen; für die Nachtragsverteilung fehlte dann auch der Schlussverteilungsentwurf. Zu Vermögen, das erst nach einer solchen Aufhebung auftaucht, sagt die Entscheidung nichts.
* **OGH 8 Ob 146/19g** (2020): Erfasst ist, was der Schuldner bis zur Annahme des Zahlungsplans erworben hat, auch wenn es erst später Geld bringt. Nur eine rechtskräftige Freigabe nach § 119 Abs 5 nimmt es aus.
* **OGH RS0065354** (zuletzt 2026): Bis das Gericht die Nachtragsverteilung anordnet, kann der Schuldner frei verfügen.
* **OGH 8 Ob 48/26f** (2026, Rz 11): Eine »„fortwirkende“ Exekutionssperre gibt es nämlich nicht«.
* **OGH 8 Ob 80/06g, RS0121180, RS0114343** (zur KO, zuletzt 2006 und 2007): Der frühere Verwalter kommt wieder ins Amt; der Beschluss ist öffentlich bekannt zu machen. **RS0114699** (zur KO, 2001): Das Gericht kann einen Kostenvorschuss verlangen.
* **OGH 8 Ob 112/25s** (2025): Sind noch Masseforderungen offen, gehen sie vor; für die Insolvenzgläubiger bleibt nur der Rest.
* **OLG Innsbruck 1 R 134/25b** (2025): Der Schuldner muss sich äußern können, eine mündliche Verhandlung ist nicht nötig.
* **OGH 8 Ob 131/25k** (2025, in derselben Sache; das Rechtsmittel war unzulässig): Im Beschluss über die Nachtragsverteilung sind die »erfassten Vermögensbestandteile genau zu bezeichnen«. Ob etwas dazugehört, ist für jeden Vermögenswert gesondert zu beurteilen.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 132 Abs 6: Durch Zinsen und Kosten kann ‚kein Ausfall entstehen‘, wenn der Pfandgläubiger bei der Eröffnung voll besichert ist. ErläutRV 734 BlgNR XX. GP zu § 138 Abs 4: Bei sehr kleinen Beträgen steht der Aufwand ‚in keinem Verhältnis zu der erhaltenen Zahlung‘.

## Befunde

* **Ein Pfand kann vorübergehend zu viel bringen** (`io_ausfall_ausgleich`): Bei der ersten Verteilung zählt die ganze Forderung, später wird abgerechnet.
* **Verschwiegenes Vermögen ist auch Jahre später nicht sicher** (`io_nachtragsverteilung`): Eine Höchstfrist nennt § 138 nicht (OGH 8 Ob 93/18m).
* **Unter 10 Euro gibt es nichts** (`io_kleinbetraege`); das Geld bekommen die anderen.

## Auslegung

* **Ausfall:** Forderung mit Zinsen bis zur Eröffnung minus Erlös, soweit er auf diese Forderung angerechnet wird. Was das Pfand an späteren Zinsen und Kosten deckt, gehört nicht in den eingegebenen Erlös.
* **Klage vor Gericht anhängig** (§ 136 Abs 1): Bei einer verspätet angemeldeten Forderung hält sie nach RS0112866 nicht auf, der Anteil wird sichergestellt. Für rechtzeitig angemeldete Forderungen ist das Ergebnis offen (siehe Spannungen).
* **10 Euro** (§ 138 Abs 4): Das Modell scheidet einmal aus und verteilt dann neu. Die Bestimmung steht bei der Nachtragsverteilung und wird nur dort angewendet. Bekäme niemand 10 Euro, gibt es keine Verteilung; dann liegt der Verzicht nach Abs 3 nahe.
* **Höchstens die Forderung** (§ 138): Mehr als seine offene Forderung bekommt niemand. Wem ein Rest zusteht, sagt § 138 nicht; das Modell weist ihn nur aus.
* **Aufhebung ohne Verteilung** (§§ 123a, 123b): Ob eine Nachtragsverteilung möglich ist, gibt das Modell als offen aus. § 138 Abs 2 spricht allgemein von der „Aufhebung des Insolvenzverfahrens“, Abs 1 verlangt aber einen Schlussverteilungsentwurf, und den gibt es dann nicht. Eine Entscheidung zu später entdecktem Vermögen ist nicht gefunden.

## Spannungen

### Die Schlussverteilung wartet nicht auf das Ende eines Prozesses über eine verspätet angemeldete Forderung
**Art:** Höchstgericht

**Wortlaut:** § 136 Abs 1 (`NOR40236975`): „Ist die Masse vollständig verwertet und über sämtliche bestrittenen Forderungen endgültig entschieden, so ist nach Feststellung der Ansprüche des Insolvenzverwalters und Genehmigung der Schlußrechnung die Schlußverteilung vorzunehmen.“

**Rechtsprechung:** OGH RS0112866 (zuletzt 8 Ob 84/18p, 2018), zu verspätet angemeldeten Forderungen: »muss abgewartet werden, ob der Konkursgläubiger die Klage innerhalb der Frist einbringt. Ist dies der Fall, ist die Forderung in der Schlussverteilung gemäß § 131 Abs 1 KO sicherzustellen.«

**Modell:** Bei verspäteter Anmeldung folgt `haeltAuf` dem Rechtssatz, bei rechtzeitiger ist das Ergebnis offen (`io_schlussverteilung`).

## Zeitlicher Bereich

* § 132 Abs 6 (`ausfallCent`) steht seit 1. Juli 2010 im Gesetz (davor `NOR40070487`), entspricht aber der Rechtsprechung davor. § 138 Abs 4 (`nachtraeglichVerteilen`) kam mit der Fassung vom 1. Oktober 1997 (`NOR12039515`, damals 100 Schilling), die 10 Euro mit jener vom 1. Jänner 2002 (`NOR40021810`). Im Übrigen gilt die IO für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`). Die Funktionen kennen diese Stichtage nicht.

## Nicht modelliert

* Zinsen aus dem Pfand nach der Eröffnung (§ 48 Abs 1), der Treuhänder im Abschöpfungsverfahren, die Rückforderung zu viel bezahlter Quoten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 132, 136 bis 138 IO (Pfand- und Ausfallsgläubiger, Voraussetzungen der Schlussverteilung, unwahrscheinliche Bedingungen, Nachtragsverteilung, Beträge unter 10 Euro), OGH 17 Ob 2/26g, 8 Ob 65/16s, 8 Ob 146/19g, 8 Ob 48/26f | `io_teilnahmebetrag`, `io_ausfall_ausgleich`, `io_schlussverteilung`, `io_schlussverteilung_bedingung`, `io_ausfall_nachweis`, `io_nachtragsverteilung`, `io_nachtrag_vermoegen`, `io_kleinbetraege`

namespace AustrianLawLean.IO.Schlussverteilung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Verteilung (Sonderfall erlegen)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Pfand- und Ausfallsgläubiger (§ 132) -/

/-- § 132 Abs 6: Ausfall in Cent. `zurEroeffnung`: Forderung mit Zinsen und Kosten bis zur Eröffnung; spätere bleiben weg. `erloes`: was die Sicherheit darauf bringt.
    * @key p132/abs6 -/
def ausfallCent (zurEroeffnung erloes : Nat) : Nat := zurEroeffnung - erloes

/-- Ein Insolvenzgläubiger mit einer Sicherheit. -/
inductive Gesichert where
  /-- Mit einem Pfand in der Masse. `erloes`: was es gebracht hat; `none`: noch nicht verteilt. -/
  | pfand (erloes : Option Nat)
  /-- Mit Buchforderungen oder anderen Sachen, die er zur Sicherung erworben hat, oder mit einem Pfand an einer Liegenschaft im Ausland. `mutmasslich`: der Erlös, den er rechtzeitig glaubhaft gemacht und das Gericht genehmigt hat; `none`: das fehlt. -/
  | nurAusfall (mutmasslich : Option Nat)
  /-- Gläubiger einer insolventen Personengesellschaft, der seine Forderung auch beim insolventen haftenden Gesellschafter angemeldet hat. `ausGesellschaft`: was er dort bekommen hat; `none`: dort ist noch nicht verteilt. -/
  | gesellschafter (ausGesellschaft : Option Nat)
  deriving DecidableEq, Repr

/-- § 132 Abs 1, 3 und 4: Mit welchem Betrag zählt die Forderung bei einer Abschlagsverteilung, in Cent?
    * @key p132/abs1
    * @key p132/abs3
    * @key p132/abs4/satz1
    * @key p132/abs4/satz2 -/
def teilnahmebetrag (forderung : Nat) : Gesichert → Nat
  | .pfand none | .gesellschafter none => forderung
  | .pfand (some e) | .gesellschafter (some e) | .nurAusfall (some e) => ausfallCent forderung e
  | .nurAusfall none => 0

/-- 10.000 Euro Forderung, das Pfand bringt 7.000 Euro. -/
theorem io_teilnahmebetrag :
    teilnahmebetrag 1000000 (.pfand none) = 1000000 ∧ teilnahmebetrag 1000000 (.pfand (some 700000)) = 300000 ∧ teilnahmebetrag 1000000 (.pfand (some 1200000)) = 0 ∧ teilnahmebetrag 1000000 (.nurAusfall (some 700000)) = 300000 ∧ teilnahmebetrag 1000000 (.nurAusfall none) = 0 ∧ teilnahmebetrag 1000000 (.gesellschafter none) = 1000000 ∧ teilnahmebetrag 1000000 (.gesellschafter (some 200000)) = 800000 := by
  decide

/-- § 132 Abs 2 und 5: Abrechnung, wenn der tatsächliche Ausfall feststeht: (in die Masse zurück, vom Gläubiger noch zu bekommen), in Cent. `quote`: bisher verteilte Quote in Hundertstel Prozent. `erhalten`: was er davon bekommen hat.
    * @key p132/abs2
    * @key p132/abs5/satz1
    * @key p132/abs5/satz2 -/
def abrechnung (ausfall quote erhalten : Nat) : Nat × Nat :=
  let richtig := ausfall * quote / 10000
  (erhalten - richtig, richtig - erhalten)

/-- 10 % Quote auf 10.000 Euro sind 1.000 Euro. Bringt das Pfand 7.000 Euro, stehen nur 300 Euro zu, 700 Euro gehen zurück. Wurde der Ausfall nur auf 2.000 Euro geschätzt, fehlen 100 Euro. -/
theorem io_ausfall_ausgleich :
    abrechnung (ausfallCent 1000000 700000) 1000 100000 = (70000, 0) ∧ abrechnung (ausfallCent 1000000 700000) 1000 20000 = (0, 10000) ∧ abrechnung (ausfallCent 1000000 700000) 1000 30000 = (0, 0) ∧ abrechnung (ausfallCent 1000000 1200000) 1000 100000 = (100000, 0) := by
  decide

/-! ## Schlussverteilung (§§ 136, 137) -/

/-- Eine Forderung, über die gestritten wurde oder die nur sichergestellt ist. -/
inductive Streitstand where
  /-- Endgültig entschieden. -/
  | entschieden
  /-- Die Klage ist anhängig. `verspaetet`: Die Forderung wurde verspätet angemeldet und erst in einer besonderen Prüfungstagsatzung bestritten. -/
  | klageAnhaengig (verspaetet : Bool)
  /-- Die Klagefrist läuft noch. -/
  | klagefristOffen
  /-- Die Klagefrist ist ohne Klage abgelaufen. -/
  | keineKlage
  /-- Nicht bestritten, nur sichergestellt; ob das Geld an die Masse zurückfällt, ist offen. -/
  | sichergestellt
  deriving DecidableEq, Repr

/-- § 136 Abs 1 und § 137 Abs 1: Hält diese Forderung die Schlussverteilung auf? Bei verspäteter Anmeldung nicht (RS0112866), ihr Anteil wird sichergestellt.
    * @key p137/abs1 -/
def haeltAuf : Streitstand → Wertung
  | .klageAnhaengig false => .offen
  | _ => .nein

/-- Was vor der Schlussverteilung erledigt sein muss. -/
structure Stand where
  /-- Die Masse ist vollständig verwertet. -/
  verwertet : Bool
  /-- Die Ansprüche des Verwalters stehen fest. -/
  entlohnungFestgestellt : Bool
  /-- Die Schlussrechnung ist genehmigt. -/
  rechnungGenehmigt : Bool
  /-- Fällige Masseforderungen sind bezahlt, für die anderen ist das Geld da (8 Ob 288/98f). -/
  masseforderungenGedeckt : Bool
  /-- Bestrittene und sichergestellte Forderungen. -/
  forderungen : List Streitstand
  deriving DecidableEq, Repr

/-- § 136 Abs 1: Ist die Schlussverteilung vorzunehmen?
    * @key p136/abs1
    * @nicht-modelliert p136/abs2: Verteilungsentwurf, siehe `IO.Verteilung` (`weg`).
    * @nicht-modelliert p136/abs3: Verweis auf §§ 130 bis 135. -/
def schlussverteilung (s : Stand) : Ausgang := befugnis (Wertung.ofBool (s.verwertet && s.entlohnungFestgestellt && s.rechnungGenehmigt && s.masseforderungenGedeckt) |>.und ((s.forderungen.map haeltAuf).foldr Wertung.oder .nein).nicht)

/-- Ein laufender Prozess über eine rechtzeitig angemeldete Forderung macht das Ergebnis offen, alles andere hält nicht auf. -/
theorem io_schlussverteilung :
    let s : Stand := ⟨true, true, true, true, [.entschieden, .klagefristOffen, .keineKlage, .sichergestellt, .klageAnhaengig true]⟩
    schlussverteilung s = .besteht ∧ schlussverteilung { s with forderungen := [.klageAnhaengig false, .entschieden] } = .offen ∧ schlussverteilung { s with verwertet := false, forderungen := [.klageAnhaengig false] } = .ausgeschlossen ∧ schlussverteilung { s with verwertet := false } = .ausgeschlossen ∧ schlussverteilung { s with entlohnungFestgestellt := false } = .ausgeschlossen ∧ schlussverteilung { s with rechnungGenehmigt := false } = .ausgeschlossen ∧ schlussverteilung { s with masseforderungenGedeckt := false } = .ausgeschlossen := by
  decide

/-- § 137 Abs 2: Muss der Betrag bei der Schlussverteilung bei Gericht erlegt werden? `wertlos`: Die Bedingung tritt so unwahrscheinlich ein, dass die Forderung jetzt nichts wert ist.
    * @key p137/abs2 -/
def erlegenBeiSchluss (s : Sonderfall) (wertlos : Wertung) : Ausgang := folgeWenn ((Wertung.ofBool (erlegen s)).und (match s with
  | .bedingt _ _ => wertlos.nicht
  | _ => .ja))

/-- Für eine praktisch wertlose bedingte Forderung wird nichts zurückgelegt. -/
theorem io_schlussverteilung_bedingung :
    erlegenBeiSchluss (.bedingt .aufschiebend false) .nein = .besteht ∧ erlegenBeiSchluss (.bedingt .aufschiebend false) .ja = .nichtGeregelt ∧ erlegenBeiSchluss (.bedingt .aufschiebend false) .offen = .offen ∧ erlegenBeiSchluss (.bedingt .aufloesend true) .nein = .nichtGeregelt ∧ erlegenBeiSchluss .bestritten .ja = .besteht ∧ erlegenBeiSchluss .keiner .nein = .nichtGeregelt := by
  decide

/-- § 137 Abs 3: Wird ein Gläubiger, der nur mit dem Ausfall zählt, bei der Schlussverteilung berücksichtigt? `nachweis`: Tag, an dem er den Ausfall nachgewiesen hat. `fristEnde`: letzter Tag für Erinnerungen.
    * @key p137/abs3 -/
def ausfallBeiSchluss (nachweis : Option Datum) (fristEnde : Datum) (genehmigt : Bool) : Ausgang := befugnis (Wertung.ofBool (nachweis.any (fun n => Datum.le n fristEnde) && genehmigt))

/-- Glaubhaft machen genügt jetzt nicht mehr, und die Frist zählt. -/
theorem io_ausfall_nachweis :
    let a := fun n => ausfallBeiSchluss n ⟨2027, 6, 15⟩
    a (some ⟨2027, 6, 15⟩) true = .besteht ∧ a (some ⟨2027, 6, 16⟩) true = .ausgeschlossen ∧ a none true = .ausgeschlossen ∧ a (some ⟨2027, 6, 1⟩) false = .ausgeschlossen := by
  decide

/-! ## Nachtragsverteilung (§ 138) -/

/-- Wie das Verfahren bisher gelaufen ist. -/
inductive Ende where
  /-- Mit einer Schlussverteilung, vor oder nach der Aufhebung nach § 139. -/
  | schlussverteilung
  /-- Mit einem Zahlungsplan. -/
  | zahlungsplan
  /-- Mit einem Abschöpfungsverfahren, auch nach der Restschuldbefreiung. -/
  | abschoepfung
  /-- Mit einem Sanierungsplan, der nur eine Quote verspricht. -/
  | sanierungsplan
  /-- Aufgehoben nach § 123a oder § 123b, ohne Schlussverteilung. -/
  | ohneVerteilung
  deriving DecidableEq, Repr

/-- § 138 Abs 1 und 2: Wird später frei gewordenes oder entdecktes Vermögen nachträglich verteilt? `zurMasse`: Es gehört zur Insolvenzmasse.
    * @key p138/abs1/satz1
    * @nicht-modelliert p138/abs1/satz2: Nachweis der Verteilung.
    * @key p138/abs2 -/
def nachtragsverteilung (e : Ende) (zurMasse : Wertung) : Ausgang := match e with
  | .schlussverteilung | .zahlungsplan | .abschoepfung => folgeWenn zurMasse
  | .sanierungsplan => .ausgeschlossen
  | .ohneVerteilung => folgeWenn (zurMasse.und .offen)

/-- Nach einem Zahlungsplan ja, nach einem Sanierungsplan nein. -/
theorem io_nachtragsverteilung :
    nachtragsverteilung .schlussverteilung .ja = .besteht ∧ nachtragsverteilung .zahlungsplan .ja = .besteht ∧ nachtragsverteilung .abschoepfung .ja = .besteht ∧ nachtragsverteilung .zahlungsplan .nein = .nichtGeregelt ∧ nachtragsverteilung .sanierungsplan .ja = .ausgeschlossen ∧ nachtragsverteilung .ohneVerteilung .ja = .offen ∧ nachtragsverteilung .ohneVerteilung .nein = .nichtGeregelt := by
  decide

/-- 8 Ob 146/19g: Gehört das Vermögen nach einem Zahlungsplan noch zur Masse? `entstanden`: Tag, an dem der Schuldner den Anspruch erworben hat, auch wenn er erst später fällig wurde. `angenommen`: Tag, an dem der Zahlungsplan angenommen wurde. `freigegeben`: Es wurde rechtskräftig freigegeben (§ 119 Abs 5). -/
def nochMasse (entstanden angenommen : Datum) (freigegeben : Bool) : Wertung := Wertung.ofBool (Datum.le entstanden angenommen && !freigegeben)

/-- Zahlungsplan am 10. März 2027 angenommen: Honorar für Arbeit im Februar zählt noch, für Arbeit ab 11. März nicht. -/
theorem io_nachtrag_vermoegen :
    let n := fun d f => nachtragsverteilung .zahlungsplan (nochMasse d ⟨2027, 3, 10⟩ f)
    n ⟨2027, 2, 20⟩ false = .besteht ∧ n ⟨2027, 3, 10⟩ false = .besteht ∧ n ⟨2027, 3, 11⟩ false = .nichtGeregelt ∧ n ⟨2027, 2, 20⟩ true = .nichtGeregelt := by
  decide

/-- § 138 Abs 3: Darf das Gericht darauf verzichten und den Betrag dem Schuldner lassen? `geringfuegig`: Das ist wegen des kleinen Betrags und der Kosten angemessen.
    * @key p138/abs3 -/
def demSchuldnerLassen (geringfuegig : Wertung) : Ausgang := befugnis geringfuegig

/-- Jede offene Forderung bekommt ihren Anteil, auf Cent abgerundet und höchstens den ganzen Betrag. -/
def anteile (masse : Nat) (l : List Nat) : List Nat := l.map fun f => min f (masse * f / l.sum)

/-- § 138 Abs 4: Nachträgliche Verteilung in Cent: (was jeder bekommt, was übrig bleibt). `l`: die noch offenen Forderungen. Wer weniger als 10 Euro bekäme, fällt weg; sein Teil geht an die anderen, aber höchstens bis zu ihrer Forderung. Übrig bleiben Rundungscent, alles, wenn niemand 10 Euro bekäme, oder ein Überschuss. Wem er zusteht, regelt § 138 nicht.
    * @key p138/abs4/satz1
    * @key p138/abs4/satz2 -/
def nachtraeglichVerteilen (masse : Nat) (l : List Nat) : List Nat × Nat :=
  let bleibt := fun f => decide (1000 ≤ min f (masse * f / l.sum))
  let rest := l.filter bleibt
  let bekommt := l.map fun f => if bleibt f then min f (masse * f / rest.sum) else 0
  (bekommt, masse - bekommt.sum)

/-- 1.000 Euro für Forderungen von 60.000, 39.500 und 500 Euro: Der dritte bekäme 5 Euro und fällt weg. Auch 9,99 Euro sind zu wenig, 10 Euro genügen. Sind 10.000 Euro da und nur 1.000 Euro offen, bleiben 9.000 Euro übrig. -/
theorem io_kleinbetraege :
    anteile 100000 [6000000, 3950000, 50000] = [60000, 39500, 500] ∧ nachtraeglichVerteilen 100000 [6000000, 3950000, 50000] = ([60301, 39698, 0], 1) ∧ nachtraeglichVerteilen 100000 [9900000, 100000] = ([99000, 1000], 0) ∧ nachtraeglichVerteilen 100000 [99001, 999] = ([99001, 0], 999) ∧ nachtraeglichVerteilen 900 [100000, 200000] = ([0, 0], 900) ∧ nachtraeglichVerteilen 1000000 [100000] = ([100000], 900000) ∧ nachtraeglichVerteilen 100000 [100000] = ([100000], 0) ∧ nachtraeglichVerteilen 200000 [99001, 999] = ([99001, 0], 100999) ∧ anteile 200000 [99001, 999] = [99001, 999] ∧ demSchuldnerLassen .ja = .besteht ∧ demSchuldnerLassen .nein = .ausgeschlossen ∧ demSchuldnerLassen .offen = .offen := by
  decide

end AustrianLawLean.IO.Schlussverteilung
