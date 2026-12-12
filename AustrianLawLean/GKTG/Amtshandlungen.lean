import AustrianLawLean.GKTG.Tarif
import AustrianLawLean.AussStrG.Verlassenschaftsverfahren
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Gerichtskommissionstarif: Bemessungsgrundlage, Zahlungspflicht und einzelne Amtshandlungen (§§ 3 bis 6, 12, 14 bis 22 GKTG)

Fassung: RIS, geltende Fassung am 12. Dezember 2026, CC BY 4.0. Gerichtskommissionstarifgesetz (GKTG), BGBl. Nr. 108/1971,
Gesetzesnummer `10002206`: § 3 (`NOR40097936`, ab 1. 1. 2009), § 4 (`NOR40095049`, ab 1. 1. 2008), § 5 (`NOR12028902`, ab
1. 4. 1971), § 6 (`NOR12028903`, ab 1. 4. 1971), § 10 (`NOR12028907`, ab 1. 4. 1971), § 12 (`NOR40095055`, ab 1. 8. 2008),
§ 14 (`NOR40173197`, ab 17. 8. 2015), § 15 (`NOR12028912`, ab 1. 4. 1971), § 16 (`NOR40173198`, ab 17. 8. 2015), § 17
(`NOR40095063`, ab 1. 1. 2008), § 18 (`NOR40173199`, ab 17. 8. 2015), § 19 (`NOR40095067`, ab 1. 1. 2008), § 21
(`NOR40095070`, ab 1. 1. 2008), § 22 (`NOR40173200`, ab 17. 8. 2015). Außerstreitgesetz (AußStrG) § 167 (`NOR40204948`).
Gerichtsgebührengesetz (GGG) § 24 (`NOR40173177`, Fassung ab 17. 8. 2015).
Der Tarif selbst (§§ 7, 11, 12a, 13, 14 Abs 1 und 2) steht in `GKTG/Tarif.lean`.

Zitate:
* **§ 3 Abs 1 GKTG:** „Die Gebühr wird nach dem bei der Amtshandlung ermittelten Wert des Gegenstands bemessen. Hierbei ist
  vom Vermögen ohne Abzug von Schulden, Barauslagen und Gebühren auszugehen. Betrifft die Amtshandlung ein Unternehmen, so ist
  der Gebührenbemessung der Wert des Unternehmens nach Abzug der darauf bezüglichen Schulden, mindestens aber ein Viertel des
  Wertes ohne Abzug dieser Schulden zugrunde zu legen; betrifft sie den Anteil eines Gesellschafters, so ist der
  Gebührenbemessung der Wert des Gesellschaftsanteils nach Abzug der darauf bezüglichen anteiligen Schulden, mindestens aber
  ein Viertel seines Wertes ohne Abzug dieser Schulden zugrunde zu legen. Bei Anteilen an einer börsenotierten Gesellschaft
  ist deren Verkehrswert maßgeblich.“
* **§ 4 GKTG:** „Zur Entrichtung der Gebühr sind alle als Parteien am Verfahren unmittelbar Beteiligten zur ungeteilten Hand
  verpflichtet, für Anträge nach § 182 Abs. 2 AußStrG diejenigen Personen, an deren Stelle der Gerichtskommissär die Anträge
  einbringt.“
* **§ 5 GKTG:** „(1) Für eine Amtshandlung, die von ungewöhnlichem Umfang, besonderer Schwierigkeit oder Verantwortlichkeit
  ist, sehr beträchtliche Vorarbeiten erfordert oder mit besonderem Zeitaufwand verbunden ist, ist auf Antrag des Notars die
  Gebühr in einem höheren als dem tarifmäßigen Ausmaß, jedoch nicht mehr als mit dem Doppelten dieser Gebühr festzusetzen.
  […] (2) Für eine Amtshandlung, die der Notar in der Zeit von 18 Uhr bis 8 Uhr oder an Samstagen, Sonntagen oder
  gesetzlichen Feiertagen aus gerechtfertigten Gründen vornehmen muß oder auf Verlangen der Partei vornimmt, ist die Gebühr
  um die Hälfte zu erhöhen.“
* **§ 6 Abs 1 GKTG:** „Betrifft die Amtshandlung ein mit Schulden schwer belastetes Vermögen und würde die Belastung des
  Zahlungspflichtigen mit der auf ihn entfallenden tarifmäßigen Gebühr, besonders im Hinblick auf seine wirtschaftlichen
  Verhältnisse, eine besondere Härte darstellen, so ist die Gebühr auf Antrag dieses Zahlungspflichtigen oder von amtswegen
  in einem niedrigeren als dem sonst zu bestimmenden Ausmaß, jedoch nicht unter dessen Hälfte festzusetzen.“
* **§ 10 Abs 1 GKTG** (gekürzt): „Die Gerichtsgebühren, die Stempel- und Rechtsgebühren und die Postgebühren […] sowie die
  Umsatzsteuer sind stets zu ersetzen.“
* **§ 12 Abs 1 GKTG** (gekürzt): „[…] für die Abhandlung gemäß § 183 Abs. 1 und 2 AußStrG bildet die Bemessungsgrundlage das
  neu hervorgekommene Vermögen; für die Abhandlung gemäß § 183 Abs. 3 AußStrG bilden hingegen die ergänzten Gesamtwerte die
  Bemessungsgrundlage.“
* **§ 14 Abs 3 GKTG:** „Hat ein anderer Notar als derjenige, der zur Durchführung des Verlassenschaftsverfahrens zuständig
  ist, die Todesfallaufnahme errichtet, so ist die Gebühr des § 13 um die sich für die Todesfallaufnahme allein im Regelfall
  ergebende Gebühr zu kürzen.“
* **§ 15 GKTG:** „Für die Sperre oder die Versiegelung allein beträgt die Gebühr das Doppelte der sich nach dem § 14
  ergebenden Gebühr.“
* **§ 16 GKTG** (Satz 1): „Für das Übernahmeprotokoll nach § 152 Abs. 1 AußStrG allein sowie für die Ausstellung einer
  Amtsbestätigung nach § 172 AußStrG oder eines Europäischen Nachlasszeugnisses nach § 181b AußStrG allein beträgt die Gebühr
  jeweils 30 vH der sich nach dem § 14 ergebenden Gebühr.“
* **§ 17 GKTG:** „Für die Vornahme einer sonstigen Amtshandlung im Verlassenschaftsverfahren allein, wie der Schätzung, der
  Aufnahme einer Erbantrittserklärung, der Verfassung einer Vermögenserklärung, eines Pflichtteils-, eines Substitutions-,
  eines Erbteilungs- oder eines anderen Nachweises beträgt die Gebühr 30 vH, für die Errichtung eines Inventars allein aber
  40 vH der sich nach § 13 ergebenden Gebühr; die mit der Errichtung eines Inventars verbundenen Schätzungen werden nicht
  gesondert entlohnt.“
* **§ 18 GKTG:** „Für die Vorbereitung eines Beschlusses gemäß § 153 AußStrG sowie zur Überlassung einer Verlassenschaft an
  Zahlungs statt an nur einen Gläubiger beträgt die Gebühr 30 vH der sich nach dem § 13 ergebenden Gebühr. Kann diese
  Amtshandlung im Zuge der Todesfallaufnahme vorgenommen werden, so wird die Todesfallaufnahme nicht gesondert entlohnt.“
* **§ 19 GKTG** (Satz 1): „Sind von einem Notar im Zuge eines Verlassenschaftsverfahrens gemäß § 13 Abs. 1 mehrere
  Amtshandlungen vorzunehmen, so darf, vorbehaltlich des § 5, die Summe der Gebühren die sich für die Durchführung des
  gesamten Verfahrens nach dem § 13 ergebende Gebühr nicht übersteigen.“
