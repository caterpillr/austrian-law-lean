import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistungen des Arbeitgebers, die nicht zu den Einkünften aus nichtselbständiger Arbeit gehören (§ 26 EStG 1988)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 26 (`NOR40280834`; Vorfassung `NOR40280877`).

§ 26 zählt auf, was ein Arbeitgeber leisten kann, ohne dass es Arbeitslohn ist: Berufskleidung, durchlaufende Gelder, Ausbildung, Dienstreisen (Tages- und Nächtigungsgeld), Fahrkarten, Umzugskosten, Beiträge an Pensionskassen und BV-Kassen, Stiftungszuwendungen und digitale Arbeitsmittel samt Telearbeitspauschale. Das Modul rechnet die Beträge und Grenzen nach und gibt für unbestimmte Begriffe (typische Berufskleidung, Zumutbarkeit der täglichen Rückkehr, betriebliches Interesse) `Wertung` zurück. Die Sätze der Bundesbediensteten (Kilometergeld, Auslandstagesgeld) ändern sich per Verordnung und sind Parameter. Nicht ausgenommen bedeutet hier nicht „Lohn“: Ein Ergebnis `nein` oder `false` sagt nur, dass die Ausnahme dieser Ziffer nicht greift.

Zitate:
* **§ 26 EStG 1988:**
  * § 26 Satz 1: „Zu den Einkünften aus nichtselbständiger Arbeit gehören nicht:“
  * § 26 Z 1: „Der Wert der unentgeltlich überlassenen Arbeitskleidung und der Reinigung der Arbeitskleidung, wenn es sich um typische Berufskleidung handelt (zB Uniformen).“
  * § 26 Z 2 Satz 1: „Beträge,“
  * § 26 Z 2 Strich 1: „die der Arbeitnehmer vom Arbeitgeber erhält, um sie für ihn auszugeben (durchlaufende Gelder)“
  * § 26 Z 2 Strich 2: „durch die Auslagen des Arbeitnehmers für den Arbeitgeber ersetzt werden (Auslagenersätze).“
  * § 26 Z 3 Satz 1: „Beträge, die vom Arbeitgeber im betrieblichen Interesse für die Ausbildung oder Fortbildung des Arbeitnehmers aufgewendet werden.“
  * § 26 Z 3 Satz 2: „Unter den Begriff Ausbildungskosten fallen nicht Vergütungen für die Lehr- und Anlernausbildung.“
  * § 26 Z 4 Satz 1: „Beträge, die aus Anlass einer Dienstreise als Reisevergütungen (Fahrtkostenvergütungen, Kilometergelder) und als Tagesgelder und Nächtigungsgelder gezahlt werden.“
  * § 26 Z 4 Satz 2: „Eine Dienstreise liegt vor, wenn ein Arbeitnehmer über Auftrag des Arbeitgebers“
  * § 26 Z 4 Strich 1: „seinen Dienstort (Büro, Betriebsstätte, Werksgelände, Lager usw.) zur Durchführung von Dienstverrichtungen verlässt oder“
  * § 26 Z 4 Strich 2: „so weit weg von seinem ständigen Wohnort (Familienwohnsitz) arbeitet, dass ihm eine tägliche Rückkehr an seinen ständigen Wohnort (Familienwohnsitz) nicht zugemutet werden kann.“
  * § 26 Z 4 Schlussteil: „Bei Arbeitnehmern, die ihre Dienstreise vom Wohnort aus antreten, tritt an die Stelle des Dienstortes der Wohnort (Wohnung, gewöhnlicher Aufenthalt, Familienwohnsitz).“
  * § 26 Z 4 lit a Satz 1: „Als Kilometergelder sind höchstens die den Bundesbediensteten zustehenden Sätze zu berücksichtigen.“
  * § 26 Z 4 lit a Satz 2: „Fahrtkostenvergütungen (Kilometergelder) sind auch Kosten, die vom Arbeitgeber höchstens für eine Fahrt pro Woche zum ständigen Wohnort (Familienwohnsitz) für arbeitsfreie Tage gezahlt werden, wenn eine tägliche Rückkehr nicht zugemutet werden kann und für die arbeitsfreien Tage kein steuerfreies Tagesgeld gezahlt wird.“
  * § 26 Z 4 lit a Satz 3: „Werden Fahrten zu einem Einsatzort in einem Kalendermonat überwiegend unmittelbar vom Wohnort aus angetreten, liegen hinsichtlich dieses Einsatzortes ab dem Folgemonat Fahrten zwischen Wohnung und Arbeitsstätte vor.“
  * § 26 Z 4 lit b Satz 1: „Das Tagesgeld für Inlandsdienstreisen darf bis zu 30 Euro pro Tag betragen.“
  * § 26 Z 4 lit b Satz 2: „Dauert eine Dienstreise länger als drei Stunden, so kann für jede angefangene Stunde ein Zwölftel gerechnet werden.“
  * § 26 Z 4 lit b Satz 3: „Das volle Tagesgeld steht für 24 Stunden zu.“
  * § 26 Z 4 lit b Satz 4: „Erfolgt eine Abrechnung des Tagesgeldes nach Kalendertagen, steht das Tagesgeld für den Kalendertag zu.“
  * § 26 Z 4 lit c: „Wenn bei einer Inlandsdienstreise keine höheren Kosten für Nächtigung nachgewiesen werden, kann als Nächtigungsgeld einschließlich der Kosten des Frühstücks ein Betrag bis zu 17 Euro berücksichtigt werden.“
  * § 26 Z 4 lit d Satz 1: „Das Tagesgeld für Auslandsdienstreisen darf bis zum täglichen Höchstsatz der Auslandsreisesätze der Bundesbediensteten betragen.“
  * § 26 Z 4 lit d Satz 2: „Dauert eine Dienstreise länger als drei Stunden, so kann für jede angefangene Stunde ein Zwölftel gerechnet werden.“
  * § 26 Z 4 lit d Satz 3: „Das volle Tagesgeld steht für 24 Stunden zu.“
  * § 26 Z 4 lit d Satz 4: „Erfolgt eine Abrechnung des Tagesgeldes nach Kalendertagen, steht das Tagesgeld für den Kalendertag zu.“
  * § 26 Z 4 lit e: „Wenn bei einer Auslandsdienstreise keine höheren Kosten für Nächtigung einschließlich der Kosten des Frühstücks nachgewiesen werden, kann das den Bundesbediensteten zustehende Nächtigungsgeld der Höchststufe berücksichtigt werden.“
  * § 26 Z 4 lit f: „Der Bundesminister für Finanzen wird ermächtigt, die pauschale Berücksichtigung von Aufwendungen des Arbeitnehmers bei Verwendung von Massebeförderungsmitteln durch Verordnung näher zu regeln und dabei im Interesse ökologischer Zielsetzungen Begünstigungen vorzusehen.“
  * § 26 Z 4 Schlussteil: „Zahlt der Arbeitgeber höhere Beträge, so sind die die genannten Grenzen übersteigenden Beträge steuerpflichtiger Arbeitslohn.“
  * § 26 Z 5 lit a: „Die Beförderung des Arbeitnehmers, wenn der Arbeitgeber seine Arbeitnehmer zwischen Wohnung und Arbeitsstätte mit Fahrzeugen in der Art eines Massenbeförderungsmittels befördert oder befördern lässt (Werkverkehr).“
  * § 26 Z 5 lit b Satz 1: „Die Zurverfügungstellung einer Wochen-, Monats- oder Jahreskarte für ein Massenbeförderungsmittel durch den Arbeitgeber für seine Arbeitnehmer, sofern die Karte zumindest am Wohn- oder Arbeitsort gültig ist.“
  * § 26 Z 5 lit b Satz 2: „Dies gilt auch, wenn der Arbeitgeber die Kosten einer solchen Karte zumindest teilweise übernimmt.“
  * § 26 Z 5 lit b Satz 3: „Die Beförderung und Übernahme der Kosten stellen steuerpflichtigen Arbeitslohn dar, wenn diese anstelle des bisher gezahlten Arbeitslohns oder einer üblichen Lohnerhöhung geleistet werden.“
  * § 26 Z 6 Satz 1: „Umzugskostenvergütungen, die Dienstnehmer anläßlich einer Versetzung aus betrieblichen Gründen an einen anderen Dienstort oder wegen der dienstlichen Verpflichtung, eine Dienstwohnung ohne Wechsel des Dienstortes zu beziehen, erhalten; dies gilt auch für Versetzungen innerhalb von Konzernen.“
  * § 26 Z 6 Satz 2: „Zu den Umzugskostenvergütungen gehören der Ersatz“
  * § 26 Z 6 lit a: „der tatsächlichen Reisekosten für den Arbeitnehmer und seinen (Ehe)Partner (§ 106 Abs. 3) sowie seine Kinder (§ 106) unter Zugrundelegung der Kosten eines Massenbeförderungsmittels (Bahn, Autobus) für die Strecke vom bisherigen Wohnort zum neuen Wohnort“
  * § 26 Z 6 lit b: „der tatsächlichen Frachtkosten für das Übersiedlungsgut (Wohnungseinrichtung usw.) des Arbeitnehmers und seines (Ehe-)Partners und seiner Kinder“
  * § 26 Z 6 lit c Satz 1: „sonstiger mit der Übersiedlung verbundener Aufwendungen (Umzugsvergütungen).“
  * § 26 Z 6 lit c Satz 2: „Die Umzugsvergütung darf höchstens 1/15 des Bruttojahresarbeitslohnes betragen.“
  * § 26 Z 6 lit d: „des Mietzinses (einschließlich sonstiger von Mietern zu entrichtender Beträge), den der Arbeitnehmer von der Aufgabe seiner bisherigen Wohnung an bis zum nächstmöglichen Kündigungstermin noch zahlen muß.“
  * § 26 Z 7 lit a Satz 1: „Beitragsleistungen des Arbeitgebers für seine Arbeitnehmer an“
  * § 26 Z 7 lit a Strich 1: „Pensionskassen im Sinne des Pensionskassengesetzes,“
  * § 26 Z 7 lit a Strich 2: „ausländische Pensionskassen auf Grund einer ausländischen gesetzlichen Verpflichtung oder an ausländische Einrichtungen im Sinne des § 5 Z 4 des Pensionskassengesetzes,“
  * § 26 Z 7 lit a Strich 3: „Unterstützungskassen, die keinen Rechtsanspruch auf Leistungen gewähren,“
  * § 26 Z 7 lit a Strich 4: „betriebliche Kollektivversicherungen im Sinne des § 93 des VAG 2016,“
  * § 26 Z 7 lit a Strich 5: „Arbeitnehmerförderstiftungen (§ 4d Abs. 2),“
  * § 26 Z 7 lit a Strich 6: „Belegschaftsbeteiligungsstiftung (§ 4d Abs. 3).“
  * § 26 Z 7 lit a Schlussteil: „Keine Beiträge des Arbeitgebers, sondern solche des Arbeitnehmers liegen vor, wenn sie ganz oder teilweise anstelle des bisher gezahlten Arbeitslohns oder der Lohnerhöhungen, auf die jeweils ein Anspruch besteht, geleistet werden, ausgenommen eine lohngestaltende Vorschrift im Sinne des § 68 Abs. 5 Z 1 bis 6 sieht dies vor.“
  * § 26 Z 7 lit b: „Beträge, die der Arbeitgeber als Kostenersatz für Pensionsverpflichtungen eines früheren Arbeitgebers oder als Vergütung gemäß § 14 Abs. 9 leistet.“
  * § 26 Z 7 lit c: „Beträge, die auf Grund des Betriebspensionsgesetzes oder vergleichbarer gesetzlicher Regelungen durch das Übertragen von Anwartschaften oder Leistungsverpflichtungen an einen die Verpflichtung übernehmenden inländischen Rechtsnachfolger oder an ausländische Einrichtungen im Sinne des § 5 Z 4 des Pensionskassengesetzes geleistet werden, wenn der Rückkauf ausgeschlossen ist und die Leistungen auf Grund des Betriebspensionsgesetzes oder vergleichbarer Regelungen Bezüge und Vorteile gemäß § 25 darstellen.“
  * § 26 Z 7 lit d: „Beiträge, die der Arbeitgeber für seine Arbeitnehmer an eine BV-Kasse leistet, im Ausmaß von höchstens 1,53% des monatlichen Entgeltes im Sinne arbeitsrechtlicher Bestimmungen (§ 6 BMSVG oder gleichartige österreichische Rechtsvorschriften) bzw. von höchstens 1,53% der Bemessungsgrundlage für entgeltfreie Zeiträume (§ 7 BMSVG oder gleichartige österreichische Rechtsvorschriften), darauf entfallende zusätzliche Beiträge gemäß § 6 Abs. 2a BMSVG oder gleichartigen österreichischen Rechtsvorschriften, weiters Beiträge, die nach § 124b Z 66 geleistet werden, sowie Beträge, die auf Grund des BMSVG oder gleichartiger österreichischer Rechtsvorschriften durch das Übertragen von Anwartschaften an eine andere BV-Kasse oder als Überweisung der Abfertigung an ein Versicherungsunternehmen als Einmalprämie für eine Pensionszusatzversicherung gemäß § 108b, als Einmalprämie für eine Lebensversicherung zur Rentenauszahlung oder an eine betriebliche Kollektivversicherung (§ 93 VAG 2016) oder als Überweisung der Abfertigung an ein Kreditinstitut zum ausschließlichen Erwerb von Anteilen an einem prämienbegünstigten Pensionsinvestmentfonds gemäß § 108b oder als Überweisung der Abfertigung an eine Pensionskasse oder an eine Einrichtung der zusätzlichen Pensionsversicherung nach § 479 ASVG geleistet werden.“
  * § 26 Z 8: „Zuwendungen einer Belegschaftsbeteiligungsstiftung im Sinne des § 4d Abs. 3 bis zu einem Betrag von 4 500 € jährlich.“
  * § 26 Z 9 Satz 1: „Der Wert der digitalen Arbeitsmittel, die der Arbeitgeber dem Arbeitnehmer für seine berufliche Tätigkeit unentgeltlich überlässt, und ein Telearbeitspauschale nach Maßgabe folgender Bestimmungen:“
  * § 26 Z 9 lit a Satz 1: „Das Telearbeitspauschale beträgt bis zu drei Euro pro ausschließlichem Telearbeitstag im Sinne des § 2h des Arbeitsvertragsrechts-Anpassungsgesetzes (AVRAG), BGBl. I 459/1993, und steht für höchstens 100 Tage im Kalenderjahr zu, soweit die Telearbeitstage samt ausbezahltem Pauschale im Lohnzettel bzw. in der Lohnbescheinigung ausgewiesen sind.“
  * § 26 Z 9 lit a Satz 2: „Dies gilt für sämtliche Dienstverhältnisse gemäß § 47 Abs. 2, sofern die Kriterien für Telearbeit gemäß § 2h AVRAG vorliegen.“
  * § 26 Z 9 lit b: „Übersteigt das nicht steuerbar ausgezahlte Telearbeitspauschale insgesamt den Betrag von 300 Euro pro Kalenderjahr, stellt der übersteigende Teil steuerpflichtigen Arbeitslohn dar, der in der Veranlagung zu erfassen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 26 (1 Treffer). Nicht abgefragt: VwGH und VfGH.

