import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.UrhG.Geltungsbereich

/-!
# Wer ist geschützt: Darbietungen, Lichtbilder, Schallträger, Rundfunk, Datenbanken, Presse, Nachrichten und Titel (§§ 97 bis 100 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 97 (`NOR40173340`), § 98 (`NOR12024506`), § 99 (`NOR12024507`), § 99a (`NOR12024508`), § 99c (`NOR12040043`),
§ 99d (`NOR40241430`), § 100 (`NOR12024509`).

Ergänzend gelesen: RL 96/9/EG Art. 11, RL 2001/29/EG Art. 2 und 3, RL 2006/115/EG Art. 8 und 9, RL 2019/790 Art. 15 (`tools/cellar.py`), EuGH C-92/92 und C-326/92 (Phil Collins; in C-326/92 klagte eine deutsche GmbH aus abgeleiteten Rechten), C-265/19 (RAAP, Tenor), C-227/23 (Kwantum, Tenor).

Zitate:
* **§ 97 Abs 1 UrhG:** „Darbietungen, die im Inland stattfinden, sind nach den Vorschriften der §§ 66 bis 72 ohne Rücksicht darauf geschützt, welchem Staat der ausübende Künstler oder der Veranstalter angehören.“
* **§ 97 Abs 2 Satz 1 UrhG:** „Bei Darbietungen, die im Ausland stattfinden, gelten die §§ 66 bis 72 zugunsten österreichischer Staatsbürger.“ Satz 2 und 3 verlangen für Ausländer Staatsverträge oder Gegenseitigkeit wie § 96.
* **§ 98 UrhG:** „Für die Anwendbarkeit der Vorschriften zum Schutze von Lichtbildern (§§ 73 bis 74) gelten die Vorschriften der §§ 94 bis 96 entsprechend.“ „Ist der Hersteller eine juristische Person, so ist dem Erfordernis der österreichischen Staatsbürgerschaft genügt, wenn die juristische Person ihren Sitz im Inland hat.“
* **§ 99 Abs 1, 2 und 4 UrhG:** „Schallträger werden nach § 76 ohne Rücksicht darauf geschützt, ob und wie sie erschienen sind, wenn der Hersteller österreichischer Staatsbürger ist.“ „Andere Schallträger werden nach § 76 Abs. 1, 2 und 4 bis 6 geschützt, wenn sie im Inland erschienen sind.“
  „Nicht im Inland erschienene Schallträger ausländischer Hersteller werden ferner nach § 76 Abs. 1, 2 und 4 bis 6 geschützt, wenn der Hersteller einem Vertragsstaat des Übereinkommens vom 29. Oktober 1971, BGBl. Nr. 294/1982, zum Schutz der Hersteller von Tonträgern gegen die unerlaubte Vervielfältigung ihrer Tonträger angehört.“
