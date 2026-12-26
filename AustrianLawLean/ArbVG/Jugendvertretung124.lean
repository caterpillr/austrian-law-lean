import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.Konzernvertretung88a

/-!
# Jugendversammlung, Jugendvertrauensrat und Rechtsausübung Minderjähriger (§§ 124 bis 131 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 124
(`NOR40123104`), § 125 (`NOR40123105`), § 126 (`NOR40123106`), § 127 (`NOR12097102`), § 128 (`NOR12097103`), § 129
(`NOR12112272`), § 130 (`NOR12097105`), § 131 (`NOR12097106`). § 123 (Jugendliche und Schwelle) steht in `ArbVG.Betriebsrat`; § 170 Abs 1 und `fortdauer2020` in
`ArbVG.Konzernvertretung88a`.
Vorfassung (historisch, bis 31. Dezember 2010): § 126 (`NOR40073553`).

Zitate:
* **§ 124 Abs 1 ArbVG:** „Die Jugendversammlung besteht aus der Gesamtheit der jugendlichen Arbeitnehmer des Betriebes und der Mitglieder des Jugendvertrauensrates, die nicht jugendliche Arbeitnehmer sind.“
* **§ 124 Abs 2 Z 3 ArbVG:** „Beschlußfassung über die Enthebung des Jugendvertrauensrates.“
* **§ 124 Abs 3 ArbVG:** „Die Jugendversammlung ist vom Jugendvertrauensrat mindestens einmal in jedem Kalenderhalbjahr einzuberufen.“
* **§ 124 Abs 6 ArbVG:** „In der Jugendversammlung sind alle jugendlichen Arbeitnehmer (§ 123 Abs. 3), sowie die Mitglieder des Jugendvertrauensrates, die nicht jugendliche Arbeitnehmer sind, stimmberechtigt, sofern sie am Tag der Jugendversammlung im Betrieb beschäftigt sind.“
* **§ 125 Abs 1 Satz 1 ArbVG:** „Der Jugendvertrauensrat besteht, soweit Abs. 2 nicht anderes bestimmt, in Betrieben mit 5 bis 10 jugendlichen Arbeitnehmern aus einer Person (Jugendvertreter), in Betrieben mit 11 bis 30 jugendlichen Arbeitnehmern aus zwei Mitgliedern, in Betrieben mit 31 bis 50 jugendlichen Arbeitnehmern aus drei Mitgliedern, in Betrieben mit 51 bis 100 jugendlichen Arbeitnehmern aus vier Mitgliedern.“
* **§ 125 Abs 1 Satz 2 ArbVG:** „In Betrieben mit mehr als 100 jugendlichen Arbeitnehmern erhöht sich für je weitere hundert jugendliche Arbeitnehmer die Zahl der Mitglieder um eines.“
* **§ 125 Abs 1 Satz 3 ArbVG:** „In Betrieben mit mehr als 1 000 jugendlichen Arbeitnehmern erhöht sich die Zahl der Mitglieder für je weitere 500 jugendliche Arbeitnehmer um eines.“
* **§ 125 Abs 1 Satz 4 ArbVG:** „Bruchteile von hundert bzw. fünfhundert werden für voll gerechnet.“
* **§ 125 Abs 2 Satz 1 ArbVG:** „In Betrieben, in denen sowohl der Gruppe der Arbeiter als auch der Gruppe der Angestellten dauernd mindestens fünf jugendliche Arbeitnehmer angehören, besteht der Jugendvertrauensrat aus von den jugendlichen Arbeitnehmern jeder Gruppe getrennt zu wählenden Mitgliedern.“
* **§ 125 Abs 3 Satz 1 ArbVG:** „Die Zahl der zu wählenden Mitglieder des Jugendvertrauensrates richtet sich nach der Zahl der jugendlichen Arbeitnehmer am Tag der Wahlausschreibung.“
* **§ 126 Abs 1 Satz 1 ArbVG:** „Die Tätigkeitsdauer des Jugendvertrauensrates beträgt zwei Jahre.“
* **§ 126 Abs 3 Satz 1 ArbVG:** „Der Wahlvorstand besteht aus zwei Arbeitnehmern, die wahlberechtigt (Abs. 4) oder wählbar (Abs. 5) sein müssen, und einem vom Betriebsrat – bei getrennten Betriebsräten vom Betriebsausschuß – entsandten Betriebsratsmitglied.“
* **§ 126 Abs 3 Satz 3 ArbVG:** „Mindestens zwei Mitglieder des Wahlvorstandes müssen Arbeitnehmer des Betriebes sein.“
* **§ 126 Abs 4 ArbVG:** „Wahlberechtigt sind alle jugendlichen Arbeitnehmer des Betriebes, die am Tag der Wahlausschreibung sowie am Tag der Wahl im Betrieb beschäftigt sind.“
* **§ 126 Abs 5 Z 1 ArbVG:** „am Tag der Wahlausschreibung das 23. Lebensjahr noch nicht vollendet haben und“
* **§ 126 Abs 5 Z 2 ArbVG:** „am Tag der Wahl seit mindestens sechs Monaten im Betrieb beschäftigt sind.“
* **§ 127 Abs 3 Satz 1 ArbVG:** „Die Mitgliedschaft zum Jugendvertrauensrat erlischt, wenn das Mitglied des Jugendvertrauensrates eine Wahl zum Mitglied des Betriebsrates annimmt.“
* **§ 127 Abs 4 Satz 1 ArbVG:** „Die Mitgliedschaft zum Jugendvertrauensrat ist vom Gericht abzuerkennen, wenn das Mitglied des Jugendvertrauensrates, abgesehen von der Vollendung des 21. Lebensjahres, die Wählbarkeit nicht oder nicht mehr besitzt.“
* **§ 128 Abs 1 ArbVG:** „Auf die Geschäftsführung des Jugendvertrauensrates sind, sofern dieser aus mindestens drei Mitgliedern besteht, die Bestimmungen der §§ 66 Abs. 1, 2, 3 erster und dritter Satz, 4 bis 6 und 8, 67 Abs. 1, 2 und 4, 68 Abs. 1, 2 erster und zweiter Satz und Abs. 3, 70 erster Satz sowie 72 sinngemäß anzuwenden.“
* **§ 128 Abs 2 Satz 1 ArbVG:** „Besteht der Jugendvertrauensrat aus zwei Mitgliedern, so haben sie, soweit sie nicht die Geschäfte untereinander aufteilen, ihre Aufgaben gemeinsam durchzuführen.“
* **§ 128 Abs 4 Satz 4 ArbVG:** „Der Jugendvertrauensrat ist berechtigt, an den Sitzungen des Betriebsrates und des Betriebsausschusses durch einen Vertreter mit beratender Stimme teilzunehmen.“
* **§ 129 Abs 1 Satz 2 ArbVG:** „Besteht im Betrieb ein Betriebsrat, so hat der Jugendvertrauensrat, sofern Abs. 3 nicht anderes bestimmt, seine Aufgaben im Einvernehmen mit dem Betriebsrat wahrzunehmen.“
* **§ 129 Abs 3 Z 1 ArbVG:** „Bei allen Angelegenheiten, die die Interessen der jugendlichen Arbeitnehmer des Betriebes betreffen, beim Betriebsrat und, sofern ein solcher nicht besteht, beim Betriebsinhaber entsprechende Maßnahmen zu beantragen und auf die Beseitigung von Mängeln hinzuwirken;“
* **§ 130 Abs 1 Satz 2 ArbVG:** „Das Gericht darf der Entlassung eines Mitgliedes oder Ersatzmitgliedes des Jugendvertrauensrates, eines Mitgliedes des Wahlvorstandes oder eines Wahlwerbers, sofern diese Personen Lehrlinge im Sinne des Berufsausbildungsgesetzes sind, auch aus den im § 15 Abs. 3 lit. c und f des Berufsausbildungsgesetzes, BGBl. Nr. 142/1969, genannten Gründen zustimmen.“
* **§ 130 Abs 2 Satz 1 ArbVG:** „Der Ablauf der gesetzlichen oder einer kollektivvertraglichen Frist nach § 18 des Berufsausbildungsgesetzes, BGBl. Nr. 142/1969, wird durch die Bewerbung um die Bestellung zum Mitglied des Jugendvertrauensrates, durch die Bestellung zum Mitglied des Wahlvorstandes und durch die Wahl zum Mitglied des Jugendvertrauensrates gehemmt.“
* **§ 130 Abs 2 Satz 2 ArbVG:** „Die Hemmung dauert für Mitglieder des Wahlvorstandes und für Wahlwerber vom Zeitpunkt ihrer Bestellung bzw. Bewerbung bis zum Ablauf der Frist zur Anfechtung der Wahl, für Mitglieder des Jugendvertrauensrates vom Zeitpunkt der Annahme der Wahl bis zum Ablauf der jeweiligen Tätigkeitsdauer.“
* **§ 130 Abs 3 Satz 1 ArbVG:** „Für die Teilnahme an Schulungs- und Bildungsveranstaltungen im Sinne des § 118 Abs. 3 hat jedes Mitglied des Jugendvertrauensrates Anspruch auf Freistellung von der Arbeitsleistung unter Fortzahlung des Entgeltes bis zur Dauer von zwei Wochen innerhalb einer Funktionsperiode.“
* **§ 130 Abs 4 Satz 1 ArbVG:** „Die Kündigung eines Arbeitnehmers kann gemäß § 105 auch mit der Begründung angefochten werden, daß der Grund zur Kündigung“
* **§ 131 ArbVG:** „Die Ausübung von Rechten und die Übernahme von Pflichten nach den Bestimmungen dieses Hauptstückes bedürfen zu ihrer Rechtsgültigkeit nicht der Einwilligung des gesetzlichen Vertreters.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz): zu §§ 124 bis 129 und § 131 keine Rechtssätze unter der jeweiligen Norm.

