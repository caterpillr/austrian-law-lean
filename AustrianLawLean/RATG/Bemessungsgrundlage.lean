import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Streitwert

/-!
# Bemessungsgrundlage: Verweis auf die JN, Teilforderung, Währung, Unterhalt, Kosten, Auffangwerte (§§ 4, 5, 6, 9, 11, 14 RATG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): § 4 (`NOR40047100`), § 5 (`NOR40047102`), § 6 (`NOR40016645`), § 9 (`NOR40016648`), § 11 (`NOR40095124`), § 14 (`NOR40221902`).

Ältere Fassungen, nur zum Vergleich zitiert: § 11 (`NOR40047118`), § 14 (`NOR40023520`).

Zitate:
* **§ 4 RATG:**
  * § 4: „Soweit im Folgenden nicht anderes bestimmt wird, richtet sich die Bemessungsgrundlage (§ 3) nach den Vorschriften der §§ 54 bis 59 der Jurisdiktionsnorm, im außerstreitigen Verfahren, wenn der Gegenstand nicht aus einem Geldbetrag besteht, jedoch nach dem Wert, den die Partei in ihrem Antrag als Wert des Verfahrensgegenstandes bezeichnet hat.“
* **§ 5 RATG:**
  * § 5 Abs 1 Satz 1: „Wird nur ein Teil einer Kapitalsforderung begehrt, so ist nur der begehrte Teil maßgebend.“
  * § 5 Abs 1 Satz 2: „Wird der Überschuß in Anspruch genommen, der sich aus der Vergleichung der Forderungen ergibt, die beiden Parteien gegeneinander zustehen, so ist der Betrag des begehrten Überschusses maßgebend.“
  * § 5 Abs 2 Satz 1: „Streitigkeiten nach § 37 der Exekutionsordnung sind nach dem Wert des Anspruches (§ 13) zu bewerten, wegen dessen Exekution geführt wird, wenn aber die in Exekution gezogenen Sachen einen geringeren Wert haben, nach diesem.“
  * § 5 Abs 2 Satz 2: „Richtet sich die Klage gegen mehrere Beklagte und wird über die Verpflichtung zum Kostenersatz in einer Entscheidung erkannt, so hat für gemeinschaftliche Leistungen als Bemessungsgrundlage der höchste der Ansprüche, wenn aber der Wert der in Exekution gezogenen Sachen geringer ist, dieser zu gelten.“
  * § 5 Abs 2 Satz 3: „Die Kosten sind nach dem Verhältnis der für die einzelnen Beklagten maßgebenden Streitwerte aufzuteilen.“
* **§ 6 RATG:**
  * § 6: „Ansprüche in ausländischer Währung sind nach dem Kurs im Zeitpunkt der Entscheidung oder des Vergleiches über die Verpflichtung zum Kostenersatz zu bewerten.“
* **§ 9 RATG:**
  * § 9 Abs 1 Satz 1: „Ansprüche auf Leistung von Unterhalts- oder Versorgungsbeträgen und auf Zahlung von Renten im Falle von Körperbeschädigungen oder der Tötung eines Menschen sind mit dem Dreifachen der Jahresleistung zu bewerten.“
  * § 9 Abs 1 Satz 2: „Wird der Anspruch für eine kürzere Zeit als für drei Jahre geltend gemacht, so dient der Gesamtbetrag der für diese Zeit beanspruchten Leistungen als Bemessungsgrundlage.“
  * § 9 Abs 2: „Wird eine Erhöhung oder Verminderung der in Abs. 1 genannten Beträge gefordert, so ist die dreifache Jahresleistung der geforderten Erhöhung oder Verminderung als Bemessungsgrundlage anzunehmen.“
  * § 9 Abs 3: „Ansprüche auf Leistung von Ehegattenunterhalt oder Kindesunterhalt einschließlich der Ansprüche auf Leistung des einstweiligen Unterhalts sind mit dem Einfachen der Jahresleistung zu bewerten. Abs. 1 letzter Satz und Abs. 2 gelten sinngemäß.“
* **§ 11 RATG:**
  * § 11 Abs 1 Satz 1: „Soweit die Kosten nicht gegeneinander aufzuheben sind, dient bei Verfahren über Anträge auf Kostenbestimmung der Kostenbetrag als Bemessungsgrundlage, dessen Zuspruch beantragt wird.“
  * § 11 Abs 1 Satz 2: „Bemessungsgrundlage im Kostenrekursverfahren ist der Betrag, dessen Zuspruch oder Aberkennung im Kostenrekurs beantragt wird.“
  * § 11 Abs 2: „Übersteigt in den Fällen des Abs. 1 der begehrte Betrag nicht 100 Euro, so besteht nur ein Anspruch auf Ersatz der Barauslagen im Verhältnis des Obsiegens.“
* **§ 14 RATG:**
  * § 14: „Läßt sich die Bemessungsgrundlage nicht nach den vorhergehenden Bestimmungen ermitteln, so sind folgende Werte zugrunde zu legen: in Rechtssachen vor dem Gerichtshof, die vom Senat zu entscheiden sind, 24 000 Euro, in Rechtssachen vor dem Gerichtshof, die vom Einzelrichter zu entscheiden sind, 10 000 Euro, in Rechtssachen vor dem Bezirksgericht 1 000 Euro.“
* § 11 RATG in der Fassung von 2005 bis 2007 (`NOR40047118`): „Soweit die Kosten nicht gegeneinander aufzuheben sind, dient bei Verfahren über Anträge auf Kostenbestimmung und über Kostenrekurse der Kostenbetrag, dessen Zuspruch oder Aberkennung ersiegt wird, als Bemessungsgrundlage gegenüber dem Gegner, gegenüber der eigenen Partei der Betrag, dessen Zuspruch oder Aberkennung beantragt wird.“
* Art 10 § 2 Abs 4 BGBl. I Nr. 113/2003 (`NOR40047128`): „sind nur dann anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig geworden ist.“
* Art 17 § 16 BGBl. I Nr. 111/2007 (`NOR40095128`): „der Antrag auf Kostenbestimmung beziehungsweise der Kostenrekurs nach dem 31. Dezember 2007 bei Gericht eingebracht worden ist.“
* § 14 RATG in der Fassung von 2002 bis 31. März 2020 (`NOR40023520`): „a) in Rechtssachen vor dem Gerichtshof, die vom Senat zu entscheiden sind, 21 800 Euro, b) in Rechtssachen vor dem Gerichtshof, die vom Einzelrichter zu entscheiden sind, 7 270 Euro, c) in Rechtssachen vor dem Bezirksgericht 730 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim OGH und den Gerichten zweiter Instanz (RIS Justiz), mit Text, je Paragraph die ersten 30 Treffer: § 4 (8 Treffer), § 5 (0 Treffer), § 6 (2 Treffer), § 9 (12 Treffer), § 11 (12 Treffer), § 14 (11 Treffer). Die Freitextsuche „§ 5 RATG“ hatte 57 Treffer, 20 sind gelistet. VwGH und VfGH: nicht abgefragt.