* **§ 21 GKTG:** „Nimmt der Notar im Zug eines Verlassenschaftsverfahrens eine Amtshandlung zu einer im § 5 Abs. 2 genannten
  Zeit und unter den dort angeführten Voraussetzungen vor, so hat er außer der Gebühr nach dem § 13 Anspruch auf die Hälfte
  der sich nach den §§ 14 bis 17 für diese Amtshandlung, wäre sie allein vorgenommen worden, ergebenden Gebühr.“
* **§ 22 GKTG** (gekürzt): „(1) Für die nachstehenden Amtshandlungen beträgt die Gebühr die jeweils genannten Hundertsätze
  der sich nach dem § 13 ergebenden Gebühr: 1. Errichtung eines Inventars, Verfassung einer Rechnung, eines Ausweises,
  Durchführung einer Vermögensteilung 40 vH; […] 3. Überprüfung einer Rechnung oder eines Ausweises 15 vH. (2) Im Fall der
  Sicherung der Verlassenschaft und einstweiligen Maßnahmen bei ausländischer Zuständigkeit (§ 147 Abs. 4 AußStrG) beträgt
  die Gebühr für die Amtshandlung 30 vH der sich nach dem § 13 ergebenden Gebühr […].“
* **§ 167 Abs 2 AußStrG:** „Unbewegliche Sachen sind grundsätzlich mit ihrem dreifachen Einheitswert, beantragt dies aber
  eine Partei oder ist es im Interesse einer schutzberechtigten Person erforderlich, nach dem Liegenschaftsbewertungsgesetz
  zu bewerten.“ **Abs 3:** „Schulden sind mit ihren ziffernmäßigen Rückständen samt Nebengebühren zum Todestag anzuführen,
  sofern dies ohne weitläufige Erhebungen und großen Zeitverlust möglich ist.“

* **§ 24 GGG** (Auszug): „(1) […] Maßgebend ist der reine Wert des dem Verfahren zu Grunde liegenden
  Verlassenschaftsvermögens. Bei Ermittlung des reinen Wertes werden Vermächtnisse, Pflichtteilsrechte, die Kosten und die
  Gebühren der Abhandlung (einschließlich der Gebühren des Gerichtskommissärs) und die Erbschaftssteuer nicht abgezogen.
  (2) Zur Entrichtung der Pauschalgebühr sind verpflichtet: a) die Erben, b) die Antragsteller, c) der Bund in Fällen der
  Aneignung (§750 ABGB); die Zahlenden sind berechtigt, von Erben, Vermächtnisnehmern und Pflichtteilsberechtigten den
  Ersatz der Gebühr, die auf das ihnen zustehende Vermögen entfällt, zu fordern, es sei denn, dass ihnen der Verstorbene die
  Gebührenentrichtung auferlegt hat.“ (Zum Vergleich: Die Pauschalgebühr des Gerichts bemisst sich nach dem „reinen Wert“,
  die Gebühr des Gerichtskommissärs nach § 3 Abs 1 GKTG „ohne Abzug von Schulden“.)

## Rechtsprechung

* **VfGH 7. 10. 2014, G 27/2014 ua** (VfSlg 19.903, `ECLI:AT:VFGH:2014:G27.2014`), Rechtssatz: „Mit §3
  GerichtskommissionstarifG (GKTG) wird - entgegen der Ansicht der Bundesregierung - lediglich die Grundlage für die
  Gebührenbemessung festgestellt, nicht aber eine Regelung darüber getroffen, wie der Gegenstand zu bewerten ist.“ Und:
  „Entgegen der Ansicht des antragstellenden Gerichtes widerspricht das Anknüpfen an §167 Abs2 AußStrG bei Bestimmung der
  Gerichtskommissionsgebühr nicht dem Gleichheitsgrundsatz“. Das Modell nimmt deshalb den Wert jeder Sache als Eingabe, für
  Liegenschaften in der Regel den dreifachen Einheitswert (`liegenschaftswert`). Satz: `vfgh_einheitswert_beispiel`
  (**Anwendung**).
* **OGH 9. 6. 1998, 1 Ob 25/98b** (RS0110031, `ECLI:AT:OGH0002:1998:RS0110031`): „Zu den am Verfahren unmittelbar
  Beteiligten gehören auch Pflichtteilsberechtigte Erben.“ Satz: `pflichtteilsberechtigter_erbe_zahlt`.
* **OGH 3. 6. 2025, 2 Ob 67/25d** (RS0135467, `ECLI:AT:OGH0002:2025:RS0135467`): „Der Anspruch des Erben nach § 24 Abs 2 GGG
  auf anteiligen Ersatz der von ihm entrichteten Gerichtsgebühren ist kein verfahrensrechtlicher Kostenersatzanspruch,
  sondern ein materiell-rechtlicher Regressanspruch, der im Klagsweg geltend zu machen ist. Aufgrund der identen
  Interessenlage ist diese Vorschrift im Wege der Analogie auch auf die vom Erben entrichteten Gerichtskommissionsgebühren
  anzuwenden.“ Modelliert ist der Ersatzanspruch nach § 24 Abs 2 GGG in dieser **Analogie** des OGH: Ein Erbe, der die
  Gebühr zahlt, kann von jedem anderen den Teil verlangen, der „auf das ihnen zustehende Vermögen entfällt“ (`ersatz`,
  `ersatz_beispiel`). Dass der Teil im Verhältnis der Werte zu berechnen ist, ist eine **Lesart** des Modells. Der
  Rechtssatz spricht vom Erben als Zahler; für andere Zahler (etwa Antragsteller) ist die Analogie nicht entschieden.
* **LG Klagenfurt 30. 3. 2012, 1 R 40/12w** (RKL0000125, `ECLI:AT:LG00729:2012:RKL0000125`; Landesgericht als
  Rekursgericht, kein Höchstgericht): „Die Anwendung der sogenannten "Differenzmethode" zur Bestimmung der
  Gerichtskommissionsgebühr für die Nachtragsabhandlung ist seit der Novellierung des § 12 Abs 1 GKTG durch BGBl I 111/2007
  nicht mehr durch das Gesetz gedeckt.“ Satz: `differenzmethode_beide_richtungen`.
* **LG Eisenstadt 21. 1. 2005, 13 R 7/05k** (RES0000064, `ECLI:AT:LG00309:2005:RES0000064`; Landesgericht): „Ist dem
  Gerichtskommissär vorzuwerfen, dass eine Liegenschaft in der ursprünglichen Verlassenschaftsabhandlung nicht einbezogen
  wurde, dürfen dem Erben daraus keine Mehrkosten betreffend den Gebührenanspruch des Gerichtskommissärs entstehen.“ Nicht
  modelliert (siehe unten); die Fragen zur Nachtragsabhandlung nehmen an, dass den Notar kein Verschulden trifft.
* Abgefragt (OGD-Schnittstelle des RIS, 12. 12. 2026): Justiz, Normen GKTG § 3, § 5, § 6, § 19 und Suchwort „GKTG“
  (12 Rechtssätze, alle gelesen). Zu § 5 und § 19 fand sich nichts; RES0000086 (LG Eisenstadt, § 6: „Die Gebühren des
  Gerichtskommissärs fallen nicht unter § 64 Abs. 1 ZPO.“) betrifft die Verfahrenshilfe und ist nicht modelliert.
  RSP0000055 und RSA0000039 (Landesgerichte 2006, Amtsbestätigung nach § 17) sind durch § 16 in der Fassung BGBl. I
  Nr. 87/2015 überholt, der die Amtsbestätigung ausdrücklich regelt. Nicht modelliert, weil sie Verfahren und Rechtskraft
  betreffen: RKL0000034 (LG Klagenfurt 2007, Rechtskraft des Gebührenbeschlusses), RS0038264 (OGH 1983, Bereicherungsanspruch
  eines noch nicht bestellten Notars), RS0006785 (OGH 1977, Vermögensbekenntnis eines Erben als Grundlage), RS0038542 und
  RS0038515 (Kosten der Parteienvertretung).

