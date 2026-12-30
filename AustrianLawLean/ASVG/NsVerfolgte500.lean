import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Zuschlaege113
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Begünstigungen für Geschädigte aus politischen oder religiösen Gründen oder aus Gründen der Abstammung (§§ 500 bis 506 ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 500 (`NOR12094098`), § 501
(`NOR12094099`), § 502 (`NOR40275010`), § 503 (`NOR12094101`), § 506 (`NOR12094104`).
Beitrag 2027: BGBl. II Nr. 386/2026 (§ 2 Z 72: § 502 Abs 4, 47,45 € wird zu 49,63 €),
https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html.

Es geht um Verfolgte des Nationalsozialismus und ihre Hinterbliebenen. Die Verfolgungsgründe stehen nur in den Worten des Gesetzes.

Zitate:
* **§ 500 ASVG:** „Personen, die in der Zeit vom 4. März 1933 bis 9. Mai 1945 aus politischen Gründen – außer wegen nationalsozialistischer Betätigung – oder religiösen Gründen oder aus Gründen der Abstammung in ihren sozialversicherungsrechtlichen Verhältnissen einen Nachteil erlitten haben, werden nach Maßgabe der Bestimmungen der §§ 501, 502 Abs. 1 bis 3 und 5 und 506, Personen, die aus den angeführten Gründen ausgewandert sind, nach den §§ 502 Abs. 4 bis 6, 503 und 506 begünstigt.“
* **§ 501 Abs 2 ASVG:** „ab dem Zeitpunkt, in dem sie aberkannt oder zum Ruhen gebracht worden sind, frühestens jedoch ab dem 4. März 1933, nachzuzahlen.“
* **§ 502 Abs 1 ASVG:** „gelten für Personen, die vorher in der Zeit seit dem 1. Juli 1927 Beitragszeiten gemäß § 226, Ersatzzeiten gemäß §§ 228 oder 229 oder Zeiten nach dem Auslandsrenten-Übernahmegesetz, BGBl. Nr. 290/1961, erworben haben, als Pflichtbeitragszeiten mit der höchstzulässigen Beitragsgrundlage“
* **§ 502 Abs 4 ASVG:** „können für die Zeiten der Auswanderung, längstens aber für die Zeit bis 31. März 1959, Beiträge nachentrichten.“
* **§ 502 Abs 6 ASVG:** „Abs. 1 und 4 gelten auch für Personen, die vor der Haft, Strafe, Anhaltung, Arbeitslosigkeit, Ausbürgerung oder Auswanderung aus Gründen, auf die der (die) Betreffende keinen Einfluß hatte, keine Beitragszeiten gemäß § 226 oder Ersatzzeiten gemäß den §§ 228 und 229 zurückgelegt haben“
* **§ 506 Abs 2 ASVG:** „beginnt die Leistung mit dem Ablauf des Monates, in dem der Versicherungsfall eingetreten und die Leistungsvoraussetzungen erfüllt sind, frühestens jedoch ab 1. Mai 1945“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH-Rechtssätze (RIS Justiz) und VwGH (Rechtssätze, abgefragt am 30. Dezember 2026; § 500: 235, § 502: 460, § 506: 30 Treffer; bei §§ 500 und 502 nur
die ersten 20 gesichtet). VfGH: §§ 500 und 502 je drei, § 506 ein Treffer, nur dem Titel nach gesehen.

Gelesen:
* VwGH `ECLI:AT:VWGH:2004:2002080231.X01`: »Die politischen Gründe des § 500 ASVG umfassen auch die Gründe der Nationalität (Hinweis E 19. September 1989, 88/08/0102).«
* VwGH `ECLI:AT:VWGH:2004:2002080231.X03` (Auswanderung nach § 502 Abs 4): »eine gleichsam typisierte (d.h. ohne dass eine Untersuchung der jeweils konkreten und individuellen Motive stattfinden muss) und allgemeine, wenngleich noch nicht verwirklichte Gefahr der Verfolgung durch staatliche Organe (z.B. für Personen jüdischer Abstammung oder für Funktionäre politischer Parteien)«
* VwGH `ECLI:AT:VWGH:2010:2009080016.X01`: »Dieser der Auswanderung gleichzusetzende, von der Rechtsprechung herausgebildete Tatbestand der verhinderten Rückkehr kann nur dann angenommen werden, wenn jemand nur durch die Ereignisse des 13. März 1938 an der Rückkehr nach Österreich gehindert wurde.«
* VwGH `ECLI:AT:VWGH:2010:2009080016.X03`: »Unter dem "Gebiet der Republik Österreich" ist Österreich in seinen heutigen Grenzen zu verstehen.«
* VwGH `ECLI:AT:VWGH:1987:1985080161.X01`: »Die in § 502 Abs 1 erster Satz ASVG genannten Ersatzzeiten gem § 229 ASVG müssen schon vor den in § 502 Abs 1 ASVG angeführten Zeiten einer Untersuchungshaft, Verbüßung einer Freiheitsstrafe, Anhaltung, Arbeitslosigkeit oder Ausbürgerung zurückgelegt worden sein.«
* VwGH `ECLI:AT:VWGH:1988:1987080254.X01`: »Zeiten eines Lehrverhältnisses im Ausland sind nicht als Zeiten der Arbeitslosigkeit im Ausland zu begünstigen.«
* OGH RS0085654: »Ein Begünstigungswerber, der seinen Anspruch im Sinne des § 502 Abs 4 ASVG nur aus einer Auswanderung (in der Zeit vom 04.03.1933 bis 09.05.1945) aus Gründen des § 500 ableitet, ist nicht verhalten, eine Bescheinigung im Sinne des § 506 Abs 3 beizubringen.«
* OGH RS0083178: »Bei Anträgen auf die Begünstigung nach § 503 ASVG beginnt die Leistung ohne Rücksicht auf den Tag der späteren Antragstellung mit dem Ablauf des Monates, in dem der Versicherungsfall eingetreten und die Leistungsvoraussetzungen erfüllt sind.«
* OGH RS0085684: »Den Gerichten ist eine Prüfung der Frage, ob die Voraussetzungen für eine Begünstigung vorliegen, entzogen.«
* OGH RS0085658: »Eine Auswanderung vor dem 09.05.1945 schließt die Anwendung der Begünstigung nach § 502 Abs 5 ASVG nur dann aus, wenn die Auswanderung erfolgreich in dem Sinne war, daß der Emigrant endgültig von der Gefahr einer nationalsozialistischen Verfolgung gerettet war.«
* OGH RS0106516: »Die Voraussetzungen für die Begünstigung (nach den §§ 500 ff ASVG und damit auch nach § 5a Abs 2 OFG) müssen in der Person des Berechtigten selbst gegeben sein.«

Nicht gelesen (nur genannt): VfGH B89/05 vom 11. März 2005 (Rechtssatz zu § 502 Abs 4).

## Spannungen

### Wo der Nachteil erlitten sein muss

**Art:** Höchstgericht
**Wortlaut:** § 502 Abs 6 Satz 2 verlangt für die nach dem 12. März 1938 Geborenen nur, dass sie „als Verfolgte im Gebiet der Republik Österreich oder in einem anderen Land gelebt haben“.
**Rechtsprechung:** OGH RS0106514 (1996, zur früheren Rechtslage): »Der bei den Bestimmungen der §§ 500 ff ASVG einerseits sowie des OFG andererseits im Vordergrund stehende, auf sozialversicherungsrechtliche Nachteile bezogene Wiedergutmachungsgedanke soll nur jenen Männern und Frauen zuteil werden, denen dieses nationalsozialistische Unrecht seinerzeit in Österreich (und nicht in irgendeinem Drittland, aber auch dem außerhalb der Republik Österreich gelegenen ehemaligen Deutschen Reich und damit ebenfalls bezogen auf Österreich im Ausland) zugefügt worden und damit widerfahren ist.«. VwGH 2011/08/0090 (`ECLI:AT:VWGH:2011:2011080090.X02`): für die mit dem 2. SRÄG 2009 neu erfassten Personen ist nicht mehr vorausgesetzt, dass das Unrecht im Gebiet der Republik Österreich zugefügt wurde; persönlich erlittene Verfolgung bleibt verlangt.
**Modell:** Für die nach dem 12. März 1938 Geborenen fragt das Modell nicht nach dem Ort.

### Spätauswanderung: 1949 oder 1955

**Art:** Novelle
**Wortlaut:** § 502 Abs 5: „nicht später als am 15. Mai 1955 erfolgt ist“.
**Rechtsprechung:** VwGH 2010/08/0053 (`ECLI:AT:VWGH:2010:2010080053.X01`) nennt »nicht später als am 31. Dezember 1949« (frühere Fassung).
**Modell:** Gerechnet wird der geltende Wortlaut (15. Mai 1955).

**Weitere Wortlautfragen**

* § 502 Abs 6 Satz 3 („Eine solche Nachentrichtung“) wird auf die Fälle des Abs 6 bezogen, nicht auf alle Nachentrichtungen nach Abs 4 (Lesart).
* § 502 Abs 5 (‚Abs. 4 gilt entsprechend‘): Die Vorversicherung samt dem Ersatz nach Abs 6 wird auch auf Abs 5 bezogen; Abs 6 selbst nennt nur die
  Abs 1 und 4 (Lesart).
* § 502 Abs 4 Satz 2 sagt nicht, welches Jahr für den Beitrag maßgeblich ist (Antrag, Bewilligung oder Zahlung); das Jahr ist Eingabe.
* § 533 verweist für Ausmaß und Fälligkeit der nach 1955 nachentrichteten Beiträge auf § 31 des 1. Sozialversicherungs-Neuregelungsgesetzes, das nicht im Korpus ist (siehe `ASVG.Uebergang507`).

## Befunde

* **Der Beitrag je Auswanderungsmonat 2027 ist kundgemacht (`asvg_502_beitrag_2027`):** 47,45 Euro (2026) mal Aufwertungszahl 1,046
  sind 49,63 Euro.
* **Die Bescheinigung der Bezirksverwaltungsbehörde braucht nicht, wer nur aus der Auswanderung nach Abs 4 ableitet
  (`asvg_506_ohne_bescheinigung_abs4`).**
* **Bei § 503 beginnt die Leistung mit dem Monatsersten nach Eintritt der Voraussetzungen, nicht mit dem Antrag
  (`asvg_506_beginn_nicht_vor_mai_1945`).**

## Annahmen

(1) Beträge in Cent. (2) Die Aufwertung wird auf Cent kaufmännisch gerundet (§ 108 Abs 6, wie `ASVG.Zuschlaege113.festerBetrag`); das
Ergebnis für 2027 stimmt mit der Kundmachung überein. (3) ‚Vollendung des 15. Lebensjahres‘ rechnet mit dem Beginn des Geburtstags
(`Datum.vollendetAmAnfang`). (4) Dauern der Auslands-Arbeitslosigkeit in Monaten.
(5) Mutation: Die Überlebenden sind gleichwertig (Grenzdatum gleich dem Rückgabewert bei `nachzahlungAb`, `nachzahlungBis`, `nachentrichtungBis`;
der Vergleichswert in `leistungsbeginnNach503` ist stets ein Monatserster; `Zuschlaege113.festerBetrag` ist in beiden Argumenten gleich; der Tausch gegen die gleichartige Und-Verknüpfung `lebtNachRuhenAuf` ändert nichts).

## Nicht modelliert

* @nicht-modelliert 10008147/p502/abs8/satz1: Die Abs 1 bis 7 gelten auch für Versicherungsfälle vor 1956; keine Funktion hier hängt vom Versicherungsfall ab, die Regel gilt also ohne eigene Rechnung.
* @nicht-modelliert 10008147/p503/abs2: Überweisung ins Ausland nach den Devisenvorschriften: Devisengesetz nicht im Korpus.
* @nicht-modelliert 10008147/p506/abs1: Feststellung auf Antrag oder von Amts wegen: beide Wege führen zur selben Feststellung, keine Folge hängt am Weg.
* Die Zuordnung der nach § 502 Abs 1 und Abs 6 begünstigten Zeiten zu Versicherungsmonaten, die Bemessung der Leistungen und das
  Pensionskonto; die Feststellung im Verfahren nach dem AVG.
* Die Gleichstellung der Auswanderung mit der ‚verhinderten Rückkehr‘ (VwGH) ist als Eingabe ‚ausgewandert‘ zu beurteilen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 500 bis 506 ASVG (Begünstigung, Nachentrichtung, Verfahren), OGH RS0085654, RS0083178 | `asvg_502_beitrag_2027`, `asvg_506_ohne_bescheinigung_abs4`, `asvg_506_beginn_nicht_vor_mai_1945`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.NsVerfolgte500

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 500: Personenkreis -/

/-- Der Zeitraum 4. März 1933 bis 9. Mai 1945, beide Tage eingeschlossen. -/
def imZeitraum500 (tag : Datum) : Bool := (⟨1933, 3, 4⟩ : Datum).le tag && tag.le ⟨1945, 5, 9⟩

/-- § 500: Liegt einer der genannten Gründe vor? „aus politischen Gründen – außer wegen nationalsozialistischer Betätigung – oder
religiösen Gründen oder aus Gründen der Abstammung“. -/
def grund500 (politisch nationalsozialistischeBetaetigung religioes abstammung : Wertung) : Wertung :=
  oder (und politisch (nicht nationalsozialistischeBetaetigung)) (oder religioes abstammung)

/-- § 500, erster Satzteil: in der Zeit vom 4. März 1933 bis 9. Mai 1945 aus diesen Gründen einen Nachteil in den
sozialversicherungsrechtlichen Verhältnissen erlitten (Begünstigung nach den §§ 501, 502 Abs 1 bis 3 und 5 und 506). `ja` sagt nur, dass die
Person zum Kreis gehört.

    @key 10008147/p500/t1 -/
def zumKreisNachteil500 (tag : Datum) (grund nachteil : Wertung) : Wertung := und (ofBool (imZeitraum500 tag)) (und grund nachteil)

/-- § 500, zweiter Satzteil: aus diesen Gründen ausgewandert (§§ 502 Abs 4 bis 6, 503 und 506). Einen Zeitraum nennt dieser Satzteil nicht;
ihn setzen § 502 Abs 4 und Abs 5 je für sich.

    @key 10008147/p500/t1 -/
def zumKreisAuswanderung500 (grund ausgewandert : Wertung) : Wertung := und grund ausgewandert

/-! ## § 501: Wiederaufleben von Rentenansprüchen -/

/-- § 501 Abs 1 Satz 1: Aberkannt auf Grund einer Ausbürgerung nach der genannten Vorschrift, die Ausbürgerung widerrufen, die gesetzlichen
Voraussetzungen treffen zu.

    @key p501/abs1/satz1 -/
def lebtNachAusbuergerungAuf (aufGrundAusbuergerungAberkannt widerrufen voraussetzungenTreffenZu : Wertung) : Wertung :=
  und aufGrundAusbuergerungAberkannt (und widerrufen voraussetzungenTreffenZu)

/-- § 501 Abs 1 Satz 2: Ruhen oder Aberkennung aus einem der Gründe des § 500.

    @key p501/abs1/satz2 -/
def lebtNachRuhenAuf (geruhtOderAberkannt wegenGrund500 : Wertung) : Wertung := und geruhtOderAberkannt wegenGrund500

/-- § 501 Abs 2 Satz 1: Die Nachzahlung beginnt mit dem Tag der Aberkennung oder des Ruhens, frühestens am 4. März 1933.

    @key p501/abs2/satz1 -/
def nachzahlungAb (aberkanntOderGeruhtAm : Datum) : Datum :=
  if aberkanntOderGeruhtAm.lt ⟨1933, 3, 4⟩ then ⟨1933, 3, 4⟩ else aberkanntOderGeruhtAm

/-- § 501 Abs 2 Satz 1: Nachzuzahlen ist, „soweit sie nicht nach den bezogenen Vorschriften Angehörigen des Berechtigten überwiesen worden
sind“ (Cent).

    @key p501/abs2/satz1 -/
def nachzahlungCent (gebuehrendCent anAngehoerigeUeberwiesenCent : Nat) : Nat := gebuehrendCent - anAngehoerigeUeberwiesenCent

/-- § 501 Abs 2 Satz 2: Der Zuschlag aus dem Unterstützungsfonds ist Ermessen; ohne Bedürftigkeit gibt es ihn nicht.

    @key p501/abs2/satz2 -/
def zuschlagMoeglich (beduerftig : Wertung) : Wertung := und beduerftig offen

/-- § 501 Abs 2 Satz 2: höchstens 500 vH der nachzuzahlenden Rente für die Zeit vor dem 10. April 1945 (Cent).

    @key p501/abs2/satz2 -/
def zuschlagHoechstensCent (nachzahlungVor10April1945Cent : Nat) : Nat := 5 * nachzahlungVor10April1945Cent

/-! ## § 502 Abs 1 und 6: beitragsfreie Pflichtbeitragszeiten -/

/-- Die Zweige der Pensionsversicherung, soweit die Zuordnung sie unterscheidet. -/
inductive Zweig where
  | arbeiter
  | angestellte
  | knappschaft
  deriving DecidableEq, Repr

/-- § 502 Abs 6 Satz 1: ohne Vorzeiten aus Gründen ohne eigenen Einfluss, Wohnsitz am 12. März 1938 in der Republik Österreich und in den
Fällen des Abs 4 Geburt spätestens am 12. März 1938.

    @key p502/abs6/satz1 -/
def ersatzAbs6Satz1 (ohneEinfluss wohnsitz12Maerz1938 : Wertung) (auswanderungsfall : Bool) (geburt : Datum) : Wertung :=
  und ohneEinfluss (und wohnsitz12Maerz1938 (if auswanderungsfall then ofBool (geburt.le ⟨1938, 3, 12⟩) else ja))

/-- § 502 Abs 6 Satz 2: nach dem 12. März 1938 und spätestens am 8. Mai 1945 Geborene, die als Verfolgte gelebt haben, wenn ein Elternteil
am 12. März 1938 in Österreich wohnte.

    @key p502/abs6/satz2 -/
def ersatzAbs6Satz2 (geburt : Datum) (alsVerfolgteGelebt elternteilWohnsitz ohneEinfluss : Wertung) : Wertung :=
  und (ofBool ((⟨1938, 3, 12⟩ : Datum).lt geburt && geburt.le ⟨1945, 5, 8⟩)) (und alsVerfolgteGelebt (und elternteilWohnsitz ohneEinfluss))

/-- § 502 Abs 1 Satz 1, Abs 4 Satz 1 und Abs 6: Die Vorversicherung ist erfüllt durch Zeiten seit dem 1. Juli 1927 vor dem Ereignis oder
durch einen Fall des Abs 6.

    @key p502/abs6/satz1 -/
def vorversicherung (zeitenSeit1Juli1927Davor ersatzNachAbs6 : Wertung) : Wertung := oder zeitenSeit1Juli1927Davor ersatzNachAbs6

/-- § 502 Abs 1 Satz 1: Zeiten der Haft, Strafe, Anhaltung, Arbeitslosigkeit oder Ausbürgerung aus den Gründen des § 500 gelten als
Pflichtbeitragszeiten mit der höchstzulässigen Beitragsgrundlage. `veranlasstDurch500` ist auch bei Ausbürgerung nach § 501 Abs 1 erfüllt.

    @key p502/abs1/satz1
    @key p502/abs1/satz3 -/
def pflichtbeitragszeitAbs1 (veranlasstDurch500 vorversichert : Wertung) : Wertung := und veranlasstDurch500 vorversichert

/-- § 502 Abs 1 Satz 1: Zweig, in dem zuletzt Beitrags- oder Ersatzzeiten vorliegen; lässt sich keiner zuordnen, die Angestellten.

    @key p502/abs1/satz1 -/
def zweigAbs1 (zuletztNachgewiesen : Option Zweig) : Zweig := zuletztNachgewiesen.getD .angestellte

/-- § 502 Abs 1 Satz 2: Auslandsarbeitslosigkeit bis zur ersten Auslandsbeschäftigung, höchstens zwei Jahre (Monate).

    @key p502/abs1/satz2 -/
def auslandsarbeitslosigkeitMonate (bisErsteBeschaeftigungMonate : Nat) : Nat := min bisErsteBeschaeftigungMonate 24

/-- § 502 Abs 1 Satz 4: Amtlich bestätigte Militärzeiten in einer alliierten Armee vom 26. August 1939 bis 31. Dezember 1948 sind dem
geleisteten Wehrdienst gleichgestellt (nur diese Regel; außerhalb gilt sie nicht).

    @key p502/abs1/satz4 -/
def militaerGleichgestellt (amtlichBestaetigtAlliierteArmee : Wertung) (tag : Datum) : Wertung :=
  und amtlichBestaetigtAlliierteArmee (ofBool ((⟨1939, 8, 26⟩ : Datum).le tag && tag.le ⟨1948, 12, 31⟩))

/-- § 502 Abs 1 Satz 5: Das Staatsbürgerschaftserfordernis des § 228 Abs 1 Z 1 erfüllt, wer österreichisch ist oder zum begünstigten
Personenkreis gehört (für Begünstigte entfällt es).

    @key p502/abs1/satz5 -/
def staatsbuergerschaftErfuellt228 (oesterreichisch beguenstigtNach500 : Wertung) : Wertung := oder oesterreichisch beguenstigtNach500

/-- § 502 Abs 1 Satz 6: Ersatzzeit für Auswanderung bis 31. März 1959, ab dem 15. Lebensjahr, wenn eine Beitrags- oder Ersatzzeit vorangeht
oder nachfolgt; `none`: nicht angerechnet. Der Zweig: der der letzten vorangegangenen, sonst der ersten nachfolgenden Zeit.

    @key p502/abs1/satz6 -/
def auswanderungsErsatzzeit (begunstigteAuswanderung : Bool) (geburt tag : Datum) (letzteDavor ersteDanach : Option Zweig) : Option Zweig :=
  if begunstigteAuswanderung && tag.le ⟨1959, 3, 31⟩ && Datum.vollendetAmAnfang geburt tag 15 then
    letzteDavor.orElse fun _ => ersteDanach
  else none

/-! ## § 502 Abs 1a: nachgeholter Pflichtschulbesuch -/

/-- § 502 Abs 1a Satz 1: Besuch einer österreichischen Pflichtschule, der aus Gründen des § 500 erst nach dem Pflichtschulalter möglich war, wenn die Person nicht
ausgewandert ist.

    @key p502/abs1a/satz1 -/
def pflichtschulzeit (oesterreichischePflichtschule wegen500 nachPflichtschulalter ausgewandert : Wertung) : Wertung :=
  und oesterreichischePflichtschule (und wegen500 (und nachPflichtschulalter (nicht ausgewandert)))

/-- § 502 Abs 1a Z 1 bis 3: erst die letzte vorangegangene, dann die erste nachfolgende Zeit, sonst die Angestellten.

    @key p502/abs1a/satz2
    @key p502/abs1a/z1
    @key p502/abs1a/z2
    @key p502/abs1a/z3 -/
def zweigPflichtschulzeit (letzteDavor ersteDanach : Option Zweig) : Zweig :=
  (letzteDavor.orElse fun _ => ersteDanach).getD .angestellte

/-! ## § 502 Abs 2 und 3: Nachzahlung wegen Zurücksetzung im Beruf -/

/-- § 502 Abs 2 Satz 1: früher angestelltenversichert, wegen § 500 nur invalidenversicherungspflichtig beschäftigt, Nachteil in der
Pensionsversicherung.

    @key p502/abs2/satz1 -/
def nachzahlungAbs2 (frueherAngestellt nurInvalidenpflichtig wegen500 nachteil : Wertung) : Wertung :=
  und frueherAngestellt (und nurInvalidenpflichtig (und wegen500 nachteil))

/-- § 502 Abs 2 Satz 1 und Abs 3: Die Nachzahlung reicht längstens bis 31. Dezember 1945.

    @key p502/abs2/satz1
    @key p502/abs3 -/
def nachzahlungBis (endeDerBeschaeftigung : Datum) : Datum :=
  if (⟨1945, 12, 31⟩ : Datum).lt endeDerBeschaeftigung then ⟨1945, 12, 31⟩ else endeDerBeschaeftigung

/-- § 502 Abs 3: Unterschied der Beiträge je Monat, wenn wegen § 500 mit niedrigerer Grundlage beschäftigt (Cent); `vorher` sind die Beiträge,
die bei Fortdauer der früheren Beschäftigung angefallen wären.

    @key p502/abs3 -/
def nachzahlungAbs3Cent (vorherCent tatsaechlichCent monate : Nat) : Nat := (vorherCent - tatsaechlichCent) * monate

/-- Ob Teilzahlungen zu bewilligen sind: bei Unzumutbarkeit ja („sind … zu bewilligen“), sonst sagt der Satz nichts.

    @key p502/abs2/satz2
    @key p502/abs4/satz4 -/
def teilzahlungenZuBewilligen (einmalzahlungNichtZumutbar : Wertung) : Wertung := oder einmalzahlungNichtZumutbar offen

/-- § 502 Abs 2 Satz 3: Offene Teilbeträge dürfen auch nach Eintritt des Versicherungsfalles gezahlt werden; Steigerungsbeträge erst nach
vollständiger Abstattung.

    @key p502/abs2/satz3
    @key p502/abs4/satz4 -/
def steigerungsbetragGewaehrt (nochOffenCent : Nat) : Bool := nochOffenCent == 0

/-- § 502 Abs 2 Satz 4: Wer Pflichtbeitragszeiten nach Abs 1 nachweist, muss nicht nachzahlen. Ohne solchen Nachweis folgt aus dem Satz nichts
(Abs 2 bis 4 sind Rechte, keine Pflicht zur Nachzahlung wird hier begründet).

    @key p502/abs2/satz4
    @key p502/abs4/satz4 -/
def entfaelltNachzahlungspflicht (zeitenNachAbs1Nachgewiesen : Wertung) : Wertung := oder zeitenNachAbs1Nachgewiesen offen

/-! ## § 502 Abs 4 und 5: Nachentrichtung für die Zeiten der Auswanderung -/

/-- § 502 Abs 4 Satz 1: in der Zeit des § 500 aus einem der dort angeführten Gründe ausgewandert, mit Vorversicherung.

    @key p502/abs4/satz1 -/
def nachentrichtungAbs4 (auswanderung : Datum) (ausGrund500 vorversichert : Wertung) : Wertung :=
  und (ofBool (imZeitraum500 auswanderung)) (und (zumKreisAuswanderung500 ausGrund500 ja) vorversichert)

/-- § 502 Abs 5: Aufenthalt in Österreich nach dem 9. Mai 1945, danach ausgewandert, früher aus Gründen ohne eigenen Einfluss nicht möglich,
nicht später als am 15. Mai 1955. ‚Abs. 4 gilt entsprechend‘: mit Vorversicherung (`vorversicherung`); den Nachteil aus einem Grund des § 500
verlangen § 500 und § 506 Abs 3.

    @key p502/abs5
    @key p506/abs3/satz1 -/
def nachentrichtungAbs5 (nachteilAusGrund500 vorversichert inOesterreichNach9Mai1945 frueherNichtMoeglich : Wertung)
    (auswanderung : Datum) : Wertung :=
  und nachteilAusGrund500 (und vorversichert (und inOesterreichNach9Mai1945
    (und frueherNichtMoeglich (ofBool ((⟨1945, 5, 9⟩ : Datum).lt auswanderung && auswanderung.le ⟨1955, 5, 15⟩)))))

/-- § 502 Abs 4 Satz 1: Nachentrichtet werden Zeiten der Auswanderung längstens bis 31. März 1959.

    @key p502/abs4/satz1 -/
def nachentrichtungBis (auswanderungsende : Datum) : Datum :=
  if (⟨1959, 3, 31⟩ : Datum).lt auswanderungsende then ⟨1959, 3, 31⟩ else auswanderungsende

/-- § 502 Abs 6 Satz 3: In den Fällen des Abs 6 frühestens für Zeiten nach Vollendung des 15. Lebensjahres.

    @key p502/abs6/satz3 -/
def monatNachentrichtbarAbs6 (geburt monat : Datum) : Bool := Datum.vollendetAmAnfang geburt monat 15

/-- § 502 Abs 4 Satz 2 und Anmerkung: der Beitrag je Auswanderungsmonat in Cent; 2026 47,45 Euro, 2027 das Ergebnis der Aufwertung
(BGBl. II Nr. 386/2026). Andere Jahre sind nicht hinterlegt.

    @key p502/abs4/satz2
    @key p502/abs8/satz2 -/
def beitragJeMonatCent : Nat → Option Nat
  | 2026 => some 4745
  | 2027 => some (Zuschlaege113.festerBetrag 4745 Beitragsgrundlage.aufwertungszahl2027)
  | _ => none

/-- § 502 Abs 4 Satz 2: Summe für `monate` Auswanderungsmonate im maßgeblichen Jahr.

    @key p502/abs4/satz2 -/
def nachentrichtungCent (jahr monate : Nat) : Option Nat := (beitragJeMonatCent jahr).map (· * monate)

/-- § 502 Abs 4 Satz 3: Bei der Pensionsversicherungsanstalt ist zu zahlen, wenn bei keinem Versicherungsträger Zeiten erworben wurden; sonst
sagt der Satz nicht, wo.

    @key p502/abs4/satz3 -/
def zahlungAnPensionsversicherungsanstalt (zeitenBeiEinemTraeger : Wertung) : Wertung := oder (nicht zeitenBeiEinemTraeger) offen

/-! ## § 502 Abs 7: Schulzeiten -/

/-- § 502 Abs 7 Satz 1: Ein aus Gründen des § 500 abgebrochenes Schuljahr gilt als vollendet (§ 228 Abs 1 Z 3).

    @key p502/abs7/satz1 -/
def schuljahrGiltVollendet (tatsaechlichVollendet wegen500Abgebrochen : Wertung) : Wertung := oder tatsaechlichVollendet wegen500Abgebrochen

/-- § 502 Abs 7 Satz 2: Mittlere, höhere oder Hochschule im Ausland vom 4. März 1933 bis 31. März 1959 steht für Begünstigte den Zeiten nach
§ 227 Abs 1 Z 1 oder § 228 Abs 1 Z 3 gleich.

    @key p502/abs7/satz2 -/
def auslandsschuleGleichgestellt (beguenstigtNach500 : Wertung) (tag : Datum) : Wertung :=
  und beguenstigtNach500 (ofBool ((⟨1933, 3, 4⟩ : Datum).le tag && tag.le ⟨1959, 3, 31⟩))

/-! ## § 503: Auslandsaufenthalt -/

/-- § 503 Abs 1: Die Ruhensbestimmungen bei Auslandsaufenthalt sind auf Begünstigte und deren Hinterbliebene ab 1. Mai 1945 nicht anzuwenden,
ausgenommen den Knappschaftssold.

    @key p503/abs1 -/
def ruhenBeiAuslandNichtAnzuwenden (beguenstigtOderHinterbliebene : Wertung) (knappschaftssold : Bool) (tag : Datum) : Wertung :=
  und beguenstigtOderHinterbliebene (ofBool (!knappschaftssold && (⟨1945, 5, 1⟩ : Datum).le tag))

/-! ## § 506: Verfahren -/

/-- Der Monatserste nach dem Monat des Tages. -/
def monatsersterDanach (tag : Datum) : Datum :=
  if tag.monat = 12 then ⟨tag.jahr + 1, 1, 1⟩ else ⟨tag.jahr, tag.monat + 1, 1⟩

/-- § 506 Abs 2: Die Leistung zur Begünstigung nach § 503 beginnt mit dem Ablauf des Monats, in dem der Versicherungsfall eingetreten und die
Voraussetzungen erfüllt sind, frühestens am 1. Mai 1945, auch wenn erst § 502 die Voraussetzungen erfüllt. Ein Antragstag zählt nicht.

    @key p506/abs2 -/
def leistungsbeginnNach503 (voraussetzungenErfuelltAm : Datum) : Datum :=
  let naechster := monatsersterDanach voraussetzungenErfuelltAm
  if naechster.lt ⟨1945, 5, 1⟩ then ⟨1945, 5, 1⟩ else naechster

/-- Die Begünstigungen, nach denen § 506 Abs 3 fragt. -/
inductive Antrag where
  | paragraf501
  | abs1
  | abs1a
  | abs2
  | abs3
  | abs4
  | abs5
  | paragraf503
  deriving DecidableEq, Repr

/-- § 506 Abs 3 Satz 1: Glaubhaft darzutun ist der Nachteil bei Anträgen nach §§ 501, 502 Abs 1 bis 3 und 5.

    @key p506/abs3/satz1 -/
def glaubhaftmachungVerlangt : Antrag → Bool
  | .paragraf501 | .abs1 | .abs1a | .abs2 | .abs3 | .abs5 => true
  | .abs4 | .paragraf503 => false

/-- § 506 Abs 3 Satz 2 und 3: Die Bescheinigung der Bezirksverwaltungsbehörde, bei Anspruchsberechtigten nach dem Opferfürsorgegesetz auch die
Amtsbescheinigung oder der Opferausweis.

    @key p506/abs3/satz2
    @key p506/abs3/satz3 -/
def nachweisErbracht (bescheinigungBezirk opferfuersorgeBerechtigt amtsbescheinigungOderOpferausweis : Wertung) : Wertung :=
  oder bescheinigungBezirk (und opferfuersorgeBerechtigt amtsbescheinigungOderOpferausweis)

/-- Der vorgelegte Nachweis. -/
inductive Nachweis where
  | bezirksverwaltungsbehoerde
  | amtsbescheinigungOderOpferausweis
  deriving DecidableEq, Repr

/-- § 506 Abs 3 Satz 4: Die Bescheinigungen des Landeshauptmanns (Amtsbescheinigung, Opferausweis) binden die Versicherungsträger; über die
Bindung der anderen Bescheinigung sagt der Satz nichts.

    @key p506/abs3/satz4 -/
def bindetTraeger : Nachweis → Wertung
  | .amtsbescheinigungOderOpferausweis => ja
  | .bezirksverwaltungsbehoerde => offen

/-! ## Sätze und Beispiele -/

/-- Alle Ausgänge des Personenkreises; die nationalsozialistische Betätigung nimmt nur die politischen Gründe aus. -/
theorem asvg_500_kreis :
    zumKreisNachteil500 ⟨1938, 3, 13⟩ (grund500 ja nein nein nein) ja = ja ∧
    zumKreisNachteil500 ⟨1938, 3, 13⟩ (grund500 ja ja nein nein) ja = nein ∧
    zumKreisNachteil500 ⟨1938, 3, 13⟩ (grund500 ja ja ja nein) ja = ja ∧
    zumKreisNachteil500 ⟨1938, 3, 13⟩ (grund500 nein nein nein ja) ja = ja ∧
    zumKreisNachteil500 ⟨1938, 3, 13⟩ (grund500 offen nein nein nein) ja = offen ∧
    zumKreisNachteil500 ⟨1933, 3, 4⟩ ja ja = ja ∧ zumKreisNachteil500 ⟨1933, 3, 3⟩ ja ja = nein ∧
    zumKreisNachteil500 ⟨1945, 5, 9⟩ ja ja = ja ∧ zumKreisNachteil500 ⟨1945, 5, 10⟩ ja ja = nein ∧
    zumKreisNachteil500 ⟨1938, 3, 13⟩ ja nein = nein ∧
    zumKreisAuswanderung500 ja ja = ja ∧ zumKreisAuswanderung500 ja nein = nein ∧ zumKreisAuswanderung500 nein ja = nein ∧
    zumKreisAuswanderung500 offen ja = offen := by decide +kernel

/-- § 501: Wiederaufleben, Nachzahlungsbeginn und Zuschlag. -/
theorem asvg_501_wiederaufleben :
    lebtNachAusbuergerungAuf ja ja ja = ja ∧ lebtNachAusbuergerungAuf ja nein ja = nein ∧ lebtNachAusbuergerungAuf ja offen ja = offen ∧
    lebtNachRuhenAuf ja ja = ja ∧ lebtNachRuhenAuf ja nein = nein ∧
    nachzahlungAb ⟨1933, 3, 3⟩ = ⟨1933, 3, 4⟩ ∧ nachzahlungAb ⟨1933, 3, 5⟩ = ⟨1933, 3, 5⟩ ∧
    nachzahlungCent 100000 40000 = 60000 ∧ nachzahlungCent 100000 120000 = 0 ∧
    zuschlagMoeglich ja = offen ∧ zuschlagMoeglich nein = nein ∧ zuschlagHoechstensCent 100 = 500 := by decide +kernel

/-- § 502 Abs 6: die Geburtsgrenzen um den 12. März 1938 und den 8. Mai 1945. -/
theorem asvg_502_abs6_geburtsgrenzen :
    ersatzAbs6Satz1 ja ja true ⟨1938, 3, 12⟩ = ja ∧ ersatzAbs6Satz1 ja ja true ⟨1938, 3, 13⟩ = nein ∧
    ersatzAbs6Satz1 ja ja false ⟨1938, 3, 13⟩ = ja ∧ ersatzAbs6Satz1 nein ja false ⟨1920, 1, 1⟩ = nein ∧
    ersatzAbs6Satz1 ja offen false ⟨1920, 1, 1⟩ = offen ∧
    ersatzAbs6Satz2 ⟨1938, 3, 12⟩ ja ja ja = nein ∧ ersatzAbs6Satz2 ⟨1938, 3, 13⟩ ja ja ja = ja ∧
    ersatzAbs6Satz2 ⟨1945, 5, 8⟩ ja ja ja = ja ∧ ersatzAbs6Satz2 ⟨1945, 5, 9⟩ ja ja ja = nein ∧
    ersatzAbs6Satz2 ⟨1940, 1, 1⟩ ja nein ja = nein ∧ ersatzAbs6Satz2 ⟨1940, 1, 1⟩ nein ja ja = nein ∧
    ersatzAbs6Satz2 ⟨1940, 1, 1⟩ ja ja nein = nein ∧ ersatzAbs6Satz2 ⟨1940, 1, 1⟩ offen ja ja = offen ∧
    vorversicherung nein ja = ja ∧ vorversicherung nein nein = nein ∧ vorversicherung ja nein = ja := by decide +kernel

/-- § 502 Abs 1: Pflichtbeitragszeit, Zweig, Auslandsarbeitslosigkeit, Militärdienst, Staatsbürgerschaft. -/
theorem asvg_502_abs1 :
    pflichtbeitragszeitAbs1 ja ja = ja ∧ pflichtbeitragszeitAbs1 ja nein = nein ∧ pflichtbeitragszeitAbs1 offen ja = offen ∧
    zweigAbs1 (some .arbeiter) = .arbeiter ∧ zweigAbs1 (some .knappschaft) = .knappschaft ∧ zweigAbs1 none = .angestellte ∧
    auslandsarbeitslosigkeitMonate 23 = 23 ∧ auslandsarbeitslosigkeitMonate 24 = 24 ∧ auslandsarbeitslosigkeitMonate 25 = 24 ∧
    militaerGleichgestellt ja ⟨1939, 8, 26⟩ = ja ∧ militaerGleichgestellt ja ⟨1939, 8, 25⟩ = nein ∧
    militaerGleichgestellt ja ⟨1948, 12, 31⟩ = ja ∧ militaerGleichgestellt ja ⟨1949, 1, 1⟩ = nein ∧
    militaerGleichgestellt offen ⟨1940, 1, 1⟩ = offen ∧
    staatsbuergerschaftErfuellt228 nein ja = ja ∧ staatsbuergerschaftErfuellt228 ja nein = ja ∧
    staatsbuergerschaftErfuellt228 nein nein = nein ∧ staatsbuergerschaftErfuellt228 nein offen = offen := by decide +kernel

/-- § 502 Abs 1 Satz 6: Ersatzzeit für die Auswanderung, Altersgrenze 15 und Endtag 31. März 1959. -/
theorem asvg_502_auswanderungsersatzzeit :
    auswanderungsErsatzzeit true ⟨1925, 4, 1⟩ ⟨1940, 4, 1⟩ (some .arbeiter) none = some .arbeiter ∧
    auswanderungsErsatzzeit true ⟨1925, 4, 1⟩ ⟨1940, 3, 31⟩ (some .arbeiter) none = none ∧
    auswanderungsErsatzzeit true ⟨1920, 1, 1⟩ ⟨1959, 3, 31⟩ none (some .knappschaft) = some .knappschaft ∧
    auswanderungsErsatzzeit true ⟨1920, 1, 1⟩ ⟨1959, 4, 1⟩ (some .arbeiter) none = none ∧
    auswanderungsErsatzzeit true ⟨1920, 1, 1⟩ ⟨1940, 1, 1⟩ (some .arbeiter) (some .angestellte) = some .arbeiter ∧
    auswanderungsErsatzzeit true ⟨1920, 1, 1⟩ ⟨1940, 1, 1⟩ none none = none ∧
    auswanderungsErsatzzeit false ⟨1920, 1, 1⟩ ⟨1940, 1, 1⟩ (some .arbeiter) none = none := by decide +kernel

/-- § 502 Abs 1a: nachgeholte Pflichtschule. -/
theorem asvg_502_abs1a :
    pflichtschulzeit ja ja ja nein = ja ∧ pflichtschulzeit ja ja ja ja = nein ∧ pflichtschulzeit ja nein ja nein = nein ∧
    pflichtschulzeit ja ja nein nein = nein ∧ pflichtschulzeit ja ja ja offen = offen ∧
    pflichtschulzeit nein ja ja nein = nein ∧ pflichtschulzeit offen ja ja nein = offen ∧
    zweigPflichtschulzeit (some .arbeiter) (some .angestellte) = .arbeiter ∧
    zweigPflichtschulzeit none (some .knappschaft) = .knappschaft ∧ zweigPflichtschulzeit none none = .angestellte := by decide

/-- § 502 Abs 2 und 3: Nachzahlung, Endtag 1945, Teilzahlung, Steigerungsbetrag, Entfall. -/
theorem asvg_502_abs2_abs3 :
    nachzahlungAbs2 ja ja ja ja = ja ∧ nachzahlungAbs2 ja ja nein ja = nein ∧ nachzahlungAbs2 ja ja offen ja = offen ∧
    nachzahlungBis ⟨1945, 12, 31⟩ = ⟨1945, 12, 31⟩ ∧ nachzahlungBis ⟨1946, 1, 1⟩ = ⟨1945, 12, 31⟩ ∧
    nachzahlungBis ⟨1945, 12, 30⟩ = ⟨1945, 12, 30⟩ ∧
    nachzahlungAbs3Cent 1000 700 12 = 3600 ∧ nachzahlungAbs3Cent 700 1000 12 = 0 ∧
    teilzahlungenZuBewilligen ja = ja ∧ teilzahlungenZuBewilligen nein = offen ∧
    steigerungsbetragGewaehrt 0 = true ∧ steigerungsbetragGewaehrt 1 = false ∧
    entfaelltNachzahlungspflicht ja = ja ∧ entfaelltNachzahlungspflicht nein = offen ∧
    entfaelltNachzahlungspflicht offen = offen := by decide +kernel

/-- § 502 Abs 4 und 5: Auswanderung, Spätauswanderung, Endtage, Altersgrenze. -/
theorem asvg_502_abs4_abs5 :
    nachentrichtungAbs4 ⟨1938, 6, 1⟩ ja ja = ja ∧ nachentrichtungAbs4 ⟨1945, 5, 10⟩ ja ja = nein ∧
    nachentrichtungAbs4 ⟨1938, 6, 1⟩ ja nein = nein ∧ nachentrichtungAbs4 ⟨1938, 6, 1⟩ offen ja = offen ∧
    nachentrichtungAbs5 ja ja ja ja ⟨1955, 5, 15⟩ = ja ∧ nachentrichtungAbs5 ja ja ja ja ⟨1955, 5, 16⟩ = nein ∧
    nachentrichtungAbs5 ja ja ja ja ⟨1945, 5, 10⟩ = ja ∧ nachentrichtungAbs5 ja ja ja ja ⟨1945, 5, 9⟩ = nein ∧
    nachentrichtungAbs5 ja ja nein ja ⟨1950, 1, 1⟩ = nein ∧ nachentrichtungAbs5 ja ja ja offen ⟨1950, 1, 1⟩ = offen ∧
    nachentrichtungAbs5 ja nein ja ja ⟨1950, 1, 1⟩ = nein ∧ nachentrichtungAbs5 ja offen ja ja ⟨1950, 1, 1⟩ = offen ∧
    nachentrichtungAbs5 nein ja ja ja ⟨1950, 1, 1⟩ = nein ∧ nachentrichtungAbs5 offen ja ja ja ⟨1950, 1, 1⟩ = offen ∧
    nachentrichtungBis ⟨1959, 4, 1⟩ = ⟨1959, 3, 31⟩ ∧ nachentrichtungBis ⟨1959, 3, 31⟩ = ⟨1959, 3, 31⟩ ∧
    nachentrichtungBis ⟨1950, 1, 1⟩ = ⟨1950, 1, 1⟩ ∧ nachentrichtungBis ⟨1958, 6, 1⟩ = ⟨1958, 6, 1⟩ ∧
    monatNachentrichtbarAbs6 ⟨1930, 6, 1⟩ ⟨1945, 6, 1⟩ = true ∧ monatNachentrichtbarAbs6 ⟨1930, 6, 1⟩ ⟨1945, 5, 1⟩ = false := by
  decide +kernel

/-- Der Beitrag je Monat: 47,45 Euro 2026 und 49,63 Euro 2027 (aufgewertet, wie kundgemacht); 120 Monate 2027 kosten 5 955,60 Euro. -/
theorem asvg_502_beitrag_2027 :
    beitragJeMonatCent 2026 = some 4745 ∧ beitragJeMonatCent 2027 = some 4963 ∧ beitragJeMonatCent 2028 = none ∧
    nachentrichtungCent 2027 120 = some 595560 ∧ nachentrichtungCent 2026 1 = some 4745 ∧
    zahlungAnPensionsversicherungsanstalt nein = ja ∧ zahlungAnPensionsversicherungsanstalt ja = offen := by decide +kernel

/-- § 502 Abs 7 und § 503 Abs 1. -/
theorem asvg_502_abs7_503 :
    schuljahrGiltVollendet nein ja = ja ∧ schuljahrGiltVollendet nein nein = nein ∧ schuljahrGiltVollendet nein offen = offen ∧
    auslandsschuleGleichgestellt ja ⟨1933, 3, 4⟩ = ja ∧ auslandsschuleGleichgestellt ja ⟨1933, 3, 3⟩ = nein ∧
    auslandsschuleGleichgestellt ja ⟨1959, 3, 31⟩ = ja ∧ auslandsschuleGleichgestellt ja ⟨1959, 4, 1⟩ = nein ∧
    auslandsschuleGleichgestellt nein ⟨1940, 1, 1⟩ = nein ∧
    ruhenBeiAuslandNichtAnzuwenden ja false ⟨1945, 5, 1⟩ = ja ∧ ruhenBeiAuslandNichtAnzuwenden ja false ⟨1945, 4, 30⟩ = nein ∧
    ruhenBeiAuslandNichtAnzuwenden ja true ⟨2026, 1, 1⟩ = nein ∧ ruhenBeiAuslandNichtAnzuwenden nein false ⟨2026, 1, 1⟩ = nein := by
  decide +kernel

/-- § 506 Abs 2: Beginn am Monatsersten danach, frühestens am 1. Mai 1945. -/
theorem asvg_506_beginn_nicht_vor_mai_1945 :
    leistungsbeginnNach503 ⟨2026, 12, 15⟩ = ⟨2027, 1, 1⟩ ∧ leistungsbeginnNach503 ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ ∧
    leistungsbeginnNach503 ⟨1940, 1, 1⟩ = ⟨1945, 5, 1⟩ ∧ leistungsbeginnNach503 ⟨1945, 4, 30⟩ = ⟨1945, 5, 1⟩ ∧
    leistungsbeginnNach503 ⟨1945, 5, 1⟩ = ⟨1945, 6, 1⟩ ∧ leistungsbeginnNach503 ⟨1944, 12, 1⟩ = ⟨1945, 5, 1⟩ := by decide +kernel

/-- § 506 Abs 3 Satz 1: Bei Abs 4 und § 503 verlangt der Satz die Glaubhaftmachung nicht, bei den übrigen schon. -/
theorem asvg_506_ohne_bescheinigung_abs4 :
    glaubhaftmachungVerlangt .abs4 = false ∧ glaubhaftmachungVerlangt .paragraf503 = false ∧
    [Antrag.paragraf501, .abs1, .abs1a, .abs2, .abs3, .abs5].all glaubhaftmachungVerlangt = true ∧
    nachweisErbracht ja nein nein = ja ∧ nachweisErbracht nein ja ja = ja ∧ nachweisErbracht nein nein ja = nein ∧
    nachweisErbracht nein ja offen = offen ∧
    bindetTraeger .amtsbescheinigungOderOpferausweis = ja ∧ bindetTraeger .bezirksverwaltungsbehoerde = offen := by decide

end AustrianLawLean.ASVG.NsVerfolgte500