* **RS0109658** (`ECLI:AT:OGH0002:1998:RS0109658`, 8ObA61/98y; 8ObA151/00i; 8Ob12/01z; 9ObA240/02p; 8ObA79/03f; 9ObA121/05t; 3Ob235/09v; 7Ob143/12y; 2012-11-28): »Der Hinweis auf die Möglichkeit der Streitwertbemängelung gemäß § 7 RATG, wenn der Beklagte die Bewertung durch den Kläger zu hoch oder zu niedrig findet, hilft gerade in dem Fall nicht, in dem der Kläger eine Bewertung schlechthin unterlassen hat und daher für die Wertzuständigkeit gemäß § 56 Abs 2 JN vorzugehen wäre. Wegen der zeitlichen Beschränkung, die Bemängelung der Bewertung habe spätestens bei der ersten mündlichen Streitverhandlung zu erfolgen, kann in Verfahren, die erstmalig in dritter Instanz zu einer Kostenbemessung führen können (§ 50 Abs 2 ASGG), eine Abhilfe durch § 7 RATG nicht erfolgen. Daher kann die Ansicht der Entscheidung 8 ObA 317/94, es sei bei der Kostenbemessung im Fall einer Kündigungsanfechtung der "Zweifelsstreitwert" gemäß § 56 Abs 2 letzter Satz JN statt dessen nach § 14 lit a RATG anzuwenden, nicht mehr aufrechterhalten werden.« Zur fehlenden Bewertung: kein Zweifelswert des § 56 Abs 2 JN; trägt `jnOhneZweifelswert`.
* OGH 3Ob235/09v (ECLI:AT:OGH0002:2010:0030OB00235.09V.0127.000): »In diesem Fall gilt nicht der Zweifelsstreitwert des § 56 Abs 2 JN.« Im Volltext gelesen.
* **RS0128579** (`ECLI:AT:OGH0002:2012:RS0128579`, 7Ob143/12y; 1Ob111/14a; 2014-09-18): »Die anwaltlich vertretene Partei, die ein Außerstreitverfahren einleitet, hat gemäß § 4 RATG im Antrag die Bewertung des Verfahrensgegenstandes vorzunehmen. Wählt die Partei durch Unterlassung der Bewertung im Antrag den Zweifelsstreitwert, so ist sie an diesen gebunden, und zwar solange, bis es über eine abweichende Bewertung einer anderen Partei zu einer einvernehmlichen oder vom Gericht nach § 7 RATG erfolgten Festsetzung der Bemessungsgrundlage kommt. Im außerstreitigen Zweiparteienverfahren, in dem die Parteien von Beginn an anwaltlich vertreten sind, ist aufgrund der vergleichbaren Interessenlagen von der für das streitige Verfahren geltenden Regelung hinsichtlich des Zeitpunkts der abweichenden Bewertung (§ 7 Abs 1 RATG) auszugehen.« Außerstreit: § 14 statt Zweifelswert; Zeitgrenze der Bemängelung.
* **RS0111756** (`ECLI:AT:OGH0002:1999:RS0111756`, 8Ob321/98h; 1999-03-18): »Bei Ansprüchen in ausländischer Währung ist für die Bemessungsgrundlage der Kosten sämtlicher Instanzen der Wechselkurs zum Zeitpunkt des Schlusses der mündlichen Verhandlung erster Instanz maßgeblich. Bei einer echten Valutaschuld ist der Devisenmittelkurs zugrundezulegen.« Abweichende Lesart zum Zeitpunkt des Kurses (`grundlage6OGH`).
* **RS0038783** (`ECLI:AT:OGH0002:1958:RS0038783`, 2Ob301/58; 2Ob11/60; 1Ob415/61; 1961-11-15): »Die Bestimmungen des RATG sind auf Honoraranspruch des Anwaltes gegen seine eigene Partei analog anwendbar. - Klagt der Anwalt seinen Klienten auf Zahlung des Honorars, so ist die Bewertung einer in ausländischer Währung ausgedrückten Kostenbemessungsgrundlage auf den Zeitpunkt der Urteilsfällung (oder des Vergleichs) im Kostenprozeß abzustellen, es sei denn, daß der Anwalt die Anspruchserhebung rechtsmißbräuchlich hinausgezögert hätte.« Im Honorarprozess gegen die eigene Partei: Urteil oder Vergleich im Kostenprozess; nicht modelliert.
* **RS0121989** (`ECLI:AT:OGH0002:2007:RS0121989`, 7Ob37/07b; 6Ob212/08g; 7Ob52/10p; 4Ob203/10x; 9Ob34/10f; 3Ob237/11s; 3Ob189/12h; 3Ob47/14d; 1Ob57/16p; 4Ob85/16b; 5Ob95/18h; 3Ob181/19t; 1Ob49/21v; 2Ob95/22t; 6Ob12/25w; 2025-03-26): »Werden neben dem laufenden Unterhalt rückständige Beträge begehrt, so sind nach § 9 Abs 3 RATG diese nicht in die Bemessungsgrundlage einzurechnen. Es bleibt bei der einfachen Jahresleistung.« Rückstand neben laufendem Unterhalt zählt nicht (`unterhaltMitRueckstand`).
* **RS0130811** (`ECLI:AT:OGH0002:2016:RS0130811`, 6Ob18/16i; 6Ob174/23s; 2023-10-23): »Ist im außerstreitigen Unterhaltsverfahren ausschließlich ein Unterhaltsrückstand gegenständlich, dann ist bei der Kostenentscheidung als Bemessungsgrundlage der Durchschnittsjahresbetrag des Unterhaltsrückstands zugrundezulegen.« Nur Rückstand im Außerstreit: Durchschnittsjahresbetrag.
* **RS0072269** (`ECLI:AT:OGH0002:1968:RS0072269`, 8Ob256/68; 3Ob662/78; 1979-10-03): »Renten sind nur mit dem dreifachen Jahresbetrag zu bewerten; ob im Zeitpunkt der klageweisen Geltendmachung bereits Rückstände vorhanden sind, ist unerheblich.« Renten mit dem Dreifachen, Rückstand unerheblich; entspricht `bewertung9`.
* **RS0035910** (`ECLI:AT:OGH0002:1976:RS0035910`, 8Ob208/76; 8Ob197/79; 1979-11-22): »Zur Ermittlung des Prozeßerfolges und Rechtsmittelerfolges hinsichtlich eines Rentenbegehrens ist dessen Bewertung nach § 58 JN, der Bemessung der Kosten jedoch dessen Bewertung nach § 9 RATG zugrundezulegen.« Für den Erfolg § 58 JN, für die Kosten § 9 RATG: die Werte sind verschieden.
* **RS0127199** (`ECLI:AT:OGH0002:2011:RS0127199`, 7Ob162/11s; 7Ob245/11x; 2012-01-25): »Bei wiederkehrenden Sozialleistungen ergibt sich aus § 77 Abs 2 ASGG, dass sich nicht nur der Kostenersatzanspruch des Versicherten gegenüber dem (Sozial-)Versicherungsträger, sondern aus Rechtsschutzerwägungen und nach dem Normzweck auch der gesetzliche Tarifanspruch des den Versicherten vertretenden Rechtsanwalts nach dem Betrag von (derzeit) 3.600 EUR richten. Die vom Rechtsschutzversicherer gemäß Art 6.6.1. ARB 2003 zu zahlenden angemessenen Kosten des für den Versicherungsnehmer in einer Sozialrechtssache auf wiederkehrende Leistungen (hier: Invaliditätspension) tätigen Rechtsanwalts sind auf der gesetzlichen Bemessungsgrundlage gemäß § 77 Abs 2 ASGG zu berechnen.« Sozialrechtssachen (§ 77 Abs 2 ASGG): nicht modelliert.
* **RS0125846** (`ECLI:AT:OGH0002:2010:RS0125846`, 7Ob34/10s; 4Ob66/10z; 6Ob216/10y; 2Ob230/10b; 3Ob25/11i; 8Ob67/11b; 3Ob126/11t; 2Ob164/12z; 2Ob197/13d; 8ObA69/13z; 2014-06-26): »Für erfolgreiche Einwendungen, die zur Reduktion des Kostenzuspruchs führen, gebührt Kostenersatz auf Basis des § 11 RATG per analogiam nach TP 2.I.1.e) RATG. Die Einwendungen der in der Hauptsache obsiegenden Partei begründen keinen Kostenersatzanspruch, denn § 50 Abs 2 ZPO gilt nur für Rechtsmittel und ist auf Einwendungen nicht anwendbar. Es würde auch den Zweck der Bestimmung, die Kostenentscheidung für das Gericht zu erleichtern, völlig unterlaufen, müsste man hypothetisch nachvollziehen, ob Einwendungen gegen eine der Kostenentscheidung gar nicht zugrunde liegende Kostennote erfolgreich wären.« Zu § 11: nicht gesondert modelliert.
* **RS0126888** (`ECLI:AT:OGH0002:2011:RS0126888`, 2Ob210/10m; 3Ob258/15k; 3Ob118/18a; 2018-08-14): »Bei teilweisem Obsiegen mit einem zweiseitig gewordenen Kostenrekurs sind die Kosten nach den Grundsätzen des § 43 Abs 1 ZPO verhältnismäßig zuzusprechen (Quotenkompensation).« Zu § 11: nicht gesondert modelliert.
* **RS0122796** (`ECLI:AT:OGH0002:2007:RS0122796`, 2Ob135/07b; 1Ob158/10g; 2010-12-15): »Zur Anwendung von § 11 RATG kommt es bei der Kostenentscheidung nur dann, wenn der Rechtsmittelwerber eine Berufung in der Hauptsache unterlässt und lediglich Kostenrekurs erhebt.« Zu § 11: nicht gesondert modelliert.