## Befunde

* **Schulden senken die Gebühr nicht** (`schulden_mindern_nicht`, `ueberschuldet_beispiel`): Bemessen wird das Vermögen ohne
  Abzug von Schulden (§ 3 Abs 1 Satz 2). Eine Verlassenschaft mit 20 000 Euro Aktiven und 50 000 Euro Schulden kostet so viel
  wie eine schuldenfreie mit 20 000 Euro (seit 2023: 1 394,30 Euro nach § 13 Abs 1). Nur für Unternehmen werden die zugehörigen
  Schulden abgezogen, aber nie unter ein Viertel des Werts (`unternehmen_viertel`). Entlastung bringt nur § 6 (besondere
  Härte, höchstens auf die Hälfte; Wertung, im Modell offen).
* **Ein Teilakt nach §§ 17, 18 oder 22 allein kostet nie mehr als das ganze Verfahren** (`teilakt_nie_teurer_als_verfahren`):
  Jeder dieser Hundertsätze bleibt trotz der Aufrundung auf 10 Cent (§ 11) höchstens bei der Gebühr nach § 13, weil diese
  selbst ein Vielfaches von 10 Cent ist (`gebuehr13_zehn_cent`, `gebuehr13Lw_zehn_cent`). Mehrere Akte der §§ 14 bis 17
  zusammen begrenzt § 19 (`gesamt_hoechstens_13`, `paragraph19_beispiel`).
* **Ein Gläubiger oder mehrere:** Die Überlassung an Zahlungs statt an mehrere Gläubiger ist Teil der Tätigkeit nach § 13
  Abs 1 (volle Gebühr), an nur einen Gläubiger kostet sie 30 vH (§ 18; `ein_glaeubiger_beispiel`).
* **Nachtragsabhandlung: Gesetz und Differenzmethode gehen in beide Richtungen auseinander**
  (`differenzmethode_beide_richtungen`): Kommen nach einer Verlassenschaft von 100 000 Euro 5 000 Euro hervor, kostet die
  Nachtragsabhandlung nach § 12 Abs 1 (Bemessungsgrundlage nur das Neue) 585,50 Euro, nach der Differenzmethode 55,40 Euro.
  Kommen nach 5 050 Euro 50 Euro hervor, ist es umgekehrt: 17,10 Euro nach dem Gesetz, 202,10 Euro nach der Differenzmethode
  (der Sprung bei 5 090 Euro, `GKTG.Tarif.sprung_5090`).
* **Kleine Verlassenschaft** (`kleine_verlassenschaft`): Bei Aktiven bis 5 000 Euro unterbleibt die Abhandlung, wenn niemand
  die Fortsetzung beantragt (§ 153 Abs 1 AußStrG, `AustrianLawLean.AussStrG.Verlassenschaftsverfahren.abhandlungUnterbleibt`;
  im Beispiel nach beiden Lesarten der offenen Klammerung); der Gerichtskommissär bekommt dann 30 vH der Gebühr nach § 13,
  bei 4 800 Euro 175,70 statt 585,50 Euro, dazu 16,30 Euro für die Todesfallaufnahme, wenn der Beschluss nicht schon in
  ihrem Zuge vorbereitet werden kann.

## Nicht modelliert

* Wie Gegenstände bewertet werden (Verkehrswert, Liegenschaftsbewertungsgesetz, Inventar oder Vermögenserklärung nach § 12
  Abs 1): Das Modell nimmt die Werte als Eingabe.
* Die Wertungen des § 5 Abs 1 (ungewöhnlicher Umfang usw.) und des § 6 (besondere Härte) entscheidet das Modell nicht; es
  liefert nur den Rahmen, in dem das Gericht festsetzt. § 6 Abs 2 (Aufteilung bei mehreren Zahlungspflichtigen) fehlt.
* § 8 (unvollendete Amtshandlungen), § 9 (Entlohnung nach Notariats- und Rechtsanwaltstarif), § 10 (Barauslagen,
  Umsatzsteuer: nur als Hinweis), § 12 Abs 3 (Anerbenrecht), § 20 (Rechtshilfe), § 22 Abs 2 Satz 2 (Wert der zu sichernden
  Verlassenschaft); die §§ 23 bis 26 außer der Rundung.
* Die Bewertung des Hofs selbst (ob die Tätigkeit „hauptsächlich“ solche Liegenschaften betrifft): Eingabe *hof*. Bei einem
  Hof rechnet das Modell die Hundertsätze der §§ 17, 18 und 22, die Grenze des § 19 und die Kürzung des § 14 Abs 3 mit der
  Gebühr nach § 13 Abs 2 und die der §§ 15, 16 und 21 mit der nach § 14 Abs 2 (**Lesart**: „der sich nach § 13 ergebenden
  Gebühr“ und „der sich nach dem § 14 ergebenden Gebühr“ nennen keinen Absatz; Abs 2 ist eine Ausnahme in derselben
  Bestimmung).
* § 3 Abs 2 (Teil des Vermögens, Einkünfte): Eingabe. § 12 Abs 1 für die Abhandlung nach § 183 Abs 3 AußStrG (ergänzte
  Gesamtwerte): nicht modelliert. § 19 Satz 2 (mehrere Gerichtskommissäre). § 22 Abs 1 Z 1 außerhalb der Verlassenschaft
  (Rechnung, Ausweis, Vermögensteilung, 40 vH): nur als Inventar nach § 17 modelliert.
* § 8 Abs 2 (keine Gebühr bei Verschulden des Notars), dazu LG Eisenstadt RES0000064: Ist dem Gerichtskommissär vorzuwerfen,
  dass eine Liegenschaft nicht einbezogen wurde, dürfen dem Erben keine Mehrkosten entstehen. Die Nachtragsabhandlung im
  Modell nimmt an, dass den Notar kein Verschulden trifft.
* Beim Ersatz nach § 24 Abs 2 GGG (analog) die Ausnahme „es sei denn, dass ihnen der Verstorbene die Gebührenentrichtung
  auferlegt hat“ und die Frage, wie Vermächtnisse und Pflichtteile bewertet werden (Eingabe).
* § 5 Abs 2: Wann eine Amtshandlung „in der Zeit von 18 Uhr bis 8 Uhr“ liegt, nimmt das Modell nach ihrem Beginn (**Lesart**);
  ob ein Tag ein gesetzlicher Feiertag ist, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GKTG.Amtshandlungen

open Tarif
open Grundlagen.Wertung

/-! ## § 3: Bemessungsgrundlage -/

/-- § 3 Abs 1 Satz 3 GKTG: der Wert eines Unternehmens oder Gesellschaftsanteils nach Abzug der darauf bezüglichen Schulden,
    mindestens aber ein Viertel des Wertes ohne Abzug. Das Viertel ist auf ganze Cent abgerundet (**Lesart**, der Unterschied
    ist kleiner als ein Cent). Bei einem börsenotierten Anteil ist der Wert der Verkehrswert (Satz 4); dass auch dort die
    darauf bezüglichen anteiligen Schulden mit der Untergrenze eines Viertels abgezogen werden, ist eine **Lesart** (Satz 4
    regelt nur den Wert). -/