* § 26, OGH **RS0050734** (`ECLI:AT:OGH0002:1990:RS0050734`, 10ObS424/89; 10ObS79/94; 1994-05-11): »Der Ausbildungsbeitrag des Rechtspraktikanten ist sozialversicherungsrechtlich und steuerrechtlich als Erwerbseinkommen anzusehen.« Einordnung: nicht einschlägig für die modellierten Ausnahmen: Der Rechtssatz betrifft den Ausbildungsbeitrag des Rechtspraktikanten als Erwerbseinkommen (Sozialversicherungs- und Steuerrecht), nicht eine der Ziffern des § 26. Nicht modelliert.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung in den modellierten Teilen.

## Befunde

* Das Tagesgeld nach Z 4 lit b ist stückweise definiert: Bei genau drei Stunden steht nichts zu, eine Minute mehr ergibt vier angefangene Stunden und damit ein Drittel (10 Euro) (`tagesgeld_grenzfaelle`). Ab zwölf angefangenen Stunden ist das volle Tagesgeld erreicht; mehr als das volle Tagesgeld je 24 Stunden gibt es nicht (`tagesgeld_teil_hoechstens_voll`).
* Das Telearbeitspauschale (Z 9) ist durch zwei Grenzen doppelt gedeckelt, 100 Tage und 300 Euro; sie fallen bei drei Euro je Tag zusammen (`telearbeit_grenzfaelle`, `telearbeit_hoechstens_300`).
* Zwei Regeln des § 26 teilen eine Leistung in einen steuerfreien und einen steuerpflichtigen Teil: bei teilweiser Kostenübernahme der Fahrkarte (Z 5 lit b) und bei höheren Zahlungen als die Grenzen der Z 4 (Schlussteil). Letzteres ist als Aufteilung modelliert (`frei_plus_ueberhang`): steuerfreier Teil plus Überhang ergibt immer den gezahlten Betrag.