## Spannungen

### Ohne Bewertung: Verweis auf die JN oder Auffangwert des § 14
**Art:** Einschränkung

**Wortlaut:** § 4: „Soweit im Folgenden nicht anderes bestimmt wird, richtet sich die Bemessungsgrundlage (§ 3) nach den Vorschriften der §§ 54 bis 59 der Jurisdiktionsnorm“ (`NOR40047100`). Auf den Vorbehalt stützt sich OGH 8 ObA 61/98y: § 14 ist eine solche andere Bestimmung.

**Rechtsprechung:** OGH 3Ob235/09v, 27. Jänner 2010: »In diesem Fall gilt nicht der Zweifelsstreitwert des § 56 Abs 2 JN.« Ebenso **RS0109658**.

**Modell:** folgt dem OGH; `ratg4_ohne_bewertung_ogh_gegen_wortlaut` zeigt den Unterschied zum Zweifelswert des § 56 Abs 2 JN.

### Zeitpunkt des Umrechnungskurses
**Art:** Einschränkung

**Wortlaut:** § 6: „im Zeitpunkt der Entscheidung oder des Vergleiches über die Verpflichtung zum Kostenersatz“ (`NOR40016645`)

**Rechtsprechung:** OGH 8 Ob 321/98h, 18. März 1999, **RS0111756**: »der Wechselkurs zum Zeitpunkt des Schlusses der mündlichen Verhandlung erster Instanz maßgeblich.« § 8 Abs 4 setzt Kursänderungen im Instanzenzug voraus.