def unternehmenswert (wert schulden : Nat) : Nat := max (wert - schulden) (wert / 4)

/-- Ein Unternehmen oder Gesellschaftsanteil in der Verlassenschaft (Cent). -/
structure Unternehmen where
  /-- Wert ohne Abzug der Schulden (bei börsenotierten Anteilen der Verkehrswert, § 3 Abs 1 Satz 4). -/
  wert : Nat
  /-- Die darauf bezüglichen Schulden. -/
  schulden : Nat
  deriving Repr

/-- Die Verlassenschaft, wie sie der Bemessung zugrunde liegt (Cent). -/
structure Verlassenschaft where
  /-- Alle übrigen Aktiven, ohne Abzug von Schulden (Liegenschaften in der Regel zum dreifachen Einheitswert,
      § 167 Abs 2 AußStrG). -/
  aktiven : Nat
  /-- Unternehmen und Gesellschaftsanteile. -/
  unternehmen : List Unternehmen
  /-- Die übrigen Schulden, Barauslagen und Gebühren (§ 3 Abs 1 Satz 2: kein Abzug). -/
  schulden : Nat
  deriving Repr

/-- § 3 Abs 1 GKTG: die Bemessungsgrundlage. Die Schulden der Verlassenschaft werden nicht abgezogen, die eines Unternehmens
    oder Anteils schon, aber höchstens bis auf ein Viertel seines Werts. Gehören zur Verlassenschaft neben anderem Vermögen
    Unternehmen, rechnet das Modell jedes Unternehmen für sich nach Satz 3 und zählt die übrigen Aktiven ohne Abzug dazu
    (**Lesart**: Satz 3 spricht von einer Amtshandlung, die „ein Unternehmen“ betrifft). -/
def bemessungsgrundlage (v : Verlassenschaft) : Nat :=
  v.aktiven + (v.unternehmen.map (fun u => unternehmenswert u.wert u.schulden)).sum

/-- § 167 Abs 2 AußStrG: Wert einer Liegenschaft im Inventar, in der Regel der dreifache Einheitswert; auf Antrag einer
    Partei oder im Interesse einer schutzberechtigten Person der Wert nach dem Liegenschaftsbewertungsgesetz (Eingabe). -/
def liegenschaftswert (einheitswert : Nat) (schaetzwert : Option Nat) : Nat :=
  match schaetzwert with
  | some w => w
  | none => 3 * einheitswert

/-- **§ 3 Abs 1 Satz 2: Schulden senken die Bemessungsgrundlage nicht**, wie hoch sie auch sind. Ausgewiesen: Die Definition
    verwendet die Schulden der Verlassenschaft nicht; der Satz hält fest, dass das Modell dem Wortlaut folgt. -/
theorem schulden_mindern_nicht (v : Verlassenschaft) (s : Nat) :
    bemessungsgrundlage { v with schulden := s } = bemessungsgrundlage v := rfl

/-- **§ 3 Abs 1 Satz 3:** Der Wert eines Unternehmens liegt immer zwischen einem Viertel seines Werts und dem vollen Wert,
    für alle Werte und Schulden. -/
theorem unternehmen_viertel (w s : Nat) : w / 4 ≤ unternehmenswert w s ∧ unternehmenswert w s ≤ w := by
  unfold unternehmenswert; omega

/-- Die Grenze des Viertels beidseitig: Ein Unternehmen mit 100 000 Euro Wert und 75 000 Euro Schulden zählt mit 25 000 Euro
    (genau ein Viertel), mit 75 000,01 Euro Schulden ebenfalls (das Viertel greift), mit 74 999,99 Euro Schulden mit
    25 000,01 Euro (Abzug). -/
theorem unternehmen_grenze :
    unternehmenswert 10000000 7500000 = 2500000 ∧ unternehmenswert 10000000 7500001 = 2500000 ∧
    unternehmenswert 10000000 7499999 = 2500001 := by decide

/-- **Überschuldet (Anwendung von § 3 Abs 1):** 20 000 Euro Aktiven, 50 000 Euro Schulden: Bemessungsgrundlage 20 000 Euro,
    Gebühr nach § 13 Abs 1 seit 2023 1 394,30 Euro, genau so viel wie ohne Schulden. -/
theorem ueberschuldet_beispiel :
    bemessungsgrundlage ⟨2000000, [], 5000000⟩ = 2000000 ∧
    gebuehr13 .vo2023 (bemessungsgrundlage ⟨2000000, [], 5000000⟩) = 139430 ∧
    gebuehr13 .vo2023 (bemessungsgrundlage ⟨2000000, [], 0⟩) = 139430 := by decide

/-- **VfGH G 27/2014 (Anwendung):** Ein Haus mit einem Einheitswert von 30 000 Euro zählt in der Regel mit 90 000 Euro, auf
    Antrag mit dem Schätzwert (etwa 400 000 Euro). Die Gebühr nach § 13 Abs 1 beträgt dann 2 755,40 Euro oder 5 144,80 Euro
    (seit 2023). Der VfGH hielt den Unterschied für gleichheitskonform. -/
theorem vfgh_einheitswert_beispiel :
    liegenschaftswert 3000000 none = 9000000 ∧ liegenschaftswert 3000000 (some 40000000) = 40000000 ∧
    gebuehr13 .vo2023 9000000 = 275540 ∧ gebuehr13 .vo2023 40000000 = 514480 := by decide

/-! ## § 4: Zahlungspflicht -/

/-- Die Rolle einer Person im Verlassenschaftsverfahren (für § 4 GKTG). -/
inductive Rolle where
  /-- Erbe, der eine Erbantrittserklärung abgegeben hat. -/
  | erbe
  /-- Erbe, der zugleich pflichtteilsberechtigt ist (RS0110031). -/
  | pflichtteilsberechtigterErbe
  /-- Jemand anderer, dessen Stellung als unmittelbar Beteiligter das Modell nicht entscheidet (etwa ein Vermächtnisnehmer
      oder ein Pflichtteilsberechtigter, der nicht Erbe ist). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 4 GKTG: Ist die Person als Partei unmittelbar am Verfahren beteiligt und damit zur ungeteilten Hand zahlungspflichtig?
    Erben: ja (**Lesart**: Erben, die eine Erbantrittserklärung abgegeben haben, sind Parteien); pflichtteilsberechtigte Erben:
    ja (OGH RS0110031); sonst offen. -/
def zahlungspflichtig : Rolle → Wertung
  | .erbe => .ja
  | .pflichtteilsberechtigterErbe => .ja
  | .sonstige => .offen

/-- **RS0110031, ausgewiesen:** Ein pflichtteilsberechtigter Erbe ist unmittelbar Beteiligter (so der Rechtssatz); die Haftung
    zur ungeteilten Hand folgt dann aus dem Wortlaut des § 4. Der Satz hält nur fest, dass das Modell dem folgt; die
    Entscheidung erging 1998 zu § 4 in einer älteren Fassung (die geltende stammt aus BGBl. I Nr. 111/2007), der Begriff der
    „als Parteien am Verfahren unmittelbar Beteiligten“ ist geblieben (**Lesart**, dass der Rechtssatz weiter trägt). Ob
    jemand anderer haftet, lässt das Modell offen. -/
theorem pflichtteilsberechtigter_erbe_zahlt :
    zahlungspflichtig .pflichtteilsberechtigterErbe = .ja ∧ zahlungspflichtig .sonstige = .offen := by decide

/-- § 24 Abs 2 GGG, nach OGH 2 Ob 67/25d (RS0135467) **analog** auf die Gebühr des Gerichtskommissärs: Ein Erbe, der die Gebühr
    *gebuehr* gezahlt hat, kann von einem Erben, Vermächtnisnehmer oder Pflichtteilsberechtigten den Teil verlangen, der auf
    das ihm zustehende Vermögen (*anteil*) entfällt, gemessen am ganzen Vermögen (*gesamt*). Im Verhältnis der Werte, auf
    ganze Cent abgerundet (**Lesart**). -/