* **RS0113032** (`ECLI:AT:OGH0002:1999:RS0113032`, 9ObA118/99i; 1999-06-02): »Vom Kündigungsschutz nach § 105 Abs 3 Z 1 lit e ArbVG und § 130 Abs 4 Z 2 ArbVG werden auch Ersatzmitglieder, soferne ihnen nicht der Sonderschutz nach § 120 Abs 4 Z 1 ArbVG zukommt, erfaßt, wenn das Kündigungsmotiv die Eigenschaft des Arbeitnehmers, Ersatzmitglied zu sein oder gewesen zu sein, weil auch durch die Ersatzmitgliedschaft der Tatbestand "Bewerbung um eine Mitgliedschaft" zum Betriebsrat oder Jugendvertrauensrat erfüllt wird.« Trägt `anfechtungsGrundJvr`.

## Spannungen

### Die Altersgrenze 21 in § 127 Abs 4 passt nicht zur Wählbarkeit bis 23
**Art:** widersprüchliche Verweisung
§ 127 Abs 4 nimmt die Vollendung des 21. Lebensjahres von der Aberkennung aus, während § 126 Abs 5 Z 1 seit der Fassung ab 2011
die Wählbarkeit bis zur Vollendung des 23. Lebensjahres am Tag der Wahlausschreibung verlangt (früher 21, siehe die historische
Fassung). Wer nach der Ausschreibung 21 wird, verliert daher nach beiden Bestimmungen nichts; der Ausnahmesatz ist überholt.