**Modell:** `grundlage6` folgt dem Wortlaut, `grundlage6OGH` dem OGH; `ratg4_kurs_wortlaut_gegen_ogh` zeigt den Unterschied.

## Befunde

* **Befund:** Bei einer Teilklage zählt für das Anwaltshonorar nur der eingeklagte Teil, für die Zuständigkeit nach der JN die ganze
  Forderung (`ratg4_teilklage`).
* **Befund:** Kindes- und Ehegattenunterhalt zählt mit einer Jahresleistung, Versorgung und Renten mit dreien
  (`ratg9_unterhalt_ein_drittel`).
* **Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
  * § 9 Abs 3 verweist für kürzere Zeiträume auf Abs 1 letzter Satz; ob dort unter einem oder unter drei Jahren gemeint ist, bleibt
    offen, wenn die Ergebnisse auseinandergehen (`ratg9_grenzmonate`). Für ‚unter einem Jahr‘ spricht, dass bei ‚unter drei
    Jahren‘ ein befristeter Anspruch mehr wert wäre als derselbe unbefristete; der Wortlaut entscheidet das nicht.

## Annahmen

* Die Bewertung nach der JN (Eingabe) und der Antragswert sind Eingaben; welche Sonderregel nach §§ 5 bis 13 zutrifft, bestimmt die Wahl der Funktion.
* Ein Kostenersatz, der gegeneinander aufzuheben ist, ergibt bei der Kostenbestimmung keine Grundlage (§ 11 Abs 1 erster Halbsatz);
  2005 bis 2007 auch beim Kostenrekurs.
* Die Übergangsregeln (`Uebergang`): §§ 4, 5 Abs 1 und 11 nach dem Tag des Anhängigwerdens; die Fassung des § 11 von 2007 nach dem
  Tag der Einbringung des Antrags oder Rekurses; § 5 Abs 2 und § 14 nach dem Tag der Leistung.

## Nicht modelliert

* Die Fassungen vor 2005 (§§ 4, 5, 11) und vor 2002 (§ 14).
* Die Aufteilung nach § 5 Abs 2 Satz 3 wird nur als Anteil gerechnet, nicht in Euro.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4–6, 9, 11, 14 RATG, OGH RS0109658, RS0111756, RS0121989 | `ratg4_auffangwerte`, `ratg4_ohne_bewertung_ogh_gegen_wortlaut`, `ratg9_unterhalt`, `ratg11_hundert_euro`

namespace AustrianLawLean.RATG.Bemessungsgrundlage

open AustrianLawLean.Grundlagen

/-- Vor dem 1. Jänner 2005 rechnet das Modell nicht. Bei den §§ 4, 5 Abs 1 und 11 ist der maßgebliche Tag der, an dem die Sache
    anhängig wurde (Art 10 § 2 Abs 4 BGBl. I Nr. 113/2003), bei § 5 Abs 2 der Tag der Leistung. -/
def ab2005 (tag : Datum) : Bool := Datum.le ⟨2005, 1, 1⟩ tag

/-! ## § 14: Auffangwerte -/

/-- Vor welchem Gericht die Sache ist; bestimmt die Werte der §§ 12 und 14. -/
inductive Gericht where
  | gerichtshofSenat
  | gerichtshofEinzelrichter
  | bezirksgericht
  deriving DecidableEq, Repr

/-- § 14 in der Fassung des BRÄG 2020 für Leistungen nach dem 31. März 2020 (§ 26a Abs 2), davor die frühere Fassung (seit 2002), in
    Cent; vor 2002 `none`.
@key 10002143/p14@NOR40221902/t1 -/
def wert14 (leistung : Datum) (g : Gericht) : Option Nat :=
  if Datum.lt leistung ⟨2002, 1, 1⟩ then none
  else if Datum.le leistung ⟨2020, 3, 31⟩ then
    some (match g with | .gerichtshofSenat => 2180000 | .gerichtshofEinzelrichter => 727000 | .bezirksgericht => 73000)
  else
    some (match g with | .gerichtshofSenat => 2400000 | .gerichtshofEinzelrichter => 1000000 | .bezirksgericht => 100000)

/-! ## § 4: Verweis auf die JN -/

inductive Verfahrensart where
  | streitig
  | ausserstreitig
  deriving DecidableEq, Repr

/-- Was die §§ 4 und 14 als Bemessungsgrundlage ergeben. -/
inductive Grundlage where
  | wert (cent : Nat)
  | nichtErmittelbar
  | vorDerFassung
  deriving DecidableEq, Repr

/-- § 4: Ein Geldbetrag ist selbst der Wert. Ist der Gegenstand keiner, gilt im streitigen Verfahren die Bewertung nach den
    §§ 54 bis 59 JN, im außerstreitigen der Wert, den die Partei im Antrag bezeichnet hat. Sonderregeln (§§ 5 bis 13) gehen vor und
    sind eigene Funktionen; sie sind hier nicht enthalten. `jnBewertung` ist die Bewertung ohne den Zweifelswert des § 56 Abs 2 JN
    (siehe `jnOhneZweifelswert`).
@key 10002143/p4/t1 -/
def grundlage4 (anhaengig : Datum) (verfahren : Verfahrensart) (geldbetrag jnBewertung antragswert : Option Nat) : Grundlage :=
  if !ab2005 anhaengig then .vorDerFassung
  else
    match geldbetrag with
    | some g => .wert g
    | none =>
      match (match verfahren with | .streitig => jnBewertung | .ausserstreitig => antragswert) with
      | some w => .wert w
      | none => .nichtErmittelbar

/-- Die Bewertung der JN, die der OGH für das RATG verwendet (RS0109658, 3 Ob 235/09v): die angebotene Geldsumme oder die Bewertung
    des Klägers, ohne den Zweifelswert des § 56 Abs 2 JN. -/
def jnOhneZweifelswert (alternativeGeldsumme bewertung : Option Nat) : Option Nat :=
  alternativeGeldsumme.or bewertung

/-- Die Bemessungsgrundlage aus § 4 mit dem Auffangwert des § 14. `none`: vor der gelesenen Fassung. -/
def bemessungsgrundlage (anhaengig leistung : Datum) (verfahren : Verfahrensart) (g : Gericht)
    (geldbetrag jnBewertung antragswert : Option Nat) : Option Nat :=
  match grundlage4 anhaengig verfahren geldbetrag jnBewertung antragswert with
  | .wert w => some w
  | .nichtErmittelbar => wert14 leistung g
  | .vorDerFassung => none