def ersatz (gebuehr anteil gesamt : Nat) : Nat := gebuehr * anteil / gesamt

/-- Der Ersatz übersteigt nie die gezahlte Gebühr, solange der Anteil nicht größer ist als das ganze Vermögen; für alle
    Beträge. -/
theorem ersatz_hoechstens_gebuehr (g a n : Nat) (h : a ≤ n) : ersatz g a n ≤ g := by
  unfold ersatz
  rcases Nat.eq_zero_or_pos n with hn | hn
  · subst hn; simp
  · exact (Nat.div_le_iff_le_mul_add_pred hn).2 (by
      have := Nat.mul_le_mul_left g h
      rw [Nat.mul_comm n g]; omega)

/-- **Ersatz unter Geschwistern (Anwendung, 2023):** Drei Kinder erben 300 000 Euro zu gleichen Teilen; eines zahlt die
    ganze Gebühr nach § 13 Abs 1 (4 362 Euro) und verlangt von jedem der beiden anderen 1 454 Euro. -/
theorem ersatz_beispiel :
    gebuehr13 .vo2023 30000000 = 436200 ∧ ersatz 436200 10000000 30000000 = 145400 := by decide

/-! ## § 5 und § 6: Erhöhung und Ermäßigung -/

/-- Ein Spielraum für die Festsetzung durch das Gericht (Cent, beide Grenzen einschließlich). -/
structure Spielraum where
  /-- Untergrenze. -/
  von : Nat
  /-- Obergrenze. -/
  bis : Nat
  deriving DecidableEq, Repr

/-- Der Spielraum, in dem das Gericht die Gebühr festsetzen darf, oder „offen“, solange eine Wertung nicht entschieden ist. -/
inductive Festsetzung where
  /-- Die Gebühr liegt im Spielraum. -/
  | spielraum (s : Spielraum)
  /-- Eine Wertung ist offen; das Modell sagt nicht, welcher Spielraum gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 1 GKTG: Ist die Amtshandlung von ungewöhnlichem Umfang usw. (Wertung *aussergewoehnlich*, und ein Antrag des
    Notars liegt vor), ist die Gebühr „in einem höheren als dem tarifmäßigen Ausmaß, jedoch nicht mehr als mit dem Doppelten“
    festzusetzen. Der Spielraum nennt den Tarif als Untergrenze nur als Grenze; die Wahl im Spielraum trifft das Gericht.
    Sonst gilt der Tarif. -/
def erhoehung5 (tarif : Nat) (antrag : Bool) (aussergewoehnlich : Wertung) : Festsetzung :=
  if !antrag then .spielraum ⟨tarif, tarif⟩
  else match aussergewoehnlich with
    | .ja => .spielraum ⟨tarif, 2 * tarif⟩
    | .nein => .spielraum ⟨tarif, tarif⟩
    | .offen => .offen

/-- § 6 Abs 1 GKTG: Bei einem mit Schulden schwer belasteten Vermögen und besonderer Härte (Wertung) darf die Gebühr bis auf
    die Hälfte herabgesetzt werden, die Hälfte nach § 11 auf volle 10 Cent aufgerundet (**Lesart**). *tarif* ist die
    tarifmäßige Gebühr des Zahlungspflichtigen (§ 6 Abs 1: „der auf ihn entfallenden“; die Aufteilung nach Abs 2 ist nicht
    modelliert); wie § 6 mit einer Erhöhung nach § 5 zusammenwirkt, ist offen. Der Tatbestand hat zwei
    Teile: die schwere Belastung (*schwerBelastet*) und die besondere Härte (*haerte*); steht einer fest nicht vor, gilt der
    Tarif. -/
def ermaessigung6 (tarif : Nat) (schwerBelastet haerte : Wertung) : Festsetzung :=
  match Wertung.und schwerBelastet haerte with
  | .ja => .spielraum ⟨vH 50 tarif, tarif⟩
  | .nein => .spielraum ⟨tarif, tarif⟩
  | .offen => .offen

open Grundlagen.WertungSchnittstelle in
/-- `Festsetzung` als flacher Ergebnistyp mit dem Offen-Ausgang `Festsetzung.offen`. -/
instance : Verfeinerbar Festsetzung := Verfeinerbar.flach Festsetzung.offen

theorem wertung_id_monoton : Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => w) := fun _ _ h => h

open Grundlagen.WertungSchnittstelle in
/-- **§ 5 Abs 1, Schnittstelle:** Mit Antrag und einem Tarif über null ist `erhoehung5` in der Wertung monoton (entscheidet
    man die offene Wertung, wird aus `offen` ein Spielraum, Entschiedenes bleibt) und exakt (offen genau dann, wenn die beiden
    Entscheidungen verschiedene Spielräume ergeben). -/
theorem erhoehung5_monoton_exakt (t : Nat) (ht : 0 < t) :
    Monoton (erhoehung5 t true) ∧ Exakt (erhoehung5 t true) :=
  flach_monoton_exakt Festsetzung.offen (fun w => w) (fun _ => .spielraum ⟨t, 2 * t⟩) (fun _ => .spielraum ⟨t, t⟩)
    (fun w => by cases w <;> rfl) wertung_id_monoton exakt_wertung (fun _ _ _ => rfl) (fun _ _ _ => rfl)
    (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp; omega)

open Grundlagen.WertungSchnittstelle in
/-- **§ 6 Abs 1, Schnittstelle:** Für einen Tarif ab 20 Cent ist `ermaessigung6` in beiden Wertungen monoton und exakt (die
    Kleene-Konjunktion ist read-once). Bei 10 Cent wäre die aufgerundete Hälfte gleich dem Tarif, beide Ausgänge gleich. -/
theorem ermaessigung6_monoton_exakt (t : Nat) (ht : 20 ≤ t) :
    Monoton (fun p : Wertung × Wertung => ermaessigung6 t p.1 p.2) ∧
    Exakt (fun p : Wertung × Wertung => ermaessigung6 t p.1 p.2) :=
  flach_monoton_exakt Festsetzung.offen (fun p : Wertung × Wertung => Wertung.und p.1 p.2)
    (fun _ => .spielraum ⟨vH 50 t, t⟩) (fun _ => .spielraum ⟨t, t⟩)
    (fun _ => rfl) und_monoton und_exakt (fun _ _ _ => rfl) (fun _ _ _ => rfl)
    (fun _ => by simp) (fun _ => by simp)
    (fun _ _ => by simp [vH]; omega)

/-- § 5 Abs 2 GKTG: Liegt die Amtshandlung in der Zeit von 18 Uhr bis 8 Uhr (Beginn in Minuten nach Mitternacht, 18 Uhr
    einschließlich, 8 Uhr ausschließlich; **Lesart**) oder an einem Samstag, Sonntag oder gesetzlichen Feiertag? -/
def ungewoehnlicheZeit (beginnMinute : Nat) (samstagSonntagFeiertag : Bool) : Bool :=
  samstagSonntagFeiertag || decide (18 * 60 ≤ beginnMinute) || decide (beginnMinute < 8 * 60)

/-- § 5 Abs 2 GKTG: Steht fest, dass die Gebühr um die Hälfte zu erhöhen ist? Die Zeit ist Tatsache, das Verlangen der Partei
    auch; ob „gerechtfertigte Gründe“ vorlagen, ist eine Wertung. Feststehendes geht vor: außerhalb der Zeit *nein*, auf
    Verlangen *ja*, sonst die Wertung. -/