## Befunde

* **Stufen der Mitglieder (`arbvg_jvrZahl_grenzen`):** 5 bis 10 Jugendliche ein Vertreter, 11 bis 30 zwei, 31 bis 50 drei, 51 bis 100
  vier, je angefangene 100 einer mehr, über 1 000 je angefangene 500.
* **Ausschlüsse bei der Wählbarkeit (`arbvg_jvr_waehlbar_ausschluesse`):** Nahe Angehörige des Betriebsinhabers und Heimarbeiter
  sind nicht wählbar; in neuen Betrieben und Saisonbetrieben braucht es keine sechs Monate.
* **Keine Zustimmung der Eltern (`arbvg_minderjaehrige_ohne_einwilligung`):** Die Rechte und Pflichten dieses Hauptstücks üben
  Minderjährige ohne Einwilligung des gesetzlichen Vertreters aus.

**Annahmen:** Alter als vollendete Lebensjahre am jeweiligen Stichtag (Eingabe); ‚Jugendliche‘ nach § 123 Abs 3 (unter 18, Lehrlinge
unter 21). Die Stufen über 1 000 ersetzen dort die Hunderterstufe. Ob § 49 Abs 3 (Zuwarten einer halben Stunde) auch für die
Enthebung des Jugendvertrauensrates gilt, sagt der sinngemäße Verweis nicht; ohne die Hälfte ist das Ergebnis offen.

## Nicht modelliert