/-! ## § 5: Teilforderung, Saldo und Exszindierung -/

/-- Was begehrt wird. -/
inductive Begehren where
  | teilKapital (begehrt gesamt : Nat)
  | ueberschuss (begehrterUeberschuss eigeneForderung gegenForderung : Nat)
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Maßgebend ist nur der begehrte Teil oder der begehrte Überschuss, nicht die ganze Forderung.
@key 10002143/p5/abs1/satz1
@key 10002143/p5/abs1/satz2 -/
def grundlage5Abs1 (anhaengig : Datum) : Begehren → Option Nat
  | .teilKapital begehrt _ => if ab2005 anhaengig then some begehrt else none
  | .ueberschuss ueber _ _ => if ab2005 anhaengig then some ueber else none

/-- § 5 Abs 2 Satz 1: Exszindierungsklage (§ 37 EO): der Anspruch, wegen dessen Exekution geführt wird, oder der geringere Wert der
    Sachen.
@key 10002143/p5/abs2/satz1 -/
def exszindierung (leistung : Datum) (anspruch sachwert : Nat) : Option Nat :=
  if ab2005 leistung then some (min anspruch sachwert) else none

/-- § 5 Abs 2 Satz 2: gegen mehrere Beklagte mit einer Kostenentscheidung; gemeinschaftliche Leistungen nach dem höchsten Anspruch
    oder dem geringeren Sachwert. `none`: vor der Fassung, keine Ansprüche oder keine gemeinsame Kostenentscheidung (dann regelt der
    Satz nichts).
@key 10002143/p5/abs2/satz2 -/
def exszindierungGemeinschaftlich (leistung : Datum) (eineKostenentscheidung : Bool) (ansprueche : List Nat) (sachwert : Nat) :
    Option Nat :=
  if !ab2005 leistung || !eineKostenentscheidung || ansprueche.isEmpty then none
  else some (min (ansprueche.foldl max 0) sachwert)

/-- § 5 Abs 2 Satz 3: Anteile der Beklagten an den Kosten nach dem Verhältnis ihrer maßgebenden Streitwerte. `none`: alle null.
@key 10002143/p5/abs2/satz3 -/
def kostenAnteile (ansprueche : List Nat) (sachwert : Nat) : Option (List Rat) :=
  let werte := ansprueche.map (min · sachwert)
  if werte.sum = 0 then none else some (werte.map fun w : Nat => (w : Rat) / (werte.sum : Rat))

/-! ## § 6: Ausländische Währung -/

/-- Der Zeitpunkt der Entscheidung oder des Vergleiches über die Verpflichtung zum Kostenersatz. -/
inductive Kostentitel where
  | entscheidung (tag : Datum)
  | vergleich (tag : Datum)
  deriving DecidableEq, Repr

def Kostentitel.tag : Kostentitel → Datum
  | .entscheidung t | .vergleich t => t

/-- § 6 nach dem Wortlaut: Betrag in Fremdwährungseinheiten mal dem Kurs am Tag der Entscheidung oder des Vergleiches über den
    Kostenersatz, in Cent.
@key 10002143/p6/t1 -/
def grundlage6 (betrag : Nat) (kursCentJeEinheit : Datum → Rat) (titel : Kostentitel) : Rat :=
  (betrag : Rat) * kursCentJeEinheit titel.tag

/-- Lesart des OGH (RS0111756): Kurs zum Schluss der mündlichen Verhandlung erster Instanz, auch für das Rechtsmittelverfahren. -/
def grundlage6OGH (betrag : Nat) (kursCentJeEinheit : Datum → Rat) (schlussVerhandlungErsteInstanz : Datum) : Rat :=
  (betrag : Rat) * kursCentJeEinheit schlussVerhandlungErsteInstanz

/-! ## § 9: Unterhalt, Versorgung, Renten -/

/-- Die Ansprüche, die § 9 nennt. -/
inductive Anspruchsart where
  | unterhaltOderVersorgung
  | renteKoerperschadenOderToetung
  | ehegattenunterhalt
  | kindesunterhalt
  | einstweiligerEheOderKindesunterhalt
  | andereWiederkehrende
  deriving DecidableEq, Repr

/-- Für welche Zeit der Anspruch geltend gemacht wird. -/
inductive Zeitraum where
  | unbefristet
  | befristet (monate summe : Nat)
  deriving DecidableEq, Repr

/-- Neu gefordert oder Erhöhung bzw. Verminderung eines bestehenden Betrags (jeweils Jahresleistung in Cent). -/
inductive Forderung where
  | neu (jahresleistung : Nat)
  | aenderung (altJahr neuJahr : Nat)
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Bei Erhöhung oder Verminderung zählt die Jahresleistung der Änderung. -/
def Forderung.jahresleistung : Forderung → Nat
  | .neu j => j
  | .aenderung a n => if a ≤ n then n - a else a - n

inductive Bewertung9 where
  | wert (cent : Nat)
  | offen
  | nichtInParagraf9
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 1 und 2: dreifache Jahresleistung; für weniger als drei Jahre der beanspruchte Gesamtbetrag. -/
private def dreifach (jahr : Nat) : Zeitraum → Bewertung9
  | .unbefristet => .wert (3 * jahr)
  | .befristet monate summe => if monate < 36 then .wert summe else .wert (3 * jahr)

/-- § 9 Abs 3: einfache Jahresleistung; ‚Abs. 1 letzter Satz‘ gilt sinngemäß. Ob die kürzere Zeit dann unter einem Jahr oder unter drei
    Jahren liegt, sagt der Text nicht: Wo beide Lesarten dasselbe ergeben, der Wert, sonst offen. -/
private def einfach (jahr : Nat) : Zeitraum → Bewertung9
  | .unbefristet => .wert jahr
  | .befristet monate summe =>
    let unterEinemJahr := if monate < 12 then summe else jahr
    let unterDreiJahren := if monate < 36 then summe else jahr
    if unterEinemJahr = unterDreiJahren then .wert unterEinemJahr else .offen