**Annahmen:** Beträge sind ganze Cent; die Sätze der Bundesbediensteten sind Parameter ohne Voreinstellung. Die Zwölftelregel (Z 4 lit b Satz 2) wird auf das volle Tagesgeld nach zwölf angefangenen Stunden begrenzt, bei einer Reise über 24 Stunden gilt für jede volle 24-Stunden-Periode das volle Tagesgeld und für den Rest die Zwölftelregel (Lesart; Satz 3 nennt nur „für 24 Stunden“). Die Dreistundenhürde des Satzes 2 knüpft nach dem Wortlaut („dauert eine Dienstreise länger als drei Stunden“) an die Dienstreise als Ganzes an und wird deshalb nur auf die ganze Reise angewandt, nicht erneut auf den Rest nach 24 Stunden: Bei 24 Stunden und einer Minute steht ein Zwölftel für die angefangene Stunde zu. Ob die Verwaltungspraxis (Lohnsteuerrichtlinien) das ebenso sieht, ist nicht geprüft. Bei der Heimfahrt (lit a Satz 2) wird nur die erste Fahrt der Woche begünstigt, weitere nicht. `arbeitskleidungKeinLohn` und `werkverkehrKeinLohn` geben die Wertung unverändert weiter: Der Tatbestand besteht in Z 1 und Z 5 lit a allein aus einem unbestimmten Begriff (typische Berufskleidung, Beförderung in der Art eines Massenbeförderungsmittels), den das Modell nicht weiter zerlegt. Die Abrechnung nach Kalendertagen (Satz 4) ist als dieselbe Rechnung je Kalendertag gelesen (Lesart). Beim Nächtigungsgeld ist bei nachgewiesenen höheren Kosten deren Betrag die Grenze (Lesart; der Text regelt nur den Fall ohne Nachweis). Eine Dienstreise liegt nur mit Auftrag des Arbeitgebers vor (Tatsache), der Rest ist `Wertung`. Der Rechenweg bei der Abrundung (Telearbeit, BV-Kasse, Umzug) ist nicht im Text vorgegeben; es wird auf ganze Cent abgerundet.