* @nicht-modelliert p124/abs2/satz1: Einleitungssatz zu den Aufgaben der Jugendversammlung.
* @nicht-modelliert p124/abs2/z1: Behandlung von Berichten; Aufgabe ohne Rechtsfolge.
* @nicht-modelliert p124/abs2/z2: Wahl des Wahlvorstandes; die Zusammensetzung rechnet `wahlvorstandZulaessig`.
* @nicht-modelliert p124/abs4/satz1: Einleitungssatz zu den Einberufungsberechtigten.
* @nicht-modelliert p124/abs4/z1: Einberufung durch den ältesten Jugendlichen; in `einberufungsBerechtigt`.
* @nicht-modelliert p124/abs4/z2: Einberufung durch jeden Betriebsrat; in `einberufungsBerechtigt`.
* @nicht-modelliert p124/abs4/z3: Einberufung durch Interessenvertretung; in `einberufungsBerechtigt`.
* @nicht-modelliert p124/abs5: Teilnahme eines Betriebsratsvertreters mit beratender Stimme; Erlaubnis.
* @nicht-modelliert p124/abs7: Verweis auf Vorschriften der Betriebsversammlung.
* @nicht-modelliert p125/abs2/satz2: getrennte Anwendung der Stufen je Gruppe; `jvrZahl` je Gruppe.
* @nicht-modelliert p125/abs3/satz2: spätere Änderungen ohne Einfluß; Folge der Stichtagsrechnung in `jvrZahl`.
* @nicht-modelliert p125/abs3/satz3: Verweis auf § 65.
* @nicht-modelliert p125/abs4: Verhältnisvertretung der Geschlechter ‚soll‘; Ordnungsgebot.
* @nicht-modelliert p126/abs1/satz2: Beginn der Tätigkeitsdauer; Zeitpunktregel ohne Rechnung.
* @nicht-modelliert p126/abs2: Bestellung des Wahlvorstandes durch die Jugendversammlung; Organisation.
* @nicht-modelliert p126/abs3/satz4: je ein Wahlvorstandsmitglied je Gruppe bei getrennter Wahl; Organisation.
* @nicht-modelliert p126/abs6/satz1: getrennte Wahlvorschläge; Verfahren.
* @nicht-modelliert p126/abs6/satz2: Wahl am selben Ort zur gleichen Zeit; Verfahren.
* @nicht-modelliert p126/abs7/satz2: Anfechtungsrecht jedes Betriebsrates; Klagebefugnis ohne Voraussetzung.
* @nicht-modelliert p127/abs1: Ende mit Zeitablauf; die Dauer rechnet `jvrTaetigkeitsEnde`.
* @nicht-modelliert p127/abs2: Verweis auf § 62.
* @nicht-modelliert p127/abs3/satz1: Die Mitgliedschaft erlischt mit der Annahme der Wahl zum Betriebsrat; bloße Wiedergabe ohne Rechnung.
* @nicht-modelliert p127/abs3/satz2: Verweis auf § 64 Abs 1 und 3.
* @nicht-modelliert p127/abs4/satz2: Klagebefugte zur Aberkennung; Aufzählung.
* @nicht-modelliert p128/abs2/satz2: Verweis auf §§ 66 Abs 7 und 68 Abs 2.
* @nicht-modelliert p128/abs3: Vertretung durch Vorsitzenden oder Stellvertreter; Organisation.
* @nicht-modelliert p128/abs4/satz1: Einladung des Betriebsrates zu Sitzungen; Organisation.
* @nicht-modelliert p128/abs4/satz2: Teilnahme des Betriebsrates mit beratender Stimme; Erlaubnis.
* @nicht-modelliert p128/abs4/satz3: Einladung des Jugendvertrauensrates; Ordnungsvorschrift.
* @nicht-modelliert p128/abs4/satz4: Teilnahme durch einen Vertreter mit beratender Stimme; bloße Befugnis ohne Voraussetzung.
* @nicht-modelliert p128/abs5/satz1: Beschlüsse zur Kenntnis bringen; Ordnungsvorschrift.
* @nicht-modelliert p128/abs5/satz2: Beratung des Betriebsrates in Anwesenheit; Pflicht ohne Voraussetzung.
* @nicht-modelliert p128/abs6: Bedachtnahme auf Gruppenzugehörigkeit; Ordnungsgebot.
* @nicht-modelliert p129/abs1/satz1: Programmsatz über die Interessen der Jugendlichen.
* @nicht-modelliert p129/abs1/satz3: Verweis auf § 39.
* @nicht-modelliert p129/abs2: Beratung und Unterstützung des Betriebsrates; gegenseitige Pflichten ohne Rechenfolge.
* @nicht-modelliert p129/abs3/satz1: Einleitungssatz zu den Befugnissen.
* @nicht-modelliert p129/abs3/z2: Überwachung der Jugendschutzvorschriften; Befugnis ohne Voraussetzung.
* @nicht-modelliert p129/abs3/z3: Teilnahme an Unterweisungen; Befugnis.
* @nicht-modelliert p129/abs3/z4: Vorschlagsrecht zur Berufsausbildung.
* @nicht-modelliert p129/abs3/z5: Teilnahme an Beratungen zwischen Betriebsrat und Betriebsinhaber; Befugnis.
* @nicht-modelliert p129/abs3/z6: Teilnahme an Betriebsratssitzungen; bloße Befugnis.
* @nicht-modelliert p129/abs4: Auskunftspflicht; Pflicht ohne Voraussetzung.
* @nicht-modelliert p130/abs1/satz1: Verweis auf §§ 115, 116, 120 bis 122 (Schutz wie Betriebsräte, `ArbVG.Betriebsratsschutz`).
* @nicht-modelliert p130/abs2/satz2: Dauer der Hemmung (von Bewerbung, Bestellung oder Annahme bis Ablauf der Anfechtungsfrist bzw. der Tätigkeitsdauer); Zeitraum aus Tagen, die das Modell nicht führt.
* @nicht-modelliert p130/abs2/satz3: Zustimmung zur vorzeitigen Auflösung bei Tatbestand des § 121; Verweisung.
* @nicht-modelliert p130/abs3/satz2: Verweis auf § 118 Abs 4 und 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 124 bis 131 ArbVG, OGH RS0113032 | `arbvg_jvrZahl_grenzen`, `arbvg_jvr_waehlbar_grenzen`, `arbvg_jvr_bildungsfreistellung`, `arbvg_minderjaehrige_ohne_einwilligung`

namespace AustrianLawLean.ArbVG.Jugendvertretung124

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Konzernvertretung88a (Ablauf2020 fortdauer2020)

/-- **§ 123 Abs 3 (Wiederholung):** Jugendliche: unter 18 Jahren, Lehrlinge unter 21 Jahren. -/
def istJugendlich (alter : Nat) (lehrling : Bool) : Bool := alter < 18 || (lehrling && alter < 21)

/-- Stimmberechtigte der Jugendversammlung. -/
structure Teilnehmer where
  /-- Alter in vollendeten Jahren am Tag der Versammlung. -/
  alter : Nat
  /-- Lehrling. -/
  lehrling : Bool
  /-- Mitglied des Jugendvertrauensrates. -/
  mitgliedJvr : Bool
  /-- Am Tag der Versammlung im Betrieb beschäftigt. -/
  beschaeftigt : Bool