/-- § 9 Abs 1 bis 3.
@key 10002143/p9/abs1/satz1
@key 10002143/p9/abs1/satz2
@key 10002143/p9/abs2
@key 10002143/p9/abs3 -/
def bewertung9 (art : Anspruchsart) (forderung : Forderung) (zeitraum : Zeitraum) : Bewertung9 :=
  match art with
  | .unterhaltOderVersorgung | .renteKoerperschadenOderToetung => dreifach forderung.jahresleistung zeitraum
  | .ehegattenunterhalt | .kindesunterhalt | .einstweiligerEheOderKindesunterhalt => einfach forderung.jahresleistung zeitraum
  | .andereWiederkehrende => .nichtInParagraf9

/-- Kindes- oder Ehegattenunterhalt mit Rückstand: Neben laufendem Unterhalt zählt der Rückstand nicht (RS0121989); ist im
    Außerstreitverfahren nur ein Rückstand strittig, zählt sein Durchschnittsjahresbetrag (RS0130811). Sonst offen. -/
def unterhaltMitRueckstand (laufend : Option Nat) (rueckstand durchschnittJahr : Nat) (verfahren : Verfahrensart) : Option Nat :=
  match laufend with
  | some j => some j
  | none =>
    if rueckstand = 0 then none
    else match verfahren with
      | .ausserstreitig => some durchschnittJahr
      | .streitig => none

/-! ## § 11: Kosten als Gegenstand -/

inductive Kostenantrag where
  | kostenbestimmung
  | kostenrekurs
  deriving DecidableEq, Repr

inductive Gegenueber where
  | gegner
  | eigenePartei
  deriving DecidableEq, Repr

inductive Grundlage11 where
  | wert (cent : Nat)
  | nurBarauslagen
  | kostenAufgehoben
  | nichtGerechnet
  deriving DecidableEq, Repr

/-- § 11: Seit 2008 der beantragte Betrag (Abs 1 Satz 1 und 2); 2005 bis 2007 gegenüber dem Gegner der ersiegte, gegenüber der
    eigenen Partei der beantragte Betrag. Bei höchstens 100 Euro nur Barauslagen im Verhältnis des Obsiegens (Abs 2). Sind die
    Kosten gegeneinander aufzuheben, ist nach Abs 1 keine Grundlage anzusetzen: seit 2008 beim Antrag auf Kostenbestimmung, 2005 bis
    2007 auch beim Kostenrekurs, weil der Vorbehalt damals für beide in einem Satz stand. Ob die Fassung 2008 oder die von 2005 gilt,
    richtet sich nach dem Tag, an dem der Antrag auf Kostenbestimmung oder der Kostenrekurs bei Gericht eingebracht wurde (Art 17 § 16
    BGBl. I Nr. 111/2007); ist die Sache vor 2005 anhängig geworden: nicht gerechnet.
@key 10002143/p11@NOR40095124/abs1/satz1
@key 10002143/p11@NOR40095124/abs1/satz2
@key 10002143/p11@NOR40095124/abs2 -/
def grundlage11 (anhaengig eingebracht : Datum) (antrag : Kostenantrag) (wem : Gegenueber) (gegeneinanderAufzuheben : Bool)
    (beantragt ersiegt : Nat) : Grundlage11 :=
  if !ab2005 anhaengig then .nichtGerechnet
  else if gegeneinanderAufzuheben && (antrag == .kostenbestimmung || Datum.lt eingebracht ⟨2008, 1, 1⟩) then .kostenAufgehoben
  else if beantragt ≤ 10000 then .nurBarauslagen
  else if Datum.lt eingebracht ⟨2008, 1, 1⟩ && wem == .gegner then .wert ersiegt
  else .wert beantragt

/-! ## Sätze -/

/-- Die Übergangsbestimmungen: §§ 4, 5 Abs 1 und 11 nach dem Tag, an dem die Sache anhängig wurde; § 14 nach dem Tag der Leistung;
    § 11 in der Fassung 2008 nach dem Tag der Einbringung. -/
theorem ratg4_uebergang :
    bemessungsgrundlage ⟨2004, 12, 31⟩ ⟨2026, 1, 1⟩ .streitig .bezirksgericht (some 500) none none = none ∧
      bemessungsgrundlage ⟨2005, 1, 1⟩ ⟨2026, 1, 1⟩ .streitig .bezirksgericht none none none = some 100000 ∧
      bemessungsgrundlage ⟨2005, 1, 1⟩ ⟨2019, 1, 1⟩ .streitig .bezirksgericht none none none = some 73000 ∧
      grundlage11 ⟨2005, 6, 1⟩ ⟨2008, 1, 1⟩ .kostenrekurs .gegner false 50000 20000 = .wert 50000 ∧
      grundlage11 ⟨2005, 6, 1⟩ ⟨2007, 12, 31⟩ .kostenrekurs .gegner false 50000 20000 = .wert 20000 ∧
      grundlage11 ⟨2004, 12, 31⟩ ⟨2026, 1, 1⟩ .kostenrekurs .gegner false 50000 20000 = .nichtGerechnet := by decide

/-- § 14 an den Grenzen: bis 31. März 2020 die alten, ab 1. April 2020 die neuen Werte; vor 2002 keine Antwort. -/
theorem ratg4_auffangwerte :
    wert14 ⟨2020, 3, 31⟩ .gerichtshofSenat = some 2180000 ∧ wert14 ⟨2020, 4, 1⟩ .gerichtshofSenat = some 2400000 ∧
      wert14 ⟨2020, 3, 31⟩ .gerichtshofEinzelrichter = some 727000 ∧ wert14 ⟨2020, 4, 1⟩ .gerichtshofEinzelrichter = some 1000000 ∧
      wert14 ⟨2020, 3, 31⟩ .bezirksgericht = some 73000 ∧ wert14 ⟨2020, 4, 1⟩ .bezirksgericht = some 100000 ∧
      wert14 ⟨2001, 12, 31⟩ .bezirksgericht = none ∧ wert14 ⟨2002, 1, 1⟩ .bezirksgericht = some 73000 := by decide