## Nicht modelliert

* @nicht-modelliert p26/z4/litf: Verordnungsermächtigung des Bundesministers für Finanzen (pauschale Berücksichtigung bei Massenbeförderungsmitteln): keine Rechenregel im Gesetz selbst.
* @nicht-modelliert p26/z7/litb: Aufzählungstatbestand (Kostenersatz für Pensionsverpflichtungen eines früheren Arbeitgebers oder Vergütung nach § 14 Abs 9): keine Rechenregel, der Betrag ist nicht begrenzt; das Modell hat keinen Eingang dafür.
* @nicht-modelliert p26/z7/litc: Aufzählungstatbestand (Übertragung von Anwartschaften nach dem Betriebspensionsgesetz an einen Rechtsnachfolger oder eine ausländische Einrichtung, Rückkauf ausgeschlossen): ohne Betragsgrenze, reine Tatbestandsfrage.

**Ab 1. Jänner 2027** (`NOR40280834`, § 124b Z 497): § 26 Z 9 nennt nur noch die digitalen Arbeitsmittel; das Telearbeitspauschale ist nicht mehr ausgenommen (`telearbeitspauschaleImJahrFreiCent`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 EStG 1988 | `lehrausbildung_nie_steuerfrei`, `tagesgeld_grenzfaelle`, `telearbeit_hoechstens_300`, `bv_kasse_beispiel`

namespace AustrianLawLean.EStG.Arbeitgeberleistungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Z 1 bis 3: Kleidung, durchlaufende Gelder, Ausbildung -/

/-- Z 1: Der Wert unentgeltlich überlassener Arbeitskleidung (und ihrer Reinigung) gehört nicht zu den
    Einkünften, „wenn es sich um typische Berufskleidung handelt (zB Uniformen)“. Ob die Kleidung
    typisch ist, ist unbestimmt (`Wertung`); das Ergebnis `ja` heißt: kein Arbeitslohn.
    @key p26/t1/satz1, p26/z1 -/
def arbeitskleidungKeinLohn (typischeBerufskleidung : Wertung) : Wertung := typischeBerufskleidung

/-- Z 2: Kein Arbeitslohn sind durchlaufende Gelder und Auslagenersätze (zwei Striche, einer genügt).
    @key p26/z2 -/
def durchlaufendKeinLohn (durchlaufendesGeld auslagenersatz : Bool) : Bool :=
  durchlaufendesGeld || auslagenersatz

/-- Z 3: Aufwendungen des Arbeitgebers „im betrieblichen Interesse für die Ausbildung oder Fortbildung“
    sind kein Arbeitslohn; ausgenommen sind Vergütungen für die Lehr- und Anlernausbildung (Satz 2).
    Feststehend schlägt offen: Eine Lehr- oder Anlernausbildung ergibt `nein`, auch wenn das
    betriebliche Interesse offen ist.
    @key p26/z3 -/
def ausbildungKeinLohn (betrieblichesInteresse : Wertung) (lehrOderAnlernausbildung : Bool) : Wertung :=
  if lehrOderAnlernausbildung then Wertung.nein else betrieblichesInteresse

theorem lehrausbildung_nie_steuerfrei (w : Wertung) :
    ausbildungKeinLohn w true = Wertung.nein := by
  simp [ausbildungKeinLohn]

theorem ausbildung_offen_bleibt_offen :
    ausbildungKeinLohn Wertung.offen false = Wertung.offen := by
  decide

/-! ## Z 4: Dienstreisen -/

/-- Z 4 Satz 2: Eine Dienstreise liegt vor, wenn der Arbeitnehmer über Auftrag des Arbeitgebers seinen
    Dienstort verlässt oder so weit weg vom ständigen Wohnort arbeitet, dass ihm die tägliche
    Rückkehr nicht zugemutet werden kann (zwei Striche, einer genügt). Der Auftrag ist eine
    Tatsache; Zumutbarkeit ist eine Wertung. Schlussteil: Wer die Reise vom Wohnort aus antritt, hat
    statt des Dienstortes den Wohnort (der Eingang `verlaesstDienstort` meint dann den Wohnort).
    @key p26/z4/satz1, p26/z4/satz2, p26/z4/strich1, p26/z4/strich2, p26/z4/s1 -/
def dienstreise (imAuftrag : Bool) (verlaesstDienstortOderWohnort : Bool)
    (rueckkehrUnzumutbar : Wertung) : Wertung :=
  if !imAuftrag then Wertung.nein
  else Wertung.oder (Wertung.ofBool verlaesstDienstortOderWohnort) rueckkehrUnzumutbar

/-- Ohne Auftrag des Arbeitgebers gibt es keine Dienstreise (feststehend), auch wenn die Zumutbarkeit
    offen ist. -/
theorem ohne_auftrag_keine_dienstreise (a : Bool) (w : Wertung) :
    dienstreise false a w = Wertung.nein := by
  simp [dienstreise]

/-- Lit a Satz 3: Werden Fahrten zu einem Einsatzort in einem Kalendermonat „überwiegend“ unmittelbar
    vom Wohnort aus angetreten, sind es ab dem Folgemonat Fahrten zwischen Wohnung und Arbeitsstätte.
    Das Modell liest „überwiegend“ als mehr als die Hälfte der Fahrten dieses Monats.
    @key p26/z4/lita/satz3 -/
def ueberwiegendVomWohnort (vomWohnort gesamt : Nat) : Bool := gesamt < 2 * vomWohnort

theorem ueberwiegend_grenzfall :
    ueberwiegendVomWohnort 5 10 = false ∧ ueberwiegendVomWohnort 6 10 = true := by
  decide

/-- Lit a Satz 1: Als Kilometergelder sind höchstens die Sätze der Bundesbediensteten zu
    berücksichtigen; den Satz (Cent je Kilometer) setzt der Aufrufer ein (er ändert sich per
    Verordnung). Ergebnis: der steuerfreie Betrag in Cent. Der Rest ist nach dem Schlussteil
    steuerpflichtiger Arbeitslohn (`ueberhang`).
    @key p26/z4/lita/satz1 -/
def kilometergeldFreiCent (km satzCentJeKm gezahltCent : Nat) : Nat := min gezahltCent (km * satzCentJeKm)

/-- Schlussteil von Z 4: Zahlt der Arbeitgeber höhere Beträge, ist der die Grenze übersteigende
    Betrag steuerpflichtiger Arbeitslohn (Cent).
    @key p26/z4/s2 -/
def ueberhang (gezahltCent grenzeCent : Nat) : Nat := gezahltCent - grenzeCent

/-- Gezahlter Betrag = steuerfreier Teil + steuerpflichtiger Überhang (immer). -/
theorem frei_plus_ueberhang (km satz gezahlt : Nat) :
    kilometergeldFreiCent km satz gezahlt + ueberhang gezahlt (km * satz) = gezahlt := by
  unfold kilometergeldFreiCent ueberhang
  omega

/-- Lit a Satz 2: (`fahrtNrInDerWoche` ist die laufende Nummer der Fahrt in der Woche; begünstigt ist höchstens
    die erste, jede weitere nicht, die erste bleibt auch bei einer zweiten Fahrt begünstigt.) Eine Fahrt pro Woche zum ständigen Wohnort für arbeitsfreie Tage zählt zu den
    Fahrtkostenvergütungen, wenn die tägliche Rückkehr nicht zugemutet werden kann und für die
    arbeitsfreien Tage kein steuerfreies Tagesgeld gezahlt wird.
    @key p26/z4/lita/satz2 -/
def heimfahrtBeguenstigt (fahrtNrInDerWoche : Nat) (rueckkehrUnzumutbar : Wertung)
    (steuerfreiesTagesgeldFuerFreieTage : Bool) : Wertung :=
  if 1 < fahrtNrInDerWoche || steuerfreiesTagesgeldFuerFreieTage then Wertung.nein
  else rueckkehrUnzumutbar

/-- Lit b Satz 1: Tagesgeld Inland bis zu 30 Euro pro Tag (3 000 Cent). -/
def tagesgeldInlandVoll : Nat := 3000

/-- Die Zwölftelrechnung für `minuten` Minuten (ohne Dreistundenhürde): für jede angefangene Stunde ein
    Zwölftel des Satzes, höchstens zwölf Zwölftel (der Text nennt die Grenze nicht ausdrücklich, sie
    folgt aus „volles Tagesgeld“ für 24 Stunden). Auf ganze Cent abgerundet.
    @key p26/z4/litb/satz2 -/
def zwoelftelCent (satzCent minuten : Nat) : Nat := (min 12 ((minuten + 59) / 60)) * satzCent / 12

/-- Lit b Satz 2 und 3 für eine Reise von weniger als 24 Stunden: Dauert die Reise länger als drei
    Stunden, „kann für jede angefangene Stunde ein Zwölftel gerechnet werden“; sonst nichts. Ergebnis
    in Cent (30 Euro sind durch 12 teilbar).
    @key p26/z4/litb/satz3 -/
def tagesgeldTeilCent (minuten : Nat) : Nat :=
  if minuten ≤ 180 then 0 else zwoelftelCent tagesgeldInlandVoll minuten

/-- Lit b Satz 1 bis 3: Tagesgeld Inland für eine Reise von `minuten` Minuten: Für je volle 24 Stunden
    das volle Tagesgeld, für den Rest die Zwölftelregel. Die Dreistundenhürde („dauert eine
    Dienstreise länger als drei Stunden“) knüpft an die Dienstreise als Ganzes an und wird auf den
    Rest nach 24 Stunden nicht erneut angewandt (Lesart, siehe Annahmen): Bei 1 441 Minuten
    zählt der Rest von einer Minute als angefangene Stunde.
    @key p26/z4/litb/satz1, p26/z4/litb/satz3 -/
def tagesgeldInlandCent (minuten : Nat) : Nat :=
  if minuten ≤ 180 then 0
  else (minuten / 1440) * tagesgeldInlandVoll + zwoelftelCent tagesgeldInlandVoll (minuten % 1440)

/-- Lit b Satz 4 (Lesart): Wird nach Kalendertagen abgerechnet, steht das Tagesgeld für den
    Kalendertag zu; das Modell wendet die Regel je Kalendertag auf die Minuten dieses Tages an.
    @key p26/z4/litb/satz4 -/
def tagesgeldKalendertageCent (minutenJeTag : List Nat) : Nat :=
  (minutenJeTag.map fun m => tagesgeldTeilCent (min m 1440)).sum

theorem tagesgeld_grenzfaelle :
    tagesgeldInlandCent 180 = 0 ∧ tagesgeldInlandCent 181 = 1000 ∧
    tagesgeldInlandCent 240 = 1000 ∧ tagesgeldInlandCent 241 = 1250 ∧
    tagesgeldInlandCent 720 = 3000 ∧ tagesgeldInlandCent 1439 = 3000 ∧
    tagesgeldInlandCent 1440 = 3000 ∧ tagesgeldInlandCent 1441 = 3250 ∧
    tagesgeldInlandCent 1500 = 3250 ∧ tagesgeldInlandCent 1501 = 3500 := by
  decide

/-- Nie mehr als das volle Tagesgeld je angefangene 24 Stunden. -/
theorem tagesgeld_teil_hoechstens_voll (m : Nat) : tagesgeldTeilCent m ≤ tagesgeldInlandVoll := by
  unfold tagesgeldTeilCent zwoelftelCent tagesgeldInlandVoll
  split
  · omega
  · have : min 12 ((m + 59) / 60) ≤ 12 := Nat.min_le_left _ _
    have : min 12 ((m + 59) / 60) * 3000 / 12 ≤ 12 * 3000 / 12 :=
      Nat.div_le_div_right (Nat.mul_le_mul_right _ this)
    omega

/-- Lit c: Nächtigungsgeld Inland einschließlich Frühstück bis 17 Euro (1 700 Cent), wenn keine
    höheren Kosten nachgewiesen werden. Lesart: Werden höhere Kosten nachgewiesen, ist deren Betrag
    die Grenze (der Text regelt nur den Fall ohne Nachweis).
    @key p26/z4/litc -/
def naechtigungInlandGrenzeCent (nachgewiesenCent : Nat) : Nat := max 1700 nachgewiesenCent

/-- Lit d Satz 1 und lit e: Auslandsdienstreisen: Höchstsatz der Auslandsreisesätze der
    Bundesbediensteten (Parameter in Cent, ändert sich per Verordnung); Zwölftelregel und
    24-Stunden-Regel wie im Inland mit diesem Satz. Lit e: Nächtigungsgeld der Höchststufe, wenn
    keine höheren Kosten nachgewiesen werden.
    @key p26/z4/litd/satz1, p26/z4/litd/satz2, p26/z4/litd/satz3, p26/z4/litd/satz4, p26/z4/lite -/
def tagesgeldAuslandCent (hoechstsatzCent minuten : Nat) : Nat :=
  if minuten ≤ 180 then 0
  else (minuten / 1440) * hoechstsatzCent + zwoelftelCent hoechstsatzCent (minuten % 1440)

/-! ## Z 5 bis 9 -/

/-- Z 5 lit b: Wochen-, Monats- oder Jahreskarte des Arbeitgebers ist steuerfrei, wenn sie
    mindestens am Wohn- oder Arbeitsort gültig ist (Satz 1 und 2, auch bei teilweiser Kostenübernahme),
    außer die Leistung ersetzt bisherigen Arbeitslohn oder eine übliche Lohnerhöhung (Satz 3).
    @key p26/z5/litb -/
def jahreskarteSteuerfrei (gueltigAmWohnOderArbeitsort anstelleVonLohn : Bool) : Bool :=
  gueltigAmWohnOderArbeitsort && !anstelleVonLohn

/-- Z 5 lit a: Werkverkehr. Die Beförderung des Arbeitnehmers zwischen Wohnung und Arbeitsstätte
    mit Fahrzeugen in der Art eines Massenbeförderungsmittels ist kein Arbeitslohn.
    @key p26/z5/lita -/
def werkverkehrKeinLohn (inDerArtEinesMassenbefoerderungsmittels : Wertung) : Wertung :=
  inDerArtEinesMassenbefoerderungsmittels

/-- Z 6 lit c Satz 2: Die Umzugsvergütung darf höchstens 1/15 des Bruttojahresarbeitslohnes betragen
    (Cent, abgerundet).
    @key p26/z6/satz1, p26/z6/satz2, p26/z6/litc -/
def umzugsverguetungGrenzeCent (bruttoJahresarbeitslohnCent : Nat) : Nat :=
  bruttoJahresarbeitslohnCent / 15

/-- Z 6 lit a, b, d: tatsächliche Reisekosten, Frachtkosten und Mietzins sind Ersatz tatsächlicher Kosten,
    für den das Gesetz keine Obergrenze nennt; der steuerfreie Betrag ist der nachgewiesene Betrag.
    @key p26/z6/lita, p26/z6/litb, p26/z6/litd -/
def umzugskostenErsatzFreiCent (nachgewiesenCent gezahltCent : Nat) : Nat := min nachgewiesenCent gezahltCent

/-- Z 7 lit a: Arbeitgeberbeiträge an Pensionskassen, ausländische Pensionskassen, Unterstützungskassen
    (ohne Rechtsanspruch), betriebliche Kollektivversicherungen, Arbeitnehmerförderstiftungen und
    Belegschaftsbeteiligungsstiftungen gehören nicht zu den Einkünften aus nichtselbständiger Arbeit;
    das Gesetz unterscheidet die sechs Einrichtungen hier nicht, daher gibt es keine Eingabe dafür.
    Schlussteil: Keine Beiträge des Arbeitgebers, sondern des Arbeitnehmers liegen vor, wenn sie ganz
    oder teilweise anstelle des bisher gezahlten Arbeitslohns oder anspruchsberechtigter
    Lohnerhöhungen geleistet werden, außer eine lohngestaltende Vorschrift im Sinn des § 68 Abs 5 Z 1
    bis 6 sieht dies vor.
    @key p26/z7/lita -/
def beitragFrei (anstelleVonLohn lohngestaltendeVorschriftSiehtVor : Bool) : Bool :=
  !anstelleVonLohn || lohngestaltendeVorschriftSiehtVor

theorem beitrag_anstelle_von_lohn :
    beitragFrei true false = false ∧ beitragFrei true true = true ∧ beitragFrei false false = true := by
  decide

/-- Z 7 lit d: Beiträge an eine BV-Kasse höchstens 1,53 % des monatlichen Entgelts (Cent, abgerundet).
    @key p26/z7/litd -/
def bvKasseGrenzeCent (monatsentgeltCent : Nat) : Nat := monatsentgeltCent * 153 / 10000

/-- Z 7 lit d: Die weiteren Tatbestände der Ziffer haben keine Obergrenze: darauf entfallende zusätzliche
    Beiträge nach § 6 Abs 2a BMSVG, Beiträge nach § 124b Z 66 und Beträge, die durch das Übertragen
    von Anwartschaften an eine andere BV-Kasse oder als Überweisung der Abfertigung (an ein
    Versicherungsunternehmen, ein Kreditinstitut, eine Pensionskasse oder eine Einrichtung nach § 479
    ASVG) geleistet werden. Freigestellt ist der laufende Beitrag bis 1,53 % des monatlichen Entgelts
    (der übersteigende Teil nicht) plus alle unbegrenzten Beträge (Cent).
    @key p26/z7/litd -/
def bvKasseFreiCent (monatsentgeltCent laufenderBeitragCent zusaetzlicheBeitraegeCent
    beitraegeZ66Cent uebertragungenUndUeberweisungenCent : Nat) : Nat :=
  min laufenderBeitragCent (bvKasseGrenzeCent monatsentgeltCent) + zusaetzlicheBeitraegeCent +
    beitraegeZ66Cent + uebertragungenUndUeberweisungenCent

theorem bv_kasse_unbegrenzte_tatbestaende :
    bvKasseFreiCent 300000 10000 0 0 0 = 4590 ∧ bvKasseFreiCent 300000 3000 0 0 0 = 3000 ∧
    bvKasseFreiCent 300000 10000 100 200 400 = 5290 ∧ bvKasseFreiCent 0 0 7 0 0 = 7 := by
  decide

theorem bv_kasse_beispiel : bvKasseGrenzeCent 300000 = 4590 ∧ bvKasseGrenzeCent 0 = 0 := by decide

/-- Z 8: Zuwendungen einer Belegschaftsbeteiligungsstiftung bis 4 500 Euro jährlich (Cent). Der
    übersteigende Betrag ist nicht ausgenommen.
    @key p26/z8 -/
def stiftungszuwendungFreiCent (zuwendungCent : Nat) : Nat := min zuwendungCent 450000

theorem stiftung_grenzfall :
    stiftungszuwendungFreiCent 450000 = 450000 ∧ stiftungszuwendungFreiCent 450001 = 450000 := by decide

/-- Z 9 Satz 1 erster Teil: „Der Wert der digitalen Arbeitsmittel, die der Arbeitgeber dem Arbeitnehmer für
    seine berufliche Tätigkeit unentgeltlich überlässt“, gehört nicht zum Arbeitslohn. Ob das
    Arbeitsmittel „für seine berufliche Tätigkeit“ überlassen wird, ist unbestimmt (`Wertung`); die
    unentgeltliche Überlassung ist eine Tatsache.
    @key p26/z9 -/
def digitalesArbeitsmittelKeinLohn (unentgeltlichUeberlassen : Bool) (fuerBerufTaetigkeit : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool unentgeltlichUeberlassen) fuerBerufTaetigkeit

theorem arbeitsmittel_beispiele :
    digitalesArbeitsmittelKeinLohn true .ja = .ja ∧ digitalesArbeitsmittelKeinLohn false .ja = .nein ∧
    digitalesArbeitsmittelKeinLohn true .nein = .nein ∧ digitalesArbeitsmittelKeinLohn true .offen = .offen := by
  decide

/-- Z 9 lit a und b: Telearbeitspauschale bis zu drei Euro je ausschließlichem Telearbeitstag, höchstens
    für 100 Tage im Kalenderjahr, soweit Tage und Pauschale im Lohnzettel ausgewiesen sind; übersteigt
    das steuerfrei Ausgezahlte 300 Euro im Kalenderjahr, ist der Rest steuerpflichtiger Arbeitslohn.
    Der steuerfreie Betrag in Cent; `ausgewiesen` ist die Angabe im Lohnzettel bzw. in der
    Lohnbescheinigung.
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def telearbeitspauschaleFreiCent (telearbeitstage ausgezahltCent : Nat) (ausgewiesen : Bool) : Nat :=
  if ausgewiesen then min ausgezahltCent (min (300 * min telearbeitstage 100) 30000) else 0

theorem telearbeit_grenzfaelle :
    telearbeitspauschaleFreiCent 100 30000 true = 30000 ∧
    telearbeitspauschaleFreiCent 101 30001 true = 30000 ∧
    telearbeitspauschaleFreiCent 100 29999 true = 29999 ∧
    telearbeitspauschaleFreiCent 10 30000 true = 3000 ∧
    telearbeitspauschaleFreiCent 10 3000 false = 0 := by decide

/-- Der steuerfreie Teil übersteigt nie 300 Euro im Kalenderjahr. -/
theorem telearbeit_hoechstens_300 (tage aus : Nat) (w : Bool) :
    telearbeitspauschaleFreiCent tage aus w ≤ 30000 := by
  unfold telearbeitspauschaleFreiCent
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
  · omega

/-! ## Weitere Grenzfälle -/

/-- Z 2: Jeder der beiden Striche genügt allein. -/
theorem durchlaufend_je_strich :
    durchlaufendKeinLohn true false = true ∧ durchlaufendKeinLohn false true = true ∧
    durchlaufendKeinLohn false false = false := by
  decide

/-- Z 4 Dienstreise: Im Auftrag genügt allein weder die Entfernung noch die Zumutbarkeit; Verlassen
    des Dienstortes oder Unzumutbarkeit der Rückkehr genügt; ist beides unbekannt, bleibt es offen. -/
theorem dienstreise_beispiele :
    dienstreise true true .nein = .ja ∧ dienstreise true false .ja = .ja ∧
    dienstreise true false .nein = .nein ∧ dienstreise true false .offen = .offen ∧
    dienstreise true true .offen = .ja := by
  decide

/-- Lit a Satz 2: Heimfahrten: die erste Fahrt der Woche begünstigt, die zweite nicht; steuerfreies Tagesgeld für die
    freien Tage schließt aus; sonst entscheidet die Zumutbarkeit der täglichen Rückkehr. -/
theorem heimfahrt_beispiele :
    heimfahrtBeguenstigt 1 .ja false = .ja ∧ heimfahrtBeguenstigt 0 .ja false = .ja ∧
    heimfahrtBeguenstigt 2 .ja false = .nein ∧ heimfahrtBeguenstigt 1 .ja true = .nein ∧
    heimfahrtBeguenstigt 1 .offen false = .offen ∧ heimfahrtBeguenstigt 1 .offen true = .nein := by
  decide

/-- Lit b Satz 4: Kalendertagsweise Abrechnung: je Tag höchstens das volle Tagesgeld. -/
theorem kalendertage_beispiele :
    tagesgeldKalendertageCent [181, 100, 1500] = 4000 ∧ tagesgeldKalendertageCent [] = 0 ∧
    tagesgeldKalendertageCent [720, 720] = 6000 := by
  decide

/-- Lit c: Die Grenze für das Nächtigungsgeld ist 17 Euro, bei höher nachgewiesenen Kosten dieser Betrag. -/
theorem naechtigung_grenzfaelle :
    naechtigungInlandGrenzeCent 0 = 1700 ∧ naechtigungInlandGrenzeCent 1700 = 1700 ∧
    naechtigungInlandGrenzeCent 2000 = 2000 := by
  decide

/-- Lit d: Auslandstagesgeld mit Höchstsatz 120 Euro (12 000 Cent): bis drei Stunden nichts, danach je angefangene
    Stunde ein Zwölftel, volle 24 Stunden den ganzen Satz. -/
theorem tagesgeld_ausland_grenzfaelle :
    tagesgeldAuslandCent 12000 0 = 0 ∧ tagesgeldAuslandCent 12000 180 = 0 ∧
    tagesgeldAuslandCent 12000 181 = 4000 ∧ tagesgeldAuslandCent 12000 240 = 4000 ∧
    tagesgeldAuslandCent 12000 241 = 5000 ∧ tagesgeldAuslandCent 12000 720 = 12000 ∧
    tagesgeldAuslandCent 12000 721 = 12000 ∧ tagesgeldAuslandCent 12000 1439 = 12000 ∧
    tagesgeldAuslandCent 12000 1440 = 12000 ∧ tagesgeldAuslandCent 12000 1441 = 13000 ∧
    tagesgeldAuslandCent 12000 1620 = 15000 ∧ tagesgeldAuslandCent 12000 1621 = 16000 ∧
    tagesgeldAuslandCent 12000 2880 = 24000 ∧ tagesgeldAuslandCent 12000 540 = 9000 ∧
    tagesgeldAuslandCent 12000 300 = 5000 := by
  decide

/-- Z 5 lit b: Die Karte ist steuerfrei nur, wenn sie am Wohn- oder Arbeitsort gilt und nicht anstelle von
    Lohn gegeben wird. -/
theorem jahreskarte_kombinationen :
    jahreskarteSteuerfrei true false = true ∧ jahreskarteSteuerfrei true true = false ∧
    jahreskarteSteuerfrei false false = false ∧ jahreskarteSteuerfrei false true = false := by
  decide

/-- Z 6: Ein Fünfzehntel des Jahresarbeitslohns; Ersatz tatsächlicher Kosten nie über dem Nachweis oder
    dem Gezahlten. -/
theorem umzug_grenzfaelle :
    umzugsverguetungGrenzeCent 1500000 = 100000 ∧ umzugsverguetungGrenzeCent 1500014 = 100000 ∧
    umzugsverguetungGrenzeCent 1500015 = 100001 ∧
    umzugskostenErsatzFreiCent 5000 3000 = 3000 ∧ umzugskostenErsatzFreiCent 3000 5000 = 3000 := by
  decide

/-- Z 7 lit d: 1,53 % bei einem Monatsentgelt von 10 000 Euro sind 153 Euro. -/
theorem bv_kasse_grenzfall_gross : bvKasseGrenzeCent 1000000 = 15300 := by decide

/-- Lit b Satz 2: Bei genau drei Stunden (180 Minuten) nichts, ab 181 Minuten vier angefangene Stunden. -/
theorem tagesgeld_teil_dreistundengrenze :
    tagesgeldTeilCent 179 = 0 ∧ tagesgeldTeilCent 180 = 0 ∧ tagesgeldTeilCent 181 = 1000 := by
  decide

/-- § 26 Z 9 in der Fassung ab 1. Jänner 2027 (BGBl. I Nr. 62/2026 und 88/2026, § 124b Z 497): Die Ausnahme für das
    Telearbeitspauschale entfällt; nur die digitalen Arbeitsmittel bleiben ausgenommen. Steuerfreier Betrag in
    Cent nach Kalenderjahr: bis 2026 `telearbeitspauschaleFreiCent`, ab 2027 nichts (nach dieser Ziffer). -/
def telearbeitspauschaleImJahrFreiCent (jahr telearbeitstage ausgezahltCent : Nat) (ausgewiesen : Bool) : Nat :=
  if jahr < 2027 then telearbeitspauschaleFreiCent telearbeitstage ausgezahltCent ausgewiesen else 0

theorem telearbeit_ab_2027 :
    telearbeitspauschaleImJahrFreiCent 2026 100 30000 true = 30000 ∧
    telearbeitspauschaleImJahrFreiCent 2027 100 30000 true = 0 := by decide

end AustrianLawLean.EStG.Arbeitgeberleistungen