/-- **§ 124 Abs 1:** Zur Jugendversammlung gehören die Jugendlichen und die nicht jugendlichen Mitglieder des Jugendvertrauensrates.
    @key 10008329/p124/abs1 -/
def gehoertZurJugendversammlung (p : Teilnehmer) : Bool := istJugendlich p.alter p.lehrling || p.mitgliedJvr

/-- **§ 124 Abs 6:** Stimmberechtigt, wer dazugehört und an diesem Tag beschäftigt ist.
    @key 10008329/p124/abs6 -/
def stimmberechtigt (p : Teilnehmer) : Bool := gehoertZurJugendversammlung p && p.beschaeftigt

/-- **§ 124 Abs 2 Z 3 und Abs 7 (mit § 49 Abs 2 Satz 1 und 2, Abs 3):** Ist die Enthebung des Jugendvertrauensrates beschlossen?
    Einfache Mehrheit der abgegebenen Stimmen; bei Anwesenheit mindestens der Hälfte der Stimmberechtigten gültig, sonst offen
    (§ 49 Abs 3 sinngemäß). Unmögliche Zahlen geben `none`.
    @key 10008329/p124/abs2/z3 -/
def versammlungKannEntheben (stimmberechtigte anwesend jaStimmen abgegeben : Nat) : Option Wertung :=
  if stimmberechtigte < anwesend ∨ anwesend < abgegeben ∨ abgegeben < jaStimmen then none
  else if 2 * jaStimmen ≤ abgegeben then some nein
  else if stimmberechtigte ≤ 2 * anwesend then some ja
  else some offen

/-- **§ 124 Abs 3:** Mindestens einmal je Kalenderhalbjahr.
    @key 10008329/p124/abs3 -/
def jugendversammlungFaellig (imHalbjahrSchonEinberufen : Bool) : Bool := !imHalbjahrSchonEinberufen

/-- Wer einberufen darf. -/
inductive Einberufer where
  /-- Jugendvertrauensrat. -/
  | jvr
  /-- Ältester stimmberechtigter Jugendlicher. -/
  | aeltester
  /-- Betriebsrat. -/
  | betriebsrat
  /-- Berufsvereinigung oder Interessenvertretung. -/
  | interessenvertretung

/-- **§ 124 Abs 3 und 4:** Ohne (oder mit funktionsunfähigem) Jugendvertrauensrat die drei Ersatzberechtigten; sonst er selbst. -/
def einberufungsBerechtigt (jvrFunktionsfaehig : Bool) : Einberufer → Bool
  | .jvr => jvrFunktionsfaehig
  | .aeltester | .betriebsrat | .interessenvertretung => !jvrFunktionsfaehig

/-- **§ 125 Abs 1:** Zahl der Mitglieder nach der Zahl der jugendlichen Arbeitnehmer am Tag der Wahlausschreibung; unter fünf keine.
    @key 10008329/p125/abs1/satz1
    @key 10008329/p125/abs1/satz2
    @key 10008329/p125/abs1/satz3
    @key 10008329/p125/abs1/satz4
    @key 10008329/p125/abs3/satz1 -/
def jvrZahl (jugendliche : Nat) : Nat :=
  if jugendliche < 5 then 0
  else if jugendliche ≤ 10 then 1
  else if jugendliche ≤ 30 then 2
  else if jugendliche ≤ 50 then 3
  else if jugendliche ≤ 100 then 4
  else if jugendliche ≤ 1000 then 4 + (jugendliche - 100 + 99) / 100
  else 13 + (jugendliche - 1000 + 499) / 500

/-- **§ 125 Abs 2:** Getrennte Wahl, wenn beide Gruppen dauernd mindestens fünf Jugendliche haben.
    @key 10008329/p125/abs2/satz1 -/
def getrennteWahl (arbeiter angestellte : Nat) : Bool := 5 ≤ arbeiter && 5 ≤ angestellte

/-- **§ 126 Abs 1 Satz 1 mit § 170 Abs 1:** Ende der Tätigkeitsdauer des Jugendvertrauensrates: zwei Jahre ab der Konstituierung,
    im Frühjahr 2020 verlängert.
    @key 10008329/p126/abs1/satz1 -/
def jvrTaetigkeitsEnde (konstituiert : Datum) : Ablauf2020 := fortdauer2020 (konstituiert.plusJahre 2)

/-- **§ 126 Abs 3:** Wahlvorstand: zwei wahlberechtigte oder wählbare Arbeitnehmer und ein Betriebsratsmitglied. Ohne
    Betriebsrat oder ohne rechtzeitige Entsendung (`ohneEntsendung`) drei Personen: wahlberechtigte oder wählbare Arbeitnehmer
    (`berechtigte`) oder auch Vorstandsmitglieder oder Angestellte einer Berufsvereinigung oder Interessenvertretung
    (`verbandspersonen`). Mindestens zwei Mitglieder Arbeitnehmer des Betriebes.
    @key 10008329/p126/abs3/satz1
    @key 10008329/p126/abs3/satz2
    @key 10008329/p126/abs3/satz3 -/