/-- § 4: Der Geldbetrag zählt selbst; sonst im streitigen Verfahren die Bewertung nach der JN, im außerstreitigen die des
    Antrags; fehlt sie, greift § 14. -/
theorem ratg4_verweis :
    grundlage4 ⟨2026, 1, 1⟩ .streitig (some 500) (some 700) (some 900) = .wert 500 ∧
      grundlage4 ⟨2026, 1, 1⟩ .streitig none (some 700) (some 900) = .wert 700 ∧
      grundlage4 ⟨2026, 1, 1⟩ .ausserstreitig none (some 700) (some 900) = .wert 900 ∧
      grundlage4 ⟨2026, 1, 1⟩ .ausserstreitig none (some 700) none = .nichtErmittelbar ∧
      grundlage4 ⟨2004, 12, 31⟩ .streitig (some 500) none none = .vorDerFassung ∧
      grundlage4 ⟨2005, 1, 1⟩ .streitig (some 500) none none = .wert 500 ∧
      bemessungsgrundlage ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .streitig .bezirksgericht none none none = some 100000 ∧
      bemessungsgrundlage ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .streitig .bezirksgericht none (some 700) none = some 700 ∧
      bemessungsgrundlage ⟨2004, 12, 31⟩ ⟨2004, 12, 31⟩ .streitig .bezirksgericht (some 500) none none = none := by decide

/-- Die Abweichung: Nach dem Wortlaut der JN (§ 56 Abs 2 Satz 3) wäre eine unbewertete Klage mit 5 000 Euro zu bewerten, nach dem
    OGH mit dem Wert des § 14, hier 1 000 Euro beim Bezirksgericht und 10 000 beim Einzelrichter. -/
theorem ratg4_ohne_bewertung_ogh_gegen_wortlaut :
    AustrianLawLean.JN.Streitwert.wertOhneGeldbetrag ⟨2026, 1, 1⟩ none none true false = some 500000 ∧
      bemessungsgrundlage ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .streitig .bezirksgericht none (jnOhneZweifelswert none none) none = some 100000 ∧
      bemessungsgrundlage ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .streitig .gerichtshofEinzelrichter none (jnOhneZweifelswert none none) none = some 1000000 ∧
      jnOhneZweifelswert (some 100) (some 200) = some 100 ∧ jnOhneZweifelswert none (some 200) = some 200 := by decide

/-- § 5 Abs 1 geht § 55 Abs 3 JN vor: Bei einer Teilklage über 3 000 von 20 000 Euro zählt für den Tarif nur der Teil, für die
    Zuständigkeit nach der JN die ganze Forderung. -/
theorem ratg4_teilklage :
    grundlage5Abs1 ⟨2026, 1, 1⟩ (.teilKapital 300000 2000000) = some 300000 ∧
      AustrianLawLean.JN.Streitwert.wertBeiTeilforderung .zustaendigkeit 300000 2000000 = some 2000000 ∧
      grundlage5Abs1 ⟨2026, 1, 1⟩ (.ueberschuss 150000 500000 300000) = some 150000 ∧
      grundlage5Abs1 ⟨2004, 12, 31⟩ (.teilKapital 1 2) = none ∧ grundlage5Abs1 ⟨2005, 1, 1⟩ (.teilKapital 1 2) = some 1 := by decide

/-- § 5 Abs 1: Wie groß die ganze Forderung oder die Gegenforderung ist, ist unerheblich. -/
theorem ratg4_gesamtforderung_unerheblich (t : Datum) (b g h : Nat) :
    grundlage5Abs1 t (.teilKapital b g) = grundlage5Abs1 t (.teilKapital b h) ∧
      grundlage5Abs1 t (.ueberschuss b g h) = grundlage5Abs1 t (.ueberschuss b h g) := ⟨rfl, rfl⟩

/-- § 5 Abs 2: der kleinere Wert; bei mehreren Beklagten der höchste Anspruch oder der geringere Sachwert, die Kosten im
    Verhältnis der Streitwerte. -/
theorem ratg4_exszindierung :
    exszindierung ⟨2026, 1, 1⟩ 1000000 800000 = some 800000 ∧ exszindierung ⟨2026, 1, 1⟩ 700000 800000 = some 700000 ∧
      exszindierungGemeinschaftlich ⟨2026, 1, 1⟩ true [300000, 900000] 800000 = some 800000 ∧
      exszindierungGemeinschaftlich ⟨2026, 1, 1⟩ true [300000, 900000] 2000000 = some 900000 ∧
      exszindierungGemeinschaftlich ⟨2026, 1, 1⟩ false [300000] 800000 = none ∧
      exszindierungGemeinschaftlich ⟨2026, 1, 1⟩ true [] 800000 = none ∧
      exszindierungGemeinschaftlich ⟨2004, 12, 31⟩ true [300000] 800000 = none ∧
      exszindierung ⟨2004, 12, 31⟩ 1 2 = none := by decide

theorem ratg4_anteile :
    kostenAnteile [300000, 900000] 800000 = some [3 / 11, 8 / 11] ∧ kostenAnteile [] 800000 = none ∧
      kostenAnteile [300000, 100000] 2000000 = some [3 / 4, 1 / 4] := by decide +kernel

/-- § 6: Wortlaut und OGH gehen auseinander, sobald sich der Kurs zwischen Verhandlungsschluss und Kostenentscheidung ändert. -/
theorem ratg4_kurs_wortlaut_gegen_ogh :
    let kurs : Datum → Rat := fun t => if t = ⟨2026, 3, 1⟩ then 90 else 100
    grundlage6 1000 kurs (.entscheidung ⟨2026, 6, 1⟩) = 100000 ∧ grundlage6OGH 1000 kurs ⟨2026, 3, 1⟩ = 90000 ∧
      grundlage6 1000 kurs (.vergleich ⟨2026, 3, 1⟩) = 90000 := by decide +kernel

/-- § 9 Abs 1 und 2: dreifache Jahresleistung, unter drei Jahren der Gesamtbetrag, ab drei Jahren wieder das Dreifache; bei einer
    Änderung die Differenz. -/