* **§ 99 Abs 5 UrhG:** „Auf den Schutz nach § 76 Abs. 3 haben Ausländer jedenfalls nur nach Maßgabe von Staatsverträgen Anspruch.“
* **§ 99a UrhG:** „Rundfunksendungen, die nicht im Inland ausgestrahlt werden, sind nur nach Maßgabe von Staatsverträgen geschützt.“
* **§ 99c Abs 1 UrhG:** „Datenbanken werden nach § 76d geschützt, wenn der Hersteller österreichischer Staatsbürger ist oder seinen gewöhnlichen Aufenthalt im Inland hat.“ Abs 2: juristische Personen aus EWR-Gründung mit Hauptverwaltung oder Hauptniederlassung dort (Z 1) oder Sitz dort und tatsächlicher ständiger Verbindung zur Wirtschaft (Z 2). Abs 3: sonst nach Staatsverträgen und Vereinbarungen.
* **§ 99d UrhG:** gleich wie § 99c Abs 1 und 2, für Presseveröffentlichungen nach § 76f, ohne Verweis auf Staatsverträge.
* **§ 100 Abs 1 UrhG:** „Ausländern, die im Inland keine Hauptniederlassung haben, kommt der Schutz nach §§ 79 und 80 nur nach Maßgabe von Staatsverträgen oder unter Voraussetzung der Gegenseitigkeit zu; der Bundesminister für Justiz ist ermächtigt, im Bundesgesetzblatt kundzumachen, daß und allenfalls wieweit die Gegenseitigkeit nach den innerstaatlichen Rechtsvorschriften des fremden Staates verbürgt ist.“
* **§ 100 Abs 2 UrhG:** „Dem Urheber eines geschützten Werkes und den Personen, denen ein Werknutzungsrecht daran zusteht, wird der im § 80 bezeichnete Schutz auch dann gewährt, wenn die im Absatz 1 bezeichneten Voraussetzungen nicht vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen „UrhG §97“, „§99“, „§99a“, „§99c“, „§99d“ (je 0 Treffer, Justiz, 29. Dezember 2026; heißt nur: unter dieser Norm nichts verzeichnet), „§98“ (2, RS0121119 und RS0077029), „§100“ (3: RS0077144, RS0077142, RS0077149 zum Baby-Book-Fall 1954, betreffen Werknutzungsrecht und Ausstattungsschutz, nicht die Ausländerregel). VwGH und VfGH nicht abgefragt.

## Spannungen

### Datenbanken: Aufenthalt „im Inland“ gegen die Richtlinie

**Art:** Unionsrecht. **Wortlaut:** § 99c Abs 1 nennt Staatsbürgerschaft und gewöhnlichen Aufenthalt im Inland. RL 96/9/EG Art. 11 Abs 1 schützt Hersteller, die Staatsangehörige eines Mitgliedstaats sind oder den gewöhnlichen Aufenthalt in der Gemeinschaft haben. **Rechtsprechung:** keine gelesen. **Modell:** EWR-Staatsangehörige wie Österreicher (Gleichbehandlungsgebot). Gewöhnlicher Aufenthalt in einem anderen EWR-Staat ohne solche Staatsangehörigkeit: `offen`, weil eine Auslegung gegen den Wortlaut „im Inland“ nicht ohne Weiteres möglich ist und die Richtlinie zwischen Privaten nicht unmittelbar wirkt.

### Gegenseitigkeit und Staatsverträge gegen die Richtlinie 2001/29/EG

**Art:** Unionsrecht. **Wortlaut:** §§ 97 Abs 2, 99 Abs 3 und 99a verlangen für Ausländer oder im Ausland Gesendetes Staatsverträge (§ 97 Abs 2 und § 99 Abs 3 auch Gegenseitigkeit). RL 2001/29 Art. 2 und Art. 3 Abs 2 nennen ausübende Künstler, Tonträger- und Filmhersteller und Sendeunternehmen; die Veranstalter nennt sie nicht. **Rechtsprechung:** C-227/23 (Urheber), C-265/19 (Künstlervergütung). **Modell:** Dass die Überlegung aus C-227/23 auf diese verwandten Schutzrechte übergreift, ist ein Schluss, keine entschiedene Frage (auch RL 2006/116 Art. 7 Abs 2 erlaubt die Dauer nach dem Heimatstaat). Für Vervielfältigung, Verbreitung und Zugänglichmachung dieser Gruppen steht statt der Verneinung `offen`; für andere Rechte, Veranstalter, einfache Lichtbilder (RL 2006/116 Art. 6), Datenbanken (RL 96/9 Art. 11), Presseverlage (RL 2019/790 Art. 15) und Nachrichten und Titel bleibt es beim Wortlaut.

### Vergütung für Handelsschallträger (§ 99 Abs 5) gegen RL 2006/115 Art. 8 Abs 2