def wahlvorstandZulaessig (ohneEntsendung : Bool) (berechtigte brMitglieder verbandspersonen arbeitnehmerDesBetriebes : Nat) :
    Bool :=
  (if ohneEntsendung then berechtigte + verbandspersonen == 3 && brMitglieder == 0
    else berechtigte == 2 && brMitglieder == 1 && verbandspersonen == 0) &&
  2 ≤ arbeitnehmerDesBetriebes && arbeitnehmerDesBetriebes ≤ berechtigte + brMitglieder

/-- **§ 126 Abs 4:** Wahlberechtigt: Jugendliche, die an beiden Tagen beschäftigt sind.
    @key 10008329/p126/abs4 -/
def wahlberechtigt (jugendlichBeiAusschreibung beschaeftigtBeiAusschreibung beschaeftigtBeiWahl : Bool) : Bool :=
  jugendlichBeiAusschreibung && beschaeftigtBeiAusschreibung && beschaeftigtBeiWahl

/-- Angaben zu einer Person, die gewählt werden will. -/
structure JvrKandidat where
  /-- Vollendete Lebensjahre am Tag der Wahlausschreibung. -/
  alterBeiAusschreibung : Nat
  /-- Monate im Betrieb am Wahltag. -/
  monateBeschaeftigtAmWahltag : Nat
  /-- Neuerrichteter Betrieb oder Saisonbetrieb (§ 53 Abs 5, 6). -/
  neuerrichtetOderSaisonbetrieb : Wertung
  /-- Angehörige des Betriebsinhabers oder eines Organmitglieds nach § 53 Abs 3 Z 1 oder 2. -/
  angehoerigerNachP53 : Bool
  /-- Heimarbeiter (§ 53 Abs 3 Z 3). -/
  heimarbeiter : Bool

/-- **§ 126 Abs 5 mit Abs 7 Satz 1 und § 53 Abs 3, 5:** Wählbar: bei der Ausschreibung noch nicht 23, am Wahltag seit sechs
    Monaten beschäftigt (in neuen Betrieben und Saisonbetrieben nicht nötig), weder naher Angehöriger noch Heimarbeiter.
    @key 10008329/p126/abs5/satz1
    @key 10008329/p126/abs5/z1
    @key 10008329/p126/abs5/z2
    @key 10008329/p126/abs7/satz1 -/
def waehlbarJvr (k : JvrKandidat) : Wertung :=
  und (ofBool (k.alterBeiAusschreibung < 23 && !k.angehoerigerNachP53 && !k.heimarbeiter))
    (oder (ofBool (6 ≤ k.monateBeschaeftigtAmWahltag)) k.neuerrichtetOderSaisonbetrieb)

/-- **§ 127 Abs 4 Satz 1:** Aberkennung, wenn die Wählbarkeit aus anderem Grund als der Vollendung des 21. Lebensjahres fehlt.
    @key 10008329/p127/abs4/satz1 -/
def mandatAbzuerkennen (waehlbarkeitFehlt nurWegenAlter21 : Bool) : Bool := waehlbarkeitFehlt && !nurWegenAlter21

/-- **§ 128 Abs 1 und 2:** Geschäftsführungsvorschriften ab drei Mitgliedern; zwei handeln gemeinsam.
    @key 10008329/p128/abs1
    @key 10008329/p128/abs2/satz1 -/
def geschaeftsfuehrungNachBr (mitglieder : Nat) : Bool := 3 ≤ mitglieder

/-- **§ 129 Abs 1 Satz 2:** Mit Betriebsrat im Einvernehmen mit ihm.
    @key 10008329/p129/abs1/satz2 -/
def brauchtEinvernehmen (betriebsratBesteht massnahmeNachAbs3 : Bool) : Bool := betriebsratBesteht && !massnahmeNachAbs3

/-- Adressat eines Antrags. -/
inductive Adressat where
  /-- Betriebsrat. -/
  | betriebsrat
  /-- Betriebsinhaber. -/
  | betriebsinhaber

/-- **§ 129 Abs 3 Z 1:** Antrag beim Betriebsrat, ohne Betriebsrat beim Betriebsinhaber.
    @key 10008329/p129/abs3/z1 -/
def antragAdressat (betriebsratBesteht : Bool) : Adressat := if betriebsratBesteht then .betriebsrat else .betriebsinhaber

/-- **§ 130 Abs 1 Satz 2:** Bei Lehrlingen zusätzliche Zustimmungsgründe zur Entlassung nach § 15 Abs 3 lit c und f BAG.
    @key 10008329/p130/abs1/satz2 -/
def zusatzEntlassungsgruende (lehrling : Bool) : List String := if lehrling then ["c", "f"] else []

/-- **§ 130 Abs 2:** Ablauf der Frist nach § 18 BAG ist gehemmt durch Bewerbung, Bestellung in den Wahlvorstand und Wahl.
    @key 10008329/p130/abs2/satz1 -/