theorem ratg9_renten :
    bewertung9 .renteKoerperschadenOderToetung (.neu 100000) .unbefristet = .wert 300000 ∧
      bewertung9 .unterhaltOderVersorgung (.neu 100000) (.befristet 35 290000) = .wert 290000 ∧
      bewertung9 .unterhaltOderVersorgung (.neu 100000) (.befristet 36 300000) = .wert 300000 ∧
      bewertung9 .unterhaltOderVersorgung (.aenderung 100000 150000) .unbefristet = .wert 150000 ∧
      bewertung9 .unterhaltOderVersorgung (.aenderung 150000 100000) .unbefristet = .wert 150000 ∧
      bewertung9 .andereWiederkehrende (.neu 100000) .unbefristet = .nichtInParagraf9 := by decide

/-- § 9 Abs 3: Ehegatten- und Kindesunterhalt zählt einfach, auch der einstweilige; unter einem Jahr die Summe, über drei Jahren die
    Jahresleistung, dazwischen offen, wenn die beiden Lesarten auseinandergehen. -/
theorem ratg9_unterhalt :
    bewertung9 .kindesunterhalt (.neu 600000) .unbefristet = .wert 600000 ∧
      bewertung9 .ehegattenunterhalt (.neu 600000) (.befristet 11 550000) = .wert 550000 ∧
      bewertung9 .einstweiligerEheOderKindesunterhalt (.neu 600000) (.befristet 12 600000) = .wert 600000 ∧
      bewertung9 .kindesunterhalt (.neu 600000) (.befristet 24 1200000) = .offen ∧
      bewertung9 .kindesunterhalt (.neu 600000) (.befristet 36 1800000) = .wert 600000 ∧
      bewertung9 .kindesunterhalt (.aenderung 600000 720000) .unbefristet = .wert 120000 := by decide

/-- Für Unterhalt genügt eine Jahresleistung, wo Versorgungsbeträge dreifach zählen. -/
theorem ratg9_unterhalt_ein_drittel (j : Nat) :
    bewertung9 .kindesunterhalt (.neu j) .unbefristet = .wert j ∧
      bewertung9 .unterhaltOderVersorgung (.neu j) .unbefristet = .wert (3 * j) := ⟨rfl, rfl⟩

/-- RS0121989 und RS0130811. -/
theorem ratg9_rueckstand :
    unterhaltMitRueckstand (some 600000) 900000 450000 .ausserstreitig = some 600000 ∧
      unterhaltMitRueckstand none 900000 450000 .ausserstreitig = some 450000 ∧
      unterhaltMitRueckstand none 900000 450000 .streitig = none ∧
      unterhaltMitRueckstand none 0 450000 .ausserstreitig = none := by decide

/-- § 9 an den Grenzen von 12 und 36 Monaten mit einer Summe, die von der Jahresleistung abweicht; § 5 Abs 2 ohne Anspruch über
    null. -/
theorem ratg9_grenzmonate :
    bewertung9 .unterhaltOderVersorgung (.neu 100000) (.befristet 36 310000) = .wert 300000 ∧
      bewertung9 .kindesunterhalt (.neu 600000) (.befristet 12 550000) = .offen ∧
      bewertung9 .kindesunterhalt (.neu 600000) (.befristet 35 1700000) = .offen ∧
      exszindierungGemeinschaftlich ⟨2026, 1, 1⟩ true [0] 5 = some 0 := by decide

/-- § 11 Abs 2 an der Grenze: 100,00 Euro nur Barauslagen, 100,01 Euro Wert. -/
theorem ratg11_hundert_euro :
    grundlage11 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .kostenrekurs .gegner false 10000 10000 = .nurBarauslagen ∧
      grundlage11 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .kostenrekurs .gegner false 10001 5000 = .wert 10001 ∧
      grundlage11 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .kostenbestimmung .gegner true 10001 0 = .kostenAufgehoben ∧
      grundlage11 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .kostenrekurs .gegner true 10001 0 = .wert 10001 ∧
      grundlage11 ⟨2004, 12, 31⟩ ⟨2004, 12, 31⟩ .kostenrekurs .gegner false 20000 0 = .nichtGerechnet := by decide

/-- § 11 Abs 1 am Stichtag: Kosten, die gegeneinander aufzuheben sind, geben 2007 auch beim Kostenrekurs keine Grundlage, 2008
    nur beim Antrag auf Kostenbestimmung. -/
theorem ratg11_aufhebung :
    grundlage11 ⟨2007, 12, 31⟩ ⟨2007, 12, 31⟩ .kostenrekurs .gegner true 50000 20000 = .kostenAufgehoben ∧
      grundlage11 ⟨2007, 12, 31⟩ ⟨2007, 12, 31⟩ .kostenrekurs .eigenePartei true 50000 20000 = .kostenAufgehoben ∧
      grundlage11 ⟨2008, 1, 1⟩ ⟨2008, 1, 1⟩ .kostenrekurs .gegner true 50000 20000 = .wert 50000 ∧
      grundlage11 ⟨2007, 12, 31⟩ ⟨2007, 12, 31⟩ .kostenbestimmung .gegner true 50000 20000 = .kostenAufgehoben ∧
      grundlage11 ⟨2008, 1, 1⟩ ⟨2008, 1, 1⟩ .kostenbestimmung .gegner true 50000 20000 = .kostenAufgehoben := by decide

/-- § 11 bis Ende 2007: gegenüber dem Gegner zählte der ersiegte Betrag, seit 2008 der beantragte. -/
theorem ratg11_fassungen :
    grundlage11 ⟨2007, 12, 31⟩ ⟨2007, 12, 31⟩ .kostenrekurs .gegner false 50000 20000 = .wert 20000 ∧
      grundlage11 ⟨2008, 1, 1⟩ ⟨2008, 1, 1⟩ .kostenrekurs .gegner false 50000 20000 = .wert 50000 ∧
      grundlage11 ⟨2007, 12, 31⟩ ⟨2007, 12, 31⟩ .kostenrekurs .eigenePartei false 50000 20000 = .wert 50000 ∧
      grundlage11 ⟨2005, 1, 1⟩ ⟨2005, 1, 1⟩ .kostenrekurs .gegner false 50000 20000 = .wert 20000 := by decide

end AustrianLawLean.RATG.Bemessungsgrundlage