**Art:** Unionsrecht. **Wortlaut:** § 99 Abs 5: Ausländer haben den Anspruch nach § 76 Abs 3 nur nach Staatsverträgen. **Rechtsprechung:** C-265/19: Der Ausschluss von Künstlern aus Drittstaaten (Tenor 1, im Licht des WPPT) und Einschränkungen gegenüber Künstlern und Herstellern aus Vorbehaltsstaaten (Tenor 2) sind Sache des Unionsgesetzgebers; Tenor 3: Der Hersteller darf nicht allein kassieren. **Modell:** Ohne Staatsvertrag `offen` (für den Herstelleranspruch und den Künstleranteil daran, § 76 Abs 3); wie weit Tenor 1 Hersteller aus Staaten ohne jeden Vertrag erfasst, ist offen. Auch die Beteiligung ausübender Künstler nach § 97 Abs 2 kann berührt sein.

**Lesarten**

* Gleichbehandlung: Phil Collins betrifft Urheber und ausübende Künstler und Rechte, die von ihnen abgeleitet sind; für Hersteller von Lichtbildern, Schallträgern, Datenbanken und Presseveröffentlichungen ist die Übertragung Lesart (RS0121119 nennt Urheberrecht und verwandte Schutzrechte). Für eine juristische Person, die nach dem Recht eines EWR-Staats gegründet ist und dort ihren Sitz hat, steht `ja` statt des Sitzes im Inland (§ 98 Abs 2), weil Art. 18 und 54 AEUV und Art. 4 und 34 EWR-Abkommen sie wie Staatsangehörige stellen (Wortlaut dieser Artikel hier nicht abgerufen).
* § 99 Abs 5: dass EWR-Angehörige ohne Staatsvertrag den Anspruch haben, ist dieselbe Lesart, der Wortlaut sagt „Ausländer“.
* § 100: EWR-Angehörige stehen Österreichern gleich (Lesart; die Hauptniederlassung im Inland wäre sonst mittelbare Ungleichbehandlung).
* Rundfunk: Eine Sendung, die in Österreich ausgestrahlt wird, beschränkt § 99a nicht; § 76a gilt (Lesart).

## Befunde

* Eine Darbietung in Österreich ist ohne Rücksicht auf die Staatsangehörigkeit geschützt (`urhg_inlandsdarbietung_immer`).

## Annahmen

(1) `staatsvertrag` und `gegenseitigkeit` sind für das jeweilige Schutzrecht festgestellt. (2) Die Schutzvoraussetzungen des Schutzrechts selbst (§§ 66 ff, 73 ff, 76 ff) prüfen die anderen Module.

## Nicht modelliert