def erhoehungUmHaelfte (beginnMinute : Nat) (samstagSonntagFeiertag verlangen : Bool) (gerechtfertigt : Wertung) :
    Wertung :=
  if !ungewoehnlicheZeit beginnMinute samstagSonntagFeiertag then .nein
  else if verlangen then .ja
  else gerechtfertigt

/-- Die um die Hälfte erhöhte Gebühr (§ 5 Abs 2, aufgerundet nach § 11) einer Amtshandlung, die allein vorgenommen wird. Im
    Zug eines Verlassenschaftsverfahrens gilt stattdessen § 21: zur Gebühr nach § 13 kommt die Hälfte der Gebühr der
    einzelnen Amtshandlung dazu (`zuschlag21`). -/
def umHaelfteErhoeht (tarif : Nat) : Nat := vH 150 tarif

/-- § 5 Abs 1 beidseitig: ohne Antrag der Tarif, mit Antrag und außergewöhnlicher Amtshandlung bis zum Doppelten, bei offener
    Wertung offen. § 6: bis auf die Hälfte; die Hälfte von 17,10 Euro sind 8,55 Euro, aufgerundet 8,60 Euro. -/
theorem erhoehung_ermaessigung_beispiele :
    erhoehung5 58550 false .ja = .spielraum ⟨58550, 58550⟩ ∧ erhoehung5 58550 true .ja = .spielraum ⟨58550, 117100⟩ ∧
    erhoehung5 58550 true .nein = .spielraum ⟨58550, 58550⟩ ∧ erhoehung5 58550 true .offen = .offen ∧
    ermaessigung6 1710 .ja .ja = .spielraum ⟨860, 1710⟩ ∧ ermaessigung6 1710 .nein .offen = .spielraum ⟨1710, 1710⟩ ∧
    ermaessigung6 1710 .ja .offen = .offen := by decide

/-- § 5 Abs 2 an den Uhrzeitgrenzen: 7:59 Uhr erhöht, 8:00 nicht; 17:59 nicht, 18:00 erhöht; an einem Samstag immer. Auf
    Verlangen der Partei steht die Erhöhung fest, sonst hängt sie an den gerechtfertigten Gründen. 50 vH mehr auf 2,80 Euro
    sind 4,20 Euro. -/
theorem uhrzeit_grenzen :
    ungewoehnlicheZeit 479 false = true ∧ ungewoehnlicheZeit 480 false = false ∧
    ungewoehnlicheZeit 1079 false = false ∧ ungewoehnlicheZeit 1080 false = true ∧
    ungewoehnlicheZeit 600 true = true ∧
    erhoehungUmHaelfte 600 false true .ja = .nein ∧ erhoehungUmHaelfte 1080 false true .offen = .ja ∧
    erhoehungUmHaelfte 1080 false false .offen = .offen ∧ umHaelfteErhoeht 280 = 420 := by decide

/-! ## §§ 14 bis 22: einzelne Amtshandlungen -/

/-- Die Gebühr „nach § 13“ als Grundlage der Hundertsätze und der Grenze des § 19: bei einem Hof (die Tätigkeit betrifft
    hauptsächlich selbst bewirtschaftete land- oder forstwirtschaftliche Liegenschaften, Tatsache `hof`, Pflichtangabe) die
    nach § 13 Abs 2, sonst nach Abs 1 (**Lesart**: „der sich nach § 13 ergebenden Gebühr“ umfasst Abs 2 als Ausnahme in § 13);
    mit § 7 (bis 40 Euro keine Gebühr, Wert gleich Vermögen). -/
def tarif13 (st : Stand) (hof : Bool) (b : Nat) : Nat :=
  if entfaellt b b then 0 else if hof then gebuehr13Lw st b else gebuehr13 st b

/-- Die Gebühr „nach dem § 14“: bei einem Hof 75 vH nach § 14 Abs 2, sonst Abs 1; mit § 7. -/
def tarif14 (st : Stand) (hof : Bool) (b : Nat) : Nat :=
  if entfaellt b b then 0 else if hof then gebuehr14Lw st b else gebuehr14 st b

/-- Eine Amtshandlung, die der Notar allein (nicht als Teil der ganzen Durchführung nach § 13 Abs 1) vornimmt. -/
inductive Einzelakt where
  /-- § 14: Todesfallaufnahme. -/
  | todesfallaufnahme
  /-- § 15: Sperre oder Versiegelung. -/
  | sperre
  /-- § 16: Übernahmeprotokoll, Amtsbestätigung (§ 172 AußStrG) oder Europäisches Nachlasszeugnis. -/
  | bestaetigung
  /-- § 17: Schätzung, Erbantrittserklärung, Vermögenserklärung oder ein Nachweis. -/
  | sonstige
  /-- § 17: Errichtung eines Inventars. -/
  | inventar
  /-- § 18: Vorbereitung eines Beschlusses nach § 153 AußStrG (Unterbleiben der Abhandlung). -/
  | unterbleiben
  /-- § 18: Überlassung an Zahlungs statt an nur einen Gläubiger. -/
  | ueberlassungEinGlaeubiger
  /-- § 22 Abs 1 Z 3: Überprüfung einer Rechnung oder eines Ausweises. -/
  | pruefungRechnung
  /-- § 22 Abs 2: Sicherung der Verlassenschaft bei ausländischer Zuständigkeit. -/
  | sicherungAusland
  deriving DecidableEq, Repr

/-- Die Gebühr eines Einzelakts bei der Bemessungsgrundlage *b* (§§ 14 bis 18, 22), je auf volle 10 Cent aufgerundet
    (§ 11). -/
def einzelgebuehr (st : Stand) (hof : Bool) (b : Nat) : Einzelakt → Nat
  | .todesfallaufnahme => tarif14 st hof b
  | .sperre => 2 * tarif14 st hof b
  | .bestaetigung => vH 30 (tarif14 st hof b)
  | .sonstige => vH 30 (tarif13 st hof b)
  | .inventar => vH 40 (tarif13 st hof b)
  | .unterbleiben => vH 30 (tarif13 st hof b)
  | .ueberlassungEinGlaeubiger => vH 30 (tarif13 st hof b)
  | .pruefungRechnung => vH 15 (tarif13 st hof b)
  | .sicherungAusland => vH 30 (tarif13 st hof b)

/-- Der Einzelakt ist ein Hundertsatz der Gebühr nach § 13 (§§ 17, 18, 22), nicht nach § 14. -/
def nach13 : Einzelakt → Bool
  | .todesfallaufnahme | .sperre | .bestaetigung => false
  | _ => true

/-- Der Einzelakt ist eine Amtshandlung der §§ 14 bis 17, also eine, die im Zuge des Verfahrens nach § 13 Abs 1 anfällt
    (§ 19) und für die § 21 den Zuschlag bemisst. -/
def nach14bis17 : Einzelakt → Bool
  | .todesfallaufnahme | .sperre | .bestaetigung | .sonstige | .inventar => true
  | _ => false

theorem zehn_teilt_summe (rs : List Rahmen) (h : ∀ r ∈ rs, 10 ∣ r.betrag) (b : Nat) : 10 ∣ summe rs b := by
  induction rs with
  | nil => exact Nat.dvd_zero 10
  | cons r rs ih =>
    simp only [summe, List.foldr, Rahmen.zuschlag] at ih ⊢
    exact Nat.dvd_add (Nat.dvd_mul_left_of_dvd (h r (List.mem_cons_self ..)) _)
      (ih (fun r' hr' => h r' (List.mem_cons_of_mem _ hr')))