def bagFristGehemmt (beworben imWahlvorstand gewaehlt : Bool) : Bool := beworben || imWahlvorstand || gewaehlt

/-- **§ 130 Abs 3:** Bildungsfreistellung mit Entgelt bis zwei Wochen je Funktionsperiode.
    @key 10008329/p130/abs3/satz1 -/
def jvrBildungsfreistellungTage (arbeitstageProWoche : Nat) : Nat := 2 * arbeitstageProWoche

/-- **§ 130 Abs 4 mit RS0113032:** Kündigungsanfechtung nach § 105 auch mit diesen Gründen (auch für Ersatzmitglieder).
    @key 10008329/p130/abs4/satz1
    @key 10008329/p130/abs4/z1
    @key 10008329/p130/abs4/z2
    @key 10008329/p130/abs4/z3 -/
def anfechtungsGrundJvr (frueheresMandat bewerbung wahlvorstand ersatzmitglied : Bool) : Bool :=
  frueheresMandat || bewerbung || wahlvorstand || ersatzmitglied

/-- **§ 131:** Braucht die Ausübung eines Rechts oder die Übernahme einer Pflicht nach diesem Hauptstück die Einwilligung des
    gesetzlichen Vertreters? Für Rechte und Pflichten dieses Hauptstücks nein, gleich ob minderjährig; über andere sagt der
    Paragraf nichts (`none`).
    @key 10008329/p131/t1 -/
def einwilligungNoetig (minderjaehrig rechtNachDiesemHauptstueck : Bool) : Option Bool :=
  if rechtNachDiesemHauptstueck then some false else if minderjaehrig then none else some false

/-! ## Grenzfälle -/

/-- **Satz:** `istJugendlich` stimmt mit der Definition des § 123 Abs 3 in `ArbVG.Betriebsrat` überein. -/
theorem arbvg_istJugendlich_wie_betriebsrat (p : AustrianLawLean.ArbVG.Betriebsrat.BrPerson) :
    istJugendlich p.alter p.lehrling = AustrianLawLean.ArbVG.Betriebsrat.jugendlich p := rfl

/-- **Satz (§ 124):** Ein 19-jähriger Lehrling gehört dazu, ein 19-jähriger Angestellter nur als Mitglied; ohne Beschäftigung kein
    Stimmrecht. -/
theorem arbvg_jugendversammlung_faelle :
    stimmberechtigt ⟨19, true, false, true⟩ = true ∧ stimmberechtigt ⟨19, false, false, true⟩ = false ∧
    stimmberechtigt ⟨19, false, true, true⟩ = true ∧ stimmberechtigt ⟨17, false, false, false⟩ = false ∧
    einberufungsBerechtigt true .jvr = true ∧ einberufungsBerechtigt true .betriebsrat = false ∧
    einberufungsBerechtigt false .aeltester = true := by decide

/-- **Satz (§ 125 Abs 1):** Grenzen beidseitig: 4 keiner, 5 bis 10 eins, 11 zwei, 101 fünf, 1 000 dreizehn, 1 001 vierzehn,
    1 500 vierzehn, 1 501 fünfzehn. -/
theorem arbvg_jvrZahl_grenzen :
    jvrZahl 4 = 0 ∧ jvrZahl 5 = 1 ∧ jvrZahl 10 = 1 ∧ jvrZahl 11 = 2 ∧ jvrZahl 30 = 2 ∧ jvrZahl 31 = 3 ∧ jvrZahl 50 = 3 ∧
    jvrZahl 51 = 4 ∧ jvrZahl 100 = 4 ∧ jvrZahl 101 = 5 ∧ jvrZahl 200 = 5 ∧ jvrZahl 201 = 6 ∧ jvrZahl 1000 = 13 ∧
    jvrZahl 1001 = 14 ∧ jvrZahl 1500 = 14 ∧ jvrZahl 1501 = 15 := by decide

/-- **Satz (§§ 125 Abs 2, 126):** Getrennt ab je fünf; 22 wählbar, 23 nicht; fünf Monate zu kurz; ohne Betriebsrat auch zwei
    Arbeitnehmer und ein Angestellter der Gewerkschaft. -/
theorem arbvg_jvr_waehlbar_grenzen :
    getrennteWahl 5 5 = true ∧ getrennteWahl 5 4 = false ∧ waehlbarJvr ⟨22, 6, nein, false, false⟩ = ja ∧
    waehlbarJvr ⟨23, 6, nein, false, false⟩ = nein ∧ waehlbarJvr ⟨22, 5, nein, false, false⟩ = nein ∧
    wahlberechtigt true true false = false ∧ wahlvorstandZulaessig false 2 1 0 2 = true ∧
    wahlvorstandZulaessig true 3 0 0 2 = true ∧ wahlvorstandZulaessig true 2 0 1 2 = true ∧
    wahlvorstandZulaessig true 1 0 2 2 = false ∧ wahlvorstandZulaessig true 3 0 0 1 = false ∧
    wahlvorstandZulaessig true 3 0 0 4 = false ∧ wahlvorstandZulaessig false 2 1 1 2 = false := by decide