* Kundmachung der Gegenseitigkeit für Nachrichten- und Titelschutz (§ 100 Abs 1 zweiter Halbsatz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97 bis 100 UrhG, RL 96/9/EG Art. 11, RL 2001/29, EuGH C-265/19 | `urhg_inlandsdarbietung_immer`, `urhg_darbietung_beispiele`, `urhg_traeger_beispiele`, `urhg_datenbank_hersteller_beispiele`, `urhg_titelschutz_beispiele`

namespace AustrianLawLean.UrhG.GeltungLeistungsschutz

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.UrhG.Geltungsbereich (Angehoerigkeit staatsbuergerschaftGenuegt Recht unionsVorbehalt)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-- Wessen Recht an der Darbietung wird geltend gemacht? -/
inductive Darbietungsinhaber | kuenstler | veranstalter
  deriving DecidableEq, Repr

/-- § 97: Schützen die §§ 66 bis 72 das Recht dieser Person an der Darbietung? Im Inland ohne Rücksicht auf die Staatsangehörigkeit (Abs 1); im Ausland zugunsten von Österreichern und EWR-Angehörigen (Phil Collins) sowie nach
    Staatsvertrag oder Gegenseitigkeit (Abs 2). `angehoerigkeit` ist die der Person, deren Recht geprüft wird. Für Künstler und harmonisierte Rechte ist die Verneinung offen (RL 2001/29 Art 2 lit b, Art 3 Abs 2 lit a).
    * @key 10001848/p97/abs1
    * @key 10001848/p97/abs2/satz1
    * @key 10001848/p97/abs2/satz2
    * @key 10001848/p97/abs2/satz3
    * @key 10001848/p97/abs2/satz4 -/
def darbietungGeschuetzt (r : Recht) (inhaber : Darbietungsinhaber) (imInland : Wertung) (angehoerigkeit : Angehoerigkeit) (staatsvertrag gegenseitigkeit : Wertung) : Wertung :=
  unionsVorbehalt (r == .harmonisiert && inhaber == .kuenstler) (oder imInland (oder (staatsbuergerschaftGenuegt angehoerigkeit) (oder staatsvertrag gegenseitigkeit)))

/-- Eine Darbietung im Inland ist ohne Rücksicht auf die Staatsangehörigkeit geschützt. -/
theorem urhg_inlandsdarbietung_immer (r : Recht) (i : Darbietungsinhaber) (a : Angehoerigkeit) (s g : Wertung) : darbietungGeschuetzt r i ja a s g = ja := by
  cases r <;> cases i <;> cases a <;> cases s <;> cases g <;> rfl

/-- **Gastspiel:** Eine Sängerin aus Brasilien ist in Wien geschützt; in Rio nach dem Wortlaut nur mit Staatsvertrag oder Gegenseitigkeit, bei Vervielfältigung und Zugänglichmachung offen; ein deutscher Musiker auch in Rio. -/
theorem urhg_darbietung_beispiele :
    darbietungGeschuetzt .sonstiges .kuenstler ja .drittstaat nein nein = ja ∧ darbietungGeschuetzt .sonstiges .kuenstler nein .drittstaat nein nein = nein ∧
    darbietungGeschuetzt .harmonisiert .kuenstler nein .drittstaat nein nein = offen ∧ darbietungGeschuetzt .harmonisiert .veranstalter nein .drittstaat nein nein = nein ∧
    darbietungGeschuetzt .sonstiges .kuenstler nein .drittstaat ja nein = ja ∧ darbietungGeschuetzt .sonstiges .kuenstler nein .drittstaat nein ja = ja ∧
    darbietungGeschuetzt .sonstiges .veranstalter nein .ewr nein nein = ja ∧ darbietungGeschuetzt .sonstiges .kuenstler nein .oesterreich nein nein = ja ∧
    darbietungGeschuetzt .sonstiges .kuenstler nein .unbekannt nein nein = offen ∧ darbietungGeschuetzt .sonstiges .kuenstler offen .drittstaat nein nein = offen := by decide

/-- Wer stellt her? Ein Mensch oder eine juristische Person mit Sitz im Inland oder, nach dem Recht eines EWR-Staats gegründet, in einem anderen EWR-Staat. -/
inductive Hersteller
  | mensch (a : Angehoerigkeit)
  | juristisch (sitzInland sitzImUebrigenEwr gegruendetImEwr : Wertung)
  deriving DecidableEq, Repr

/-- § 94 und § 98 Abs 2: Gilt das Erfordernis der österreichischen Staatsbürgerschaft als erfüllt? Juristische Personen mit Sitz im Inland: ja; nach dem Recht eines EWR-Staats gegründet mit Sitz dort: ja (Lesart, Art 18 und 54 AEUV).
    * @key 10001848/p98/abs2
    * @key 10001848/p99/abs1/satz2 -/
def inlaendisch : Hersteller → Wertung
  | .mensch a => staatsbuergerschaftGenuegt a
  | .juristisch inland ewr gegruendet => oder inland (und ewr gegruendet)

/-- § 98 Abs 1 mit §§ 94 bis 96: Sind die §§ 73 bis 74 auf das Lichtbild anwendbar? Einfache Lichtbilder sind unionsrechtlich nicht harmonisiert (RL 2006/116 Art 6); Lichtbildwerke sind Werke (`Geltungsbereich`).
    * @key 10001848/p98/abs1 -/
def lichtbildGeschuetzt (h : Hersteller) (imInlandErschienen staatsvertrag gegenseitigkeit : Wertung) : Wertung :=
  oder (inlaendisch h) (oder imInlandErschienen (oder staatsvertrag gegenseitigkeit))

/-- § 99 Abs 1 bis 4: Wird der Schallträger nach § 76 Abs 1, 2 und 4 bis 6 geschützt? `genfVertragsstaat`: Der Hersteller gehört einem Vertragsstaat des Tonträgerübereinkommens 1971 an. Bei harmonisierten Rechten ist die Verneinung offen.
    * @key 10001848/p99/abs1/satz1
    * @key 10001848/p99/abs2
    * @key 10001848/p99/abs3/satz1
    * @key 10001848/p99/abs3/satz2
    * @key 10001848/p99/abs3/satz3
    * @key 10001848/p99/abs4 -/
def schalltraegerGeschuetzt (r : Recht) (h : Hersteller) (imInlandErschienen staatsvertrag gegenseitigkeit genfVertragsstaat : Wertung) : Wertung :=
  unionsVorbehalt (r == .harmonisiert) (oder (inlaendisch h) (oder imInlandErschienen (oder staatsvertrag (oder gegenseitigkeit genfVertragsstaat))))

/-- § 99 Abs 5: Steht der Anspruch nach § 76 Abs 3 (Sendung und Wiedergabe von Handelsschallträgern) nach der Herkunft zu? Nach dem Wortlaut nur nach Staatsverträgen; Österreicher und EWR-Angehörige ohne Einschränkung
    (Lesart). Ohne Staatsvertrag `offen` wegen C-265/19.
    * @key 10001848/p99/abs5 -/
def sendeverguetungZugaenglich (h : Hersteller) (staatsvertrag : Wertung) : Wertung := unionsVorbehalt true (oder (inlaendisch h) staatsvertrag)

/-- § 99a: Ist die Rundfunksendung geschützt? Nicht im Inland ausgestrahlte nach dem Wortlaut nur nach Staatsverträgen; für harmonisierte Rechte der Sendeunternehmen ist die Verneinung offen.
    * @key 10001848/p99a/t1 -/
def rundfunkGeschuetzt (r : Recht) (imInlandAusgestrahlt staatsvertrag : Wertung) : Wertung := unionsVorbehalt (r == .harmonisiert) (oder imInlandAusgestrahlt staatsvertrag)

/-- Nachweise zum Hersteller einer Datenbank oder Presseveröffentlichung. -/
inductive Anbieter
  | mensch (a : Angehoerigkeit) (aufenthaltInland aufenthaltImUebrigenEwr : Wertung)
  | juristisch (sitzInland gegruendetImEwr hauptverwaltungImEwr satzungssitzImEwr staendigeVerbindung : Wertung)
  deriving DecidableEq, Repr

/-- § 99c Abs 1 und 2 und § 99d: Staatsbürgerschaft oder gewöhnlicher Aufenthalt im Inland, juristische Person mit Sitz im Inland (§ 98 Abs 2) oder EWR-Gesellschaft. Aufenthalt in einem anderen EWR-Staat: offen.
    * @key 10001848/p99c/abs1/satz1
    * @key 10001848/p99c/abs1/satz2
    * @key 10001848/p99c/abs2/satz1
    * @key 10001848/p99c/abs2/z1
    * @key 10001848/p99c/abs2/z2 -/
def herstellerErfasst : Anbieter → Wertung
  | .mensch a inland ewr => oder (staatsbuergerschaftGenuegt a) (oder inland (und ewr offen))
  | .juristisch sitz gegr hv satz verb => oder sitz (und gegr (oder hv (und satz verb)))

/-- § 99c Abs 3: Datenbanken nach § 99c: sonst nur nach Staatsverträgen und Ratsvereinbarungen.
    * @key 10001848/p99c/abs3 -/
def datenbankSchutzZugaenglich (a : Anbieter) (staatsvertrag : Wertung) : Wertung := oder (herstellerErfasst a) staatsvertrag

/-- § 99d: Werden die Presseveröffentlichungen nach § 76f geschützt? `nichtAusDieser`: § 99d trägt den Schutz nicht (der Wortlaut nennt keine Staatsverträge; ob sie dennoch gelten, ist nicht gerechnet).
    * @key 10001848/p99d/abs1/satz1
    * @key 10001848/p99d/abs1/satz2
    * @key 10001848/p99d/abs2/satz1
    * @key 10001848/p99d/abs2/z1
    * @key 10001848/p99d/abs2/z2 -/
def presseSchutzZugaenglich (a : Anbieter) : Anspruchsfolge :=
  match herstellerErfasst a with | .ja => .besteht | .nein => .nichtAusDieser | .offen => .offen

/-- § 100 Abs 1: Steht § 100 dem Nachrichtenschutz (§ 79) oder Titelschutz (§ 80) nicht entgegen? Österreicher und EWR-Angehörige (Lesart) immer; andere mit Hauptniederlassung im Inland, Staatsvertrag oder Gegenseitigkeit.
    * @key 10001848/p100/abs1 -/
def nachrichtenschutzZugang (a : Angehoerigkeit) (hauptniederlassungImInland staatsvertrag gegenseitigkeit : Wertung) : Wertung :=
  oder (match a with | .oesterreich => ja | .ewr => ja | .drittstaat => nein | .unbekannt => offen) (oder hauptniederlassungImInland (oder staatsvertrag gegenseitigkeit))

/-- § 100 Abs 2: Wer Urheber oder Werknutzungsberechtigte eines geschützten Werkes ist, hat den Titelschutz des § 80 ohne diese Voraussetzungen.
    * @key 10001848/p100/abs2 -/
def titelschutzZugang (urheberOderNutzungsberechtigt : Wertung) (a : Angehoerigkeit) (hauptniederlassungImInland staatsvertrag gegenseitigkeit : Wertung) : Wertung :=
  oder urheberOderNutzungsberechtigt (nachrichtenschutzZugang a hauptniederlassungImInland staatsvertrag gegenseitigkeit)

/-- **Lichtbild und Schallträger:** Ein US-Fotograf ohne Erscheinen in Österreich braucht bei einem einfachen Lichtbild Staatsvertrag oder Gegenseitigkeit; ein Wiener Verein ist gedeckt, eine deutsche GmbH ebenso.
    Ein Genfer Vertragsstaat genügt für Tonträger, nicht für die Sendevergütung; dort ist ohne Staatsvertrag offen. -/
theorem urhg_traeger_beispiele :
    lichtbildGeschuetzt (.mensch .drittstaat) nein nein nein = nein ∧ lichtbildGeschuetzt (.mensch .drittstaat) ja nein nein = ja ∧ lichtbildGeschuetzt (.mensch .drittstaat) nein ja nein = ja ∧
    lichtbildGeschuetzt (.mensch .drittstaat) nein nein ja = ja ∧ lichtbildGeschuetzt (.mensch .ewr) nein nein nein = ja ∧
    inlaendisch (.juristisch ja nein nein) = ja ∧ inlaendisch (.juristisch nein nein ja) = nein ∧ inlaendisch (.juristisch nein ja ja) = ja ∧ inlaendisch (.juristisch nein ja nein) = nein ∧
    inlaendisch (.juristisch offen nein ja) = offen ∧ inlaendisch (.juristisch nein offen ja) = offen ∧
    schalltraegerGeschuetzt .sonstiges (.mensch .drittstaat) nein nein nein nein = nein ∧ schalltraegerGeschuetzt .harmonisiert (.mensch .drittstaat) nein nein nein nein = offen ∧
    schalltraegerGeschuetzt .sonstiges (.mensch .drittstaat) nein nein nein ja = ja ∧ schalltraegerGeschuetzt .sonstiges (.mensch .drittstaat) ja nein nein nein = ja ∧
    schalltraegerGeschuetzt .sonstiges (.mensch .drittstaat) nein ja nein nein = ja ∧ schalltraegerGeschuetzt .sonstiges (.mensch .drittstaat) nein nein ja nein = ja ∧
    schalltraegerGeschuetzt .sonstiges (.juristisch ja nein nein) nein nein nein nein = ja ∧
    sendeverguetungZugaenglich (.mensch .drittstaat) nein = offen ∧ sendeverguetungZugaenglich (.mensch .drittstaat) ja = ja ∧ sendeverguetungZugaenglich (.mensch .oesterreich) nein = ja ∧
    rundfunkGeschuetzt .sonstiges nein nein = nein ∧ rundfunkGeschuetzt .harmonisiert nein nein = offen ∧ rundfunkGeschuetzt .sonstiges nein ja = ja ∧ rundfunkGeschuetzt .sonstiges ja nein = ja := by decide

/-- **Datenbank:** Ein Deutscher ist wie ein Österreicher geschützt; ein Schweizer mit Wohnsitz in Wien ebenso; ein Schweizer in Zürich nur nach Staatsvertrag. Eine AG aus dem EWR mit bloßem Satzungssitz dort braucht die Verbindung zur Wirtschaft. -/
theorem urhg_datenbank_hersteller_beispiele :
    datenbankSchutzZugaenglich (.mensch .ewr nein nein) nein = ja ∧ datenbankSchutzZugaenglich (.mensch .drittstaat ja nein) nein = ja ∧
    datenbankSchutzZugaenglich (.mensch .drittstaat nein nein) nein = nein ∧ datenbankSchutzZugaenglich (.mensch .drittstaat nein nein) ja = ja ∧
    datenbankSchutzZugaenglich (.mensch .drittstaat nein ja) nein = offen ∧
    herstellerErfasst (.juristisch ja nein nein nein nein) = ja ∧ herstellerErfasst (.juristisch nein ja ja nein nein) = ja ∧
    herstellerErfasst (.juristisch nein ja nein ja ja) = ja ∧ herstellerErfasst (.juristisch nein ja nein ja nein) = nein ∧
    herstellerErfasst (.juristisch nein nein ja ja ja) = nein ∧
    presseSchutzZugaenglich (.mensch .oesterreich nein nein) = .besteht ∧ presseSchutzZugaenglich (.mensch .drittstaat nein nein) = .nichtAusDieser ∧
    presseSchutzZugaenglich (.mensch .drittstaat nein ja) = .offen := by decide

/-- **Buchtitel:** Eine US-Zeitung ohne Niederlassung hat Titelschutz nur mit Staatsvertrag oder Gegenseitigkeit; der Autor eines geschützten Werkes immer. -/
theorem urhg_titelschutz_beispiele :
    nachrichtenschutzZugang .drittstaat nein nein nein = nein ∧ nachrichtenschutzZugang .drittstaat ja nein nein = ja ∧ nachrichtenschutzZugang .drittstaat nein ja nein = ja ∧
    nachrichtenschutzZugang .drittstaat nein nein ja = ja ∧ nachrichtenschutzZugang .oesterreich nein nein nein = ja ∧ nachrichtenschutzZugang .ewr nein nein nein = ja ∧
    nachrichtenschutzZugang .unbekannt nein nein nein = offen ∧ titelschutzZugang ja .drittstaat nein nein nein = ja ∧ titelschutzZugang nein .drittstaat nein nein nein = nein := by decide

end AustrianLawLean.UrhG.GeltungLeistungsschutz