/-- **Jede Gebühr nach § 13 Abs 1 ist ein Vielfaches von 10 Cent**, für jede Bemessungsgrundlage und jeden Stand (alle festen
    Beträge sind es). -/
theorem gebuehr13_zehn_cent (st : Stand) (b : Nat) : 10 ∣ gebuehr13 st b := by
  have hs : ∀ x, 10 ∣ sockel (betraege13 st).z1 (betraege13 st).z2 (betraege13 st).z3 x := by
    intro x; unfold sockel
    cases st <;> (split <;> (try split) <;> decide)
  have hr : ∀ r ∈ rahmen13 (betraege13 st), 10 ∣ r.betrag := by
    cases st <;> decide
  exact Nat.dvd_add (hs _) (zehn_teilt_summe _ hr _)

/-- Ebenso jede Gebühr nach § 13 Abs 2. -/
theorem gebuehr13Lw_zehn_cent (st : Stand) (b : Nat) : 10 ∣ gebuehr13Lw st b := by
  have h13 := gebuehr13_zehn_cent st b
  have ha : 10 ∣ (betraege13Lw st).abzug7 ∧ 10 ∣ (betraege13Lw st).abzug8 ∧ 10 ∣ (betraege13Lw st).abzug9 := by
    cases st <;> decide
  have hs : ∀ x, 10 ∣ sockel (betraege13Lw st).z1 (betraege13Lw st).z2 (betraege13Lw st).z3 x := by
    intro x; unfold sockel
    cases st <;> (split <;> (try split) <;> decide)
  have hr : ∀ r ∈ rahmenBis4360 (betraege13Lw st).z4 (betraege13Lw st).z5 (betraege13Lw st).z6, 10 ∣ r.betrag := by
    cases st <;> decide
  unfold gebuehr13Lw
  split
  · exact Nat.dvd_add (hs _) (zehn_teilt_summe _ hr _)
  · split
    · exact Nat.dvd_sub h13 ha.1
    · split
      · exact Nat.dvd_sub h13 ha.2.1
      · exact Nat.dvd_sub h13 ha.2.2

theorem tarif13_zehn_cent (st : Stand) (hof : Bool) (b : Nat) : 10 ∣ tarif13 st hof b := by
  unfold tarif13
  split
  · exact Nat.dvd_zero 10
  · cases hof
    · exact gebuehr13_zehn_cent st b
    · exact gebuehr13Lw_zehn_cent st b

theorem vH_le_bei_zehn {p t : Nat} (hp : p ≤ 100) (ht : 10 ∣ t) : vH p t ≤ t := by
  obtain ⟨k, rfl⟩ := ht
  unfold vH
  have h1 : p * (10 * k) + 999 ≤ 1000 * k + 999 := by
    have := Nat.mul_le_mul_right (10 * k) hp
    omega
  have h2 : (p * (10 * k) + 999) / 1000 ≤ (1000 * k + 999) / 1000 := Nat.div_le_div_right h1
  have h3 : (1000 * k + 999) / 1000 = k := by omega
  omega

/-- Kein Spielraum des § 5 Abs 1 reicht über das Doppelte, und jeder beginnt beim Tarif; jeder Spielraum des § 6 endet beim
    Tarif und geht nicht unter die (aufgerundete) Hälfte. Für alle Tarife, die ein Vielfaches von 10 Cent sind (das sind alle
    Gebühren nach § 13, `gebuehr13_zehn_cent`, `gebuehr13Lw_zehn_cent`), und alle Wertungen. Für einen Tarif unter 10 Cent
    läge die aufgerundete Hälfte über dem Tarif. -/
