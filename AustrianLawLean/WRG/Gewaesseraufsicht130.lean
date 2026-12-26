import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewässeraufsicht und wiederkehrende Überprüfungen (§§ 130 bis 136 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 130 (`NOR40151498`), § 131 (`NOR40044161`), § 132 (`NOR12141128`), § 133 (`NOR40080289`), § 134 (`NOR40191822`), § 134a (`NOR40151503`), § 134b (`NOR40151499`), § 136 (`NOR40044166`). Laut RIS gilt § 134 seit 26. April 2017 und § 134a seit 19. Juni 2013. § 135 ist durch BGBl. I Nr. 58/2017 aufgehoben. Die Funktionen mit Datum geben vor dem 26. April 2017 keine Antwort.

Zitate:
* § 131 Abs 1 Satz 1: „Zuständig für die Gewässeraufsicht ist hinsichtlich der in den §§ 99 und 100 angeführten Gewässer und Anlagen der Landeshauptmann, sonst die Bezirksverwaltungsbehörde; in den Fällen des § 95 ist jedoch für die ihm übertragenen Aufsichtsaufgaben der Wasserverband zuständig.“
* § 133 Abs 1 Satz 1: „Von Besichtigungen und Erhebungen, bei der fremde Anlagen oder Liegenschaften betreten werden, sind die davon unmittelbar Betroffenen – dringende Fälle ausgenommen – vorher zu verständigen.“
* § 133 Abs 5 Satz 2: „Die Organe der Behörde sind in dringenden Fällen befugt, sich unter Wahrung der Verhältnismäßigkeit der eingesetzten Mittel den Zutritt zu Grundstücken zu verschaffen, wenn dieser nicht freiwillig gewährt wird.“
* § 134 Abs 1: „Öffentliche Wasserversorgungsanlagen einschließlich der Schutzgebiete sind vom Wasserberechtigten auf seine Kosten durch Sachverständige oder geeignete Anstalten und Unternehmungen hygienisch und technisch überprüfen zu lassen.“
* § 134 Abs 3: „Überprüfungen nach Abs. 1 und 2 haben in Zeitabständen von höchstens fünf Jahren zu erfolgen, sofern die Wasserrechtsbehörde nicht unter Bedachtnahme auf besondere Umstände kürzere Zeitabstände vorschreibt.“
* § 134 Abs 4 Satz 2: „Untersuchungen gemäß § 82b der Gewerbeordnung gelten als Überprüfung im Sinne dieses Bundesgesetzes, wenn sie in gleichen oder kürzeren Zeitabständen erfolgen.“
* § 134a Abs 3 Satz 1: „Der Anlagenbetreiber hat auf seine Kosten den Zustand des Grundwassers im Hinblick auf eine mögliche Verschmutzung aufgrund der von ihm am Anlagengelände durchgeführten Tätigkeiten (Abs. 1) in Zeitabständen von mindestens fünf Jahren durch Sachverständige oder geeignete Anstalten überwachen zu lassen (wiederkehrende Überwachung), sofern die zuständige Behörde nicht unter Bedachtnahme auf besondere Umstände kürzere Zeitabstände vorschreibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „WRG 1959 §134“ und OGH, Norm „WRG §132“, „§134“; nur Rechtssätze, nicht alle Treffer. Zu §§ 130, 131, 133, 136 nichts abgefragt. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH 2005/07/0077 (7. 7. 2005; ECLI:AT:VWGH:2005:2005070077.X01):** »Anders als § 134 Abs. 4 WRG 1959 schreibt § 134 Abs. 2 legcit nicht ausdrücklich die Überprüfung der Dichtheit von Leitungen vor« Was geprüft wird, richtet sich nach dem Einzelfall.
* **VwGH 99/07/0183 (25. 6. 2001; ECLI:AT:VWGH:2001:1999070183.X05):** »Er ist in Form eines Befundes zu erbringen.« Zum Nachweis der Dichtheit.
* **VwGH 89/07/0119 (30. 6. 1992; ECLI:AT:VWGH:1992:1989070119.X01):** »Die Vorschreibungen iSd § 33 Abs 4 WRG sind an den konsenswerbenden Anlagenbetreiber zu richten und gehen nicht zu Lasten Dritter« Die Überprüfung trifft die Berechtigten auf ihre Kosten.
* **VwGH 1409/76 (24. 4. 1978; ECLI:AT:VWGH:1978:1976001409.X01):** »Ein solcher Auftrag hat sich auf das Maß der Einwirkungen auf ein Gewässer zu beschränken.«
* **VwGH Ra 2017/07/0071 (28. 2. 2019; ECLI:AT:VWGH:2019:RA2017070071.L02):** »Die Anordnung der Talsperrenüberwachung nach § 134 Abs. 7 WRG 1959 hat aufgrund einer Einzelfallbeurteilung zu erfolgen.« Die Anordnung ist Eingabe `bescheidAbs7`.
* **VwGH Ra 2017/07/0071 (28. 2. 2019; ECLI:AT:VWGH:2019:RA2017070071.L03):** »Der Begriff der "allgemeinen Sicherheit" kann in diesem Fall mit dem Begriff der "öffentlichen Sicherheit" gleichgesetzt werden.«
* **OGH, RS0049929 (ECLI:AT:OGH0002:1991:RS0049929):** »Ein Organ der Gewässeraufsicht, das auf einer Deponie eine Probe zieht, muß bei Anwendung des maßgeblichen Sorgfaltsmaßstabes des § 1299 ABGB dem Laboratorium alle jene Umstände bekannt geben« Zur Haftung bei der Aufsicht; nicht gerechnet.

## Annahmen

* „Zwei Monate“ und „fünf Jahre“ sind Kalenderzeiträume; das Ende wird nicht auf den nächsten Werktag verschoben (nicht geprüft).
* Ob eine Anlage eine Lager- oder Leitungsanlage nach § 31a ist, ist Eingabe.

## Befunde

* **Befund in Alltagssprache (`wrg_pruefpflicht134_wer`):** Regelmäßig prüfen lassen müssen nach § 134 öffentliche Wasserversorger, wer nach § 32 einleiten darf und Betreiber von Lager- und Leitungsanlagen nach § 31a; ein eigener Hausbrunnen fällt nicht schon deshalb darunter.
* **Befund in Alltagssprache (`wrg_pruefabstand134_fuenfjahre`):** Spätestens alle fünf Jahre ist zu prüfen, außer die Behörde schreibt kürzere Abstände vor.
* **Befund in Alltagssprache (`wrg_abstand134a_widerspruch`):** Bei Industrieanlagen verlangt der Wortlaut Überwachung in Abständen von mindestens fünf Jahren; ob kürzere oder längere Abstände gemeint sind, ist unklar.

## Spannungen

### § 134a Abs 3: „mindestens fünf Jahren“ statt „höchstens“
**Art:** Wortlaut

**Stellen:** § 134a Abs 3 Satz 1 WRG, § 134 Abs 3 WRG

**Wortlaut:** „in Zeitabständen von mindestens fünf Jahren“ mit dem Vorbehalt „sofern die zuständige Behörde nicht unter Bedachtnahme auf besondere Umstände kürzere Zeitabstände vorschreibt“ (`NOR40151503`); § 134 Abs 3 sagt „höchstens“.

**Rechtsprechung:** Keine dazu gesucht.

**Modell:** `WRG.Gewaesseraufsicht130.abstand134aZulaessig` rechnet beide Lesarten und gibt nur bei genau fünf Jahren eine Antwort.

### § 130 Abs 3 verweist auf § 131 Abs 4
**Art:** Redaktion

**Stellen:** § 130 Abs 3 Satz 2 WRG, § 131 Abs 4 WRG

**Wortlaut:** „Die Verständigung von der Beschau hat in sinngemäßer Anwendung der §§ 131 Abs. 4 und 133 Abs. 1 zu erfolgen.“ (`NOR40151498`); § 131 Abs 4 regelt die Mitwirkung der Gemeinden.

**Rechtsprechung:** Keine dazu gesucht.

**Modell:** `WRG.Gewaesseraufsicht130.verstaendigungNoetig` rechnet nur § 133 Abs 1.

## Nicht modelliert

Die Aufgaben der Gewässeraufsicht und der Beschau, die Verordnungen der Ministerin oder des Ministers und die Berichtspflichten sind nur genannt. § 135 ist aufgehoben.

@nicht-modelliert p130/abs1/satz1: Gegenstand der Gewässeraufsicht
@nicht-modelliert p130/abs1/z1: Gewässerpolizei
@nicht-modelliert p130/abs1/z2: Zustandsaufsicht
@nicht-modelliert p130/abs1/z3: ökologische und chemische Aufsicht
@nicht-modelliert p130/abs1/z4: Schutz des Grundwassers
@nicht-modelliert p130/abs1/z5/satz1: Tätigkeiten nach § 59g
@nicht-modelliert p130/abs1/z5/satz2: Kosten trägt der Verursacher
@nicht-modelliert p130/abs1/z5/satz3: Kosten nach § 76 AVG
@nicht-modelliert p130/abs1/z6/satz1: Überprüfung von Begrenzungen und Eingriffen
@nicht-modelliert p130/abs1/z6/satz2: Kosten trägt der Berechtigte
@nicht-modelliert p130/abs1/z6/satz3: Kosten nach § 76 AVG
@nicht-modelliert p130/abs2/satz1: Beschau dicht besiedelter Strecken
@nicht-modelliert p130/abs2/satz2: sinngemäße Verordnungen
@nicht-modelliert p130/abs2/satz3: Durchführung der Beschau
@nicht-modelliert p130/abs2/satz4: Beschau auf Antrag, Ermessen
@nicht-modelliert p130/abs3/satz1: Umfang der Beschau
@nicht-modelliert p130/abs3/satz3: schriftliches Festhalten
@nicht-modelliert p130/abs4/satz1: Abstimmung mit Umweltinspektionsprogrammen
@nicht-modelliert p130/abs4/satz2: Beiziehung der Gewässeraufsicht
@nicht-modelliert p130/abs4/satz3: Verordnungsermächtigung
@nicht-modelliert p130/abs4/satz4: Daten im Wasserinformationssystem
@nicht-modelliert p131/abs2: unmittelbare Aufsicht der Oberbehörden
@nicht-modelliert p131/abs3: Kontrollen an Donau, Grenzgewässern und Wildbächen
@nicht-modelliert p131/abs4: Mitwirkung der Gemeinden
@nicht-modelliert p131/abs5: vorläufige Maßnahmen der Ortspolizei
@nicht-modelliert p132/abs1/satz1: Bestellung der Organe
@nicht-modelliert p132/abs1/satz2: Organe des Sicherheitsdienstes
@nicht-modelliert p132/abs2: Organe von Verbänden und Genossenschaften
@nicht-modelliert p132/abs5/satz1: Vereidigung und Ausweis
@nicht-modelliert p132/abs5/satz2: strafrechtlicher Schutz
@nicht-modelliert p132/abs5/satz3: Ermächtigung zu Strafverfügungen
@nicht-modelliert p132/abs5/satz4: Verordnungsermächtigung
@nicht-modelliert p133/abs1/satz2: Beanstandungen an Ort und Stelle
@nicht-modelliert p133/abs2: Überprüfung jederzeit im Bedarfsfall
@nicht-modelliert p133/abs3: Anwendung des § 72
@nicht-modelliert p133/abs4/satz1: Heranziehung der bautechnischen Stelle
@nicht-modelliert p133/abs4/satz2: Behebung kleinerer Schäden
@nicht-modelliert p133/abs6: Verordnungsermächtigung
@nicht-modelliert p134/abs5/satz1: Vorlage des Befunds
@nicht-modelliert p134/abs5/satz3: elektronische Vorlage
@nicht-modelliert p134/abs5/satz4: technische Formate
@nicht-modelliert p134/abs6: Verordnungsermächtigung
@nicht-modelliert p134a/abs1/satz2: Verfahrenskoordination
@nicht-modelliert p134a/abs2/satz1: Verordnungsermächtigung
@nicht-modelliert p134a/abs2/satz2: Datenzugang
@nicht-modelliert p134a/abs2/satz3: Register
@nicht-modelliert p134a/abs3/satz2: Abstände nach Risikobeurteilung, Ermessen
@nicht-modelliert p134a/abs3/satz3: Vorlage bei Einstellung
@nicht-modelliert p134a/abs3/satz4: Verfahrenskoordination
@nicht-modelliert p134b/t1/satz2: die allgemeine Gewässeraufsicht bleibt
@nicht-modelliert p136/abs1: Berichte und unaufschiebbare Maßnahmen der Organe
@nicht-modelliert p136/abs2/satz1: Behebung der Missstände
@nicht-modelliert p136/abs2/satz2: Benachrichtigung anderer Behörden
@nicht-modelliert p136/abs2/satz3: Berichte dieser Behörden
@nicht-modelliert p136/abs3/satz2: Hinweis auf die Aufhebung eines Absatzes

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130 bis 136 WRG, VwGH 2005/07/0077, Ra 2017/07/0071 | `wrg_pruefpflicht134_wer`, `wrg_pruefabstand134_fuenfjahre`, `wrg_abstand134a_widerspruch`

namespace AustrianLawLean.WRG.Gewaesseraufsicht130

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Funktionen mit Datum rechnen die Fassung ab 26. April 2017. -/
def stand : Datum := ⟨2017, 4, 26⟩

/-- Wer für die Aufsicht zuständig ist. -/
inductive Aufsicht where
  | landeshauptmann
  | bezirksverwaltungsbehoerde
  | wasserverband
  | offen
  deriving DecidableEq, Repr

/-- § 131 Abs 1 Satz 1: `nach99oder100`: Gewässer oder Anlage nach §§ 99, 100; `verband95`: Aufsichtsaufgabe, die nach § 95 einem Wasserverband übertragen ist.
    @key p131/abs1/satz1 -/
def zustaendigAufsicht (nach99oder100 verband95 : Wertung) : Aufsicht :=
  match verband95 with
  | .ja => .wasserverband
  | .offen => .offen
  | .nein => match nach99oder100 with
    | .ja => .landeshauptmann
    | .nein => .bezirksverwaltungsbehoerde
    | .offen => .offen

/-- § 131 Abs 1 Satz 2 und § 134 Abs 7: Darf der Bundesminister die Anlage auf Stand- und Betriebssicherheit prüfen? Talsperre oder Speicher über 15 m oder mehr als 500 000 m³, ausgenommen Flusskraftwerke; sonst nur, wenn ein Bescheid nach § 134 Abs 7 sie einbezieht.
    @key p131/abs1/satz2
    @key p134/abs7 -/
def talsperrenPruefbar (hoeheCm mengeM3 : Nat) (flusskraftwerk : Bool) (bescheidAbs7 : Wertung) : Wertung :=
  (Wertung.ofBool (!flusskraftwerk && (decide (1500 < hoeheCm) || decide (500000 < mengeM3)))).oder bescheidAbs7

/-- § 132 Abs 3: Kann die Person Aufsichtsorgan sein?
    @key p132/abs3/satz1
    @key p132/abs3/lita
    @key p132/abs3/litb
    @key p132/abs3/litc -/
def organGeeignet (oesterreicher koerperlichGeeignet vertrauenswuerdig kenntnisse : Wertung) : Wertung :=
  oesterreicher.und (koerperlichGeeignet.und (vertrauenswuerdig.und kenntnisse))

/-- § 132 Abs 4: Wird ein Mangel an Vertrauenswürdigkeit angenommen? „Insbesondere“: andere Gründe sind möglich, deshalb nie `nein`. `verbrechenOderGenanntesVergehen`: Verbrechen oder Vergehen gegen Leben, körperliche Sicherheit, Sittlichkeit oder aus Gewinnsucht.
    @key p132/abs4 -/
def vertrauensmangel (verbrechenOderGenanntesVergehen : Bool) (freiheitsstrafeMonate : Nat) (rechtskraeftig getilgt : Bool) : Wertung :=
  if rechtskraeftig && !getilgt && (verbrechenOderGenanntesVergehen || decide (6 ≤ freiheitsstrafeMonate)) then .ja else .offen

/-- § 133 Abs 1 Satz 1: Sind die Betroffenen vorher zu verständigen? Bei Betreten fremder Anlagen oder Liegenschaften, außer in dringenden Fällen.
    @key p133/abs1/satz1
    @key p130/abs3/satz2 -/
def verstaendigungNoetig (betrittFremdes dringend : Wertung) : Wertung := betrittFremdes.und dringend.nicht

/-- § 133 Abs 5: Dürfen die Organe und ihre Sachverständigen Grundstücke betreten? Nur, soweit erforderlich.
    @key p133/abs5/satz1 -/
def betretenBefugt (erforderlich betrautOderHerangezogen : Wertung) : Wertung := erforderlich.und betrautOderHerangezogen

/-- § 133 Abs 5 Satz 2: Zwangsweiser Zutritt nur durch Organe der Behörde, in dringenden Fällen, verhältnismäßig, wenn der Zutritt nicht freiwillig gewährt wird.
    @key p133/abs5/satz2 -/
def zwangsZutritt (organDerBehoerde dringend verhaeltnismaessig freiwilligGewaehrt : Wertung) : Wertung :=
  organDerBehoerde.und (dringend.und (verhaeltnismaessig.und freiwilligGewaehrt.nicht))

/-- § 134 Abs 1, 2 und 4: Besteht eine Pflicht zur Überprüfung nach § 134?
    @key p134/abs1
    @key p134/abs2
    @key p134/abs4/satz1 -/
def pruefpflicht134 (oeffentlicheWasserversorgung wasserberechtigtNach32 anlage31a : Wertung) : Wertung :=
  oeffentlicheWasserversorgung.oder (wasserberechtigtNach32.oder anlage31a)

/-- § 134 Abs 3 und 4: Bis wann muss die nächste Überprüfung spätestens erfolgen? Fünf Jahre ab der letzten, bei kürzerem Abstand der Behörde dieser (`behoerdeMonate`). `none`: vor der Fassung.
    @key p134/abs3 -/
def naechsteBis (letzte : Datum) (behoerdeMonate : Option Nat) : Option Datum :=
  if Datum.lt letzte stand then none
  else some (letzte.plusMonate (min 60 (behoerdeMonate.getD 60)))

/-- § 134 Abs 4 Satz 2: Gilt eine Untersuchung nach § 82b GewO als Überprüfung? Nur bei gleichen oder kürzeren Abständen.
    @key p134/abs4/satz2 -/
def gewo82bGenuegt (abstandMonate82b vorgeschriebenMonate : Nat) : Bool := decide (abstandMonate82b ≤ vorgeschriebenMonate)

/-- § 134 Abs 5 Satz 2: Haftet, wer einen unrichtigen Befund verfasst? Bei Vorsatz oder grober Fahrlässigkeit.
    @key p134/abs5/satz2 -/
def befundhaftung (unrichtig vorsatz grobFahrlaessig : Wertung) : Wertung := unrichtig.und (vorsatz.oder grobFahrlaessig)

/-- § 134a Abs 1 Satz 1: Ist ein Bericht über den Ausgangszustand zu erstellen?
    @key p134a/abs1/satz1 -/
def ausgangsberichtNoetig (anlageAnhang1IED relevanteStoffe neuOderKonsensErneuert : Wertung) : Wertung :=
  anlageAnhang1IED.und (relevanteStoffe.und neuOderKonsensErneuert)

/-- § 134a Abs 3 Satz 1: Ist ein Überwachungsabstand zulässig? Lesart A (Wortlaut): mindestens fünf Jahre; Lesart B (wie § 134 Abs 3): höchstens fünf Jahre; nur bei genau fünf Jahren stimmen sie überein.
    @key p134a/abs3/satz1 -/
def abstand134aZulaessig (monate : Nat) : Wertung :=
  if decide (60 ≤ monate) = decide (monate ≤ 60) then Wertung.ofBool (decide (60 ≤ monate)) else .offen

/-- § 134b Satz 1: Nimmt die Anlagenbehörde auch die weitergehenden Befugnisse des WRG wahr?
    @key p134b/t1/satz1 -/
def anlagenbehoerdeZustaendig (verfahrenGewOAWGMinROG wrgMitanzuwenden wrgWeitergehend : Wertung) : Wertung :=
  verfahrenGewOAWGMinROG.und (wrgMitanzuwenden.und wrgWeitergehend)

/-- § 136 Abs 3 Satz 1: Kann der Landeshauptmann einen Beitrag zu Barauslagen der Aufsicht verlangen? Nicht, wenn die Maßnahme auf Ansuchen oder durch Verschulden verursacht wurde.
    @key p136/abs3/satz1 -/
def aufsichtsbeitrag (aufAnsuchenOderVerschulden barauslagen erheblicherVorteil : Wertung) : Wertung :=
  aufAnsuchenOderVerschulden.nicht.und (barauslagen.und erheblicherVorteil)

/-- Über 15 m oder mehr als 500 000 m³, ausgenommen Flusskraftwerke, sonst nur mit Bescheid. -/
theorem wrg_talsperre131_grenzen :
    talsperrenPruefbar 1501 0 false .nein = .ja ∧ talsperrenPruefbar 1500 500000 false .nein = .nein ∧ talsperrenPruefbar 100 500001 false .nein = .ja ∧
    talsperrenPruefbar 9999 999999 true .nein = .nein ∧ talsperrenPruefbar 100 100 true .ja = .ja ∧ talsperrenPruefbar 100 100 false .offen = .offen ∧
    zustaendigAufsicht .ja .nein = .landeshauptmann ∧ zustaendigAufsicht .nein .nein = .bezirksverwaltungsbehoerde ∧ zustaendigAufsicht .ja .ja = .wasserverband := by decide

/-- Geeignete Organe, Vertrauensmangel („insbesondere“, deshalb nie nein), Verständigung und Zutritt. -/
theorem wrg_organ132_zutritt133 :
    organGeeignet .ja .ja .ja .ja = .ja ∧ organGeeignet .nein .ja .ja .ja = .nein ∧ vertrauensmangel true 0 true false = .ja ∧ vertrauensmangel false 6 true false = .ja ∧
    vertrauensmangel false 5 true false = .offen ∧ vertrauensmangel true 0 true true = .offen ∧ verstaendigungNoetig .ja .nein = .ja ∧ verstaendigungNoetig .ja .ja = .nein ∧
    betretenBefugt .nein .ja = .nein ∧ zwangsZutritt .ja .ja .ja .nein = .ja ∧ zwangsZutritt .ja .ja .ja .ja = .nein ∧ zwangsZutritt .nein .ja .ja .nein = .nein ∧ zwangsZutritt .ja .nein .ja .nein = .nein := by decide

/-- Öffentliche Versorgung, Einleiter nach § 32 oder Lageranlage nach § 31a; sonst nicht nach § 134. -/
theorem wrg_pruefpflicht134_wer :
    pruefpflicht134 .ja .nein .nein = .ja ∧ pruefpflicht134 .nein .ja .nein = .ja ∧ pruefpflicht134 .nein .nein .ja = .ja ∧ pruefpflicht134 .nein .nein .nein = .nein ∧ pruefpflicht134 .nein .nein .offen = .offen := by decide

/-- Höchstens fünf Jahre, kürzere Vorschreibung geht vor, längere nicht. -/
theorem wrg_pruefabstand134_fuenfjahre :
    naechsteBis ⟨2021, 3, 15⟩ none = some ⟨2026, 3, 15⟩ ∧ naechsteBis ⟨2021, 3, 15⟩ (some 24) = some ⟨2023, 3, 15⟩ ∧ naechsteBis ⟨2021, 3, 15⟩ (some 120) = some ⟨2026, 3, 15⟩ ∧
    naechsteBis ⟨2016, 1, 1⟩ none = none ∧ gewo82bGenuegt 36 60 = true ∧ gewo82bGenuegt 61 60 = false ∧ befundhaftung .ja .nein .ja = .ja ∧ befundhaftung .ja .nein .nein = .nein := by decide

/-- Nur genau fünf Jahre sind nach beiden Lesarten zulässig. -/
theorem wrg_abstand134a_widerspruch :
    abstand134aZulaessig 60 = .ja ∧ abstand134aZulaessig 59 = .offen ∧ abstand134aZulaessig 61 = .offen := by decide

/-- Ausgangsbericht, Anlagenverfahren und Beitrag nach ihren Voraussetzungen. -/
theorem wrg_bericht134a_beitrag136 :
    ausgangsberichtNoetig .ja .ja .ja = .ja ∧ ausgangsberichtNoetig .ja .nein .ja = .nein ∧ anlagenbehoerdeZustaendig .ja .ja .ja = .ja ∧ anlagenbehoerdeZustaendig .ja .ja .nein = .nein ∧
    aufsichtsbeitrag .nein .ja .ja = .ja ∧ aufsichtsbeitrag .ja .ja .ja = .nein ∧ aufsichtsbeitrag .nein .ja .nein = .nein := by decide

/-- Jede Voraussetzung des Organs ist nötig; die Grenztage und Grenzwerte der Überprüfungsfristen. -/
theorem wrg_grenzen132_134a :
    organGeeignet .ja .nein .ja .ja = .nein ∧ organGeeignet .ja .ja .nein .ja = .nein ∧ organGeeignet .ja .ja .ja .nein = .nein ∧
    naechsteBis ⟨2017, 4, 26⟩ none = some ⟨2022, 4, 26⟩ ∧ naechsteBis ⟨2017, 4, 25⟩ none = none ∧
    gewo82bGenuegt 60 60 = true ∧ abstand134aZulaessig 58 = .offen := by decide +kernel

end AustrianLawLean.WRG.Gewaesseraufsicht130