/-- **Satz (§ 126 Abs 7 mit § 53):** Neuer Betrieb, 20 Jahre, drei Monate: wählbar; ohne neuen Betrieb nicht, offene Frage offen;
    Sohn des Inhabers und Heimarbeiter nie. -/
theorem arbvg_jvr_waehlbar_ausschluesse :
    waehlbarJvr ⟨20, 3, ja, false, false⟩ = ja ∧ waehlbarJvr ⟨20, 3, nein, false, false⟩ = nein ∧
    waehlbarJvr ⟨20, 3, offen, false, false⟩ = offen ∧ waehlbarJvr ⟨20, 12, ja, true, false⟩ = nein ∧
    waehlbarJvr ⟨20, 12, ja, false, true⟩ = nein := by decide

/-- **Satz (§ 126 Abs 1 mit § 170):** Konstituiert im April 2018 lief die Tätigkeit 2020 weiter; 2024 endet sie 2026. -/
theorem arbvg_jvr_taetigkeitsende :
    jvrTaetigkeitsEnde ⟨2018, 4, 1⟩ = .verlaengert ∧ jvrTaetigkeitsEnde ⟨2024, 4, 1⟩ = .regulaer ⟨2026, 4, 1⟩ := by
  decide +kernel

/-- **Satz (§ 124 Abs 2 Z 3, Abs 7):** Hälfte anwesend und Mehrheit: beschlossen; Gleichstand nicht; weniger als die Hälfte offen. -/
theorem arbvg_jvr_enthebung :
    versammlungKannEntheben 10 5 3 5 = some ja ∧ versammlungKannEntheben 10 6 3 6 = some nein ∧
    versammlungKannEntheben 10 4 3 4 = some offen ∧ versammlungKannEntheben 10 11 3 4 = none ∧
    versammlungKannEntheben 10 5 3 6 = none ∧ versammlungKannEntheben 10 5 4 3 = none := by decide

/-- **Satz (§§ 127 bis 130):** Zwei Wochen Bildungsfreistellung (bei fünf Arbeitstagen zehn Tage); Zweierrat handelt gemeinsam. -/
theorem arbvg_jvr_bildungsfreistellung :
    jvrBildungsfreistellungTage 5 = 10 ∧ geschaeftsfuehrungNachBr 2 = false ∧ geschaeftsfuehrungNachBr 3 = true ∧
    mandatAbzuerkennen true true = false ∧ mandatAbzuerkennen true false = true := by
  decide

/-- **Satz (§§ 129, 130):** Einvernehmen nur mit Betriebsrat, Zusatzgründe nur bei Lehrlingen. -/
theorem arbvg_jvr_rechte_faelle :
    brauchtEinvernehmen true false = true ∧ brauchtEinvernehmen false false = false ∧
    zusatzEntlassungsgruende true = ["c", "f"] ∧ zusatzEntlassungsgruende false = [] ∧ bagFristGehemmt true false false = true ∧
    anfechtungsGrundJvr false false false true = true ∧ anfechtungsGrundJvr false false false false = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz (§ 131):** Ob minderjährig oder nicht, die Einwilligung ist nicht nötig; außerhalb des Hauptstücks sagt der Paragraf
    nichts über Minderjährige. -/
theorem arbvg_minderjaehrige_ohne_einwilligung :
    einwilligungNoetig true true = some false ∧ einwilligungNoetig false true = some false ∧
    einwilligungNoetig true false = none ∧ einwilligungNoetig false false = some false := by decide

/-- **Satz (§§ 124, 126, 129, 130):** Jede Voraussetzung und jeder Grund zählt für sich. -/
theorem arbvg_jvr_einzeln :
    jugendversammlungFaellig false = true ∧
    jugendversammlungFaellig true = false ∧ antragAdressat true = .betriebsrat ∧ antragAdressat false = .betriebsinhaber ∧
    getrennteWahl 4 5 = false ∧ wahlvorstandZulaessig true 3 1 0 2 = false ∧ wahlvorstandZulaessig true 2 0 0 2 = false ∧
    wahlvorstandZulaessig false 2 0 0 2 = false ∧ wahlvorstandZulaessig false 3 1 0 2 = false ∧
    wahlberechtigt true true true = true ∧ wahlberechtigt false true true = false ∧ wahlberechtigt true false true = false ∧
    bagFristGehemmt false true false = true ∧ bagFristGehemmt false false true = true ∧
    bagFristGehemmt false false false = false ∧ anfechtungsGrundJvr true false false false = true ∧
    anfechtungsGrundJvr false true false false = true ∧ anfechtungsGrundJvr false false true false = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz (§ 124 Abs 2 Z 3):** Alle anwesend oder alle Stimmen dafür sind möglich. -/
theorem arbvg_jvr_enthebung_alle_stimmen :
    versammlungKannEntheben 10 10 6 10 = some ja ∧ versammlungKannEntheben 10 5 5 5 = some ja := by decide

end AustrianLawLean.ArbVG.Jugendvertretung124