theorem spielraum_grenzen (t : Nat) (ht : 10 ∣ t) (a : Bool) (w w' : Wertung) :
    (∀ s, erhoehung5 t a w = .spielraum s → s.von = t ∧ s.bis ≤ 2 * t) ∧
    (∀ s, ermaessigung6 t w w' = .spielraum s → vH 50 t ≤ s.von ∧ s.bis = t) := by
  have hh := vH_le_bei_zehn (p := 50) (by decide) ht
  constructor
  · intro s h
    unfold erhoehung5 at h
    cases a <;> cases w <;> simp at h <;> subst h <;> simp <;> omega
  · intro s h
    unfold ermaessigung6 at h
    cases w <;> cases w' <;> simp [Wertung.und] at h <;> subst h <;> simp <;> omega

/-- **Ein Teilakt nach §§ 17, 18 oder 22 allein kostet nie mehr als das ganze Verfahren nach § 13**, für jede
    Bemessungsgrundlage, jeden Stand, mit und ohne Hof, trotz der Aufrundung auf 10 Cent. -/
theorem teilakt_nie_teurer_als_verfahren (st : Stand) (hof : Bool) (b : Nat) (a : Einzelakt) (h : nach13 a = true) :
    einzelgebuehr st hof b a ≤ tarif13 st hof b := by
  have hz := tarif13_zehn_cent st hof b
  cases a <;> simp [nach13] at h <;> simp only [einzelgebuehr] <;> exact vH_le_bei_zehn (by decide) hz

/-- § 19 GKTG: Mehrere Amtshandlungen der §§ 14 bis 17 eines Notars im Zuge des Verfahrens nach § 13 Abs 1 kosten zusammen
    höchstens die Gebühr nach § 13 (vorbehaltlich § 5, nicht modelliert). Für Akte außerhalb der §§ 14 bis 17 (§§ 18, 22)
    gilt § 19 nicht: `none`. -/
def gesamt (st : Stand) (hof : Bool) (b : Nat) (akte : List Einzelakt) : Option Nat :=
  if akte.all nach14bis17 then some (min ((akte.map (einzelgebuehr st hof b)).sum) (tarif13 st hof b)) else none

/-- § 19, ausgewiesen: Wo § 19 gilt, ist die Summe durch die Gebühr nach § 13 begrenzt (folgt aus der Definition mit dem
    Minimum). -/
theorem gesamt_hoechstens_13 (st : Stand) (hof : Bool) (b g : Nat) (akte : List Einzelakt)
    (h : gesamt st hof b akte = some g) : g ≤ tarif13 st hof b := by
  unfold gesamt at h
  split at h
  · cases h; exact Nat.min_le_right _ _
  · cases h

/-- **§ 19 an einem Beispiel (2023, 250 000 Euro, kein Hof):** Todesfallaufnahme 975,10, Inventar 1 589,70,
    Erbantrittserklärung und Vermögenserklärung je 1 192,30 Euro wären zusammen 4 949,40 Euro; § 19 begrenzt auf
    3 974,20 Euro. Todesfallaufnahme und Inventar allein bleiben darunter (2 564,80 Euro). Mit einem Akt des § 18 ist § 19
    nicht anwendbar. -/
theorem paragraph19_beispiel :
    gebuehr13 .vo2023 25000000 = 397420 ∧
    ([Einzelakt.todesfallaufnahme, .inventar, .sonstige, .sonstige].map (einzelgebuehr .vo2023 false 25000000)).sum = 494940 ∧
    gesamt .vo2023 false 25000000 [.todesfallaufnahme, .inventar, .sonstige, .sonstige] = some 397420 ∧
    gesamt .vo2023 false 25000000 [.todesfallaufnahme, .inventar] = some 256480 ∧
    gesamt .vo2023 false 25000000 [.todesfallaufnahme, .unterbleiben] = none := by decide

/-- § 14 Abs 3 GKTG: Hat ein anderer Notar die Todesfallaufnahme errichtet, wird die Gebühr nach § 13 um die Gebühr der
    Todesfallaufnahme „im Regelfall“ gekürzt (Lesart: die tarifmäßige nach § 14, ohne Erhöhung nach § 5). -/
def gekuerzt14Abs3 (st : Stand) (hof : Bool) (b : Nat) : Nat := tarif13 st hof b - tarif14 st hof b

/-- § 21 GKTG: Zuschlag für eine Amtshandlung der §§ 14 bis 17 zu einer Zeit nach § 5 Abs 2 im Zug des Verfahrens: die Hälfte
    der Gebühr, als wäre sie allein vorgenommen worden (auf 10 Cent aufgerundet, § 11). Für die Akte der §§ 18 und 22 gilt
    § 21 nicht: `none`. Ob die Zeit und die Voraussetzungen des § 5 Abs 2 vorliegen, sagt `erhoehungUmHaelfte`. -/
def zuschlag21 (st : Stand) (hof : Bool) (b : Nat) (a : Einzelakt) : Option Nat :=
  if nach14bis17 a then some (vH 50 (einzelgebuehr st hof b a)) else none

/-- § 14 Abs 3 und § 21 an einem Beispiel (2023, 250 000 Euro, kein Hof): Gekürzt um die Todesfallaufnahme bleiben
    2 999,10 Euro; eine Todesfallaufnahme am Samstag im Zug des Verfahrens bringt 487,60 Euro zur Gebühr nach § 13 dazu (die
    Hälfte von 975,10 Euro, aufgerundet). Für die Vorbereitung eines Beschlusses nach § 153 AußStrG (§ 18) gibt § 21 nichts. -/
theorem kuerzung_zuschlag_beispiel :
    gekuerzt14Abs3 .vo2023 false 25000000 = 299910 ∧ zuschlag21 .vo2023 false 25000000 .todesfallaufnahme = some 48760 ∧
    zuschlag21 .vo2023 false 25000000 .unterbleiben = none := by decide

/-- **Hof (§ 13 Abs 2, § 14 Abs 2, 2023, 250 000 Euro):** Die Gebühr nach § 13 Abs 2 ist 3 814,50 Euro, die Todesfallaufnahme
    75 vH: 731,40 Euro (aufgerundet von 731,325 Euro); ein Inventar allein 1 525,80 Euro statt 1 589,70 Euro. -/
theorem hof_beispiel :
    tarif13 .vo2023 true 25000000 = 381450 ∧ tarif14 .vo2023 true 25000000 = 73140 ∧
    einzelgebuehr .vo2023 true 25000000 .inventar = 152580 ∧ einzelgebuehr .vo2023 false 25000000 .inventar = 158970 := by
  decide

/-! ## § 18: Ein Gläubiger und die kleine Verlassenschaft -/

/-- **Ein Gläubiger oder mehrere (2023, 20 000 Euro, kein Hof):** Die Überlassung an Zahlungs statt an mehrere Gläubiger gehört
    zu § 13 Abs 1 (1 394,30 Euro), an nur einen Gläubiger kostet sie 30 vH (418,30 Euro, aufgerundet von 418,29 Euro). -/
theorem ein_glaeubiger_beispiel :
    gebuehr13 .vo2023 2000000 = 139430 ∧ einzelgebuehr .vo2023 false 2000000 .ueberlassungEinGlaeubiger = 41830 := by decide

/-- Die Gebühr des Gerichtskommissärs bei Unterbleiben der Abhandlung (§ 18): 30 vH der Gebühr nach § 13, dazu die
    Todesfallaufnahme nach § 14, wenn der Beschluss nicht schon in ihrem Zuge vorbereitet werden kann. -/
def gebuehrUnterbleiben (st : Stand) (hof : Bool) (b : Nat) (imZugeDerTodesfallaufnahme : Bool) : Nat :=
  einzelgebuehr st hof b .unterbleiben + (if imZugeDerTodesfallaufnahme then 0 else tarif14 st hof b)

/-- **Kleine Verlassenschaft (§ 153 Abs 1 AußStrG mit § 18 GKTG, 2023, kein Hof):** Bei 4 800 Euro Aktiven unterbleibt die
    Abhandlung, wenn niemand die Fortsetzung beantragt (im Modell von § 153 Abs 1, dessen Klammerung offen ist; hier trifft
    die Wertgrenze nach beiden Lesarten zu, Erbfolge aus Testament, keine Eintragung nötig). Der Gerichtskommissär bekommt
    175,70 Euro (30 vH von 585,50 Euro, aufgerundet), mit gesonderter Todesfallaufnahme 192 Euro. Bei 5 000,01 Euro
    unterbleibt sie nach der Wertgrenze nicht mehr; mit Fortsetzungsantrag auch bei 4 800 Euro nicht. -/
theorem kleine_verlassenschaft :
    AussStrG.Verlassenschaftsverfahren.abhandlungUnterbleibt 480000 false false false = true ∧
    AussStrG.Verlassenschaftsverfahren.abhandlungUnterbleibtStreng 480000 false false false = true ∧
    AussStrG.Verlassenschaftsverfahren.abhandlungUnterbleibt 500001 false false false = false ∧
    AussStrG.Verlassenschaftsverfahren.abhandlungUnterbleibt 480000 false false true = false ∧
    gebuehrUnterbleiben .vo2023 false 480000 true = 17570 ∧ gebuehrUnterbleiben .vo2023 false 480000 false = 19200 ∧
    gebuehr13 .vo2023 480000 = 58550 := by decide

/-! ## § 12 Abs 1: Nachtragsabhandlung -/

/-- § 12 Abs 1 GKTG: Gebühr der Nachtragsabhandlung nach § 183 Abs 1 und 2 AußStrG; Bemessungsgrundlage ist allein das neu
    hervorgekommene Vermögen *neu*. § 7 Satz 2: Die Nachtragsabhandlung betrifft einen Teil der ganzen Verlassenschaft
    (*alt* und *neu*); übersteigt diese 40 Euro, entfällt die Gebühr auch bei *neu* bis 40 Euro nicht (**Lesart**). -/
def nachtrag (st : Stand) (hof : Bool) (alt neu : Nat) : Nat :=
  if entfaellt neu (alt + neu) then 0 else if hof then gebuehr13Lw st neu else gebuehr13 st neu

/-- Die „Differenzmethode“, die nach LG Klagenfurt RKL0000125 seit BGBl. I Nr. 111/2007 nicht mehr gedeckt ist: die Gebühr
    für das ganze Vermögen minus die für das schon abgehandelte (§ 13 Abs 1). Nur zum Vergleich. -/
def differenzmethode (st : Stand) (alt neu : Nat) : Nat := gebuehr13 st (alt + neu) - gebuehr13 st alt

/-- **Gesetz und Differenzmethode gehen in beide Richtungen auseinander (2023, kein Hof):** 5 000 Euro neu nach 100 000 Euro:
    585,50 Euro nach § 12 Abs 1, 55,40 Euro nach der Differenzmethode. 50 Euro neu nach 5 050 Euro: 17,10 Euro nach § 12
    Abs 1, 202,10 Euro nach der Differenzmethode. Keine der beiden ist also immer die günstigere. Mit § 7: 30 Euro neu nach
    nichts kosten nichts, 30 Euro neu nach 100 000 Euro 17,10 Euro (Lesart zu § 7 Satz 2). -/
theorem differenzmethode_beide_richtungen :
    nachtrag .vo2023 false 10000000 500000 = 58550 ∧ differenzmethode .vo2023 10000000 500000 = 5540 ∧
    nachtrag .vo2023 false 505000 5000 = 1710 ∧ differenzmethode .vo2023 505000 5000 = 20210 ∧
    nachtrag .vo2023 false 0 3000 = 0 ∧ nachtrag .vo2023 false 10000000 3000 = 1710 := by decide

end AustrianLawLean.GKTG.Amtshandlungen
